"use client";
import { Bar, BarChart, CartesianGrid, Legend, Line, LineChart, ResponsiveContainer, Tooltip, XAxis, YAxis } from "recharts";

const MONTHS = ["ene", "feb", "mar", "abr", "may", "jun", "jul", "ago", "sep", "oct", "nov", "dic"];
const fmtMonth = (m: string) => `${MONTHS[Number(m.slice(5, 7)) - 1]} ${m.slice(2, 4)}`;

export function TrendChart({ data }: { data: { month: string; assigned: number; completed: number }[] }) {
  return (
    <div className="h-64 w-full">
      <ResponsiveContainer>
        <LineChart data={data} margin={{ top: 8, right: 16, left: -16, bottom: 0 }}>
          <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#94a3b844" />
          <XAxis dataKey="month" tickFormatter={fmtMonth} tick={{ fontSize: 12 }} />
          <YAxis allowDecimals={false} tick={{ fontSize: 12 }} />
          <Tooltip labelFormatter={(m) => fmtMonth(String(m))} />
          <Legend wrapperStyle={{ fontSize: 12 }} />
          <Line type="monotone" dataKey="assigned" name="Asignados" stroke="#94a3b8" strokeWidth={2} dot={false} />
          <Line type="monotone" dataKey="completed" name="Aprobados" stroke="var(--brand)" strokeWidth={3} dot={{ r: 3 }} />
        </LineChart>
      </ResponsiveContainer>
    </div>
  );
}

export function SectorChart({ data }: { data: { sector: string; compliance_pct: number | null; overdue: number }[] }) {
  const rows = data.map((d) => ({ ...d, pct: d.compliance_pct ?? 0 }));
  return (
    <div className="w-full" style={{ height: Math.max(160, rows.length * 38 + 40) }}>
      <ResponsiveContainer>
        <BarChart data={rows} layout="vertical" margin={{ top: 4, right: 40, left: 8, bottom: 4 }}>
          <CartesianGrid strokeDasharray="3 3" horizontal={false} stroke="#94a3b844" />
          <XAxis type="number" domain={[0, 100]} tickFormatter={(v) => `${v}%`} tick={{ fontSize: 12 }} />
          <YAxis type="category" dataKey="sector" width={110} tick={{ fontSize: 12 }} />
          <Tooltip formatter={(v) => [`${v}%`, "Cumplimiento"]} />
          <Bar dataKey="pct" name="Cumplimiento" fill="var(--brand)" radius={[0, 4, 4, 0]} label={{ position: "right", fontSize: 12, formatter: (v: unknown) => `${v}%` }} />
        </BarChart>
      </ResponsiveContainer>
    </div>
  );
}
