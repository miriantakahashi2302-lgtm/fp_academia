import "server-only";
import { cache } from "react";
import { notFound, redirect } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { can, type Capability, type TenantRole } from "./permissions";

export type Tenant = {
  id: string;
  slug: string;
  trade_name: string;
  legal_name: string;
  primary_color: string;
  secondary_color: string;
  logo_path: string | null;
  subscription_status: string;
  plan_id: string;
};

export type TenantContext = {
  userId: string;
  email: string | null;
  tenant: Tenant;
  roles: TenantRole[];
  employeeId: string | null;
  can: (c: Capability) => boolean;
};

export const getUser = cache(async () => {
  const supabase = await createClient();
  const { data } = await supabase.auth.getUser();
  return data.user;
});

/** Resuelve empresa + roles del usuario actual. Lanza 404 si no es miembro (no revela existencia). */
export const getTenantContext = cache(async (slug: string): Promise<TenantContext> => {
  const user = await getUser();
  if (!user) redirect(`/empresa/${slug}/acceso`);
  const supabase = await createClient();
  const { data: tenant } = await supabase
    .from("tenants")
    .select("id, slug, trade_name, legal_name, primary_color, secondary_color, logo_path, subscription_status, plan_id")
    .eq("slug", slug)
    .maybeSingle();
  if (!tenant) notFound();
  const [{ data: memberships }, { data: employee }] = await Promise.all([
    supabase.from("memberships").select("role").eq("tenant_id", tenant.id).eq("user_id", user.id).eq("is_active", true),
    supabase.from("employees").select("id").eq("tenant_id", tenant.id).eq("user_id", user.id).maybeSingle(),
  ]);
  const roles = (memberships ?? []).map((m) => m.role as TenantRole);
  if (roles.length === 0) notFound();
  return {
    userId: user.id,
    email: user.email ?? null,
    tenant: tenant as Tenant,
    roles,
    employeeId: employee?.id ?? null,
    can: (c) => can(roles, c),
  };
});

/** Exige una capacidad; responde 404 para no filtrar información sobre rutas protegidas. */
export async function requireCapability(slug: string, cap: Capability) {
  const ctx = await getTenantContext(slug);
  if (!ctx.can(cap)) notFound();
  return ctx;
}

export async function requirePlatformAdmin() {
  const user = await getUser();
  if (!user) redirect("/login?next=/admin");
  const supabase = await createClient();
  const { data } = await supabase.from("platform_admins").select("user_id").eq("user_id", user.id).maybeSingle();
  if (!data) notFound();
  return user;
}
