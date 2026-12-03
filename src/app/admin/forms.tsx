"use client";
import { useActionState, useTransition } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label, Select } from "@/components/ui/input";
import { createTenant, publishGlobalCourse, recordPayment, savePlan, updateSubscription, type AdminState } from "@/lib/admin/actions";

const Msg = ({ s }: { s: AdminState }) => (<>{s.error && <p role="alert" className="text-sm text-red-600">{s.error}</p>}{s.ok && <p className="text-sm text-emerald-700">{s.ok}</p>}</>);
const F = ({ label, children, className }: { label: string; children: React.ReactNode; className?: string }) => (
  <div className={`space-y-1 ${className ?? ""}`}><Label>{label}</Label>{children}</div>
);
type PlanOpt = { code: string; name: string };

export function NewTenantForm({ plans }: { plans: PlanOpt[] }) {
  const [s, a, p] = useActionState<AdminState, FormData>(createTenant, {});
  return (
    <form action={a} className="grid gap-3 sm:grid-cols-3">
      <F label="Slug (dirección web)"><Input name="slug" placeholder="empresa-a" required /></F>
      <F label="Razón social"><Input name="legal_name" required /></F>
      <F label="Nombre comercial"><Input name="trade_name" required /></F>
      <F label="RUC"><Input name="tax_id" /></F>
      <F label="País (ISO)"><Input name="country" defaultValue="PY" maxLength={2} /></F>
      <F label="Plan"><Select name="plan_code">{plans.map((x) => <option key={x.code} value={x.code}>{x.name}</option>)}</Select></F>
      <F label="Ciclo de facturación"><Select name="billing_cycle"><option value="monthly">Mensual</option><option value="yearly">Anual</option></Select></F>
      <F label="Días de prueba"><Input name="trial_days" type="number" defaultValue={14} min={0} max={90} /></F>
      <F label="Nombre del administrador"><Input name="admin_name" required /></F>
      <F label="Correo del administrador" className="sm:col-span-2"><Input name="admin_email" type="email" required /></F>
      <div className="space-y-2 sm:col-span-3"><Msg s={s} /><Button disabled={p}>Crear empresa e invitar</Button></div>
    </form>
  );
}

type Sub = { id: string; plan_code: string; billing_cycle: string; subscription_status: string; trial_ends_at: string | null; current_period_end: string | null;
  max_users_override: number | null; max_ai_tokens_override: number | null; max_storage_mb_override: number | null; custom_domain: string | null };
const d10 = (v: string | null) => (v ? v.slice(0, 10) : "");

export function SubscriptionForm({ t, plans }: { t: Sub; plans: PlanOpt[] }) {
  const [s, a, p] = useActionState<AdminState, FormData>(updateSubscription, {});
  // Si los datos cambian (p. ej., tras registrar un pago), se recrea el formulario para no mostrar
  // ni volver a guardar valores viejos: los campos no controlados conservan su valor anterior.
  const version = [t.plan_code, t.billing_cycle, t.subscription_status, t.trial_ends_at, t.current_period_end,
    t.max_users_override, t.max_ai_tokens_override, t.max_storage_mb_override, t.custom_domain].join("|");
  return (
    <form key={version} action={a} className="grid gap-3 sm:grid-cols-3">
      <input type="hidden" name="tenant_id" value={t.id} />
      <F label="Plan"><Select name="plan_code" defaultValue={t.plan_code}>{plans.map((x) => <option key={x.code} value={x.code}>{x.name}</option>)}</Select></F>
      <F label="Ciclo"><Select name="billing_cycle" defaultValue={t.billing_cycle}><option value="monthly">Mensual</option><option value="yearly">Anual</option></Select></F>
      <F label="Estado"><Select name="subscription_status" defaultValue={t.subscription_status}>
        <option value="trial">Prueba</option><option value="active">Activa</option><option value="past_due">Pago pendiente</option><option value="suspended">Suspendida</option><option value="cancelled">Cancelada</option></Select></F>
      <F label="Fin de prueba"><Input type="date" name="trial_ends_at" defaultValue={d10(t.trial_ends_at)} /></F>
      <F label="Vigente hasta"><Input type="date" name="current_period_end" defaultValue={d10(t.current_period_end)} /></F>
      <F label="Dominio propio"><Input name="custom_domain" defaultValue={t.custom_domain ?? ""} placeholder="academia.cliente.com" /></F>
      <F label="Límite de usuarios (especial)"><Input type="number" name="max_users_override" defaultValue={t.max_users_override ?? ""} placeholder="Según plan" /></F>
      <F label="Tokens IA por mes (especial)"><Input type="number" name="max_ai_tokens_override" defaultValue={t.max_ai_tokens_override ?? ""} placeholder="Según plan" /></F>
      <F label="Almacenamiento MB (especial)"><Input type="number" name="max_storage_mb_override" defaultValue={t.max_storage_mb_override ?? ""} placeholder="Según plan" /></F>
      <F label="Motivo del cambio (queda en auditoría)" className="sm:col-span-3"><Input name="reason" required minLength={5} placeholder="Ej.: promoción de lanzamiento, cambio de plan solicitado por el cliente" /></F>
      <div className="space-y-2 sm:col-span-3"><Msg s={s} /><Button disabled={p}>Guardar suscripción</Button></div>
    </form>
  );
}

