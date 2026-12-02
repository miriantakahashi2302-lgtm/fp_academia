import "server-only";
import { createClient } from "@/lib/supabase/server";
import type { ComplianceRow } from "@/components/charts/compliance-chart";

type Raw = { course_id: string; course_code: string; course_title: string; assigned: number; in_progress: number; completed: number; overdue: number; compliance_pct: number | null };

export async function getCompliance(tenantId: string) {
  const supabase = await createClient();
  const { data, error } = await supabase.rpc("tenant_compliance", { p_tenant: tenantId });
  if (error) throw new Error("No se pudo obtener el informe de cumplimiento");
  const rows = (data ?? []) as Raw[];
  const chart: ComplianceRow[] = rows.map((r) => ({
    course_code: r.course_code, course_title: r.course_title, completed: r.completed, in_progress: r.in_progress,
    pending: Math.max(0, r.assigned - r.completed - r.in_progress), overdue: r.overdue,
  }));
  const totals = rows.reduce((a, r) => ({ assigned: a.assigned + r.assigned, completed: a.completed + r.completed, overdue: a.overdue + r.overdue }), { assigned: 0, completed: 0, overdue: 0 });
  return { rows, chart, totals, pct: totals.assigned ? Math.round((totals.completed * 1000) / totals.assigned) / 10 : 0 };
}
