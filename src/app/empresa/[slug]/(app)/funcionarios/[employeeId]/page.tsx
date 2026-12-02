import { notFound } from "next/navigation";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge, ENROLLMENT_STATUS } from "@/components/ui/badge";
import { Table, Td, Th } from "@/components/ui/table";
import { fmtDate } from "@/lib/utils";
import { EmployeeControls } from "./controls";

export default async function EmployeeDetail({ params }: { params: Promise<{ slug: string; employeeId: string }> }) {
  const { slug, employeeId } = await params;
  const ctx = await requireCapability(slug, "employees.read");
  const supabase = await createClient();
  const { data: e } = await supabase.from("employees")
    .select("*, sectors(name), positions(name), branches(name), departments(name)").eq("id", employeeId).eq("tenant_id", ctx.tenant.id).maybeSingle();
  if (!e) notFound();
  const [{ data: enr }, { data: hist }] = await Promise.all([
    supabase.from("enrollments").select("id, status, progress_pct, due_date, final_score, completed_at, courses(code, title)").eq("employee_id", e.id).order("created_at", { ascending: false }),
    supabase.from("employee_history").select("changes, created_at").eq("employee_id", e.id).order("created_at", { ascending: false }).limit(20),
  ]);
  const n = (x: unknown) => (x as { name: string } | null)?.name ?? "—";
  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-bold">{e.first_name} {e.last_name}</h1>
        {ctx.can("employees.manage") && <EmployeeControls slug={slug} id={e.id} status={e.status} codeLogin={e.login_without_email} />}
      </div>
      <Card><CardContent className="grid gap-x-6 gap-y-2 pt-5 text-sm sm:grid-cols-3">
        <p><span className="text-slate-500">Código:</span> {e.internal_code}</p>
        <p><span className="text-slate-500">Documento:</span> {e.document_id}</p>
        <p><span className="text-slate-500">Correo:</span> {e.email ?? "—"}</p>
        <p><span className="text-slate-500">Ingreso:</span> {fmtDate(e.hire_date)}</p>
        <p><span className="text-slate-500">Sucursal:</span> {n(e.branches)}</p>
        <p><span className="text-slate-500">Departamento:</span> {n(e.departments)}</p>
        <p><span className="text-slate-500">Sector:</span> {n(e.sectors)}</p>
        <p><span className="text-slate-500">Cargo:</span> {n(e.positions)}</p>
        <p><span className="text-slate-500">Estado:</span> {e.status}</p>
      </CardContent></Card>
      <Card><CardHeader><CardTitle>Historial de capacitación</CardTitle></CardHeader><CardContent>
        <Table><thead><tr><Th>Curso</Th><Th>Estado</Th><Th>Avance</Th><Th>Vence</Th><Th>Nota</Th><Th>Finalizado</Th></tr></thead><tbody>
          {(enr ?? []).map((r) => { const c = r.courses as unknown as { code: string; title: string }; return (
            <tr key={r.id}><Td>{c.code} · {c.title}</Td><Td><Badge tone={ENROLLMENT_STATUS[r.status].tone}>{ENROLLMENT_STATUS[r.status].label}</Badge></Td><Td>{r.progress_pct}%</Td><Td>{fmtDate(r.due_date)}</Td><Td>{r.final_score ?? "—"}</Td><Td>{fmtDate(r.completed_at)}</Td></tr>); })}
        </tbody></Table>
      </CardContent></Card>
      <Card><CardHeader><CardTitle>Historial de modificaciones</CardTitle></CardHeader><CardContent>
        {(hist ?? []).length === 0 ? <p className="text-sm text-slate-500">Sin modificaciones registradas.</p> : (
          <ul className="space-y-2 text-sm">{(hist ?? []).map((h, i) => (
            <li key={i}><span className="text-slate-500">{fmtDate(h.created_at)}:</span> {Object.keys(h.changes as object).join(", ")}</li>
          ))}</ul>
        )}
      </CardContent></Card>
    </div>
  );
}
