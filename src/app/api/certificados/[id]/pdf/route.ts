import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
import { renderCertificatePdf } from "@/lib/certificates/pdf";
import { publicEnv } from "@/lib/env";

export const runtime = "nodejs";

type Snap = { employee_name: string; employee_document?: string; course_title: string; course_code: string; course_version?: string;
  duration_minutes?: number; tenant_name: string; primary_color?: string; signer_name?: string; signer_title?: string; show_score?: boolean };

/** Descarga del certificado. La lectura pasa por RLS: solo el titular, su cadena de supervisión, RRHH/admin o auditor. */
export async function GET(_req: Request, { params }: { params: Promise<{ id: string }> }) {
  const { id } = await params;
  if (!z.string().uuid().safeParse(id).success) return new Response("No encontrado", { status: 404 });
  const supabase = await createClient();
  const { data: c } = await supabase.from("certificates")
    .select("verification_code, score, issued_at, expires_at, revoked_at, snapshot").eq("id", id).maybeSingle();
  if (!c) return new Response("No encontrado", { status: 404 });
  if (c.revoked_at) return new Response("Certificado revocado", { status: 410 });
  const s = c.snapshot as Snap;
  const pdf = await renderCertificatePdf({
    verificationCode: c.verification_code, holderName: s.employee_name, holderDocument: s.employee_document,
    courseTitle: s.course_title, courseCode: s.course_code, courseVersion: s.course_version, durationMinutes: s.duration_minutes,
    issuerName: s.tenant_name, issuedAt: new Date(c.issued_at), expiresAt: c.expires_at ? new Date(c.expires_at) : null,
    score: c.score, showScore: s.show_score, signerName: s.signer_name, signerTitle: s.signer_title, primaryColor: s.primary_color,
    verifyBaseUrl: publicEnv.NEXT_PUBLIC_APP_URL,
  });
  return new Response(Buffer.from(pdf), {
    headers: {
      "content-type": "application/pdf",
      "content-disposition": `attachment; filename="certificado-${s.course_code}-${c.verification_code}.pdf"`,
      "cache-control": "private, no-store",
    },
  });
}
