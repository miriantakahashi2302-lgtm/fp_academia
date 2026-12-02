"use server";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requirePlatformAdmin } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { publicEnv } from "@/lib/env";

export type AdminState = { error?: string; ok?: string };

const tenantSchema = z.object({
  slug: z.string().trim().toLowerCase().regex(/^[a-z0-9](?:[a-z0-9-]{1,48}[a-z0-9])$/, "Slug: minúsculas, números y guiones"),
  legal_name: z.string().trim().min(2).max(200),
  trade_name: z.string().trim().min(2).max(120),
  tax_id: z.string().trim().max(30).optional(),
  country: z.string().trim().length(2).toUpperCase(),
  plan_code: z.string(),
  billing_cycle: z.enum(["monthly", "yearly"]).default("monthly"),
  admin_email: z.string().trim().email(),
  admin_name: z.string().trim().min(2).max(120),
  trial_days: z.coerce.number().int().min(0).max(90),
});

/** Alta de empresa cliente + invitación a su primer administrador. */
export async function createTenant(_: AdminState, form: FormData): Promise<AdminState> {
  await requirePlatformAdmin();
  const p = tenantSchema.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: p.error.issues[0].message };
  const supabase = await createClient();
  const { data: plan } = await supabase.from("plans").select("id").eq("code", p.data.plan_code).single();
  if (!plan) return { error: "Plan inexistente" };
  const { data: t, error } = await supabase.from("tenants").insert({
    slug: p.data.slug, legal_name: p.data.legal_name, trade_name: p.data.trade_name, tax_id: p.data.tax_id || null,
    country: p.data.country, plan_id: plan.id, billing_cycle: p.data.billing_cycle,
    subscription_status: p.data.trial_days > 0 ? "trial" : "active",
    trial_ends_at: p.data.trial_days > 0 ? new Date(Date.now() + p.data.trial_days * 864e5).toISOString() : null,
    contact_name: p.data.admin_name, contact_email: p.data.admin_email,
  }).select("id").single();
  if (error) return { error: error.message.includes("slug") ? "El slug ya está en uso" : "No se pudo crear la empresa" };
  const admin = createAdminClient();
  const inv = await admin.auth.admin.inviteUserByEmail(p.data.admin_email, {
    data: { full_name: p.data.admin_name }, redirectTo: `${publicEnv.NEXT_PUBLIC_APP_URL}/empresa/${p.data.slug}`,
  });
  const userId = inv.data?.user?.id ?? (await admin.from("profiles").select("id").eq("email", p.data.admin_email).maybeSingle()).data?.id;
  if (!userId) return { error: "Empresa creada, pero no se pudo invitar al administrador. Reintente desde la ficha del cliente." };
  await admin.from("memberships").insert({ tenant_id: t.id, user_id: userId, role: "company_admin" });
  revalidatePath("/admin");
  return { ok: `Empresa creada. Invitación enviada a ${p.data.admin_email}.` };
}

const subscriptionSchema = z.object({
  tenant_id: z.string().uuid(),
  plan_code: z.string(),
  billing_cycle: z.enum(["monthly", "yearly"]),
  subscription_status: z.enum(["trial", "active", "past_due", "suspended", "cancelled"]),
  trial_ends_at: z.string().optional(),
  current_period_end: z.string().optional(),
  max_users_override: z.string().optional(),
  max_ai_tokens_override: z.string().optional(),
  max_storage_mb_override: z.string().optional(),
  custom_domain: z.string().trim().max(200).optional(),
  reason: z.string().trim().min(5, "Indique el motivo del cambio (mínimo 5 caracteres)").max(500),
});
const optInt = (v?: string) => (v && v.trim() !== "" ? Math.max(0, parseInt(v, 10)) : null);
const optDate = (v?: string) => (v && v.trim() !== "" ? new Date(`${v}T23:59:00`).toISOString() : null);

