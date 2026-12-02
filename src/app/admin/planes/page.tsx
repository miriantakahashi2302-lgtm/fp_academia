import type { Metadata } from "next";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { fmtMoney } from "@/lib/utils";
import { PlanForm } from "../forms";

export const metadata: Metadata = { title: "Planes y precios" };

export default async function Plans() {
  const supabase = await createClient();
  const [{ data: plans }, { data: usage }] = await Promise.all([
    supabase.from("plans").select("*").order("price_monthly"),
    supabase.from("tenants").select("plan_id"),
  ]);
  const used = (id: string) => (usage ?? []).filter((u) => u.plan_id === id).length;
  return (
    <>
      <div><h1 className="text-2xl font-bold">Planes y precios</h1>
        <p className="text-sm text-slate-500">Los cambios se reflejan de inmediato en la portada (planes visibles) y en los nuevos cobros. Los clientes existentes conservan su plan hasta que usted lo cambie.</p></div>
      {(plans ?? []).map((p) => (
        <Card key={p.id}>
          <details>
            <summary className="flex cursor-pointer flex-wrap items-center justify-between gap-3 p-5">
              <span><b>{p.name}</b> <span className="font-mono text-xs text-slate-500">{p.code}</span></span>
              <span className="flex flex-wrap items-center gap-2 text-sm">
                <b>{fmtMoney(p.price_monthly, p.currency)}</b>/mes · {fmtMoney(p.price_yearly, p.currency)}/año · {p.max_users} usuarios
                {!p.is_active && <Badge tone="red">Inactivo</Badge>}{!p.is_public && <Badge>Oculto</Badge>}
                <Badge tone="blue">{used(p.id)} clientes</Badge>
              </span>
            </summary>
            <CardContent><PlanForm plan={p} /></CardContent>
          </details>
        </Card>
      ))}
      <Card><CardHeader><CardTitle>Nuevo plan</CardTitle><CardDescription>Por ejemplo, un plan promocional oculto para un cliente específico.</CardDescription></CardHeader>
        <CardContent><PlanForm /></CardContent></Card>
    </>
  );
}
