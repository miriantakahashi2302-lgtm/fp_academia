"use server";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { getTenantContext, requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";

export type ReqState = { error?: string; ok?: string };

/** Un funcionario sugiere un curso (del catálogo o uno nuevo). */
export async function createRequest(_: ReqState, form: FormData): Promise<ReqState> {
  const p = z.object({
    slug: z.string(),
    course_id: z.string().uuid().optional().or(z.literal("")),
    title: z.string().trim().max(200).optional(),
    reason: z.string().trim().max(1000).optional(),
  }).safeParse(Object.fromEntries(form));
  if (!p.success) return { error: "Datos inválidos" };
  const ctx = await getTenantContext(p.data.slug);
  const supabase = await createClient();
  let title = p.data.title ?? "";
  if (p.data.course_id) {
    const { data: c } = await supabase.from("courses").select("code, title").eq("id", p.data.course_id).maybeSingle();
    if (!c) return { error: "Curso no disponible" };
    title = `${c.code} · ${c.title}`;
  }
  if (title.length < 3) return { error: "Indique el tema del curso que necesita" };
  const { data: dup } = await supabase.from("course_requests").select("id").eq("tenant_id", ctx.tenant.id).ilike("title", title).in("status", ["pending", "approved", "planned"]).maybeSingle();
  if (dup) return { error: "Ya existe una solicitud igual: puede apoyarla en la lista." };
  const { error } = await supabase.from("course_requests").insert({
    tenant_id: ctx.tenant.id, requested_by: ctx.userId, course_id: p.data.course_id || null, title, reason: p.data.reason || null,
  });
  if (error) return { error: "No se pudo registrar la solicitud" };
  revalidatePath(`/empresa/${p.data.slug}/solicitudes`);
  return { ok: "Solicitud enviada. ¡Gracias por su sugerencia!" };
}

export async function toggleVote(slug: string, requestId: string, on: boolean) {
  const ctx = await getTenantContext(slug);
  z.string().uuid().parse(requestId);
  const supabase = await createClient();
  const { error } = on
    ? await supabase.from("course_request_votes").insert({ request_id: requestId, user_id: ctx.userId, tenant_id: ctx.tenant.id })
    : await supabase.from("course_request_votes").delete().eq("request_id", requestId).eq("user_id", ctx.userId);
  if (error && !error.message.includes("duplicate")) return { error: "No se pudo registrar su apoyo" };
  revalidatePath(`/empresa/${slug}/solicitudes`);
  return { ok: true };
}

export async function respondRequest(slug: string, requestId: string, status: string, response: string) {
  await requireCapability(slug, "enrollments.manage");
  const p = z.object({ id: z.string().uuid(), status: z.enum(["pending", "approved", "planned", "rejected", "done"]), response: z.string().trim().max(1000) })
    .safeParse({ id: requestId, status, response });
  if (!p.success) return { error: "Datos inválidos" };
  const supabase = await createClient();
  const { error } = await supabase.from("course_requests").update({ status: p.data.status, response: p.data.response || null }).eq("id", p.data.id);
  if (error) return { error: "No se pudo actualizar" };
  revalidatePath(`/empresa/${slug}/solicitudes`);
  return { ok: true };
}
