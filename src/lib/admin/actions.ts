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
  admin_email: z.string().trim().email(),
  admin_name: z.string().trim().min(2).max(120),
  trial_days: z.coerce.number().int().min(0).max(90),
});

/** Alta de empresa cliente + invitación a su primer administrador (onboarding sin código). */
export async function createTenant(_: AdminState, form: FormData): Promise<AdminState> {
  await requirePlatformAdmin();
  const p = tenantSchema.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: p.error.issues[0].message };
  const supabase = await createClient();
  const { data: plan } = await supabase.from("plans").select("id").eq("code", p.data.plan_code).single();
  if (!plan) return { error: "Plan inexistente" };
  const { data: t, error } = await supabase.from("tenants").insert({
    slug: p.data.slug, legal_name: p.data.legal_name, trade_name: p.data.trade_name, tax_id: p.data.tax_id || null,
    country: p.data.country, plan_id: plan.id, subscription_status: p.data.trial_days > 0 ? "trial" : "active",
    trial_ends_at: p.data.trial_days > 0 ? new Date(Date.now() + p.data.trial_days * 864e5).toISOString() : null,
    contact_name: p.data.admin_name, contact_email: p.data.admin_email,
  }).select("id").single();
  if (error) return { error: error.message.includes("slug") ? "El slug ya está en uso" : "No se pudo crear la empresa" };
  const admin = createAdminClient();
  const inv = await admin.auth.admin.inviteUserByEmail(p.data.admin_email, {
    data: { full_name: p.data.admin_name }, redirectTo: `${publicEnv.NEXT_PUBLIC_APP_URL}/empresa/${p.data.slug}`,
  });
  const userId = inv.data?.user?.id ?? (await admin.from("profiles").select("id").eq("email", p.data.admin_email).maybeSingle()).data?.id;
  if (!userId) return { error: "Empresa creada, pero no se pudo invitar al administrador. Reintente desde el detalle." };
  await admin.from("memberships").insert({ tenant_id: t.id, user_id: userId, role: "company_admin" });
  revalidatePath("/admin");
  return { ok: `Empresa creada. Invitación enviada a ${p.data.admin_email}.` };
}

export async function setSubscription(tenantId: string, status: "trial" | "active" | "past_due" | "suspended" | "cancelled", planCode?: string) {
  await requirePlatformAdmin();
  const supabase = await createClient();
  const patch: Record<string, unknown> = { subscription_status: status };
  if (planCode) {
    const { data: plan } = await supabase.from("plans").select("id").eq("code", planCode).single();
    if (plan) patch.plan_id = plan.id;
  }
  const { error } = await supabase.from("tenants").update(patch).eq("id", tenantId);
  if (error) return { error: "No se pudo actualizar" };
  await createAdminClient().from("audit_log").insert({ tenant_id: tenantId, action: "subscription.changed", entity: "tenant", entity_id: tenantId, data: patch });
  revalidatePath("/admin");
  return { ok: true };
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
