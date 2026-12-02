import { timingSafeEqual } from "node:crypto";
import { createAdminClient } from "@/lib/supabase/admin";
import { courseReminderEmail, sendEmail } from "@/lib/email";
import { publicEnv } from "@/lib/env";

export const runtime = "nodejs";
export const dynamic = "force-dynamic";

function authorized(req: Request) {
  const secret = process.env.CRON_SECRET;
  const got = req.headers.get("authorization") ?? "";
  const want = `Bearer ${secret}`;
  return !!secret && got.length === want.length && timingSafeEqual(Buffer.from(got), Buffer.from(want));
}

type Row = {
  id: string; tenant_id: string; due_date: string;
  employees: { first_name: string; email: string | null; user_id: string | null } | null;
  courses: { id: string; title: string } | null;
  tenants: { slug: string; trade_name: string; notification_settings: { reminder_days_before_due?: number[] } } | null;
};

/**
 * Tarea programada diaria (Vercel Cron u otro planificador):
 *  - Recordatorios N días antes del vencimiento (configurable por empresa).
 *  - Notificación en plataforma + correo cuando el funcionario tiene correo.
 * Idempotente por día: no repite una notificación del mismo tipo y curso en el día.
 */
export async function GET(req: Request) {
  if (!authorized(req)) return new Response("No autorizado", { status: 401 });
  const db = createAdminClient();
  // 1) Vigencia de suscripciones: vencidas → pago pendiente → suspendidas tras la gracia del plan.
  const { data: subs } = await db.rpc("refresh_subscription_states");
  const today = new Date();
  const horizon = new Date(today.getTime() + 30 * 864e5).toISOString().slice(0, 10);
  const { data, error } = await db.from("enrollments")
    .select("id, tenant_id, due_date, employees(first_name, email, user_id), courses(id, title), tenants(slug, trade_name, notification_settings, subscription_status)")
    .in("status", ["assigned", "in_progress"]).not("due_date", "is", null).lte("due_date", horizon).limit(5000);
  if (error) return Response.json({ error: "consulta fallida" }, { status: 500 });

  let notified = 0, emailed = 0;
  const dayStart = new Date(today.toISOString().slice(0, 10)).toISOString();
  for (const r of (data ?? []) as unknown as Row[]) {
    if (!r.employees?.user_id || !r.courses || !r.tenants) continue;
    const daysLeft = Math.ceil((new Date(r.due_date).getTime() - today.getTime()) / 864e5);
    const plan = r.tenants.notification_settings?.reminder_days_before_due ?? [7, 1];
    const kind = daysLeft < 0 ? "course_overdue" : plan.includes(daysLeft) ? "course_due_soon" : null;
    if (!kind || (kind === "course_overdue" && daysLeft % 7 !== -1)) continue; // vencidos: recordatorio semanal
    const link = `/empresa/${r.tenants.slug}/curso/${r.courses.id}`;
    const { count } = await db.from("notifications").select("id", { count: "exact", head: true })
      .eq("user_id", r.employees.user_id).eq("kind", kind).eq("link", link).gte("created_at", dayStart);
    if (count) continue;
    await db.from("notifications").insert({
      tenant_id: r.tenant_id, user_id: r.employees.user_id, kind, link,
      title: kind === "course_overdue" ? `Curso vencido: ${r.courses.title}` : `El curso ${r.courses.title} vence en ${daysLeft} día(s)`,
    });
    notified++;
    if (r.employees.email) {
      try {
        await sendEmail({ to: r.employees.email, ...courseReminderEmail({ name: r.employees.first_name, course: r.courses.title, dueDate: r.due_date, url: `${publicEnv.NEXT_PUBLIC_APP_URL}${link}`, company: r.tenants.trade_name }) });
        emailed++;
      } catch { /* se reintenta en la próxima ejecución */ }
    }
  }
  return Response.json({ ok: true, subscriptions: subs, notified, emailed });
}
