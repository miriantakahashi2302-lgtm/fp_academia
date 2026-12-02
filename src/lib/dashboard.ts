import "server-only";
import { createClient } from "@/lib/supabase/server";

export type DashboardData = {
  scope: "empresa" | "equipo";
  kpis: {
    employees_active: number; employees_with_access: number; learners_active_30d: number; enrollments: number;
    completed: number; in_progress: number; not_started: number; failed: number; overdue: number;
    compliance_pct: number | null; on_time_pct: number | null; avg_score: number | null;
    certificates_valid: number; certificates_expiring_30d: number; requests_pending: number;
  };
  ranking: { course_id: string; code: string; title: string; enrolled: number; completed: number; completion_pct: number; avg_score: number | null; avg_progress: number; overdue: number }[];
  sectors: { sector: string; employees: number; assigned: number; completed: number; overdue: number; compliance_pct: number | null }[];
  collaborators: { employee_id: string; name: string; sector: string | null; assigned: number; completed: number; overdue: number; avg_score: number | null; compliance_pct: number | null; last_activity: string | null }[];
  trend: { month: string; assigned: number; completed: number }[];
  requests: { id: string; title: string; status: string; votes: number }[];
};

export async function getDashboard(tenantId: string, sectorId?: string): Promise<DashboardData> {
  const supabase = await createClient();
  const { data, error } = await supabase.rpc("tenant_dashboard", { p_tenant: tenantId, p_sector: sectorId ?? null });
  if (error) throw new Error("No se pudo obtener el panel de indicadores");
  const d = data as DashboardData;
  // Postgres devuelve numeric como texto en JSON en algunos casos: normalizar.
  const num = (v: unknown) => (v === null || v === undefined ? null : Number(v));
  d.ranking = d.ranking.map((r) => ({ ...r, avg_score: num(r.avg_score), completion_pct: Number(r.completion_pct), avg_progress: Number(r.avg_progress) }));
  d.sectors = d.sectors.map((s) => ({ ...s, compliance_pct: num(s.compliance_pct) }));
  d.collaborators = d.collaborators.map((c) => ({ ...c, compliance_pct: num(c.compliance_pct), avg_score: num(c.avg_score) }));
  d.kpis = { ...d.kpis, compliance_pct: num(d.kpis.compliance_pct), on_time_pct: num(d.kpis.on_time_pct), avg_score: num(d.kpis.avg_score) };
  return d;
}

/** Nivel de cumplimiento (acatamiento) del colaborador. */
export function complianceLevel(pct: number | null): { label: string; tone: "green" | "amber" | "red" | "slate" } {
  if (pct === null) return { label: "Sin datos", tone: "slate" };
  if (pct >= 90) return { label: "Alto", tone: "green" };
  if (pct >= 70) return { label: "Medio", tone: "amber" };
  return { label: "Bajo", tone: "red" };
}
