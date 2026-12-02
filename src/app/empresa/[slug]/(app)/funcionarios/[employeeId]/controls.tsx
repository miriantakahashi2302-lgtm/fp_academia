"use client";
import { useState, useTransition } from "react";
import { Button } from "@/components/ui/button";
import { resetAccessCode, setEmployeeStatus } from "@/lib/employees/actions";

export function EmployeeControls({ slug, id, status, codeLogin }: { slug: string; id: string; status: string; codeLogin: boolean }) {
  const [pending, start] = useTransition();
  const [msg, setMsg] = useState<string>();
  return (
    <div className="flex flex-wrap items-center gap-2">
      {status === "active" ? (
        <Button variant="outline" size="sm" disabled={pending} onClick={() => start(async () => { const r = await setEmployeeStatus(slug, id, "inactive"); setMsg(r.error ?? "Funcionario desactivado"); })}>Desactivar</Button>
      ) : (
        <Button variant="outline" size="sm" disabled={pending} onClick={() => start(async () => { const r = await setEmployeeStatus(slug, id, "active"); setMsg(r.error ?? "Funcionario reactivado"); })}>Reactivar</Button>
      )}
      {codeLogin && (
        <Button variant="outline" size="sm" disabled={pending} onClick={() => start(async () => { const r = await resetAccessCode(slug, id); setMsg(r.error ?? `Nuevo código (se muestra una vez): ${r.code}`); })}>Regenerar código de acceso</Button>
      )}
      {msg && <span className="text-sm">{msg}</span>}
    </div>
  );
}
