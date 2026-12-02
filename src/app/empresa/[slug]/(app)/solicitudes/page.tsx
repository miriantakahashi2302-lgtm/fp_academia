import { getTenantContext } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { fmtDate } from "@/lib/utils";
import { RequestForm, RespondForm, VoteButton } from "./client";

const STATUS: Record<string, [string, "slate" | "green" | "blue" | "red" | "amber"]> = {
  pending: ["Pendiente", "amber"], approved: ["Aprobada", "green"], planned: ["Planificada", "blue"], rejected: ["Rechazada", "red"], done: ["Realizada", "slate"],
};

export default async function Requests({ params }: { params: Promise<{ slug: string }> }) {
  const { slug } = await params;
  const ctx = await getTenantContext(slug);
  const supabase = await createClient();
  const [{ data: reqs }, { data: votes }, { data: global }] = await Promise.all([
    supabase.from("course_requests").select("id, title, reason, status, response, requested_by, created_at").eq("tenant_id", ctx.tenant.id).order("created_at", { ascending: false }),
    supabase.from("course_request_votes").select("request_id, user_id").eq("tenant_id", ctx.tenant.id),
    supabase.from("courses").select("id, code, title").is("tenant_id", null).eq("status", "published").order("code"),
  ]);
  const count = (id: string) => (votes ?? []).filter((v) => v.request_id === id).length + 1;
  const mine = (id: string) => (votes ?? []).some((v) => v.request_id === id && v.user_id === ctx.userId);
  const list = [...(reqs ?? [])].sort((a, b) => {
    const open = (s: string) => (["pending", "approved", "planned"].includes(s) ? 0 : 1);
    return open(a.status) - open(b.status) || count(b.id) - count(a.id);
  });
  const manage = ctx.can("enrollments.manage");
  return (
    <div className="grid gap-6 lg:grid-cols-[1fr_2fr]">
      <Card className="self-start"><CardHeader><CardTitle>Sugerir un curso</CardTitle><CardDescription>Sus sugerencias ayudan a planificar la capacitación de la empresa.</CardDescription></CardHeader>
        <CardContent><RequestForm slug={slug} catalog={(global ?? []).map((c) => ({ id: c.id, label: `${c.code} · ${c.title}` }))} /></CardContent></Card>
      <Card><CardHeader><CardTitle>Cursos solicitados</CardTitle><CardDescription>Ordenados por cantidad de apoyos. {manage ? "Usted puede responder y cambiar el estado." : "Apoye las sugerencias que también le interesan."}</CardDescription></CardHeader>
        <CardContent>
          {list.length === 0 ? <p className="text-sm text-slate-500">Todavía no hay sugerencias. ¡Sea el primero!</p> : (
            <ul className="divide-y divide-slate-100 dark:divide-slate-800">
              {list.map((r) => (
                <li key={r.id} className="space-y-2 py-3">
                  <div className="flex flex-wrap items-start justify-between gap-2">
                    <div><p className="font-medium">{r.title}</p>{r.reason && <p className="text-sm text-slate-600 dark:text-slate-400">{r.reason}</p>}
                      <p className="text-xs text-slate-500">{fmtDate(r.created_at)}</p></div>
                    <div className="flex items-center gap-2"><Badge tone={STATUS[r.status][1]}>{STATUS[r.status][0]}</Badge>
                      <VoteButton slug={slug} id={r.id} voted={mine(r.id)} count={count(r.id)} own={r.requested_by === ctx.userId} /></div>
                  </div>
                  {r.response && !manage && <p className="rounded bg-slate-50 p-2 text-sm dark:bg-slate-800/50"><b>Respuesta:</b> {r.response}</p>}
                  {manage && <RespondForm slug={slug} id={r.id} status={r.status} response={r.response} />}
                </li>
              ))}
            </ul>
          )}
        </CardContent></Card>
    </div>
  );
}
