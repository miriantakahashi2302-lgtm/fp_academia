import { IMPORT_TEMPLATE_CSV } from "@/lib/employees/import";

export function GET() {
  return new Response("﻿" + IMPORT_TEMPLATE_CSV, {
    headers: { "content-type": "text/csv; charset=utf-8", "content-disposition": 'attachment; filename="plantilla-funcionarios.csv"' },
  });
}
