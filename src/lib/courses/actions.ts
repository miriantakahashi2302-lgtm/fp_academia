"use server";
import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { z } from "zod";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { getAiProvider } from "@/lib/ai";
import { generateQuestions, type GeneratedQuestion } from "@/lib/ai/question-generator";

export type St = { error?: string; ok?: string; questions?: GeneratedQuestion[] };
const path = (slug: string, id?: string) => `/empresa/${slug}/cursos${id ? `/${id}` : ""}`;

export async function createCourse(_: St, form: FormData): Promise<St> {
  const p = z.object({
    slug: z.string(), code: z.string().trim().regex(/^[A-Z0-9-]{2,20}$/, "Código: mayúsculas, números y guiones"),
    title: z.string().trim().min(3).max(200), description: z.string().trim().max(2000).optional(),
    passing_score: z.coerce.number().int().min(50).max(100),
  }).safeParse(Object.fromEntries(form));
  if (!p.success) return { error: p.error.issues[0].message };
  const ctx = await requireCapability(p.data.slug, "courses.author");
  const supabase = await createClient();
  const { data, error } = await supabase.from("courses").insert({
    tenant_id: ctx.tenant.id, code: p.data.code, title: p.data.title, description: p.data.description ?? "",
    passing_score: p.data.passing_score, status: "draft", created_by: ctx.userId,
  }).select("id").single();
  if (error) return { error: error.message.includes("courses_code_tenant_uidx") ? "Ya existe un curso con ese código" : "No se pudo crear el curso" };
  // Evaluación final vacía, lista para cargar preguntas.
  await supabase.from("assessments").insert({ course_id: data.id, kind: "final", title: `Evaluación final: ${p.data.title}` });
  redirect(path(p.data.slug, data.id));
}

export async function addModule(_: St, form: FormData): Promise<St> {
  const p = z.object({ slug: z.string(), course_id: z.string().uuid(), title: z.string().trim().min(3).max(200), summary: z.string().trim().max(2000).optional() })
    .safeParse(Object.fromEntries(form));
  if (!p.success) return { error: "Datos inválidos" };
  await requireCapability(p.data.slug, "courses.author");
  const supabase = await createClient();
  const { count } = await supabase.from("course_modules").select("id", { count: "exact", head: true }).eq("course_id", p.data.course_id);
  const { data, error } = await supabase.from("course_modules").insert({ course_id: p.data.course_id, position: (count ?? 0) + 1, title: p.data.title, summary: p.data.summary ?? "" }).select("id").single();
  if (error) return { error: "No autorizado o curso no editable" };
  await supabase.from("assessments").insert({ course_id: p.data.course_id, module_id: data.id, kind: "module", title: `Evaluación: ${p.data.title}` });
  revalidatePath(path(p.data.slug, p.data.course_id));
  return { ok: "Módulo agregado" };
}

export async function addLesson(_: St, form: FormData): Promise<St> {
  const p = z.object({ slug: z.string(), course_id: z.string().uuid(), module_id: z.string().uuid(), title: z.string().trim().min(3).max(200),
    content_md: z.string().trim().min(20).max(50000), estimated_minutes: z.coerce.number().int().min(1).max(240) }).safeParse(Object.fromEntries(form));
  if (!p.success) return { error: "Complete título y contenido (mínimo 20 caracteres)" };
  await requireCapability(p.data.slug, "courses.author");
  const supabase = await createClient();
  const { count } = await supabase.from("lessons").select("id", { count: "exact", head: true }).eq("module_id", p.data.module_id);
  const { error } = await supabase.from("lessons").insert({ module_id: p.data.module_id, position: (count ?? 0) + 1, title: p.data.title, content_md: p.data.content_md, estimated_minutes: p.data.estimated_minutes });
  if (error) return { error: "No autorizado o curso no editable" };
  revalidatePath(path(p.data.slug, p.data.course_id));
  return { ok: "Lección agregada" };
}

const questionSchema = z.object({
  prompt: z.string().trim().min(5).max(500),
  options: z.array(z.string().trim().min(1).max(300)).min(2).max(6),
  correct_option: z.number().int().min(0),
  explanation: z.string().trim().max(800).default(""),
}).refine((q) => q.correct_option < q.options.length);