export function PaymentForm({ tenantId, suggested, currency, cycleMonths }: { tenantId: string; suggested: number; currency: string; cycleMonths: number }) {
  const [s, a, p] = useActionState<AdminState, FormData>(recordPayment, {});
  return (
    <form action={a} className="grid gap-3 sm:grid-cols-3">
      <input type="hidden" name="tenant_id" value={tenantId} />
      <F label={`Monto (${currency})`}><Input type="number" name="amount" defaultValue={suggested} min={0} step="1" required /></F>
      <F label="Meses que cubre"><Input type="number" name="months" defaultValue={cycleMonths} min={1} max={36} required /></F>
      <F label="Método"><Select name="method"><option value="transferencia">Transferencia</option><option value="tarjeta">Tarjeta</option><option value="efectivo">Efectivo</option><option value="pasarela">Pasarela</option><option value="otro">Otro</option></Select></F>
      <F label="Referencia / comprobante"><Input name="reference" placeholder="N.º de transferencia o factura" /></F>
      <F label="Notas" className="sm:col-span-2"><Input name="notes" /></F>
      <div className="space-y-2 sm:col-span-3"><Msg s={s} /><Button disabled={p}>Registrar pago y extender vigencia</Button>
        <p className="text-xs text-slate-500">La vigencia se extiende desde el vencimiento actual (o desde hoy si ya venció) y la suscripción queda activa.</p></div>
    </form>
  );
}

type Plan = { id?: string; code: string; name: string; description: string | null; currency: string; price_monthly: number; price_yearly: number; max_users: number; max_storage_mb: number;
  max_ai_tokens_month: number; grace_days: number; allows_custom_courses: boolean; allows_custom_subdomain: boolean; is_public: boolean; is_active: boolean };

export function PlanForm({ plan }: { plan?: Plan }) {
  const [s, a, p] = useActionState<AdminState, FormData>(savePlan, {});
  const v = plan ?? { code: "", name: "", description: "", currency: "PYG", price_monthly: 0, price_yearly: 0, max_users: 50, max_storage_mb: 2048, max_ai_tokens_month: 200000, grace_days: 10, allows_custom_courses: true, allows_custom_subdomain: false, is_public: true, is_active: true };
  return (
    <form action={a} className="grid gap-3 sm:grid-cols-4">
      <input type="hidden" name="id" value={plan?.id ?? ""} />
      <F label="Código"><Input name="code" defaultValue={v.code} required /></F>
      <F label="Nombre"><Input name="name" defaultValue={v.name} required /></F>
      <F label="Descripción" className="sm:col-span-2"><Input name="description" defaultValue={v.description ?? ""} /></F>
      <F label="Moneda"><Select name="currency" defaultValue={v.currency}><option value="PYG">PYG — guaraníes</option><option value="USD">USD — dólares</option></Select></F>
      <F label="Precio mensual"><Input type="number" name="price_monthly" defaultValue={Number(v.price_monthly)} min={0} step="1" /></F>
      <F label="Precio anual"><Input type="number" name="price_yearly" defaultValue={Number(v.price_yearly)} min={0} step="1" /></F>
      <F label="Días de gracia"><Input type="number" name="grace_days" defaultValue={v.grace_days} min={0} max={60} /></F>
      <F label="Máx. usuarios activos"><Input type="number" name="max_users" defaultValue={v.max_users} min={1} /></F>
      <F label="Almacenamiento (MB)"><Input type="number" name="max_storage_mb" defaultValue={v.max_storage_mb} min={1} /></F>
      <F label="Tokens IA por mes"><Input type="number" name="max_ai_tokens_month" defaultValue={v.max_ai_tokens_month} min={0} /></F>
      <div className="flex flex-wrap items-end gap-3 text-sm sm:col-span-4">
        <label className="flex items-center gap-1.5"><input type="checkbox" name="allows_custom_courses" defaultChecked={v.allows_custom_courses} /> Cursos propios</label>
        <label className="flex items-center gap-1.5"><input type="checkbox" name="allows_custom_subdomain" defaultChecked={v.allows_custom_subdomain} /> Dominio propio</label>
        <label className="flex items-center gap-1.5"><input type="checkbox" name="is_public" defaultChecked={v.is_public} /> Visible en la portada</label>
        <label className="flex items-center gap-1.5"><input type="checkbox" name="is_active" defaultChecked={v.is_active} /> Activo</label>
      </div>
      <div className="space-y-2 sm:col-span-4"><Msg s={s} /><Button disabled={p}>{plan ? "Guardar cambios" : "Crear plan"}</Button></div>
    </form>
  );
}

export function PublishToggle({ id, published }: { id: string; published: boolean }) {
  const [pending, start] = useTransition();
  return <Button size="sm" variant={published ? "outline" : "default"} disabled={pending} onClick={() => start(async () => { await publishGlobalCourse(id, !published); })}>{published ? "Retirar" : "Publicar tras revisión"}</Button>;
}
