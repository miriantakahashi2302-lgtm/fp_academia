export const dynamic = "force-dynamic";
export function GET() {
  return Response.json({ status: "ok", service: "fp-academia-corporativa", time: new Date().toISOString() });
}
