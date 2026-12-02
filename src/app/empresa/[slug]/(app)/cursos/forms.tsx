"use client";
import { useActionState, useState, useTransition } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label, Select } from "@/components/ui/input";
import { addLesson, addModule, createCourse, generateQuestionsForLesson, saveQuestions, setCourseStatus, type St } from "@/lib/courses/actions";
import type { GeneratedQuestion } from "@/lib/ai/question-generator";

const Msg = ({ s }: { s: St }) => (<>{s.error && <p role="alert" className="text-sm text-red-600">{s.error}</p>}{s.ok && <p className="text-sm text-emerald-700">{s.ok}</p>}</>);
const Textarea = (p: React.TextareaHTMLAttributes<HTMLTextAreaElement>) => <textarea {...p} className="w-full rounded-md border border-slate-300 bg-white p-3 text-sm dark:border-slate-700 dark:bg-slate-950" />;

export function NewCourseForm({ slug }: { slug: string }) {
  const [s, a, p] = useActionState<St, FormData>(createCourse, {});
  return (
    <form action={a} className="grid gap-3 sm:grid-cols-3">
      <input type="hidden" name="slug" value={slug} />
      <div className="space-y-1"><Label>Código</Label><Input name="code" placeholder="IND-001" required /></div>
      <div className="space-y-1 sm:col-span-2"><Label>Título</Label><Input name="title" required /></div>
      <div className="space-y-1 sm:col-span-2"><Label>Descripción</Label><Input name="description" /></div>
      <div className="space-y-1"><Label>Nota mínima</Label><Input type="number" name="passing_score" defaultValue={70} min={50} max={100} /></div>
      <div className="sm:col-span-3 space-y-2"><Msg s={s} /><Button disabled={p}>Crear curso</Button></div>
    </form>
  );
}

export function ModuleForm({ slug, courseId }: { slug: string; courseId: string }) {
  const [s, a, p] = useActionState<St, FormData>(addModule, {});
  return (
    <form action={a} className="space-y-2">
      <input type="hidden" name="slug" value={slug} /><input type="hidden" name="course_id" value={courseId} />
      <Input name="title" placeholder="Título del módulo" required /><Textarea name="summary" rows={2} placeholder="Resumen del módulo" />
      <Msg s={s} /><Button size="sm" disabled={p}>Agregar módulo</Button>
    </form>
  );
}

export function LessonForm({ slug, courseId, modules }: { slug: string; courseId: string; modules: { id: string; title: string }[] }) {
  const [s, a, p] = useActionState<St, FormData>(addLesson, {});
  return (
    <form action={a} className="space-y-2">
      <input type="hidden" name="slug" value={slug} /><input type="hidden" name="course_id" value={courseId} />
      <Select name="module_id">{modules.map((m) => <option key={m.id} value={m.id}>{m.title}</option>)}</Select>
      <Input name="title" placeholder="Título de la lección" required />
      <Textarea name="content_md" rows={8} placeholder={"Contenido (admite ## títulos, listas con -, **negrita** y tablas)"} required />
      <Input type="number" name="estimated_minutes" defaultValue={15} min={1} max={240} className="w-32" />
      <Msg s={s} /><Button size="sm" disabled={p}>Agregar lección</Button>
    </form>
  );
}

type Draft = GeneratedQuestion & { keep: boolean };

