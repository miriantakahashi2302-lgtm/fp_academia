"use server";
import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireCapability } from "@/lib/auth/session";
import { createClient } from "@/lib/supabase/server";
import { createAdminClient } from "@/lib/supabase/admin";
import { generateAccessCode, syntheticEmail } from "@/lib/auth/synthetic-email";
import { parseEmployeeCsv, type EmployeeRow } from "./import";
import { publicEnv } from "@/lib/env";

export type ActionState = { error?: string; ok?: string; accessCode?: string; report?: { line: number; status: "creado" | "actualizado" | "error"; detail?: string }[] };

const friendly = (msg: string) =>
  msg.includes("PLAN_USER_LIMIT") || msg.includes("límite de usuarios") ? "Se alcanzó el límite de usuarios del plan contratado."
  : msg.includes("employees_tenant_id_document_id_key") ? "Ya existe un funcionario con ese documento."
  : msg.includes("employees_tenant_id_internal_code_key") ? "Ya existe un funcionario con ese código interno."
  : "No se pudo guardar el registro.";

/** Resuelve (o crea) sucursal, departamento, sector y cargo por nombre dentro de la empresa. */
async function resolveOrg(supabase: Awaited<ReturnType<typeof createClient>>, tenantId: string, row: Pick<EmployeeRow, "sucursal" | "departamento" | "sector" | "cargo">) {
  const pick = async (table: "branches" | "departments" | "sectors" | "positions", name?: string | null) => {
    if (!name) return null;
    const { data } = await supabase.from(table).select("id").eq("tenant_id", tenantId).ilike("name", name).maybeSingle();
    if (data) return data.id as string;
    const { data: created, error } = await supabase.from(table).insert({ tenant_id: tenantId, name }).select("id").single();
    if (error) throw new Error(error.message);
    return created.id as string;
  };
  return {
    branch_id: await pick("branches", row.sucursal),
    department_id: await pick("departments", row.departamento),
    sector_id: await pick("sectors", row.sector),
    position_id: await pick("positions", row.cargo),
  };
}

/**
 * Crea la cuenta de acceso del funcionario y la membresía 'learner'.
 * - Con correo: invitación por correo (Supabase Auth).
 * - Sin correo: cuenta con correo técnico no entregable y código de acceso que se muestra UNA vez.
 * Usa service_role solo después de que el llamador fue autorizado (employees.manage) y
 * de que el funcionario fue creado bajo RLS en SU empresa.
 */
async function provisionAccess(tenantId: string, slug: string, employeeId: string, email: string | null, document: string) {
  const admin = createAdminClient();
  let userId: string;
  let accessCode: string | undefined;
  if (email) {
    const { data, error } = await admin.auth.admin.inviteUserByEmail(email, { redirectTo: `${publicEnv.NEXT_PUBLIC_APP_URL}/empresa/${slug}` });
    if (error && !/already/i.test(error.message)) throw new Error("No se pudo enviar la invitación");
    const existingId = data?.user?.id ?? (await admin.from("profiles").select("id").eq("email", email).maybeSingle()).data?.id;
    if (!existingId) throw new Error("No se pudo vincular la cuenta del funcionario");
    userId = existingId;
  } else {
    accessCode = generateAccessCode(10);
    const { data, error } = await admin.auth.admin.createUser({ email: syntheticEmail(tenantId, document), password: accessCode, email_confirm: true });
    if (error) throw new Error("No se pudo crear el acceso del funcionario");
    userId = data.user.id;
  }
  await admin.from("employees").update({ user_id: userId, login_without_email: !email }).eq("id", employeeId).eq("tenant_id", tenantId);
  await admin.from("memberships").upsert({ tenant_id: tenantId, user_id: userId, role: "learner" }, { onConflict: "tenant_id,user_id,role" });
  return accessCode;
}

const employeeForm = z.object({
  slug: z.string(),
  internal_code: z.string().trim().min(1).max(40),
  first_name: z.string().trim().min(1).max(120),
  last_name: z.string().trim().min(1).max(120),
  document_id: z.string().trim().min(3).max(30).regex(/^[A-Za-z0-9.\-]+$/),
  email: z.string().trim().email().or(z.literal("")).transform((v) => v || null),
  phone: z.string().trim().max(30).optional().transform((v) => v || null),
  hire_date: z.string().regex(/^\d{4}-\d{2}-\d{2}$/).or(z.literal("")).optional().transform((v) => v || null),
  sector: z.string().trim().max(120).optional(),
  cargo: z.string().trim().max(120).optional(),
  invite: z.literal("on").optional(),
});

export async function createEmployee(_: ActionState, form: FormData): Promise<ActionState> {
  const p = employeeForm.safeParse(Object.fromEntries(form));
  if (!p.success) return { error: "Revise los datos: " + p.error.issues.map((i) => String(i.path[0])).join(", ") };
  const ctx = await requireCapability(p.data.slug, "employees.manage");
  const supabase = await createClient();
  try {
    const org = await resolveOrg(supabase, ctx.tenant.id, { sector: p.data.sector, cargo: p.data.cargo });
    const { data, error } = await supabase.from("employees").insert({
      tenant_id: ctx.tenant.id, internal_code: p.data.internal_code, first_name: p.data.first_name, last_name: p.data.last_name,
      document_id: p.data.document_id, email: p.data.email, phone: p.data.phone, hire_date: p.data.hire_date, ...org,
    }).select("id").single();
    if (error) return { error: friendly(error.message) };
    let accessCode: string | undefined;
    if (p.data.invite) accessCode = await provisionAccess(ctx.tenant.id, ctx.tenant.slug, data.id, p.data.email, p.data.document_id);
    revalidatePath(`/empresa/${ctx.tenant.slug}/funcionarios`);
    return { ok: p.data.email && p.data.invite ? "Funcionario creado e invitación enviada." : "Funcionario creado.", accessCode };
  } catch (e) {
    return { error: e instanceof Error ? friendly(e.message) : "Error inesperado" };
  }
}

