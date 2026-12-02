import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent } from "@/components/ui/card";
import { Badge, ENROLLMENT_STATUS } from "@/components/ui/badge";
import { Table, Td, Th } from "@/components/ui/table";
import { fmtDate } from "@/lib/utils";

/** Vista del supervisor: RLS limita automáticamente a su cadena de supervisión. */
export default async function Team({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await requireCapability(slug, "team.read");
  const supabase = await createClient();
  const { data } = await supabase.from("enrollments")
    .select("id, status, progress_pct, due_date, final_score, employee_id, employees(first_name, last_name), courses(code, title)")
    .eq("tenant_id", ctx.tenant.id).neq("employee_id", ctx.employeeId ?? "00000000-0000-0000-0000-000000000000")
    .order("due_date");
  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Mi equipo</h1>
      <Card><CardContent className="pt-5">
        {(data ?? []).length === 0 ? <p className="text-sm text-slate-500">No hay capacitaciones asignadas a su equipo.</p> : (
          <Table><thead><tr><Th>Funcionario</Th><Th>Curso</Th><Th>Estado</Th><Th>Avance</Th><Th>Vence</Th><Th>Nota</Th></tr></thead><tbody>
            {(data ?? []).map((r) => { const e = r.employees as unknown as { first_name: string; last_name: string }; const c = r.courses as unknown as { code: string; title: string };
              const overdue = ["assigned", "in_progress"].includes(r.status) && r.due_date && new Date(r.due_date) < new Date();
              return (<tr key={r.id}><Td>{e.last_name}, {e.first_name}</Td><Td>{c.code} · {c.title}</Td>
                <Td><Badge tone={ENROLLMENT_STATUS[r.status].tone}>{ENROLLMENT_STATUS[r.status].label}</Badge></Td><Td>{r.progress_pct}%</Td>
                <Td className={overdue ? "text-red-600" : ""}>{fmtDate(r.due_date)}</Td><Td>{r.final_score ?? "—"}</Td></tr>); })}
          </tbody></Table>
        )}
      </CardContent></Card>
    </div>
  );
}
