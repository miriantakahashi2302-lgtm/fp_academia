"use client";
import { useTransition, useState } from "react";
import { Button } from "@/components/ui/button";
import { completeLesson } from "./actions";

export function CompleteLessonButton(props: { slug: string; courseId: string; lessonId: string; done: boolean; nextHref?: string }) {
  const [pending, start] = useTransition();
  const [error, setError] = useState<string>();
  if (props.done) return <p className="text-sm text-emerald-600">✓ Lección completada</p>;
  return (
    <div className="space-y-1">
      <Button disabled={pending} onClick={() => start(async () => {
        const r = await completeLesson(props.slug, props.courseId, props.lessonId);
        if (r.error) setError(r.error); else if (props.nextHref) window.location.assign(props.nextHref);
      })}>{pending ? "Guardando…" : "Marcar como completada y continuar"}</Button>
      {error && <p role="alert" className="text-sm text-red-600">{error}</p>}
    </div>
  );
}
