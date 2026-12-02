import Link from "next/link";
import { notFound } from "next/navigation";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { LessonForm, ModuleForm, QuestionBuilder, StatusButtons } from "../forms";
import { STATUS_LABEL } from "../status";

type M = { id: string; position: number; title: string; lessons: { id: string; position: number; title: string }[] };

export default async function CourseEditor({ params }: { params: Promise<{ slug: string; courseId: string }> }) {
  const { slug, courseId } = await params;
  const ctx = await requireCapability(slug, "courses.author");
  const supabase = await createClient();
  const { data: c } = await supabase.from("courses").select("id, tenant_id, code, title, status, course_modules(id, position, title, lessons(id, position, title))").eq("id", courseId).eq("tenant_id", ctx.tenant.id).maybeSingle();
  if (!c) notFound();
  const { data: assessments } = await supabase.from("assessments").select("id, title, kind, questions(count)").eq("course_id", courseId).order("kind");
  const modules = ((c.course_modules ?? []) as M[]).sort((a, b) => a.position - b.position);
  const lessons = modules.flatMap((m) => [...m.lessons].sort((a, b) => a.position - b.position));
  const editable = c.status === "draft" || c.status === "in_review";
  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-3">
        <div><h1 className="text-2xl font-bold">{c.code} · {c.title}</h1><Badge tone={STATUS_LABEL[c.status][1]}>{STATUS_LABEL[c.status][0]}</Badge></div>
        <div className="flex items-center gap-3"><Link className="text-sm underline" href={`/empresa/${slug}/curso/${c.id}`}>Vista previa</Link>
          <StatusButtons slug={slug} courseId={c.id} status={c.status} canPublish={ctx.can("courses.publish")} /></div>
      </div>
      <Card><CardHeader><CardTitle>Estructura</CardTitle></CardHeader><CardContent className="space-y-3 text-sm">
        {modules.length === 0 && <p className="text-slate-500">Agregue el primer módulo.</p>}
        {modules.map((m) => (<div key={m.id}><p className="font-medium">{m.position}. {m.title}</p>
          <ul className="ml-5 list-disc text-slate-600 dark:text-slate-400">{[...m.lessons].sort((a, b) => a.position - b.position).map((l) => <li key={l.id}>{l.title}</li>)}</ul></div>))}
        <div className="flex flex-wrap gap-2 pt-2">{(assessments ?? []).map((a) => <Badge key={a.id}>{a.title}: {(a.questions as unknown as { count: number }[])[0]?.count ?? 0} preguntas</Badge>)}</div>
      </CardContent></Card>
      {editable ? (
        <div className="grid gap-6 lg:grid-cols-2">
          <Card><CardHeader><CardTitle>Agregar módulo</CardTitle></CardHeader><CardContent><ModuleForm slug={slug} courseId={c.id} /></CardContent></Card>
          {modules.length > 0 && <Card><CardHeader><CardTitle>Agregar lección</CardTitle></CardHeader><CardContent><LessonForm slug={slug} courseId={c.id} modules={modules} /></CardContent></Card>}
          <Card className="lg:col-span-2"><CardHeader><CardTitle>Banco de preguntas</CardTitle>
            <p className="text-xs text-slate-500">Las preguntas generadas por IA son un borrador: verifique exactitud, claridad y respuesta correcta antes de guardar.</p></CardHeader>
            <CardContent><QuestionBuilder slug={slug} courseId={c.id} assessments={(assessments ?? []).map((a) => ({ id: a.id, title: a.title }))} lessons={lessons} aiEnabled={ctx.can("ai.use")} /></CardContent></Card>
        </div>
      ) : <p className="text-sm text-slate-500">Los cursos publicados o archivados no se editan. Para cambios, cree una nueva versión.</p>}
    </div>
  );
}
