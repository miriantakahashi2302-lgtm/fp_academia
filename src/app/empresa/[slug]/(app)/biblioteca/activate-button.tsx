"use client";
import { useTransition } from "react";
import { Button } from "@/components/ui/button";
import { activateCourse } from "@/lib/tenant-actions";

export function ActivateButton({ slug, courseId, active }: { slug: string; courseId: string; active: boolean }) {
  const [pending, start] = useTransition();
  return (
    <Button size="sm" variant={active ? "outline" : "default"} disabled={pending} onClick={() => start(async () => { await activateCourse(slug, courseId, !active); })}>
      {active ? "Desactivar" : "Activar para mi empresa"}
    </Button>
  );
}
