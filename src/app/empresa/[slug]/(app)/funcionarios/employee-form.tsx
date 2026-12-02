"use client";
import { useActionState } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label } from "@/components/ui/input";
import { createEmployee, type ActionState } from "@/lib/employees/actions";

export function EmployeeForm({ slug }: { slug: string }) {
  const [state, action, pending] = useActionState<ActionState, FormData>(createEmployee, {});
  const f = (name: string, label: string, props: React.InputHTMLAttributes<HTMLInputElement> = {}) => (
    <div className="space-y-1"><Label htmlFor={name}>{label}</Label><Input id={name} name={name} {...props} /></div>
  );
  return (
    <form action={action} className="grid gap-3 sm:grid-cols-2">
      <input type="hidden" name="slug" value={slug} />
      {f("internal_code", "Código interno *", { required: true })}
      {f("document_id", "Documento de identidad *", { required: true })}
      {f("first_name", "Nombres *", { required: true })}
      {f("last_name", "Apellidos *", { required: true })}
      {f("email", "Correo electrónico (opcional)", { type: "email" })}
      {f("phone", "Teléfono")}
      {f("hire_date", "Fecha de ingreso", { type: "date" })}
      {f("sector", "Sector")}
      {f("cargo", "Cargo")}
      <label className="flex items-center gap-2 self-end text-sm"><input type="checkbox" name="invite" defaultChecked /> Habilitar acceso a la plataforma</label>
      <div className="sm:col-span-2 space-y-2">
        {state.error && <p role="alert" className="text-sm text-red-600">{state.error}</p>}
        {state.ok && <p className="text-sm text-emerald-700">{state.ok}</p>}
        {state.accessCode && (
          <p className="rounded bg-amber-50 p-3 text-sm text-amber-900">
            Código de acceso (se muestra una sola vez): <strong className="font-mono text-base">{state.accessCode}</strong><br />
            Entréguelo personalmente al funcionario. Ingresará en <span className="font-mono">/empresa/{slug}/acceso</span> con su documento y este código.
          </p>
        )}
        <Button disabled={pending}>{pending ? "Guardando…" : "Crear funcionario"}</Button>
      </div>
    </form>
  );
}
