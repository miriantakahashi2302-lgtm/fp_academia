import type { Metadata } from "next";
import { createClient } from "@/lib/supabase/server";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Badge } from "@/components/ui/badge";
import { fmtDate } from "@/lib/utils";

export const metadata: Metadata = { title: "Verificación de certificado", robots: { index: false } };

type V = { valid: boolean; status?: string; holder?: string; course?: string; course_code?: string; issuer?: string; issued_at?: string; expires_at?: string | null };

export default async function Verify({ params }: { params: Promise<{ code: string }> }) {
  const { code } = await params;
  const clean = code.replace(/[^0-9A-Fa-f]/g, "").slice(0, 32);
  const supabase = await createClient();
  const { data } = await supabase.rpc("verify_certificate", { p_code: clean });
  const v = (data ?? { valid: false }) as V;
  return (
    <main className="flex min-h-screen items-center justify-center px-4">
      <Card className="w-full max-w-lg">
        <CardHeader><CardTitle className="text-xl">Verificación de certificado</CardTitle></CardHeader>
        <CardContent className="space-y-3 text-sm">
          <p className="font-mono text-slate-500">Código: {clean.toUpperCase()}</p>
          {!v.status ? (
            <p className="rounded bg-red-50 p-3 text-red-800">No existe un certificado con este código.</p>
          ) : (
            <>
              <Badge tone={v.valid ? "green" : "red"}>{v.status === "vigente" ? "Certificado vigente" : v.status === "vencido" ? "Certificado vencido" : "Certificado revocado"}</Badge>
              <dl className="grid grid-cols-[auto_1fr] gap-x-4 gap-y-2">
                <dt className="text-slate-500">Titular</dt><dd className="font-medium">{v.holder}</dd>
                <dt className="text-slate-500">Curso</dt><dd>{v.course_code} · {v.course}</dd>
                <dt className="text-slate-500">Emitido por</dt><dd>{v.issuer}</dd>
                <dt className="text-slate-500">Fecha</dt><dd>{fmtDate(v.issued_at)}</dd>
                {v.expires_at && (<><dt className="text-slate-500">Vence</dt><dd>{fmtDate(v.expires_at)}</dd></>)}
              </dl>
            </>
          )}
          <p className="pt-2 text-xs text-slate-400">Verificación provista por FP Academia Corporativa · Fusión Profesional</p>
        </CardContent>
      </Card>
    </main>
  );
}
