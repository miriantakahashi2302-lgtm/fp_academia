import { requireCapability } from "@/lib/auth/session";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { IMPORT_COLUMNS } from "@/lib/employees/import";
import { ImportForm } from "./import-form";

export default async function ImportPage({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  await requireCapability(slug, "employees.manage");
  return (
    <Card className="mx-auto max-w-4xl">
      <CardHeader>
        <CardTitle>Importación masiva de funcionarios</CardTitle>
        <CardDescription>
          Descargue la <a className="underline" href="/api/plantillas/funcionarios">plantilla CSV</a>. Columnas: <span className="font-mono text-xs">{IMPORT_COLUMNS.join(", ")}</span>.
          Obligatorias: código interno, nombres, apellidos y documento. El correo es opcional.
        </CardDescription>
      </CardHeader>
      <CardContent><ImportForm slug={slug} /></CardContent>
    </Card>
  );
}
