import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, Td, Th } from "@/components/ui/table";
import { AssignForm } from "./assign-form";

export default async function Assignments({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await requireCapability(slug, "enrollments.manage");
  const supabase = await createClient();
  const tid = ctx.tenant.id;
  const [{ data: lib }, { data: own }, { data: emps }, { data: sectors }, { data: positions }, { data: rules }] = await Promise.all([
    supabase.from("tenant_courses").select("courses(id, code, title)").eq("tenant_id", tid),
    supabase.from("courses").select("id, code, title").eq("tenant_id", tid).eq("status", "published"),
    supabase.from("employees").select("id, first_name, last_name, document_id").eq("tenant_id", tid).eq("status", "active").order("last_name").limit(2000),
    supabase.from("sectors").select("id, name").eq("tenant_id", tid).order("name"),
    supabase.from("positions").select("id, name").eq("tenant_id", tid).order("name"),
    supabase.from("assignment_rules").select("id, due_days, is_active, courses(code, title), sectors(name), positions(name)").eq("tenant_id", tid),
  ]);
  const courses = [
    ...(lib ?? []).map((l) => l.courses as unknown as { id: string; code: string; title: string }),
    ...(own ?? []),
  ].filter(Boolean).map((c) => ({ id: c.id, label: `${c.code} · ${c.title}` }));
  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Asignaciones</h1>
      <Card><CardHeader><CardTitle>Nueva asignación</CardTitle></CardHeader><CardContent>
        {courses.length === 0 ? <p className="text-sm text-slate-500">Active cursos en la Biblioteca o publique cursos propios para poder asignarlos.</p> : (
          <AssignForm slug={slug} courses={courses}
            employees={(emps ?? []).map((e) => ({ id: e.id, label: `${e.last_name}, ${e.first_name} (${e.document_id})` }))}
            sectors={(sectors ?? []).map((s) => ({ id: s.id, label: s.name }))}
            positions={(positions ?? []).map((p) => ({ id: p.id, label: p.name }))} />
        )}
      </CardContent></Card>
      <Card><CardHeader><CardTitle>Reglas de asignación automática</CardTitle></CardHeader><CardContent>
        <Table><thead><tr><Th>Curso</Th><Th>Sector</Th><Th>Cargo</Th><Th>Plazo</Th><Th>Estado</Th></tr></thead><tbody>
          {(rules ?? []).map((r) => (
            <tr key={r.id}><Td>{(r.courses as unknown as { code: string; title: string }).code}</Td>
              <Td>{(r.sectors as unknown as { name: string } | null)?.name ?? "Todos"}</Td>
              <Td>{(r.positions as unknown as { name: string } | null)?.name ?? "Todos"}</Td>
              <Td>{r.due_days} días</Td><Td>{r.is_active ? "Activa" : "Inactiva"}</Td></tr>
          ))}
        </tbody></Table>
      </CardContent></Card>
    </div>
  );
}
