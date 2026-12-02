import { requireCapability } from "@/lib/auth/session";
import { getCompliance } from "@/lib/reports";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, Td, Th } from "@/components/ui/table";
import { ComplianceChart } from "@/components/charts/compliance-chart";

export default async function Reports({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await requireCapability(slug, "reports.read");
  const r = await getCompliance(ctx.tenant.id);
  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-bold">Informes de cumplimiento</h1>
        <a href={`/empresa/${slug}/informes/exportar`} className="rounded-md border border-slate-300 px-3 py-2 text-sm dark:border-slate-700">Exportar detalle (CSV)</a>
      </div>
      <Card><CardHeader><CardTitle>Cumplimiento general: {r.pct}%</CardTitle></CardHeader><CardContent><ComplianceChart data={r.chart} /></CardContent></Card>
      <Card><CardContent className="pt-5">
        <Table><thead><tr><Th>Curso</Th><Th>Asignados</Th><Th>En curso</Th><Th>Aprobados</Th><Th>Vencidos</Th><Th>Cumplimiento</Th></tr></thead><tbody>
          {r.rows.map((x) => (
            <tr key={x.course_id}><Td>{x.course_code} · {x.course_title}</Td><Td>{x.assigned}</Td><Td>{x.in_progress}</Td><Td>{x.completed}</Td>
              <Td className={x.overdue ? "text-red-600" : ""}>{x.overdue}</Td><Td>{x.compliance_pct ?? 0}%</Td></tr>
          ))}
        </tbody></Table>
      </CardContent></Card>
    </div>
  );
}
