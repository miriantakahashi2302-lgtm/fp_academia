"use client";
import { useActionState, useRef } from "react";
import { Button } from "@/components/ui/button";
import { Table, Td, Th } from "@/components/ui/table";
import { importEmployees, type ActionState } from "@/lib/employees/actions";

export function ImportForm({ slug }: { slug: string }) {
  const [state, action, pending] = useActionState<ActionState, FormData>(importEmployees, {});
  const confirm = useRef<HTMLInputElement>(null);
  const valid = state.report && !state.error && state.report.every((r) => r.status !== "error") && state.report.some((r) => r.detail === "válida");
  return (
    <form action={action} className="space-y-4" onSubmit={(e) => { if (confirm.current) confirm.current.value = (e.nativeEvent as SubmitEvent).submitter?.getAttribute("value") ?? "0"; }}>
      <input type="hidden" name="slug" value={slug} />
      <input type="hidden" name="confirm" ref={confirm} defaultValue="0" />
      <input type="file" name="file" accept=".csv,text/csv" required className="block text-sm" />
      <p className="text-xs text-slate-500">Si trabaja en Excel, use “Guardar como → CSV UTF-8”. Máximo 2 MB / 5.000 filas. Los funcionarios existentes se actualizan por número de documento.</p>
      <div className="flex gap-2">
        <Button type="submit" value="0" variant="outline" disabled={pending}>1. Validar archivo</Button>
        <Button type="submit" value="1" disabled={pending || !valid}>2. Importar</Button>
      </div>
      {state.error && <p role="alert" className="text-sm text-red-600">{state.error}</p>}
      {state.ok && <p className="text-sm text-emerald-700">{state.ok}</p>}
      {state.report && (
        <Table>
          <thead><tr><Th>Línea</Th><Th>Resultado</Th><Th>Detalle</Th></tr></thead>
          <tbody>{state.report.map((r) => (
            <tr key={r.line}><Td>{r.line}</Td><Td className={r.status === "error" ? "text-red-600" : "text-emerald-700"}>{r.status}</Td><Td>{r.detail ?? ""}</Td></tr>
          ))}</tbody>
        </Table>
      )}
    </form>
  );
}
