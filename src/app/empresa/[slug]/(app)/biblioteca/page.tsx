import Link from "next/link";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { ActivateButton } from "./activate-button";

export default async function Library({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await requireCapability(slug, "library.activate");
  const supabase = await createClient();
  const [{ data: courses }, { data: active }] = await Promise.all([
    supabase.from("courses").select("id, code, title, description, duration_minutes, level, is_regulatory, version, course_categories(name, sort_order)")
      .is("tenant_id", null).eq("status", "published").order("code"),
    supabase.from("tenant_courses").select("course_id").eq("tenant_id", ctx.tenant.id),
  ]);
  const on = new Set((active ?? []).map((a) => a.course_id));
  return (
    <div className="space-y-6">
      <div><h1 className="text-2xl font-bold">Biblioteca global de Fusión Profesional</h1>
        <p className="text-sm text-slate-500">Active los cursos que desea asignar a sus funcionarios. Los cursos activados aparecen en “Asignaciones”.</p></div>
      {(courses ?? []).length === 0 && <p className="text-slate-500">Aún no hay cursos publicados en la biblioteca.</p>}
      <div className="grid gap-4 md:grid-cols-2">
        {(courses ?? []).map((c) => (
          <Card key={c.id}>
            <CardHeader>
              <p className="text-xs text-slate-500">{(c.course_categories as unknown as { name: string } | null)?.name}</p>
              <CardTitle><Link className="hover:underline" href={`/empresa/${slug}/curso/${c.id}`}>{c.code} · {c.title}</Link></CardTitle>
              <CardDescription>{c.description}</CardDescription>
            </CardHeader>
            <CardContent className="flex flex-wrap items-center justify-between gap-2">
              <div className="flex flex-wrap gap-1.5">
                <Badge>{Math.round(c.duration_minutes / 6) / 10} h</Badge><Badge>{c.level}</Badge><Badge>v{c.version}</Badge>
                {c.is_regulatory && <Badge tone="amber">Regulatorio</Badge>}
                {on.has(c.id) && <Badge tone="green">Activo</Badge>}
              </div>
              <ActivateButton slug={slug} courseId={c.id} active={on.has(c.id)} />
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  );
}
