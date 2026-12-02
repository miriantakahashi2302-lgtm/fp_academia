"use client";
import { useActionState, useState, useTransition } from "react";
import { Button } from "@/components/ui/button";
import { Input, Label, Select } from "@/components/ui/input";
import { createRequest, respondRequest, toggleVote, type ReqState } from "@/lib/requests/actions";

export function RequestForm({ slug, catalog }: { slug: string; catalog: { id: string; label: string }[] }) {
  const [s, a, p] = useActionState<ReqState, FormData>(createRequest, {});
  const [mode, setMode] = useState(catalog.length ? "catalogo" : "nuevo");
  return (
    <form action={a} className="space-y-3">
      <input type="hidden" name="slug" value={slug} />
      {catalog.length > 0 && (
        <div className="flex gap-4 text-sm">
          <label className="flex items-center gap-1.5"><input type="radio" checked={mode === "catalogo"} onChange={() => setMode("catalogo")} /> Un curso de la biblioteca</label>
          <label className="flex items-center gap-1.5"><input type="radio" checked={mode === "nuevo"} onChange={() => setMode("nuevo")} /> Otro tema</label>
        </div>
      )}
      {mode === "catalogo" ? (
        <div className="space-y-1"><Label>Curso</Label><Select name="course_id">{catalog.map((c) => <option key={c.id} value={c.id}>{c.label}</option>)}</Select></div>
      ) : (
        <div className="space-y-1"><Label>¿Qué le gustaría aprender?</Label><Input name="title" placeholder="Ej.: Excel avanzado para reportes" maxLength={200} /></div>
      )}
      <div className="space-y-1"><Label>¿Para qué lo necesita? (opcional)</Label><Input name="reason" maxLength={1000} /></div>
      {s.error && <p role="alert" className="text-sm text-red-600">{s.error}</p>}{s.ok && <p className="text-sm text-emerald-700">{s.ok}</p>}
      <Button disabled={p}>Enviar sugerencia</Button>
    </form>
  );
}

export function VoteButton({ slug, id, voted, count, own }: { slug: string; id: string; voted: boolean; count: number; own: boolean }) {
  const [pending, start] = useTransition();
  if (own) return <span className="text-sm text-slate-500">{count} apoyos</span>;
  return (
    <Button size="sm" variant={voted ? "default" : "outline"} disabled={pending} onClick={() => start(async () => { await toggleVote(slug, id, !voted); })}>
      👍 {count} {voted ? "· Apoyado" : "· Apoyar"}
    </Button>
  );
}

export function RespondForm({ slug, id, status, response }: { slug: string; id: string; status: string; response: string | null }) {
  const [pending, start] = useTransition();
  const [st, setSt] = useState(status);
  const [txt, setTxt] = useState(response ?? "");
  const [msg, setMsg] = useState("");
  return (
    <div className="flex flex-wrap items-center gap-2">
      <Select value={st} onChange={(e) => setSt(e.target.value)} className="h-8 w-36">
        <option value="pending">Pendiente</option><option value="approved">Aprobada</option><option value="planned">Planificada</option><option value="rejected">Rechazada</option><option value="done">Realizada</option>
      </Select>
      <Input value={txt} onChange={(e) => setTxt(e.target.value)} placeholder="Respuesta visible para todos" className="h-8 min-w-48 flex-1" />
      <Button size="sm" disabled={pending} onClick={() => start(async () => { const r = await respondRequest(slug, id, st, txt); setMsg(r.error ?? "Guardado"); })}>Guardar</Button>
      {msg && <span className="text-xs">{msg}</span>}
    </div>
  );
}
