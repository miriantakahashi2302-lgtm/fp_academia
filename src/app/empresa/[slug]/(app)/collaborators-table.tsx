"use client";
import { useMemo, useState } from "react";
import Link from "next/link";
import { Badge } from "@/components/ui/badge";
import { Input, Select } from "@/components/ui/input";
import { Table, Td, Th } from "@/components/ui/table";

type Row = { employee_id: string; name: string; sector: string | null; assigned: number; completed: number; overdue: number; avg_score: number | null; compliance_pct: number | null; last_activity: string | null };

const level = (p: number | null) =>
  p === null ? { l: "Sin datos", t: "slate" as const } : p >= 90 ? { l: "Alto", t: "green" as const } : p >= 70 ? { l: "Medio", t: "amber" as const } : { l: "Bajo", t: "red" as const };
const days = (d: string | null) => (d ? Math.floor((Date.now() - new Date(d).getTime()) / 864e5) : null);

/** Tabla de cumplimiento (acatamiento) por colaborador con filtros. */
export function CollaboratorsTable({ slug, rows, linkable }: { slug: string; rows: Row[]; linkable: boolean }) {
  const [q, setQ] = useState("");
  const [lv, setLv] = useState("todos");
  const filtered = useMemo(() => rows.filter((r) =>
    (!q || r.name.toLowerCase().includes(q.toLowerCase()) || (r.sector ?? "").toLowerCase().includes(q.toLowerCase())) &&
    (lv === "todos" || level(r.compliance_pct).l === lv)), [rows, q, lv]);
  const counts = useMemo(() => rows.reduce((a, r) => { const k = level(r.compliance_pct).l; a[k] = (a[k] ?? 0) + 1; return a; }, {} as Record<string, number>), [rows]);
  return (
    <div className="space-y-3">
      <div className="flex flex-wrap gap-2 text-sm">
        {(["Alto", "Medio", "Bajo"] as const).map((k) => (
          <button key={k} onClick={() => setLv(lv === k ? "todos" : k)} className={`rounded-full border px-3 py-1 ${lv === k ? "border-[var(--brand)] bg-[var(--brand)] text-white" : "border-slate-300 dark:border-slate-700"}`}>
            {k}: {counts[k] ?? 0}
          </button>
        ))}
        <span className="self-center text-xs text-slate-500">Alto ≥ 90% · Medio 70–89% · Bajo &lt; 70% de cursos aprobados sobre asignados</span>
      </div>
      <div className="flex flex-wrap gap-2">
        <Input placeholder="Buscar colaborador o sector…" value={q} onChange={(e) => setQ(e.target.value)} className="max-w-xs" />
        <Select value={lv} onChange={(e) => setLv(e.target.value)} className="max-w-[160px]">
          <option value="todos">Todos los niveles</option><option>Alto</option><option>Medio</option><option>Bajo</option><option>Sin datos</option>
        </Select>
      </div>
      <Table>
        <thead><tr><Th>Colaborador</Th><Th>Sector</Th><Th>Asignados</Th><Th>Aprobados</Th><Th>Vencidos</Th><Th>Promedio</Th><Th>Cumplimiento</Th><Th>Última actividad</Th></tr></thead>
        <tbody>
          {filtered.slice(0, 200).map((r) => {
            const L = level(r.compliance_pct); const d = days(r.last_activity);
            return (
              <tr key={r.employee_id}>
                <Td>{linkable ? <Link className="hover:underline" href={`/empresa/${slug}/funcionarios/${r.employee_id}`}>{r.name}</Link> : r.name}</Td>
                <Td>{r.sector ?? "—"}</Td><Td>{r.assigned}</Td><Td>{r.completed}</Td>
                <Td className={r.overdue ? "font-medium text-red-600" : ""}>{r.overdue}</Td>
                <Td>{r.avg_score ?? "—"}</Td>
                <Td><div className="flex items-center gap-2 whitespace-nowrap"><span>{r.compliance_pct ?? 0}%</span><Badge tone={L.t}>{L.l}</Badge></div></Td>
                <Td className={d !== null && d > 30 ? "text-amber-700" : ""}>{d === null ? "Sin actividad" : d === 0 ? "Hoy" : `Hace ${d} d`}</Td>
              </tr>
            );
          })}
        </tbody>
      </Table>
      {filtered.length === 0 && <p className="text-sm text-slate-500">No hay colaboradores con ese filtro.</p>}
    </div>
  );
}
