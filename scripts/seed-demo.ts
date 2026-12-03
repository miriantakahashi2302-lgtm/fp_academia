/**
 * Carga datos de DEMOSTRACIÓN en un Supabase (local o de pruebas) usando la API oficial.
 * NO usar en producción. Requiere NEXT_PUBLIC_SUPABASE_URL y SUPABASE_SERVICE_ROLE_KEY.
 * Uso: npx tsx --env-file=.env.local scripts/seed-demo.ts
 * Contraseña de todos los usuarios demo: variable DEMO_PASSWORD (por defecto Demo-2026!).
 */
import { createClient } from "@supabase/supabase-js";
import { syntheticEmail } from "../src/lib/auth/synthetic-email";

const url = process.env.NEXT_PUBLIC_SUPABASE_URL!;
const key = process.env.SUPABASE_SERVICE_ROLE_KEY!;
if (!url || !key) throw new Error("Faltan NEXT_PUBLIC_SUPABASE_URL o SUPABASE_SERVICE_ROLE_KEY");
if (/supabase\.co/.test(url) && !process.env.ALLOW_REMOTE_DEMO) throw new Error("Proyecto remoto: defina ALLOW_REMOTE_DEMO=1 si es un entorno de pruebas");
const PASS = process.env.DEMO_PASSWORD ?? "Demo-2026!";
const db = createClient(url, key, { auth: { persistSession: false } });

async function user(email: string, name: string, password = PASS) {
  const { data, error } = await db.auth.admin.createUser({ email, password, email_confirm: true, user_metadata: { full_name: name } });
  if (error && !/already/i.test(error.message)) throw error;
  if (data?.user) return data.user.id;
  const { data: list } = await db.auth.admin.listUsers({ perPage: 1000 });
  return list.users.find((u) => u.email === email)!.id;
}
const one = async <T>(p: PromiseLike<{ data: T | null; error: { message: string } | null }>) => {
  const { data, error } = await p; if (error) throw new Error(error.message); return data as T;
};

