"use client";
import { useActionState, useState } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label, Select } from "@/components/ui/input";
import { assignCourse, type FormState } from "@/lib/tenant-actions";

type Opt = { id: string; label: string };

export function AssignForm({ slug, courses, employees, sectors, positions }: { slug: string; courses: Opt[]; employees: Opt[]; sectors: Opt[]; positions: Opt[] }) {
  const [state, action, pending] = useActionState<FormState, FormData>(assignCourse, {});
  const [target, setTarget] = useState("sector");
  const options = target === "employee" ? employees : target === "sector" ? sectors : target === "position" ? positions : [];
  return (
    <form action={action} className="grid gap-3 sm:grid-cols-2">
      <input type="hidden" name="slug" value={slug} />
      <div className="space-y-1 sm:col-span-2"><Label>Curso</Label>
        <Select name="course_id" required>{courses.map((c) => <option key={c.id} value={c.id}>{c.label}</option>)}</Select></div>
      <div className="space-y-1"><Label>Asignar a</Label>
        <Select name="target" value={target} onChange={(e) => setTarget(e.target.value)}>
          <option value="sector">Un sector</option><option value="position">Un cargo</option><option value="employee">Un funcionario</option><option value="all">Todos los funcionarios activos</option>
        </Select></div>
      {target !== "all" && (
        <div className="space-y-1"><Label>Destino</Label>
          <Select name="target_id" required>{options.map((o) => <option key={o.id} value={o.id}>{o.label}</option>)}</Select></div>
      )}
      <div className="space-y-1"><Label>Plazo (días)</Label><Input type="number" name="due_days" defaultValue={30} min={1} max={365} /></div>
      {(target === "sector" || target === "position") && (
        <label className="flex items-center gap-2 self-end text-sm"><input type="checkbox" name="as_rule" defaultChecked /> Asignar automáticamente a futuros ingresos (inducción)</label>
      )}
      <div className="sm:col-span-2 space-y-2">
        {state.error && <p role="alert" className="text-sm text-red-600">{state.error}</p>}
        {state.ok && <p className="text-sm text-emerald-700">{state.ok}</p>}
        <Button disabled={pending || courses.length === 0}>{pending ? "Asignando…" : "Asignar"}</Button>
      </div>
    </form>
  );
}
