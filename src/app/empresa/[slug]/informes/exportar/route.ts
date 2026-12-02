import { getTenantContext } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";

const cell = (v: unknown) => {
  let s = v == null ? "" : String(v);
  if (/^[=+\-@\t\r]/.test(s)) s = `'${s}`; // evita inyección de fórmulas
  return /[",\n;]/.test(s) ? `"${s.replace(/"/g, '""')}"` : s;
};

/** Exporta el detalle de inscripciones visible para el usuario (RLS limita el alcance). */
export async function GET(_req: Request, { params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await getTenantContext(slug);
  if (!ctx.can("reports.read")) return new Response("No encontrado", { status: 404 });
  const supabase = await createClient();
  const { data } = await supabase.from("enrollments")
    .select("status, progress_pct, due_date, final_score, completed_at, employees(internal_code, first_name, last_name, document_id, sectors(name)), courses(code, title)")
    .eq("tenant_id", ctx.tenant.id).limit(50000);
  const header = ["codigo_interno", "apellidos", "nombres", "documento", "sector", "curso", "titulo", "estado", "avance", "vence", "nota", "finalizado"];
  const lines = (data ?? []).map((r) => {
    const e = r.employees as unknown as { internal_code: string; first_name: string; last_name: string; document_id: string; sectors: { name: string } | null };
    const c = r.courses as unknown as { code: string; title: string };
    return [e.internal_code, e.last_name, e.first_name, e.document_id, e.sectors?.name, c.code, c.title, r.status, r.progress_pct, r.due_date, r.final_score, r.completed_at?.slice(0, 10)].map(cell).join(",");
  });
  return new Response("﻿" + [header.join(","), ...lines].join("\n"), {
    headers: { "content-type": "text/csv; charset=utf-8", "content-disposition": `attachment; filename="cumplimiento-${slug}.csv"`, "cache-control": "private, no-store" },
  });
}
