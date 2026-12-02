import Link from "next/link";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge, ENROLLMENT_STATUS } from "@/components/ui/badge";
import { Table, Td, Th } from "@/components/ui/table";
import { fmtDate } from "@/lib/utils";

export default async function MyCourses({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await requireCapability(slug, "learning.self");
  if (!ctx.employeeId) return <p className="text-slate-500">Su usuario no está vinculado a un registro de funcionario.</p>;
  const supabase = await createClient();
  const [{ data: enr }, { data: certs }] = await Promise.all([
    supabase.from("enrollments").select("id, status, progress_pct, due_date, final_score, completed_at, courses(id, code, title)")
      .eq("employee_id", ctx.employeeId).order("created_at", { ascending: false }),
    supabase.from("certificates").select("id, verification_code, issued_at, expires_at, revoked_at, snapshot").eq("employee_id", ctx.employeeId).order("issued_at", { ascending: false }),
  ]);
  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Mis cursos</h1>
      <Card>
        <CardHeader><CardTitle>Historial de capacitación</CardTitle></CardHeader>
        <CardContent>
          <Table>
            <thead><tr><Th>Curso</Th><Th>Estado</Th><Th>Avance</Th><Th>Vence</Th><Th>Nota</Th></tr></thead>
            <tbody>
              {(enr ?? []).map((e) => {
                const c = e.courses as unknown as { id: string; code: string; title: string };
                return (
                  <tr key={e.id}>
                    <Td><Link className="hover:underline" href={`/empresa/${slug}/curso/${c.id}`}>{c.code} · {c.title}</Link></Td>
                    <Td><Badge tone={ENROLLMENT_STATUS[e.status].tone}>{ENROLLMENT_STATUS[e.status].label}</Badge></Td>
                    <Td>{e.progress_pct}%</Td><Td>{fmtDate(e.due_date)}</Td><Td>{e.final_score ?? "—"}</Td>
                  </tr>
                );
              })}
            </tbody>
          </Table>
        </CardContent>
      </Card>
      <Card>
        <CardHeader><CardTitle>Mis certificados</CardTitle></CardHeader>
        <CardContent>
          {(certs ?? []).length === 0 ? <p className="text-sm text-slate-500">Todavía no obtuvo certificados.</p> : (
            <ul className="space-y-2 text-sm">
              {(certs ?? []).map((c) => {
                const s = c.snapshot as { course_code: string; course_title: string };
                return (
                  <li key={c.id} className="flex flex-wrap items-center justify-between gap-2">
                    <span>{s.course_code} · {s.course_title} — {fmtDate(c.issued_at)}{c.expires_at ? ` (vence ${fmtDate(c.expires_at)})` : ""}</span>
                    <a className="text-[var(--brand)] underline" href={`/api/certificados/${c.id}/pdf`}>Descargar PDF</a>
                  </li>
                );
              })}
            </ul>
          )}
        </CardContent>
      </Card>
    </div>
  );
}