/** Valida el CSV (sin escribir) o lo importa si confirm=1. Inserta o actualiza por documento. */
export async function importEmployees(_: ActionState, form: FormData): Promise<ActionState> {
  const slug = String(form.get("slug") ?? "");
  const ctx = await requireCapability(slug, "employees.manage");
  const file = form.get("file");
  if (!(file instanceof File) || file.size === 0) return { error: "Seleccione un archivo CSV." };
  if (file.size > 2 * 1024 * 1024) return { error: "El archivo supera 2 MB." };
  const { rows, headerErrors } = parseEmployeeCsv(await file.text());
  if (headerErrors.length) return { error: headerErrors.join(" ") };
  const invalid = rows.filter((r) => !r.ok);
  if (form.get("confirm") !== "1" || invalid.length) {
    return {
      ok: invalid.length ? undefined : `Archivo válido: ${rows.length} filas listas para importar.`,
      error: invalid.length ? `Se encontraron ${invalid.length} filas con errores. Corrija el archivo y vuelva a validar.` : undefined,
      report: rows.map((r) => (r.ok ? { line: r.line, status: "creado" as const, detail: "válida" } : { line: r.line, status: "error" as const, detail: r.errors.join("; ") })),
    };
  }
  const supabase = await createClient();
  const report: NonNullable<ActionState["report"]> = [];
  const supervisors: { id: string; doc: string }[] = [];
  for (const r of rows) {
    if (!r.ok) continue;
    const d = r.data;
    try {
      const org = await resolveOrg(supabase, ctx.tenant.id, d);
      const values = { tenant_id: ctx.tenant.id, internal_code: d.codigo_interno, first_name: d.nombres, last_name: d.apellidos,
        document_id: d.documento, email: d.correo ?? null, phone: d.telefono ?? null, hire_date: d.fecha_ingreso ?? null, ...org };
      const { data: existing } = await supabase.from("employees").select("id").eq("tenant_id", ctx.tenant.id).eq("document_id", d.documento).maybeSingle();
      const res = existing
        ? await supabase.from("employees").update(values).eq("id", existing.id).select("id").single()
        : await supabase.from("employees").insert(values).select("id").single();
      if (res.error) { report.push({ line: r.line, status: "error", detail: friendly(res.error.message) }); continue; }
      if (d.documento_supervisor) supervisors.push({ id: res.data.id, doc: d.documento_supervisor });
      report.push({ line: r.line, status: existing ? "actualizado" : "creado" });
    } catch (e) {
      report.push({ line: r.line, status: "error", detail: e instanceof Error ? friendly(e.message) : "Error" });
    }
  }
  for (const s of supervisors) {
    const { data: sup } = await supabase.from("employees").select("id").eq("tenant_id", ctx.tenant.id).eq("document_id", s.doc).maybeSingle();
    if (sup) await supabase.from("employees").update({ supervisor_id: sup.id }).eq("id", s.id);
  }
  revalidatePath(`/empresa/${slug}/funcionarios`);
  const okCount = report.filter((r) => r.status !== "error").length;
  return { ok: `Importación finalizada: ${okCount} de ${rows.length} filas procesadas.`, report };
}

export async function setEmployeeStatus(slug: string, employeeId: string, status: "active" | "inactive" | "terminated") {
  const ctx = await requireCapability(slug, "employees.manage");
  z.string().uuid().parse(employeeId);
  const supabase = await createClient();
  const { error } = await supabase.from("employees")
    .update({ status, termination_date: status === "terminated" ? new Date().toISOString().slice(0, 10) : null })
    .eq("id", employeeId).eq("tenant_id", ctx.tenant.id);
  if (error) return { error: friendly(error.message) };
  // Desactivar o reactivar el acceso del funcionario a la plataforma.
  const { data: emp } = await supabase.from("employees").select("user_id").eq("id", employeeId).single();
  if (emp?.user_id) await supabase.from("memberships").update({ is_active: status === "active" }).eq("tenant_id", ctx.tenant.id).eq("user_id", emp.user_id).eq("role", "learner");
  revalidatePath(`/empresa/${slug}/funcionarios`);
  return { ok: true };
}

/** Regenera el código de acceso para funcionarios sin correo. Se muestra una sola vez. */
export async function resetAccessCode(slug: string, employeeId: string): Promise<{ error?: string; code?: string }> {
  const ctx = await requireCapability(slug, "employees.manage");
  const supabase = await createClient();
  const { data: emp } = await supabase.from("employees").select("id, user_id, document_id, login_without_email").eq("id", employeeId).eq("tenant_id", ctx.tenant.id).maybeSingle();
  if (!emp) return { error: "Funcionario no encontrado" };
  if (!emp.login_without_email || !emp.user_id) return { error: "Este funcionario no usa acceso por código." };
  const code = generateAccessCode(10);
  const { error } = await createAdminClient().auth.admin.updateUserById(emp.user_id, { password: code });
  if (error) return { error: "No se pudo regenerar el código" };
  return { code };
}
