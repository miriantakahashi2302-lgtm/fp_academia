"use client";
import { useActionState } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label } from "@/components/ui/input";
import { loginWithDocument, loginWithPassword, type LoginState } from "./actions";

export function PasswordLoginForm({ next }: { next?: string }) {
  const [state, action, pending] = useActionState<LoginState, FormData>(loginWithPassword, {});
  return (
    <form action={action} className="space-y-4">
      <input type="hidden" name="next" value={next ?? ""} />
      <div className="space-y-1"><Label htmlFor="email">Correo electrónico</Label><Input id="email" name="email" type="email" autoComplete="email" required /></div>
      <div className="space-y-1"><Label htmlFor="password">Contraseña</Label><Input id="password" name="password" type="password" autoComplete="current-password" required minLength={8} /></div>
      {state.error && <p role="alert" className="text-sm text-red-600">{state.error}</p>}
      <Button type="submit" disabled={pending} className="w-full">{pending ? "Ingresando…" : "Ingresar"}</Button>
    </form>
  );
}

export function DocumentLoginForm({ slug, next }: { slug: string; next?: string }) {
  const [state, action, pending] = useActionState<LoginState, FormData>(loginWithDocument, {});
  return (
    <form action={action} className="space-y-4">
      <input type="hidden" name="slug" value={slug} />
      <input type="hidden" name="next" value={next ?? ""} />
      <div className="space-y-1"><Label htmlFor="document">Número de documento</Label><Input id="document" name="document" inputMode="text" autoComplete="username" required /></div>
      <div className="space-y-1"><Label htmlFor="code">Código de acceso</Label><Input id="code" name="code" type="password" autoComplete="current-password" required minLength={8} /></div>
      {state.error && <p role="alert" className="text-sm text-red-600">{state.error}</p>}
      <Button type="submit" disabled={pending} className="w-full">{pending ? "Ingresando…" : "Ingresar con documento"}</Button>
      <p className="text-xs text-slate-500">¿No tiene código? Solicítelo a RRHH o a su supervisor.</p>
    </form>
  );
}
