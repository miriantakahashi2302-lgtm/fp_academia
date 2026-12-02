"use client";
import { Bar, BarChart, CartesianGrid, Legend, ResponsiveContainer, Tooltip, XAxis, YAxis } from "recharts";

export type ComplianceRow = { course_code: string; course_title: string; completed: number; in_progress: number; pending: number; overdue: number };

/** Barras apiladas por curso: aprobados / en curso / pendientes / vencidos. */
export function ComplianceChart({ data }: { data: ComplianceRow[] }) {
  if (!data.length) return <p className="py-10 text-center text-sm text-slate-500">Aún no hay asignaciones.</p>;
  return (
    <div className="h-72 w-full">
      <ResponsiveContainer>
        <BarChart data={data} margin={{ top: 8, right: 8, left: -16, bottom: 0 }}>
          <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#94a3b844" />
          <XAxis dataKey="course_code" tick={{ fontSize: 12 }} />
          <YAxis allowDecimals={false} tick={{ fontSize: 12 }} />
          <Tooltip labelFormatter={(_, p) => (p?.[0]?.payload as ComplianceRow | undefined)?.course_title ?? ""} />
          <Legend wrapperStyle={{ fontSize: 12 }} />
          <Bar dataKey="completed" name="Aprobados" stackId="a" fill="#059669" />
          <Bar dataKey="in_progress" name="En curso" stackId="a" fill="#2563eb" />
          <Bar dataKey="pending" name="Sin iniciar" stackId="a" fill="#94a3b8" />
          <Bar dataKey="overdue" name="Vencidos" fill="#dc2626" />
        </BarChart>
      </ResponsiveContainer>
    </div>
  );
}
