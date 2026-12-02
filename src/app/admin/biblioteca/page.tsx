import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, Td, Th } from "@/components/ui/table";
import { Badge } from "@/components/ui/badge";
import { PublishToggle } from "../forms";

export default async function GlobalLibrary() {
  const supabase = await createClient();
  const { data: courses } = await supabase.from("courses").select("id, code, title, status, version, is_regulatory").is("tenant_id", null).order("code");
  return (
    <Card><CardHeader><CardTitle>Biblioteca global</CardTitle><CardDescription>Los cursos se cargan “en revisión”. Publíquelos solo tras la revisión editorial y técnica; los regulatorios, además, por especialistas.</CardDescription></CardHeader><CardContent>
      <Table><thead><tr><Th>Código</Th><Th>Título</Th><Th>Versión</Th><Th>Estado</Th><Th /></tr></thead><tbody>
        {(courses ?? []).map((c) => (
          <tr key={c.id}><Td className="font-mono">{c.code}</Td><Td>{c.title}{c.is_regulatory && <Badge tone="amber" className="ml-2">Regulatorio</Badge>}</Td><Td>{c.version}</Td>
            <Td><Badge tone={c.status === "published" ? "green" : "amber"}>{c.status === "published" ? "Publicado" : "En revisión"}</Badge></Td><Td><PublishToggle id={c.id} published={c.status === "published"} /></Td></tr>
        ))}
      </tbody></Table>
    </CardContent></Card>
  );
}