/** Guarda preguntas (manuales o revisadas tras generarse con IA). */
export async function saveQuestions(slug: string, courseId: string, assessmentId: string, questions: unknown[]): Promise<St> {
  await requireCapability(slug, "courses.author");
  const parsed = z.array(questionSchema).min(1).max(50).safeParse(questions);
  if (!parsed.success) return { error: "Preguntas inválidas" };
  const supabase = await createClient();
  const { count } = await supabase.from("questions").select("id", { count: "exact", head: true }).eq("assessment_id", assessmentId);
  let pos = count ?? 0;
  for (const q of parsed.data) {
    const { data, error } = await supabase.from("questions").insert({ assessment_id: assessmentId, position: ++pos, prompt: q.prompt, options: q.options }).select("id").single();
    if (error) return { error: "No autorizado o curso no editable" };
    const k = await supabase.from("question_keys").insert({ question_id: data.id, correct_option: q.correct_option, explanation: q.explanation });
    if (k.error) return { error: "No se pudo guardar la clave de respuestas" };
  }
  revalidatePath(path(slug, courseId));
  return { ok: `${parsed.data.length} preguntas guardadas` };
}

/**
 * Genera un BORRADOR de preguntas con IA a partir de una lección. No guarda nada:
 * el instructor revisa, corrige y confirma. Verifica la cuota mensual y registra el consumo.
 */
export async function generateQuestionsForLesson(slug: string, lessonId: string, count: number): Promise<St> {
  const ctx = await requireCapability(slug, "ai.use");
  const supabase = await createClient();
  const { data: lesson } = await supabase.from("lessons").select("title, content_md").eq("id", lessonId).maybeSingle();
  if (!lesson) return { error: "Lección no encontrada" };
  const { data: quota } = await supabase.rpc("ai_quota", { p_tenant: ctx.tenant.id });
  const q = quota as { limit: number; used: number } | null;
  if (!q || q.used >= q.limit) return { error: "Se agotó la cuota de IA del plan para este mes." };
  try {
    const { questions, usage } = await generateQuestions(getAiProvider(), `${lesson.title}\n\n${lesson.content_md}`, count);
    await createAdminClient().from("ai_usage").insert({
      tenant_id: ctx.tenant.id, user_id: ctx.userId, provider: usage.provider, model: usage.model,
      feature: "question_generation", input_tokens: usage.inputTokens, output_tokens: usage.outputTokens,
    });
    if (!questions.length) return { error: "La IA no produjo preguntas válidas. Intente nuevamente o redáctelas manualmente." };
    return { questions, ok: "Borrador generado. Revise cada pregunta antes de guardarla." };
  } catch {
    return { error: "El servicio de IA no está disponible en este momento." };
  }
}

export async function setCourseStatus(slug: string, courseId: string, status: "draft" | "in_review" | "published" | "archived"): Promise<St> {
  const ctx = await requireCapability(slug, "courses.author");
  if (status === "published" && !ctx.can("courses.publish")) return { error: "Solo el administrador puede publicar" };
  const supabase = await createClient();
  if (status === "published") {
    const { data: a } = await supabase.from("assessments").select("id, kind, questions(count)").eq("course_id", courseId);
    const empty = (a ?? []).filter((x) => ((x.questions as unknown as { count: number }[])[0]?.count ?? 0) === 0);
    if (!a?.some((x) => x.kind === "final") || empty.length) return { error: "Todas las evaluaciones (módulos y final) deben tener preguntas antes de publicar." };
  }
  const { error } = await supabase.from("courses").update({ status, ...(status === "published" ? { reviewed_by: ctx.userId, reviewed_at: new Date().toISOString() } : {}) }).eq("id", courseId).eq("tenant_id", ctx.tenant.id);
  if (error) return { error: error.message.includes("publicar") ? "Solo el administrador puede publicar" : "No se pudo cambiar el estado" };
  revalidatePath(path(slug, courseId));
  return { ok: "Estado actualizado" };
}
