import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { BrandingForm } from "./branding-form";

export default async function Settings({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await requireCapability(slug, "branding.manage");
  const supabase = await createClient();
  const [{ data: t }, { data: quota }, { data: plan }] = await Promise.all([
    supabase.from("tenants").select("trade_name, primary_color, secondary_color, website, phone, address, certificate_settings, subscription_status, trial_ends_at, current_period_end").eq("id", ctx.tenant.id).single(),
    supabase.rpc("ai_quota", { p_tenant: ctx.tenant.id }),
    supabase.from("plans").select("name, max_users, max_storage_mb").eq("id", ctx.tenant.plan_id).maybeSingle(),
  ]);
  const q = quota as { limit: number; used: number } | null;
  return (
    <div className="grid gap-6 lg:grid-cols-[2fr_1fr]">
      <Card><CardHeader><CardTitle>Imagen institucional</CardTitle></CardHeader><CardContent><BrandingForm slug={slug} t={t as never} /></CardContent></Card>
      <Card><CardHeader><CardTitle>Suscripción</CardTitle><CardDescription>Gestionada por Fusión Profesional</CardDescription></CardHeader>
        <CardContent className="space-y-1 text-sm">
          <p>Plan: <strong>{plan?.name ?? "—"}</strong> · Estado: {t?.subscription_status}</p>
          <p>Usuarios incluidos: {plan?.max_users}</p>
          <p>Almacenamiento: {plan ? Math.round(plan.max_storage_mb / 1024) : 0} GB</p>
          {q && <p>IA este mes: {q.used.toLocaleString("es")} / {q.limit.toLocaleString("es")} tokens</p>}
          <p className="pt-2 text-xs text-slate-500">URL de acceso: /empresa/{slug}/acceso</p>
        </CardContent></Card>
    </div>
  );
}