/** Cambia plan, ciclo, estado, vigencias y límites especiales de una empresa (auditado). */
export async function updateSubscription(_: AdminState, form: FormData): Promise<AdminState> {
  await requirePlatformAdmin();
  const p = subscriptionSchema.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: p.error.issues[0].message };
  const supabase = await createClient();
  const { data: plan } = await supabase.from("plans").select("id").eq("code", p.data.plan_code).single();
  if (!plan) return { error: "Plan inexistente" };
  const patch = {
    plan_id: plan.id, billing_cycle: p.data.billing_cycle, subscription_status: p.data.subscription_status,
    trial_ends_at: optDate(p.data.trial_ends_at), current_period_end: optDate(p.data.current_period_end),
    max_users_override: optInt(p.data.max_users_override), max_ai_tokens_override: optInt(p.data.max_ai_tokens_override),
    max_storage_mb_override: optInt(p.data.max_storage_mb_override), custom_domain: p.data.custom_domain || null,
  };
  const { error } = await supabase.from("tenants").update(patch).eq("id", p.data.tenant_id);
  if (error) return { error: error.message.includes("custom_domain") ? "Ese dominio ya está asignado" : "No se pudo actualizar la suscripción" };
  await createAdminClient().from("audit_log").insert({ tenant_id: p.data.tenant_id, action: "subscription.updated", entity: "tenant", entity_id: p.data.tenant_id, data: patch, justification: p.data.reason });
  revalidatePath(`/admin/empresas/${p.data.tenant_id}`);
  revalidatePath("/admin");
  return { ok: "Suscripción actualizada." };
}

const paymentSchema = z.object({
  tenant_id: z.string().uuid(),
  amount: z.coerce.number().min(0),
  method: z.enum(["transferencia", "tarjeta", "efectivo", "pasarela", "otro"]),
  reference: z.string().trim().max(120).optional(),
  months: z.coerce.number().int().min(1).max(36),
  notes: z.string().trim().max(500).optional(),
});

/** Registra un pago y extiende la vigencia (la lógica vive en la función SQL record_payment). */
export async function recordPayment(_: AdminState, form: FormData): Promise<AdminState> {
  await requirePlatformAdmin();
  const p = paymentSchema.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: "Revise el monto, el método y los meses" };
  const supabase = await createClient();
  const { data, error } = await supabase.rpc("record_payment", {
    p_tenant: p.data.tenant_id, p_amount: p.data.amount, p_method: p.data.method,
    p_reference: p.data.reference || null, p_months: p.data.months, p_notes: p.data.notes || null,
  });
  if (error) return { error: "No se pudo registrar el pago" };
  revalidatePath(`/admin/empresas/${p.data.tenant_id}`);
  revalidatePath("/admin");
  const r = data as { period_end: string };
  return { ok: `Pago registrado. Vigente hasta ${new Date(r.period_end).toLocaleDateString("es-PY")}.` };
}

const planSchema = z.object({
  id: z.string().uuid().optional().or(z.literal("")),
  code: z.string().trim().toLowerCase().regex(/^[a-z0-9-]{2,30}$/, "Código: minúsculas, números y guiones"),
  name: z.string().trim().min(2).max(80),
  description: z.string().trim().max(300).optional(),
  currency: z.string().trim().length(3).toUpperCase(),
  price_monthly: z.coerce.number().min(0),
  price_yearly: z.coerce.number().min(0),
  max_users: z.coerce.number().int().min(1),
  max_storage_mb: z.coerce.number().int().min(1),
  max_ai_tokens_month: z.coerce.number().int().min(0),
  grace_days: z.coerce.number().int().min(0).max(60),
  allows_custom_courses: z.literal("on").optional(),
  allows_custom_subdomain: z.literal("on").optional(),
  is_public: z.literal("on").optional(),
  is_active: z.literal("on").optional(),
});

/** Crea o edita un plan comercial. */
export async function savePlan(_: AdminState, form: FormData): Promise<AdminState> {
  await requirePlatformAdmin();
  const p = planSchema.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: p.error.issues[0].message };
  const { id, allows_custom_courses, allows_custom_subdomain, is_public, is_active, ...rest } = p.data;
  const row = { ...rest, allows_custom_courses: !!allows_custom_courses, allows_custom_subdomain: !!allows_custom_subdomain, is_public: !!is_public, is_active: !!is_active };
  const supabase = await createClient();
  const { error } = id ? await supabase.from("plans").update(row).eq("id", id) : await supabase.from("plans").insert(row);
  if (error) return { error: error.message.includes("plans_code_key") ? "Ya existe un plan con ese código" : "No se pudo guardar el plan" };
  await createAdminClient().from("audit_log").insert({ action: id ? "plan.updated" : "plan.created", entity: "plan", entity_id: id || rest.code, data: row });
  revalidatePath("/admin/planes");
  revalidatePath("/");
  return { ok: id ? "Plan actualizado." : "Plan creado." };
}

export async function publishGlobalCourse(courseId: string, publish: boolean) {
  const user = await requirePlatformAdmin();
  const supabase = await createClient();
  const { error } = await supabase.from("courses").update({
    status: publish ? "published" : "in_review", reviewed_by: publish ? user.id : null, reviewed_at: publish ? new Date().toISOString() : null,
  }).eq("id", courseId).is("tenant_id", null);
  if (error) return { error: "No se pudo actualizar" };
  revalidatePath("/admin");
  return { ok: true };
}
