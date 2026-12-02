import Link from "next/link";
import { getTenantContext } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { getDashboard } from "@/lib/dashboard";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge, ENROLLMENT_STATUS } from "@/components/ui/badge";
import { Select } from "@/components/ui/input";
import { Table, Td, Th } from "@/components/ui/table";
import { SectorChart, TrendChart } from "@/components/charts/dashboard-charts";
import { fmtDate } from "@/lib/utils";
import { CollaboratorsTable } from "./collaborators-table";

function Stat({ label, value, hint, tone }: { label: string; value: string | number; hint?: string; tone?: "red" | "green" }) {
  return (
    <Card><CardHeader className="pb-4"><CardDescription>{label}</CardDescription>
      <p className={`text-3xl font-bold ${tone === "red" ? "text-red-600" : tone === "green" ? "text-emerald-600" : ""}`}>{value}</p>
      {hint && <p className="text-xs text-slate-500">{hint}</p>}</CardHeader></Card>
  );
}

const REQ_STATUS: Record<string, string> = { pending: "Pendiente", approved: "Aprobada", planned: "Planificada", rejected: "Rechazada", done: "Realizada" };

export default async function Dashboard({ params, searchParams }: { params: Promise<{ slug: string }>; searchParams: Promise<{ sector?: string }> }) {
  const { slug } = await params;
  const { sector } = await searchParams;
  const ctx = await getTenantContext(slug);
  const supabase = await createClient();
  const sectorId = sector && /^[0-9a-f-]{36}$/.test(sector) ? sector : undefined;

  const mine = ctx.employeeId
    ? (await supabase.from("enrollments").select("id, status, progress_pct, due_date, courses(id, code, title)")
        .eq("employee_id", ctx.employeeId).in("status", ["assigned", "in_progress"]).order("due_date")).data ?? []
    : [];

  const d = ctx.can("reports.read") ? await getDashboard(ctx.tenant.id, sectorId) : null;
  const sectors = d?.scope === "empresa" ? (await supabase.from("sectors").select("id, name").eq("tenant_id", ctx.tenant.id).order("name")).data ?? [] : [];
  const k = d?.kpis;

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-end justify-between gap-3">
        <div>
          <h1 className="text-2xl font-bold">{d ? "Panel de indicadores" : "Panel"}</h1>
          {d && <p className="text-sm text-slate-500">{d.scope === "empresa" ? "Toda la empresa" : "Su equipo (colaboradores a su cargo)"}{sectorId ? " · sector filtrado" : ""}</p>}
        </div>
        {d?.scope === "empresa" && sectors.length > 0 && (
          <form className="flex items-center gap-2">
            <Select name="sector" defaultValue={sectorId ?? ""} className="w-56">
              <option value="">Todos los sectores</option>
              {sectors.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
            </Select>
            <button className="h-10 rounded-md border border-slate-300 px-3 text-sm dark:border-slate-700">Filtrar</button>
          </form>
        )}
      </div>

      {d && k && (
        <>
          <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
            <Stat label="Cumplimiento general" value={`${k.compliance_pct ?? 0}%`} hint={`${k.completed} aprobados de ${k.enrollments} asignados`} tone={(k.compliance_pct ?? 0) >= 90 ? "green" : undefined} />
            <Stat label="Funcionarios activos" value={k.employees_active} hint={`${k.employees_with_access} con acceso a la plataforma`} />
            <Stat label="Alumnos activos (30 días)" value={k.learners_active_30d} hint="Con avance o evaluaciones en el último mes" />
            <Stat label="Puntaje promedio" value={k.avg_score ?? "—"} hint={`Aprobados a tiempo: ${k.on_time_pct ?? 0}%`} />
            <Stat label="Capacitaciones vencidas" value={k.overdue} hint="Plazo superado sin aprobar" tone={k.overdue ? "red" : undefined} />
            <Stat label="En curso / sin iniciar" value={`${k.in_progress} / ${k.not_started}`} />
            <Stat label="Certificados vigentes" value={k.certificates_valid} hint={`${k.certificates_expiring_30d} vencen en 30 días`} />
            <Stat label="Solicitudes de cursos" value={k.requests_pending} hint="Pendientes de respuesta" />
          </div>

          <div className="grid gap-6 lg:grid-cols-2">
            <Card><CardHeader><CardTitle>Asignaciones y aprobaciones por mes</CardTitle></CardHeader><CardContent><TrendChart data={d.trend} /></CardContent></Card>
            <Card><CardHeader><CardTitle>Cumplimiento por sector</CardTitle><CardDescription>Ordenado de menor a mayor</CardDescription></CardHeader>
              <CardContent>{d.sectors.length ? <SectorChart data={d.sectors} /> : <p className="text-sm text-slate-500">Sin datos.</p>}</CardContent></Card>
          </div>

          <Card>
            <CardHeader><CardTitle>Ranking de cursos</CardTitle><CardDescription>Más asignados, con aprobación y puntaje promedio alcanzado</CardDescription></CardHeader>
            <CardContent>
              <Table>
                <thead><tr><Th>#</Th><Th>Curso</Th><Th>Asignados</Th><Th>Aprobados</Th><Th className="min-w-40">Aprobación</Th><Th>Puntaje promedio</Th><Th>Avance medio</Th><Th>Vencidos</Th></tr></thead>
                <tbody>
                  {d.ranking.slice(0, 15).map((r, i) => (
                    <tr key={r.course_id}>
                      <Td className="text-slate-500">{i + 1}</Td>
                      <Td>{r.code} · {r.title}</Td><Td>{r.enrolled}</Td><Td>{r.completed}</Td>
                      <Td><div className="flex items-center gap-2"><div className="h-2 w-24 rounded bg-slate-200 dark:bg-slate-700"><div className="h-2 rounded bg-[var(--brand)]" style={{ width: `${r.completion_pct}%` }} /></div><span className="whitespace-nowrap">{r.completion_pct}%</span></div></Td>
                      <Td>{r.avg_score ?? "—"}</Td><Td>{r.avg_progress}%</Td>
                      <Td className={r.overdue ? "text-red-600" : ""}>{r.overdue}</Td>
                    </tr>
                  ))}
                </tbody>
              </Table>
              {d.ranking.length === 0 && <p className="text-sm text-slate-500">Aún no hay cursos asignados.</p>}
            </CardContent>
          </Card>

          <Card>
            <CardHeader><CardTitle>Cumplimiento por colaborador</CardTitle><CardDescription>Ordenado de menor a mayor cumplimiento: los primeros requieren seguimiento</CardDescription></CardHeader>
            <CardContent><CollaboratorsTable slug={slug} rows={d.collaborators} linkable={ctx.can("employees.read")} /></CardContent>
          </Card>

          <Card>
            <CardHeader className="flex-row items-center justify-between"><div><CardTitle>Cursos más solicitados</CardTitle><CardDescription>Sugerencias de los colaboradores, por cantidad de apoyos</CardDescription></div>
              <Link href={`/empresa/${slug}/solicitudes`} className="text-sm text-[var(--brand)] underline">Ver todas</Link></CardHeader>
            <CardContent>
              {d.requests.length === 0 ? <p className="text-sm text-slate-500">No hay solicitudes abiertas.</p> : (
                <ul className="divide-y divide-slate-100 dark:divide-slate-800">
                  {d.requests.map((r) => (
                    <li key={r.id} className="flex items-center justify-between gap-2 py-2 text-sm">
                      <span>{r.title}</span>
                      <span className="flex items-center gap-2 whitespace-nowrap"><Badge>{REQ_STATUS[r.status]}</Badge><b>{r.votes}</b> apoyos</span>
                    </li>
                  ))}
                </ul>
              )}
            </CardContent>
          </Card>
        </>
      )}

      {ctx.employeeId && (
        <Card>
          <CardHeader><CardTitle>Mis capacitaciones pendientes</CardTitle></CardHeader>
          <CardContent>
            {mine.length === 0 ? <p className="text-sm text-slate-500">No tiene capacitaciones pendientes.</p> : (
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
            <p className="mt-3 text-sm"><Link className="text-[var(--brand)] underline" href={`/empresa/${slug}/solicitudes`}>¿Le gustaría aprender algo más? Sugiera un curso</Link></p>
          </CardContent>
        </Card>
      )}
    </div>
  );
}
