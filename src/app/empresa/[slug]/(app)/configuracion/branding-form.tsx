"use client";
import { useActionState } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label } from "@/components/ui/input";
import { updateBranding, type FormState } from "@/lib/tenant-actions";

type T = { trade_name: string; primary_color: string; secondary_color: string; website: string | null; phone: string | null; address: string | null;
  certificate_settings: { signer_name?: string | null; signer_title?: string | null; validity_months?: number | null } };

export function BrandingForm({ slug, t }: { slug: string; t: T }) {
  const [state, action, pending] = useActionState<FormState, FormData>(updateBranding, {});
  return (
    <form action={action} className="grid gap-3 sm:grid-cols-2">
      <input type="hidden" name="slug" value={slug} />
      <div className="space-y-1 sm:col-span-2"><Label>Nombre comercial</Label><Input name="trade_name" defaultValue={t.trade_name} required /></div>
      <div className="space-y-1"><Label>Color principal</Label><Input type="color" name="primary_color" defaultValue={t.primary_color} className="h-10 p-1" /></div>
      <div className="space-y-1"><Label>Color secundario</Label><Input type="color" name="secondary_color" defaultValue={t.secondary_color} className="h-10 p-1" /></div>
      <div className="space-y-1"><Label>Sitio web</Label><Input name="website" type="url" defaultValue={t.website ?? ""} /></div>
      <div className="space-y-1"><Label>Teléfono</Label><Input name="phone" defaultValue={t.phone ?? ""} /></div>
      <div className="space-y-1 sm:col-span-2"><Label>Dirección</Label><Input name="address" defaultValue={t.address ?? ""} /></div>
      <h3 className="pt-2 font-semibold sm:col-span-2">Certificados</h3>
      <div className="space-y-1"><Label>Nombre de quien firma</Label><Input name="signer_name" defaultValue={t.certificate_settings.signer_name ?? ""} /></div>
      <div className="space-y-1"><Label>Cargo de quien firma</Label><Input name="signer_title" defaultValue={t.certificate_settings.signer_title ?? ""} /></div>
      <div className="space-y-1"><Label>Vigencia por defecto (meses, 0 = sin vencimiento)</Label><Input type="number" min={0} max={120} name="validity_months" defaultValue={t.certificate_settings.validity_months ?? 0} /></div>
      <div className="sm:col-span-2 space-y-2">
        {state.error && <p role="alert" className="text-sm text-red-600">{state.error}</p>}
        {state.ok && <p className="text-sm text-emerald-700">{state.ok}</p>}
        <Button disabled={pending}>{pending ? "Guardando…" : "Guardar"}</Button>
      </div>
    </form>
  );
}
