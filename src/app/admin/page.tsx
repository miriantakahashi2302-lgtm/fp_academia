import type { Metadata } from "next";
import { requirePlatformAdmin } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, Td, Th } from "@/components/ui/table";
import { Badge } from "@/components/ui/badge";
import { fmtDate } from "@/lib/utils";
import { NewTenantForm, PublishToggle, TenantStatus } from "./client";

export const metadata: Metadata = { title: "Consola Fusión Profesional" };
type Stats = { tenants_total: number; mrr_usd: number; active_employees: number; certificates_issued: number; ai_tokens_month: number; tenants_by_status: Record<string, number> };

export default async function AdminPage() {
  await requirePlatformAdmin();
  const supabase = await createClient();
  const [{ data: stats }, { data: tenants }, { data: plans }, { data: courses }, { data: audit }] = await Promise.all([
    supabase.rpc("platform_stats"),
    supabase.from("tenants").select("id, slug, trade_name, country, subscription_status, trial_ends_at, created_at, plans(name)").order("created_at", { ascending: false }),
    supabase.from("plans").select("code, name").eq("is_active", true).order("price_monthly_usd"),
    supabase.from("courses").select("id, code, title, status, version").is("tenant_id", null).order("code"),
    supabase.from("audit_log").select("action, entity, entity_id, justification, created_at").order("created_at", { ascending: false }).limit(15),
  ]);
  const s = stats as Stats | null;
  return (
    <main className="mx-auto max-w-7xl space-y-6 px-4 py-8">
      <h1 className="text-2xl font-bold">Consola de Fusión Profesional</h1>
      {s && (
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-5">
          {[["Empresas", s.tenants_total], ["MRR (USD)", s.mrr_usd.toLocaleString("es")], ["Funcionarios activos", s.active_employees], ["Certificados", s.certificates_issued], ["Tokens IA (mes)", s.ai_tokens_month.toLocaleString("es")]].map(([l, v]) => (
            <Card key={l as string}><CardHeader><CardDescription>{l}</CardDescription><p className="text-2xl font-bold">{v}</p></CardHeader></Card>
          ))}
        </div>
      )}
      <Card><CardHeader><CardTitle>Alta de empresa</CardTitle></CardHeader><CardContent><NewTenantForm plans={plans ?? []} /></CardContent></Card>
      <Card><CardHeader><CardTitle>Empresas</CardTitle></CardHeader><CardContent>
        <Table><thead><tr><Th>Empresa</Th><Th>URL</Th><Th>País</Th><Th>Plan</Th><Th>Fin de prueba</Th><Th>Suscripción</Th></tr></thead><tbody>
          {(tenants ?? []).map((t) => (
            <tr key={t.id}><Td>{t.trade_name}</Td><Td className="font-mono text-xs">/empresa/{t.slug}</Td><Td>{t.country}</Td>
              <Td>{(t.plans as unknown as { name: string } | null)?.name}</Td><Td>{fmtDate(t.trial_ends_at)}</Td><Td><TenantStatus id={t.id} status={t.subscription_status} /></Td></tr>
          ))}
        </tbody></Table>
      </CardContent></Card>
      <Card><CardHeader><CardTitle>Biblioteca global</CardTitle><CardDescription>Los cursos se cargan “en revisión”. Publíquelos solo tras la revisión editorial y técnica.</CardDescription></CardHeader><CardContent>
        <Table><thead><tr><Th>Código</Th><Th>Título</Th><Th>Versión</Th><Th>Estado</Th><Th /></tr></thead><tbody>
          {(courses ?? []).map((c) => (
            <tr key={c.id}><Td className="font-mono">{c.code}</Td><Td>{c.title}</Td><Td>{c.version}</Td>
              <Td><Badge tone={c.status === "published" ? "green" : "amber"}>{c.status}</Badge></Td><Td><PublishToggle id={c.id} published={c.status === "published"} /></Td></tr>
          ))}
        </tbody></Table>
      </CardContent></Card>
      <Card><CardHeader><CardTitle>Auditoría reciente</CardTitle></CardHeader><CardContent>
        <ul className="space-y-1 text-sm">{(audit ?? []).map((a, i) => <li key={i}><span className="text-slate-500">{fmtDate(a.created_at)}</span> · {a.action} · {a.entity} {a.justification ? `— ${a.justification}` : ""}</li>)}</ul>
      </CardContent></Card>
    </main>
  );
}
