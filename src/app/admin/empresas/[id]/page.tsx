import Link from "next/link";
import { notFound } from "next/navigation";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Table, Td, Th } from "@/components/ui/table";
import { fmtDate, fmtMoney } from "@/lib/utils";
import { PaymentForm, SubscriptionForm } from "../../forms";
import { SUB_STATUS } from "../../status";

const AUDIT_LABEL: Record<string, string> = {
  "payment.recorded": "Pago registrado", "subscription.updated": "Suscripción modificada", "subscription.changed": "Estado de suscripción modificado",
  "subscription.past_due": "Suscripción vencida: pago pendiente", "subscription.suspended_unpaid": "Suspendida por falta de pago",
  "subscription.trial_expired": "Prueba vencida", "support_access.granted": "Acceso de soporte otorgado", "certificate.issued": "Certificado emitido",
};
const METHOD: Record<string, string> = { transferencia: "Transferencia", tarjeta: "Tarjeta", efectivo: "Efectivo", pasarela: "Pasarela", otro: "Otro" };

export default async function TenantAdmin({ params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  if (!/^[0-9a-f-]{36}$/.test(id)) notFound();
  const supabase = await createClient();
  const [{ data: t }, { data: plans }, { data: overview }, { data: payments }, { data: audit }] = await Promise.all([
    supabase.from("tenants").select("*, plans(code, name, currency, price_monthly, price_yearly)").eq("id", id).maybeSingle(),
    supabase.from("plans").select("code, name").order("price_monthly"),
    supabase.rpc("platform_tenants_overview"),
    supabase.from("payments").select("*").eq("tenant_id", id).order("paid_at", { ascending: false }),
    supabase.from("audit_log").select("action, justification, created_at, data").eq("tenant_id", id).order("created_at", { ascending: false }).limit(15),
  ]);
  if (!t) notFound();
  const o = (overview as { id: string; active_employees: number; user_limit: number; ai_used_month: number; ai_limit: number; days_left: number | null }[] | null)?.find((x) => x.id === id);
  const plan = t.plans as { code: string; name: string; currency: string; price_monthly: number; price_yearly: number };
  const st = SUB_STATUS[t.subscription_status];
  const yearly = t.billing_cycle === "yearly";

  return (
    <>
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div>
          <Link href="/admin" className="text-sm text-slate-500 hover:underline">← Clientes</Link>
          <h1 className="text-2xl font-bold">{t.trade_name}</h1>
          <p className="text-sm text-slate-500">{t.legal_name} · RUC {t.tax_id ?? "—"} · {t.country} · /empresa/{t.slug}</p>
        </div>
        <Badge tone={st.tone} className="text-sm">{st.label}</Badge>
      </div>

      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <Card><CardHeader><CardDescription>Plan</CardDescription><p className="text-xl font-bold">{plan.name}</p>
          <p className="text-xs text-slate-500">{fmtMoney(yearly ? plan.price_yearly : plan.price_monthly, plan.currency)} / {yearly ? "año" : "mes"}</p></CardHeader></Card>
        <Card><CardHeader><CardDescription>Vigencia</CardDescription><p className="text-xl font-bold">{fmtDate(t.subscription_status === "trial" ? t.trial_ends_at : t.current_period_end)}</p>
          <p className="text-xs text-slate-500">{o?.days_left === null || o?.days_left === undefined ? "Sin fecha" : o.days_left < 0 ? `Vencida hace ${-o.days_left} días` : `${o.days_left} días restantes`}</p></CardHeader></Card>
        <Card><CardHeader><CardDescription>Funcionarios activos</CardDescription><p className="text-xl font-bold">{o?.active_employees ?? 0} / {o?.user_limit ?? "—"}</p>
          <p className="text-xs text-slate-500">Límite del plan o especial</p></CardHeader></Card>
        <Card><CardHeader><CardDescription>IA este mes</CardDescription><p className="text-xl font-bold">{Number(o?.ai_used_month ?? 0).toLocaleString("es-PY")}</p>
          <p className="text-xs text-slate-500">de {Number(o?.ai_limit ?? 0).toLocaleString("es-PY")} tokens</p></CardHeader></Card>
      </div>

      <div className="grid gap-6 lg:grid-cols-2">
        <Card><CardHeader><CardTitle>Registrar pago</CardTitle><CardDescription>Contacto: {t.contact_name ?? "—"} · {t.contact_email ?? "—"} · {t.contact_phone ?? ""}</CardDescription></CardHeader>
          <CardContent><PaymentForm tenantId={t.id} suggested={Number(yearly ? plan.price_yearly : plan.price_monthly)} currency={plan.currency} cycleMonths={yearly ? 12 : 1} /></CardContent></Card>
        <Card><CardHeader><CardTitle>Suscripción y límites</CardTitle></CardHeader>
          <CardContent>
            {/* La clave fuerza a recrear el formulario cuando cambian los datos (p. ej., tras registrar un pago), para no mostrar ni volver a guardar valores viejos. */}
            <SubscriptionForm key={`${t.plan_id}-${t.subscription_status}-${t.current_period_end}-${t.trial_ends_at}-${t.billing_cycle}`} plans={plans ?? []} t={{ ...t, plan_code: plan.code }} />
          </CardContent></Card>
      </div>

      <Card><CardHeader><CardTitle>Historial de pagos</CardTitle></CardHeader><CardContent>
        {(payments ?? []).length === 0 ? <p className="text-sm text-slate-500">Sin pagos registrados.</p> : (
          <Table><thead><tr><Th>Fecha</Th><Th>Monto</Th><Th>Período</Th><Th>Método</Th><Th>Referencia</Th><Th>Estado</Th><Th>Notas</Th></tr></thead><tbody>
            {(payments ?? []).map((p) => (
              <tr key={p.id}><Td className="whitespace-nowrap">{fmtDate(p.paid_at)}</Td><Td className="whitespace-nowrap">{fmtMoney(p.amount, p.currency)}</Td>
                <Td className="whitespace-nowrap">{fmtDate(p.period_start)} → {fmtDate(p.period_end)}</Td><Td>{METHOD[p.method]}</Td><Td>{p.reference ?? "—"}</Td>
                <Td><Badge tone={p.status === "paid" ? "green" : "amber"}>{p.status === "paid" ? "Pagado" : p.status}</Badge></Td><Td>{p.notes ?? ""}</Td></tr>
            ))}
          </tbody></Table>
        )}
      </CardContent></Card>

      <Card><CardHeader><CardTitle>Auditoría del cliente</CardTitle></CardHeader><CardContent>
        <ul className="space-y-1 text-sm">{(audit ?? []).map((a, i) => (
          <li key={i}><span className="text-slate-500">{fmtDate(a.created_at)}</span> · {AUDIT_LABEL[a.action] ?? a.action}{a.justification ? ` — ${a.justification}` : ""}</li>
        ))}</ul>
      </CardContent></Card>
    </>
  );
}
