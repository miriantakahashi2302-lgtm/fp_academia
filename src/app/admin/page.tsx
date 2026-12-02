import type { Metadata } from "next";
import Link from "next/link";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, Td, Th } from "@/components/ui/table";
import { Badge } from "@/components/ui/badge";
import { Input, Select } from "@/components/ui/input";
import { fmtDate, fmtMoney } from "@/lib/utils";
import { NewTenantForm } from "./forms";
import { SUB_STATUS } from "./status";

export const metadata: Metadata = { title: "Clientes" };

type Row = { id: string; slug: string; trade_name: string; legal_name: string; tax_id: string | null; plan_name: string; billing_cycle: string;
  subscription_status: string; days_left: number | null; trial_ends_at: string | null; current_period_end: string | null; active_employees: number; user_limit: number;
  last_payment_at: string | null; total_paid: number; mrr: number; currency: string };

export default async function AdminClients({ searchParams }: { searchParams: Promise<{ q?: string; estado?: string }> }) {
  const { q = "", estado = "" } = await searchParams;
  const supabase = await createClient();
  const [{ data: rows }, { data: plans }] = await Promise.all([
    supabase.rpc("platform_tenants_overview"),
    supabase.from("plans").select("code, name").eq("is_active", true).order("price_monthly"),
  ]);
  const all = (rows ?? []) as Row[];
  const list = all.filter((r) => (!estado || r.subscription_status === estado) &&
    (!q || `${r.trade_name} ${r.legal_name} ${r.tax_id ?? ""} ${r.slug}`.toLowerCase().includes(q.toLowerCase())));
  const cur = all[0]?.currency ?? "PYG";
  const mrr = all.reduce((a, r) => a + Number(r.mrr), 0);
  const expiring = all.filter((r) => ["active", "trial"].includes(r.subscription_status) && r.days_left !== null && r.days_left <= 15);
  const count = (s: string) => all.filter((r) => r.subscription_status === s).length;
  const employees = all.reduce((a, r) => a + r.active_employees, 0);

  return (
    <>
      <h1 className="text-2xl font-bold">Clientes</h1>
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-5">
        {[["Ingreso mensual recurrente", fmtMoney(mrr, cur), "Suscripciones activas y con pago pendiente"],
          ["Clientes activos", count("active"), `${count("trial")} en prueba`],
          ["Pago pendiente / suspendidos", `${count("past_due")} / ${count("suspended")}`, "Requieren gestión de cobro"],
          ["Vencen en 15 días", expiring.length, "Pruebas y suscripciones"],
          ["Funcionarios activos", employees.toLocaleString("es-PY"), "En todas las empresas"]].map(([l, v, h]) => (
          <Card key={l as string}><CardHeader><CardDescription>{l}</CardDescription><p className="text-2xl font-bold">{v}</p><p className="text-xs text-slate-500">{h}</p></CardHeader></Card>
        ))}
      </div>

      <Card>
        <CardHeader><CardTitle>Empresas</CardTitle></CardHeader>
        <CardContent className="space-y-3">
          <form className="flex flex-wrap gap-2">
            <Input name="q" defaultValue={q} placeholder="Buscar por nombre, RUC o slug…" className="max-w-xs" />
            <Select name="estado" defaultValue={estado} className="max-w-[200px]">
              <option value="">Todos los estados</option>
              {Object.entries(SUB_STATUS).map(([k, v]) => <option key={k} value={k}>{v.label}</option>)}
            </Select>
            <button className="h-10 rounded-md border border-slate-300 px-3 text-sm dark:border-slate-700">Filtrar</button>
          </form>
          <Table>
            <thead><tr><Th>Empresa</Th><Th>Plan</Th><Th>Estado</Th><Th>Vigencia</Th><Th>Funcionarios</Th><Th>Último pago</Th><Th>Total cobrado</Th><Th>Ingreso mensual</Th></tr></thead>
            <tbody>
              {list.map((r) => {
                const st = SUB_STATUS[r.subscription_status];
                const end = r.subscription_status === "trial" ? r.trial_ends_at : r.current_period_end;
                const usage = r.user_limit ? Math.round((r.active_employees / r.user_limit) * 100) : 0;
                return (
                  <tr key={r.id}>
                    <Td><Link className="font-medium hover:underline" href={`/admin/empresas/${r.id}`}>{r.trade_name}</Link><p className="text-xs text-slate-500">{r.tax_id ?? r.legal_name}</p></Td>
                    <Td>{r.plan_name}<p className="text-xs text-slate-500">{r.billing_cycle === "yearly" ? "Anual" : "Mensual"}</p></Td>
                    <Td><Badge tone={st.tone}>{st.label}</Badge></Td>
                    <Td className="whitespace-nowrap">{fmtDate(end)}{r.days_left !== null && <p className={`text-xs ${r.days_left < 0 ? "text-red-600" : r.days_left <= 15 ? "text-amber-700" : "text-slate-500"}`}>{r.days_left < 0 ? `Vencida hace ${-r.days_left} d` : `${r.days_left} d restantes`}</p>}</Td>
                    <Td className="min-w-32"><span className="whitespace-nowrap">{r.active_employees} / {r.user_limit}</span>
                      <div className="mt-1 h-1.5 w-24 rounded bg-slate-200 dark:bg-slate-700"><div className={`h-1.5 rounded ${usage >= 90 ? "bg-red-500" : "bg-[var(--brand)]"}`} style={{ width: `${Math.min(100, usage)}%` }} /></div></Td>
                    <Td className="whitespace-nowrap">{fmtDate(r.last_payment_at)}</Td>
                    <Td className="whitespace-nowrap">{fmtMoney(r.total_paid, r.currency)}</Td>
                    <Td className="whitespace-nowrap">{fmtMoney(r.mrr, r.currency)}</Td>
                  </tr>
                );
              })}
            </tbody>
          </Table>
          {list.length === 0 && <p className="text-sm text-slate-500">No hay empresas con ese filtro.</p>}
        </CardContent>
      </Card>

      <Card>
        <details>
          <summary className="cursor-pointer p-5 font-semibold">+ Alta de nueva empresa</summary>
          <CardContent><NewTenantForm plans={plans ?? []} /></CardContent>
        </details>
      </Card>
    </>
  );
}
