import "server-only";

export type Email = { to: string; subject: string; html: string; text: string };

/**
 * Envío de correos transaccionales. Proveedor por defecto: Resend (API HTTP).
 * Sin RESEND_API_KEY, los correos se registran en consola (desarrollo).
 */
export async function sendEmail(mail: Email): Promise<{ id?: string; skipped?: boolean }> {
  const key = process.env.RESEND_API_KEY;
  const from = process.env.EMAIL_FROM ?? "FP Academia <no-responder@example.com>";
  if (!key) {
    console.info("[email:dev]", mail.to, mail.subject);
    return { skipped: true };
  }
  const res = await fetch("https://api.resend.com/emails", {
    method: "POST",
    headers: { authorization: `Bearer ${key}`, "content-type": "application/json" },
    body: JSON.stringify({ from, to: [mail.to], subject: mail.subject, html: mail.html, text: mail.text }),
  });
  if (!res.ok) throw new Error(`Error de envío de correo: ${res.status}`);
  return (await res.json()) as { id: string };
}

const escape = (s: string) => s.replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);

export function courseReminderEmail(p: { name: string; course: string; dueDate: string; url: string; company: string }): Omit<Email, "to"> {
  return {
    subject: `Recordatorio: ${p.course} vence el ${p.dueDate}`,
    text: `Hola ${p.name}:\n\nTiene pendiente el curso "${p.course}" asignado por ${p.company}. Fecha límite: ${p.dueDate}.\nIngrese aquí: ${p.url}\n\nFP Academia Corporativa`,
    html: `<p>Hola ${escape(p.name)}:</p><p>Tiene pendiente el curso <strong>${escape(p.course)}</strong> asignado por ${escape(p.company)}. Fecha límite: <strong>${escape(p.dueDate)}</strong>.</p><p><a href="${escape(p.url)}">Continuar el curso</a></p><p style="color:#666">FP Academia Corporativa · Transformamos el conocimiento en resultados.</p>`,
  };
}
