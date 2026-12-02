import Link from "next/link";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Table, Td, Th } from "@/components/ui/table";
import { Input } from "@/components/ui/input";
import { EmployeeForm } from "./employee-form";

const STATUS = { active: ["Activo", "green"], inactive: ["Inactivo", "amber"], terminated: ["Egresado", "slate"] } as const;
const PAGE = 50;

export default async function Employees({ params, searchParams }: { params: Promise<{ slug: string }>; searchParams: Promise<{ q?: string; p?: string }> }) {
  const { slug } = await params;
  const { q = "", p = "0" } = await searchParams;
  const ctx = await requireCapability(slug, "employees.read");
  const supabase = await createClient();
  const page = Math.max(0, parseInt(p, 10) || 0);
  let query = supabase.from("employees")
    .select("id, internal_code, first_name, last_name, document_id, email, status, user_id, sectors(name), positions(name)", { count: "exact" })
    .eq("tenant_id", ctx.tenant.id).order("last_name").range(page * PAGE, page * PAGE + PAGE - 1);
  const term = q.replace(/[%,()]/g, "").trim();
  if (term) query = query.or(`first_name.ilike.%${term}%,last_name.ilike.%${term}%,document_id.ilike.%${term}%,internal_code.ilike.%${term}%`);
  const { data, count } = await query;

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <h1 className="text-2xl font-bold">Funcionarios <span className="text-base font-normal text-slate-500">({count ?? 0})</span></h1>
        {ctx.can("employees.manage") && (
          <div className="flex gap-2 text-sm">
            <Link href={`/empresa/${slug}/funcionarios/importar`} className="rounded-md border border-slate-300 px-3 py-2 dark:border-slate-700">Importar CSV</Link>
          </div>
        )}
      </div>
      {ctx.can("employees.manage") && (
        <Card><CardHeader><CardTitle>Alta individual</CardTitle></CardHeader><CardContent><EmployeeForm slug={slug} /></CardContent></Card>
      )}
      <Card>
        <CardContent className="pt-5">
          <form className="mb-4"><Input name="q" defaultValue={q} placeholder="Buscar por nombre, documento o código…" /></form>
          <Table>
            <thead><tr><Th>Código</Th><Th>Nombre</Th><Th>Documento</Th><Th>Sector</Th><Th>Cargo</Th><Th>Acceso</Th><Th>Estado</Th></tr></thead>
            <tbody>
              {(data ?? []).map((e) => {
                const [label, tone] = STATUS[e.status as keyof typeof STATUS];
                return (
                  <tr key={e.id}>
                    <Td className="font-mono">{e.internal_code}</Td>
                    <Td><Link className="hover:underline" href={`/empresa/${slug}/funcionarios/${e.id}`}>{e.last_name}, {e.first_name}</Link></Td>
                    <Td>{e.document_id}</Td>
                    <Td>{(e.sectors as unknown as { name: string } | null)?.name ?? "—"}</Td>
                    <Td>{(e.positions as unknown as { name: string } | null)?.name ?? "—"}</Td>
                    <Td>{e.user_id ? (e.email ? "Correo" : "Código") : "Sin acceso"}</Td>
                    <Td><Badge tone={tone}>{label}</Badge></Td>
                  </tr>
                );
              })}
            </tbody>
          </Table>
          <div className="mt-4 flex justify-between text-sm">
            {page > 0 ? <Link href={`?q=${encodeURIComponent(q)}&p=${page - 1}`}>← Anterior</Link> : <span />}
            {(count ?? 0) > (page + 1) * PAGE && <Link href={`?q=${encodeURIComponent(q)}&p=${page + 1}`}>Siguiente →</Link>}
          </div>
        </CardContent>
      </Card>
    </div>
  );
}
