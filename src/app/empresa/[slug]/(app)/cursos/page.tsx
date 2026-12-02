import Link from "next/link";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { Table, Td, Th } from "@/components/ui/table";
import { fmtDate } from "@/lib/utils";
import { NewCourseForm } from "./forms";
import { STATUS_LABEL } from "./status";


export default async function OwnCourses({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await requireCapability(slug, "courses.author");
  const supabase = await createClient();
  const { data } = await supabase.from("courses").select("id, code, title, status, version, updated_at").eq("tenant_id", ctx.tenant.id).order("updated_at", { ascending: false });
  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-bold">Cursos propios</h1>
      <Card><CardHeader><CardTitle>Nuevo curso</CardTitle></CardHeader><CardContent><NewCourseForm slug={slug} /></CardContent></Card>
      <Card><CardContent className="pt-5">
        <Table><thead><tr><Th>Código</Th><Th>Título</Th><Th>Estado</Th><Th>Versión</Th><Th>Actualizado</Th></tr></thead><tbody>
          {(data ?? []).map((c) => (
            <tr key={c.id}><Td className="font-mono">{c.code}</Td><Td><Link className="hover:underline" href={`/empresa/${slug}/cursos/${c.id}`}>{c.title}</Link></Td>
              <Td><Badge tone={STATUS_LABEL[c.status][1]}>{STATUS_LABEL[c.status][0]}</Badge></Td><Td>{c.version}</Td><Td>{fmtDate(c.updated_at)}</Td></tr>
          ))}
        </tbody></Table>
      </CardContent></Card>
    </div>
  );
}