(async () => {
  const superId = await user("superadmin@fusion.demo", "Superadmin Fusión");
  await db.from("platform_admins").upsert({ user_id: superId });

  // Publicar los cursos globales no regulatorios para la demo (los regulatorios quedan en revisión).
  await one(db.from("courses").update({ status: "published" }).is("tenant_id", null).eq("is_regulatory", false).select("id"));

  const plan = await one(db.from("plans").select("id").eq("code", "profesional").single()) as { id: string };
  const mkTenant = async (slug: string, trade: string, legal: string, color: string) =>
    (await one(db.from("tenants").upsert({ slug, trade_name: trade, legal_name: legal, tax_id: "80000000-1", country: "PY", plan_id: plan.id,
      subscription_status: "active", current_period_end: new Date(Date.now() + 20 * 864e5).toISOString(), primary_color: color,
      certificate_settings: { signer_name: "Lic. Ana Benítez", signer_title: "Gerente de RRHH", validity_months: null, show_score: true } },
      { onConflict: "slug" }).select("id").single()) as { id: string }).id;
  const A = await mkTenant("industrias-demo", "Industrias Demo", "Industrias Demo S.A.", "#0B3D91");
  const B = await mkTenant("comercial-ejemplo", "Comercial Ejemplo", "Comercial Ejemplo S.R.L.", "#7A1F5C");

  const member = (t: string, u: string, role: string) => db.from("memberships").upsert({ tenant_id: t, user_id: u, role }, { onConflict: "tenant_id,user_id,role" });
  const adminA = await user("admin@industrias.demo", "Laura Gómez"); await member(A, adminA, "company_admin");
  const hrA = await user("rrhh@industrias.demo", "Carlos Duarte"); await member(A, hrA, "hr_manager");
  const supA = await user("supervisor@industrias.demo", "Marta Villalba"); await member(A, supA, "supervisor");
  const adminB = await user("admin@comercial.demo", "Jorge Ríos"); await member(B, adminB, "company_admin");

  const sec = async (t: string, name: string) => (await one(db.from("sectors").upsert({ tenant_id: t, name }, { onConflict: "tenant_id,name" }).select("id").single()) as { id: string }).id;
  const sV = await sec(A, "Ventas"), sL = await sec(A, "Logística"), sP = await sec(A, "Producción");
  const emp = async (t: string, code: string, first: string, last: string, doc: string, sector: string, uid: string | null, email: string | null, sup: string | null = null) =>
    (await one(db.from("employees").upsert({ tenant_id: t, internal_code: code, first_name: first, last_name: last, document_id: doc,
      sector_id: sector, user_id: uid, email, supervisor_id: sup, hire_date: "2025-03-01", login_without_email: !email && !!uid },
      { onConflict: "tenant_id,document_id" }).select("id").single()) as { id: string }).id;

  const eSup = await emp(A, "E-001", "Marta", "Villalba", "1111111", sV, supA, "supervisor@industrias.demo");
  const u1 = await user("pedro@industrias.demo", "Pedro Benítez"); await member(A, u1, "learner");
  const e1 = await emp(A, "E-002", "Pedro", "Benítez", "2222222", sV, u1, "pedro@industrias.demo", eSup);
  // Funcionario SIN correo: accede con documento + código de acceso.
  const u2 = await user(syntheticEmail(A, "3333333"), "Rosa Cáceres", "ROSA2026CODE"); await member(A, u2, "learner");
  const e2 = await emp(A, "E-003", "Rosa", "Cáceres", "3333333", sP, u2, null);
  const e3 = await emp(A, "E-004", "Luis", "Ortiz", "4444444", sL, null, null);
  const e4 = await emp(A, "E-005", "Ana", "Fernández", "5555555", sV, null, null, eSup);
  const eB = await emp(B, "C-001", "Sofía", "Méndez", "9999999", await sec(B, "Atención"), null, null);

  const courses = await one(db.from("courses").select("id, code").is("tenant_id", null).in("code", ["CS-001", "CS-002", "CA-001", "HB-001", "IA-001"])) as { id: string; code: string }[];
  const c = Object.fromEntries(courses.map((x) => [x.code, x.id]));
  for (const id of Object.values(c)) await db.from("tenant_courses").upsert({ tenant_id: A, course_id: id });
  await db.from("tenant_courses").upsert({ tenant_id: B, course_id: c["HB-001"] });

  const day = (n: number) => new Date(Date.now() + n * 864e5).toISOString().slice(0, 10);
  const enr = [
    [e1, "CS-001", day(10)], [e2, "CS-001", day(5)], [e3, "CS-001", day(-3)], [e4, "CS-001", day(15)], [eSup, "CS-001", day(20)],
    [e1, "CA-001", day(30)], [e2, "CA-001", day(-1)], [e3, "HB-001", day(12)], [e4, "IA-001", day(25)],
  ] as const;
  for (const [employee_id, code, due_date] of enr) {
    const { data: ex } = await db.from("enrollments").select("id").eq("employee_id", employee_id).eq("course_id", c[code]).maybeSingle();
    if (!ex) await one(db.from("enrollments").insert({ tenant_id: A, employee_id, course_id: c[code], due_date }).select("id"));
  }
  await db.from("enrollments").insert({ tenant_id: B, employee_id: eB, course_id: c["HB-001"], due_date: day(10) });
  const { data: req } = await db.from("course_requests").select("id").eq("tenant_id", A).limit(1);
  if (!req?.length) await db.from("course_requests").insert({ tenant_id: A, requested_by: u1, title: "Excel para reportes de ventas", reason: "Armamos reportes semanales a mano" });
  console.log(JSON.stringify({ tenantA: A, tenantB: B, password: "(DEMO_PASSWORD)", noEmailLogin: { slug: "industrias-demo", document: "3333333", code: "ROSA2026CODE" } }));
})().catch((e) => { console.error(e); process.exit(1); });
