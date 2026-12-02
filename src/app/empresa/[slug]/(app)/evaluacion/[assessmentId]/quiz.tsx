"use client";
import { useState, useTransition } from "react";
import Link from "next/link";
import { Button } from "@/components/ui/button";
import { submitAssessment, type SubmitResult } from "./actions";
import { cn } from "@/lib/utils";

type Q = { id: string; prompt: string; options: string[] };

export function Quiz({ assessmentId, questions, backHref }: { assessmentId: string; questions: Q[]; backHref: string }) {
  const [answers, setAnswers] = useState<Record<string, number>>({});
  const [result, setResult] = useState<SubmitResult | null>(null);
  const [pending, start] = useTransition();
  const answered = Object.keys(answers).length;
  const fb = result?.feedback;

  return (
    <form className="space-y-6" onSubmit={(e) => { e.preventDefault(); start(async () => setResult(await submitAssessment(assessmentId, answers))); }}>
      {questions.map((q, i) => (
        <fieldset key={q.id} className="rounded-lg border border-slate-200 p-4 dark:border-slate-800" disabled={!!fb}>
          <legend className="px-1 font-medium">{i + 1}. {q.prompt}</legend>
          <div className="mt-2 space-y-1.5">
            {q.options.map((o, j) => {
              const f = fb?.[q.id];
              return (
                <label key={j} className={cn("flex cursor-pointer items-start gap-2 rounded px-2 py-1.5 hover:bg-slate-50 dark:hover:bg-slate-800",
                  f && f.correct_option !== undefined && j === f.correct_option && "bg-emerald-50 dark:bg-emerald-900/30",
                  f && !f.correct && answers[q.id] === j && "bg-red-50 dark:bg-red-900/30")}>
                  <input type="radio" name={q.id} className="mt-1" checked={answers[q.id] === j} onChange={() => setAnswers((a) => ({ ...a, [q.id]: j }))} />
                  <span>{o}</span>
                </label>
              );
            })}
          </div>
          {fb?.[q.id] && <p className="mt-2 text-sm text-slate-600 dark:text-slate-300"><strong>{fb[q.id].correct ? "Correcto." : "Incorrecto."}</strong> {fb[q.id].explanation ?? ""}</p>}
        </fieldset>
      ))}
      {result?.error && <p role="alert" className="text-red-600">{result.error}</p>}
      {result && !result.error && (
        <div className={cn("rounded-lg p-4", result.passed ? "bg-emerald-50 text-emerald-900 dark:bg-emerald-900/30 dark:text-emerald-200" : "bg-red-50 text-red-900 dark:bg-red-900/30 dark:text-red-200")}>
          <p className="text-lg font-semibold">{result.passed ? "¡Aprobado!" : "No aprobado"} — {result.score}/100 (mínimo {result.passing_score})</p>
          <p className="text-sm">Intento {result.attempt} de {result.max_attempts}.</p>
          {result.certificate_code && <p className="mt-2 text-sm">Se emitió su certificado (código {result.certificate_code}). Puede descargarlo en “Mis cursos”.</p>}
          <Link className="mt-2 inline-block underline" href={backHref}>Volver al curso</Link>
        </div>
      )}
      {!fb && (
        <div className="flex items-center gap-3">
          <Button type="submit" disabled={pending || answered < questions.length}>{pending ? "Enviando…" : "Enviar respuestas"}</Button>
          <span className="text-sm text-slate-500">{answered}/{questions.length} respondidas</span>
        </div>
      )}
    </form>
  );
}
