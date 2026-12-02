"use server";
import { redirect } from "next/navigation";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { syntheticEmail } from "@/lib/auth/synthetic-email";

export type LoginState = { error?: string };

const safeNext = (n: FormDataEntryValue | null, fallback: string) => {
  const s = typeof n === "string" ? n : "";
  return s.startsWith("/") && !s.startsWith("//") ? s : fallback;
};

const GENERIC = "Credenciales inválidas o cuenta inactiva.";

/** Acceso con correo y contraseña. */
export async function loginWithPassword(_: LoginState, form: FormData): Promise<LoginState> {
  const parsed = z.object({ email: z.string().email(), password: z.string().min(8) }).safeParse({
    email: form.get("email"), password: form.get("password"),
  });
  if (!parsed.success) return { error: GENERIC };
  const supabase = await createClient();
  const { error } = await supabase.auth.signInWithPassword(parsed.data);
  if (error) return { error: GENERIC };
  redirect(safeNext(form.get("next"), "/mis-empresas"));
}

/**
 * Acceso alternativo para funcionarios sin correo: documento + código de acceso.
 * El documento se resuelve a un correo técnico interno no entregable y la
 * verificación del código la realiza Supabase Auth (hash + límites de intentos).
 */
export async function loginWithDocument(_: LoginState, form: FormData): Promise<LoginState> {
  const parsed = z.object({
    slug: z.string().regex(/^[a-z0-9-]{3,50}$/),
    document: z.string().trim().min(3).max(30).regex(/^[A-Za-z0-9.\-]+$/),
    code: z.string().min(8).max(64),
  }).safeParse({ slug: form.get("slug"), document: form.get("document"), code: form.get("code") });
  if (!parsed.success) return { error: GENERIC };
  const admin = createAdminClient();
  const { data: tenant } = await admin.from("tenants").select("id").eq("slug", parsed.data.slug).maybeSingle();
  if (!tenant) return { error: GENERIC };
  const supabase = await createClient();
  const { error } = await supabase.auth.signInWithPassword({
    email: syntheticEmail(tenant.id, parsed.data.document),
    password: parsed.data.code,
  });
  if (error) return { error: GENERIC };
  redirect(safeNext(form.get("next"), `/empresa/${parsed.data.slug}`));
}
