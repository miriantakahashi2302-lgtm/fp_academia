import { notFound } from "next/navigation";
import { getTenantContext } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Quiz } from "./quiz";

export const dynamic = "force-dynamic";

export default async function AssessmentPage({ params }: { params: Promise<{ slug: string; assessmentId: string }> }) {
  const { slug, assessmentId } = await params;
  await getTenantContext(slug);
  const supabase = await createClient();
  const { data: a } = await supabase.from("assessments").select("id, title, course_id, max_attempts").eq("id", assessmentId).maybeSingle();
  if (!a) notFound();
  const { data: questions, error } = await supabase.rpc("get_assessment_questions", { p_assessment: assessmentId });
  if (error) notFound();
  return (
    <Card className="mx-auto max-w-3xl">
      <CardHeader><CardTitle className="text-xl">{a.title}</CardTitle><p className="text-sm text-slate-500">Intentos permitidos: {a.max_attempts}. La calificación se realiza en el servidor.</p></CardHeader>
      <CardContent><Quiz assessmentId={a.id} questions={(questions ?? []) as { id: string; prompt: string; options: string[] }[]} backHref={`/empresa/${slug}/curso/${a.course_id}`} /></CardContent>
    </Card>
  );
}
