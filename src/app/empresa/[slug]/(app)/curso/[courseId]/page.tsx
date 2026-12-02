import Link from "next/link";
import { notFound } from "next/navigation";
import { getTenantContext } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { renderMarkdown } from "@/lib/content/markdown";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge, ENROLLMENT_STATUS } from "@/components/ui/badge";
import { cn } from "@/lib/utils";
import { CompleteLessonButton } from "./complete-button";

type Lesson = { id: string; position: number; title: string; content_md: string; business_example: string | null; case_study: string | null; activity: string | null; estimated_minutes: number };
type Mod = { id: string; position: number; title: string; summary: string; lessons: Lesson[] };

export default async function CoursePage({ params, searchParams }: { params: Promise<{ slug: string; courseId: string }>; searchParams: Promise<{ leccion?: string }> }) {
  const { slug, courseId } = await params;
  const { leccion } = await searchParams;
  const ctx = await getTenantContext(slug);
  const supabase = await createClient();

  const { data: course } = await supabase.from("courses")
    .select("id, tenant_id, code, title, description, objectives, duration_minutes, passing_score, disclaimer, version, references_list, course_modules(id, position, title, summary, lessons(id, position, title, content_md, business_example, case_study, activity, estimated_minutes))")
    .eq("id", courseId).maybeSingle();
  if (!course || (course.tenant_id && course.tenant_id !== ctx.tenant.id)) notFound();

  const modules = ((course.course_modules ?? []) as Mod[]).sort((a, b) => a.position - b.position)
    .map((m) => ({ ...m, lessons: [...m.lessons].sort((a, b) => a.position - b.position) }));
  const lessons = modules.flatMap((m) => m.lessons);

  const enrollment = ctx.employeeId ? (await supabase.from("enrollments").select("id, status, progress_pct")
    .eq("employee_id", ctx.employeeId).eq("course_id", courseId).order("created_at", { ascending: false }).limit(1).maybeSingle()).data : null;
  const done = new Set(enrollment ? ((await supabase.from("lesson_progress").select("lesson_id").eq("enrollment_id", enrollment.id)).data ?? []).map((r) => r.lesson_id) : []);
  const { data: assessments } = await supabase.from("assessments").select("id, kind, module_id, title").eq("course_id", courseId);
  const passed = new Set(enrollment ? ((await supabase.from("assessment_attempts").select("assessment_id").eq("enrollment_id", enrollment.id).eq("passed", true)).data ?? []).map((r) => r.assessment_id) : []);

  const current = lessons.find((l) => l.id === leccion) ?? null;
  const idx = current ? lessons.indexOf(current) : -1;
  const next = idx >= 0 ? lessons[idx + 1] : undefined;
  const base = `/empresa/${slug}/curso/${courseId}`;
  const active = enrollment && ["assigned", "in_progress"].includes(enrollment.status);
  const final = assessments?.find((a) => a.kind === "final");
  const modulesPassed = (assessments ?? []).filter((a) => a.kind === "module").every((a) => passed.has(a.id));
  const refs = (course.references_list as { references?: { title: string; publisher: string; url?: string; year?: number }[] })?.references ?? [];

  return (
    <div className="grid gap-6 lg:grid-cols-[300px_1fr]">
      <aside className="space-y-3 lg:sticky lg:top-4 lg:self-start">
        <Link href={base} className="block font-semibold hover:underline">{course.code} · {course.title}</Link>
        {enrollment && <Badge tone={ENROLLMENT_STATUS[enrollment.status].tone}>{ENROLLMENT_STATUS[enrollment.status].label} · {enrollment.progress_pct}%</Badge>}
        <nav className="space-y-3 text-sm">
          {modules.map((m) => {
            const a = assessments?.find((x) => x.module_id === m.id);
            return (
              <div key={m.id}>
                <p className="font-medium">{m.position}. {m.title}</p>
                <ul className="mt-1 space-y-0.5 border-l border-slate-200 pl-3 dark:border-slate-800">
                  {m.lessons.map((l) => (
                    <li key={l.id}><Link href={`${base}?leccion=${l.id}`} className={cn("block py-0.5 hover:underline", l.id === current?.id && "font-semibold text-[var(--brand)]")}>{done.has(l.id) ? "✓ " : ""}{l.title}</Link></li>
                  ))}
                  {a && <li><Link href={`/empresa/${slug}/evaluacion/${a.id}`} className="block py-0.5 text-[var(--brand)] hover:underline">{passed.has(a.id) ? "✓ " : "📝 "}Evaluación del módulo</Link></li>}
                </ul>
              </div>
            );
          })}
          {final && (
            <Link href={`/empresa/${slug}/evaluacion/${final.id}`} className={cn("block rounded-md border px-3 py-2 font-medium", modulesPassed ? "border-[var(--brand)] text-[var(--brand)]" : "pointer-events-none border-slate-200 text-slate-400")}>
              {passed.has(final.id) ? "✓ " : ""}Evaluación final{!modulesPassed && " (apruebe los módulos)"}
            </Link>
          )}
        </nav>
      </aside>

      <article className="min-w-0">
        {!current ? (
          <Card>
            <CardHeader><CardTitle className="text-2xl">{course.title}</CardTitle></CardHeader>
            <CardContent className="space-y-4 text-sm">
              <p>{course.description}</p>
              <p className="text-slate-500">Duración estimada: {Math.round(course.duration_minutes / 6) / 10} h · Nota mínima de aprobación: {course.passing_score}/100 · Versión {course.version}</p>
              {course.disclaimer && <p className="rounded bg-amber-50 p-3 text-amber-900 dark:bg-amber-900/30 dark:text-amber-200">{course.disclaimer}</p>}
              <div><h2 className="font-semibold">Objetivos de aprendizaje</h2><ul className="mt-1 list-disc pl-5">{(course.objectives as string[]).map((o) => <li key={o}>{o}</li>)}</ul></div>
              {lessons[0] && <Link href={`${base}?leccion=${lessons[0].id}`} className="inline-block rounded-md bg-[var(--brand)] px-4 py-2 font-medium text-white">Comenzar</Link>}
              {refs.length > 0 && (
                <div><h2 className="font-semibold">Referencias</h2><ul className="mt-1 list-disc pl-5 text-slate-600 dark:text-slate-400">
                  {refs.map((r) => <li key={r.title}>{r.title}. {r.publisher}{r.year ? `, ${r.year}` : ""}{r.url && <> — <a className="underline" href={r.url} target="_blank" rel="noopener noreferrer">{r.url}</a></>}</li>)}
                </ul></div>
              )}
            </CardContent>
          </Card>
        ) : (
          <Card>
            <CardHeader><CardTitle className="text-2xl">{current.title}</CardTitle><p className="text-xs text-slate-500">{current.estimated_minutes} min</p></CardHeader>
            <CardContent className="space-y-5">
              <div className="prose-lesson" dangerouslySetInnerHTML={{ __html: renderMarkdown(current.content_md) }} />
              {current.business_example && <section className="rounded-md border-l-4 border-[var(--brand)] bg-slate-50 p-4 text-sm dark:bg-slate-800/50"><h3 className="mb-1 font-semibold">Ejemplo empresarial</h3><p>{current.business_example}</p></section>}
              {current.case_study && <section className="rounded-md border-l-4 border-amber-500 bg-amber-50 p-4 text-sm dark:bg-amber-900/20"><h3 className="mb-1 font-semibold">Caso práctico</h3><p>{current.case_study}</p></section>}
              {current.activity && <section className="rounded-md border-l-4 border-emerald-600 bg-emerald-50 p-4 text-sm dark:bg-emerald-900/20"><h3 className="mb-1 font-semibold">Actividad de aprendizaje</h3><p>{current.activity}</p></section>}
              {active && <CompleteLessonButton slug={slug} courseId={courseId} lessonId={current.id} done={done.has(current.id)} nextHref={next ? `${base}?leccion=${next.id}` : base} />}
              <div className="flex justify-between text-sm">
                {idx > 0 ? <Link className="hover:underline" href={`${base}?leccion=${lessons[idx - 1].id}`}>← Anterior</Link> : <span />}
                {next && <Link className="hover:underline" href={`${base}?leccion=${next.id}`}>Siguiente →</Link>}
              </div>
            </CardContent>
          </Card>
        )}
      </article>
    </div>
  );
}
