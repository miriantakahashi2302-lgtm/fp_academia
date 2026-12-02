"use client";
import { useActionState, useTransition } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label, Select } from "@/components/ui/input";
import { createTenant, publishGlobalCourse, setSubscription, type AdminState } from "@/lib/admin/actions";

export function NewTenantForm({ plans }: { plans: { code: string; name: string }[] }) {
  const [s, a, p] = useActionState<AdminState, FormData>(createTenant, {});
  return (
    <form action={a} className="grid gap-3 sm:grid-cols-3">
      <div className="space-y-1"><Label>Slug (URL)</Label><Input name="slug" placeholder="empresa-a" required /></div>
      <div className="space-y-1"><Label>Razón social</Label><Input name="legal_name" required /></div>
      <div className="space-y-1"><Label>Nombre comercial</Label><Input name="trade_name" required /></div>
      <div className="space-y-1"><Label>RUC / Id. tributaria</Label><Input name="tax_id" /></div>
      <div className="space-y-1"><Label>País (ISO)</Label><Input name="country" defaultValue="PY" maxLength={2} /></div>
      <div className="space-y-1"><Label>Plan</Label><Select name="plan_code">{plans.map((p) => <option key={p.code} value={p.code}>{p.name}</option>)}</Select></div>
      <div className="space-y-1"><Label>Nombre del administrador</Label><Input name="admin_name" required /></div>
      <div className="space-y-1"><Label>Correo del administrador</Label><Input name="admin_email" type="email" required /></div>
      <div className="space-y-1"><Label>Días de prueba</Label><Input name="trial_days" type="number" defaultValue={14} min={0} max={90} /></div>
      <div className="sm:col-span-3 space-y-2">
        {s.error && <p className="text-sm text-red-600">{s.error}</p>}{s.ok && <p className="text-sm text-emerald-700">{s.ok}</p>}
        <Button disabled={p}>Crear empresa e invitar</Button>
      </div>
    </form>
  );
}

export function TenantStatus({ id, status }: { id: string; status: string }) {
  const [pending, start] = useTransition();
  return (
    <Select defaultValue={status} disabled={pending} className="h-8 w-36" onChange={(e) => start(async () => { await setSubscription(id, e.target.value as never); })}>
      <option value="trial">Prueba</option><option value="active">Activa</option><option value="past_due">Pago pendiente</option><option value="suspended">Suspendida</option><option value="cancelled">Cancelada</option>
    </Select>
  );
}

export function PublishToggle({ id, published }: { id: string; published: boolean }) {
  const [pending, start] = useTransition();
  return <Button size="sm" variant={published ? "outline" : "default"} disabled={pending} onClick={() => start(async () => { await publishGlobalCourse(id, !published); })}>{published ? "Retirar" : "Publicar tras revisión"}</Button>;
}