export function QuestionBuilder({ slug, courseId, assessments, lessons, aiEnabled }: {
  slug: string; courseId: string; assessments: { id: string; title: string }[]; lessons: { id: string; title: string }[]; aiEnabled: boolean;
}) {
  const [assessment, setAssessment] = useState(assessments[0]?.id ?? "");
  const [drafts, setDrafts] = useState<Draft[]>([]);
  const [st, setSt] = useState<St>({});
  const [pending, start] = useTransition();
  const blank = (): Draft => ({ prompt: "", options: ["", "", "", ""], correct_option: 0, explanation: "", keep: true });
  const upd = (i: number, d: Partial<Draft>) => setDrafts((x) => x.map((q, j) => (j === i ? { ...q, ...d } : q)));
  return (
    <div className="space-y-3">
      <div className="flex flex-wrap gap-2">
        <Select value={assessment} onChange={(e) => setAssessment(e.target.value)} className="max-w-sm">{assessments.map((a) => <option key={a.id} value={a.id}>{a.title}</option>)}</Select>
        <Button size="sm" variant="outline" onClick={() => setDrafts((d) => [...d, blank()])}>+ Pregunta manual</Button>
        {aiEnabled && lessons.length > 0 && (
          <form className="flex gap-2" onSubmit={(e) => { e.preventDefault(); const f = new FormData(e.currentTarget);
            start(async () => { const r = await generateQuestionsForLesson(slug, String(f.get("lesson")), 5); setSt(r); if (r.questions) setDrafts((d) => [...d, ...r.questions!.map((q) => ({ ...q, keep: true }))]); }); }}>
            <Select name="lesson" className="max-w-xs">{lessons.map((l) => <option key={l.id} value={l.id}>{l.title}</option>)}</Select>
            <Button size="sm" disabled={pending}>{pending ? "Generando…" : "Generar con IA"}</Button>
          </form>
        )}
      </div>
      {drafts.map((q, i) => (
        <fieldset key={i} className="space-y-2 rounded-md border border-slate-200 p-3 dark:border-slate-800">
          <label className="flex items-center gap-2 text-xs"><input type="checkbox" checked={q.keep} onChange={(e) => upd(i, { keep: e.target.checked })} /> Incluir</label>
          <Input value={q.prompt} onChange={(e) => upd(i, { prompt: e.target.value })} placeholder="Enunciado" />
          {q.options.map((o, j) => (
            <div key={j} className="flex items-center gap-2">
              <input type="radio" name={`c${i}`} checked={q.correct_option === j} onChange={() => upd(i, { correct_option: j })} aria-label="Correcta" />
              <Input value={o} onChange={(e) => upd(i, { options: q.options.map((x, k) => (k === j ? e.target.value : x)) })} placeholder={`Opción ${j + 1}`} />
            </div>
          ))}
          <Input value={q.explanation} onChange={(e) => upd(i, { explanation: e.target.value })} placeholder="Explicación de la respuesta" />
        </fieldset>
      ))}
      {drafts.length > 0 && (
        <Button disabled={pending} onClick={() => start(async () => {
          const r = await saveQuestions(slug, courseId, assessment, drafts.filter((d) => d.keep).map((d) => ({ prompt: d.prompt, correct_option: d.correct_option, explanation: d.explanation, options: d.options.filter((o) => o.trim()) })));
          setSt(r); if (!r.error) setDrafts([]);
        })}>Guardar preguntas revisadas</Button>
      )}
      <Msg s={st} />
    </div>
  );
}

export function StatusButtons({ slug, courseId, status, canPublish }: { slug: string; courseId: string; status: string; canPublish: boolean }) {
  const [st, setSt] = useState<St>({});
  const [pending, start] = useTransition();
  const go = (s: "draft" | "in_review" | "published" | "archived") => start(async () => setSt(await setCourseStatus(slug, courseId, s)));
  return (
    <div className="flex flex-wrap items-center gap-2">
      {status === "draft" && <Button size="sm" disabled={pending} onClick={() => go("in_review")}>Enviar a aprobación</Button>}
      {status === "in_review" && canPublish && <Button size="sm" disabled={pending} onClick={() => go("published")}>Aprobar y publicar</Button>}
      {status === "in_review" && <Button size="sm" variant="outline" disabled={pending} onClick={() => go("draft")}>Devolver a borrador</Button>}
      {status === "published" && canPublish && <Button size="sm" variant="outline" disabled={pending} onClick={() => go("archived")}>Archivar</Button>}
      <Msg s={st} />
    </div>
  );
}
