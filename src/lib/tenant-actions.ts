"use server";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";

export type FormState = { error?: string; ok?: string };

export async function activateCourse(slug: string, courseId: string, active: boolean) {
  const ctx = await requireCapability(slug, "library.activate");
  z.string().uuid().parse(courseId);
  const supabase = await createClient();
  const { error } = active
    ? await supabase.from("tenant_courses").upsert({ tenant_id: ctx.tenant.id, course_id: courseId, activated_by: ctx.userId })
    : await supabase.from("tenant_courses").delete().eq("tenant_id", ctx.tenant.id).eq("course_id", courseId);
  if (error) return { error: "No se pudo actualizar la biblioteca" };
  revalidatePath(`/empresa/${slug}/biblioteca`);
  return { ok: true };
}

const assignSchema = z.object({
  slug: z.string(),
  course_id: z.string().uuid(),
  target: z.enum(["employee", "sector", "position", "all"]),
  target_id: z.string().uuid().optional().or(z.literal("")),
  due_days: z.coerce.number().int().min(1).max(365),
  as_rule: z.literal("on").optional(),
});

/** Asigna un curso a un funcionario, sector, cargo o a todos; opcionalmente crea una regla automática. */
export async function assignCourse(_: FormState, form: FormData): Promise<FormState> {
  const p = assignSchema.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: "Datos de asignación inválidos" };
  const ctx = await requireCapability(p.data.slug, "enrollments.manage");
  const supabase = await createClient();
  const tid = ctx.tenant.id;
  if (p.data.target !== "all" && !p.data.target_id) return { error: "Seleccione el destino de la asignación" };

  if (p.data.as_rule && (p.data.target === "sector" || p.data.target === "position")) {
    const { error } = await supabase.from("assignment_rules").insert({
      tenant_id: tid, course_id: p.data.course_id, due_days: p.data.due_days,
      sector_id: p.data.target === "sector" ? p.data.target_id : null,
      position_id: p.data.target === "position" ? p.data.target_id : null,
    });
    if (error) return { error: "No se pudo crear la regla automática" };
  }

  let q = supabase.from("employees").select("id").eq("tenant_id", tid).eq("status", "active");
  if (p.data.target === "employee") q = q.eq("id", p.data.target_id!);
  if (p.data.target === "sector") q = q.eq("sector_id", p.data.target_id!);
  if (p.data.target === "position") q = q.eq("position_id", p.data.target_id!);
  const { data: emps } = await q;
  const { data: existing } = await supabase.from("enrollments").select("employee_id")
    .eq("tenant_id", tid).eq("course_id", p.data.course_id).in("status", ["assigned", "in_progress", "completed"]);
  const skip = new Set((existing ?? []).map((e) => e.employee_id));
  const due = new Date(Date.now() + p.data.due_days * 864e5).toISOString().slice(0, 10);
  const rows = (emps ?? []).filter((e) => !skip.has(e.id)).map((e) => ({ tenant_id: tid, employee_id: e.id, course_id: p.data.course_id, due_date: due, assigned_by: ctx.userId }));
  if (rows.length) {
    const { error } = await supabase.from("enrollments").insert(rows);
    if (error) return { error: "No se pudo asignar: verifique que el curso esté activado en su biblioteca." };
  }
  revalidatePath(`/empresa/${p.data.slug}/asignaciones`);
  return { ok: `${rows.length} asignaciones creadas${skip.size ? ` (${(emps ?? []).length - rows.length} ya lo tenían)` : ""}.` };
}

const brandingSchema = z.object({
  slug: z.string(),
  trade_name: z.string().trim().min(2).max(120),
  primary_color: z.string().regex(/^#[0-9A-Fa-f]{6}$/),
  secondary_color: z.string().regex(/^#[0-9A-Fa-f]{6}$/),
  website: z.string().trim().url().or(z.literal("")).transform((v) => v || null),
  phone: z.string().trim().max(40).optional(),
  address: z.string().trim().max(300).optional(),
  signer_name: z.string().trim().max(120).optional(),
  signer_title: z.string().trim().max(120).optional(),
  validity_months: z.coerce.number().int().min(0).max(120).optional(),
});

export async function updateBranding(_: FormState, form: FormData): Promise<FormState> {
  const p = brandingSchema.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: "Revise los datos: " + p.error.issues.map((i) => String(i.path[0])).join(", ") };
  const ctx = await requireCapability(p.data.slug, "branding.manage");
  const supabase = await createClient();
  const { data: t } = await supabase.from("tenants").select("certificate_settings").eq("id", ctx.tenant.id).single();
  const { error } = await supabase.from("tenants").update({
    trade_name: p.data.trade_name, primary_color: p.data.primary_color, secondary_color: p.data.secondary_color,
    website: p.data.website, phone: p.data.phone || null, address: p.data.address || null,
    certificate_settings: { ...(t?.certificate_settings as object), signer_name: p.data.signer_name || null, signer_title: p.data.signer_title || null, validity_months: p.data.validity_months || null },
  }).eq("id", ctx.tenant.id);
  if (error) return { error: "No se pudo guardar la configuración" };
  revalidatePath(`/empresa/${p.data.slug}`, "layout");
  return { ok: "Configuración guardada." };
}
