import Link from "next/link";
import { getTenantContext } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { getCompliance } from "@/lib/reports";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge, ENROLLMENT_STATUS } from "@/components/ui/badge";
import { ComplianceChart } from "@/components/charts/compliance-chart";
import { fmtDate } from "@/lib/utils";

function Stat({ label, value, hint }: { label: string; value: string | number; hint?: string }) {
  return (
    <Card><CardHeader><CardDescription>{label}</CardDescription><p className="text-3xl font-bold">{value}</p>{hint && <p className="text-xs text-slate-500">{hint}</p>}</CardHeader></Card>
  );
}

export default async function Dashboard({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await getTenantContext(slug);
  const supabase = await createClient();

  const mine = ctx.employeeId
    ? (await supabase.from("enrollments").select("id, status, progress_pct, due_date, courses(id, code, title)")
        .eq("employee_id", ctx.employeeId).in("status", ["assigned", "in_progress"]).order("due_date")).data ?? []
    : [];

  const showReports = ctx.can("reports.read");
  const report = showReports ? await getCompliance(ctx.tenant.id) : null;
  const employees = ctx.can("employees.read")
    ? (await supabase.from("employees").select("id", { count: "exact", head: true }).eq("tenant_id", ctx.tenant.id).eq("status", "active")).count ?? 0
    : null;

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Panel</h1>
      {report && (
        <>
          <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            {employees !== null && <Stat label="Funcionarios activos" value={employees} />}
            <Stat label="Asignaciones" value={report.totals.assigned} />
            <Stat label="Cumplimiento" value={`${report.pct}%`} hint="Aprobados sobre asignados" />
            <Stat label="Vencidas" value={report.totals.overdue} hint="Fecha límite superada" />
          </div>
          <Card>
            <CardHeader><CardTitle>Avance por curso</CardTitle></CardHeader>
            <CardContent><ComplianceChart data={report.chart} /></CardContent>
          </Card>
        </>
      )}
      {ctx.employeeId && (
        <Card>
          <CardHeader><CardTitle>Mis capacitaciones pendientes</CardTitle></CardHeader>
          <CardContent>
            {mine.length === 0 ? <p className="text-sm text-slate-500">No tiene capacitaciones pendientes. ¡Excelente!</p> : (
              <ul className="divide-y divide-slate-100 dark:divide-slate-800">
                {mine.map((e) => {
                  const c = e.courses as unknown as { id: string; code: string; title: string };
                  const overdue = e.due_date && new Date(e.due_date) < new Date();
                  return (
                    <li key={e.id} className="flex flex-wrap items-center justify-between gap-2 py-3">
                      <Link href={`/empresa/${slug}/curso/${c.id}`} className="font-medium hover:underline">{c.code} · {c.title}</Link>
                      <div className="flex items-center gap-2 text-sm">
                        <Badge tone={ENROLLMENT_STATUS[e.status].tone}>{ENROLLMENT_STATUS[e.status].label} · {e.progress_pct}%</Badge>
                        <span className={overdue ? "text-red-600" : "text-slate-500"}>Vence {fmtDate(e.due_date)}</span>
                      </div>
                    </li>
                  );
                })}
              </ul>
            )}
          </CardContent>
        </Card>
      )}
    </div>
  );
}
