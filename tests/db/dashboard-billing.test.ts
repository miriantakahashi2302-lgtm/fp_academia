import { afterAll, beforeAll, describe, expect, it } from "vitest";
import type { Client } from "pg";
import { asUser, createTestDb } from "./helpers";

/** Panel de indicadores, solicitudes de cursos, pagos y vigencia de suscripciones. */
let db: Client;
let drop: () => Promise<void>;
const ids: Record<string, string> = {};

const q1 = async (sql: string, p: unknown[] = []) => (await db.query(sql, p)).rows[0];

beforeAll(async () => {
  ({ db, drop } = await createTestDb());
  ids.plan = (await q1("insert into plans(code,name,max_users,max_storage_mb,price_monthly,price_yearly,grace_days) values ('p','P',50,100,350000,3500000,5) returning id")).id;
  for (const s of ["a", "b"]) {
    ids[s] = (await q1("insert into tenants(slug,legal_name,trade_name,plan_id,subscription_status) values ($1,$1,$1,$2,'active') returning id", [`emp-${s}`, ids.plan])).id;
  }
  for (const u of ["super", "adminA", "hrA", "supA", "l1", "l2", "l3", "adminB"]) {
    ids[u] = (await q1("insert into auth.users(email) values ($1) returning id", [`${u}@t.local`])).id;
  }
  await db.query("insert into platform_admins values ($1)", [ids.super]);
  const m = (t: string, u: string, r: string) => db.query("insert into memberships(tenant_id,user_id,role) values ($1,$2,$3)", [ids[t], ids[u], r]);
  await m("a", "adminA", "company_admin"); await m("a", "hrA", "hr_manager"); await m("a", "supA", "supervisor");
  for (const l of ["l1", "l2", "l3"]) await m("a", l, "learner");
  await m("b", "adminB", "company_admin");

  ids.secV = (await q1("insert into sectors(tenant_id,name) values ($1,'Ventas') returning id", [ids.a])).id;
  ids.secL = (await q1("insert into sectors(tenant_id,name) values ($1,'Logística') returning id", [ids.a])).id;
  const emp = async (code: string, u: string | null, sec: string, sup: string | null = null) =>
    (await q1("insert into employees(tenant_id,internal_code,first_name,last_name,document_id,user_id,sector_id,supervisor_id) values ($1,$2,$2,'X',$2,$3,$4,$5) returning id",
      [ids.a, code, u ? ids[u] : null, sec, sup])).id as string;
  ids.eSup = await emp("SUP", "supA", ids.secV);
  ids.e1 = await emp("E1", "l1", ids.secV, ids.eSup);
  ids.e2 = await emp("E2", "l2", ids.secL);
  ids.e3 = await emp("E3", "l3", ids.secL);

  ids.c1 = (await q1("insert into courses(code,title,status) values ('G1','Curso 1','published') returning id")).id;
  ids.c2 = (await q1("insert into courses(code,title,status) values ('G2','Curso 2','published') returning id")).id;
  const en = (e: string, c: string, status: string, score: number | null, due: string) =>
    db.query("insert into enrollments(tenant_id,employee_id,course_id,status,final_score,due_date,completed_at) values ($1,$2,$3,$4::app.enrollment_status,$5,$6::date,case when $4::text='completed' then now() end)",
      [ids.a, ids[e], ids[c], status, score, due]);
  await en("e1", "c1", "completed", 90, "2099-01-01");
  await en("e2", "c1", "completed", 70, "2099-01-01");
  await en("e3", "c1", "assigned", null, "2000-01-01"); // vencido
  await en("e1", "c2", "in_progress", null, "2099-01-01");
}, 60_000);

afterAll(async () => { await drop?.(); });

describe("Panel de indicadores", () => {
  it("calcula KPIs, ranking y cumplimiento por colaborador para la empresa", async () => {
    const r = (await asUser(db, ids.adminA, () => db.query("select tenant_dashboard($1) d", [ids.a]))).rows[0].d;
    expect(r.scope).toBe("empresa");
    expect(r.kpis).toMatchObject({ employees_active: 4, enrollments: 4, completed: 2, overdue: 1, compliance_pct: 50 });
    expect(Number(r.kpis.avg_score)).toBe(80);
    expect(r.ranking[0]).toMatchObject({ code: "G1", enrolled: 3, completed: 2 });
    expect(Number(r.ranking[0].avg_score)).toBe(80);
    const worst = r.collaborators[0];
    expect(worst.name).toBe("X, E3");
    expect(Number(worst.compliance_pct)).toBe(0);
    expect(r.sectors.map((s: { sector: string }) => s.sector).sort()).toEqual(["Logística", "Ventas"]);
    expect(r.trend).toHaveLength(6);
  });

  it("filtra por sector", async () => {
    const r = (await asUser(db, ids.hrA, () => db.query("select tenant_dashboard($1,$2) d", [ids.a, ids.secL]))).rows[0].d;
    expect(r.kpis.enrollments).toBe(2);
  });

  it("el supervisor solo ve a su equipo", async () => {
    const r = (await asUser(db, ids.supA, () => db.query("select tenant_dashboard($1) d", [ids.a]))).rows[0].d;
    expect(r.scope).toBe("equipo");
    expect(r.kpis.enrollments).toBe(2); // solo E1
    expect(r.collaborators.map((c: { name: string }) => c.name)).toEqual(["X, E1"]);
  });

  it("alumnos y otras empresas no acceden", async () => {
    await expect(asUser(db, ids.l1, () => db.query("select tenant_dashboard($1)", [ids.a]))).rejects.toThrow(/No autorizado/);
    await expect(asUser(db, ids.adminB, () => db.query("select tenant_dashboard($1)", [ids.a]))).rejects.toThrow(/No autorizado/);
  });
});

describe("Solicitudes de cursos", () => {
  it("un funcionario solicita, otro vota y RRHH responde", async () => {
    const req = (await asUser(db, ids.l1, () => db.query(
      "insert into course_requests(tenant_id,requested_by,title,reason) values ($1,$2,'Excel avanzado','Para reportes') returning id", [ids.a, ids.l1]))).rows[0].id;
    await asUser(db, ids.l2, () => db.query("insert into course_request_votes(request_id,user_id,tenant_id) values ($1,$2,$3)", [req, ids.l2, ids.a]));
    // El alumno no puede aprobar su propia solicitud
    await expect(asUser(db, ids.l1, () => db.query("update course_requests set status='approved' where id=$1", [req]))).rejects.toThrow(/administración o RRHH/);
    await asUser(db, ids.hrA, () => db.query("update course_requests set status='planned', response='Se incluirá en marzo' where id=$1", [req]));
    const row = await q1("select status, responded_by from course_requests where id=$1", [req]);
    expect(row).toMatchObject({ status: "planned", responded_by: ids.hrA });
    const d = (await asUser(db, ids.adminA, () => db.query("select tenant_dashboard($1) d", [ids.a]))).rows[0].d;
    expect(d.requests[0]).toMatchObject({ title: "Excel avanzado", votes: 2 });
  });

  it("otra empresa no ve ni vota solicitudes ajenas", async () => {
    const req = (await q1("select id from course_requests limit 1")).id;
    const seen = await asUser(db, ids.adminB, () => db.query("select 1 from course_requests"));
    expect(seen.rows).toHaveLength(0);
    await expect(asUser(db, ids.adminB, () => db.query("insert into course_request_votes(request_id,user_id,tenant_id) values ($1,$2,$3)", [req, ids.adminB, ids.b]))).rejects.toThrow(/no pertenece/);
  });

  it("no se crean solicitudes ya aprobadas ni a nombre de otro", async () => {
    await expect(asUser(db, ids.l1, () => db.query("insert into course_requests(tenant_id,requested_by,title,status) values ($1,$2,'X curso','approved')", [ids.a, ids.l1]))).rejects.toThrow(/pendiente/);
    await expect(asUser(db, ids.l1, () => db.query("insert into course_requests(tenant_id,requested_by,title) values ($1,$2,'Otro curso')", [ids.a, ids.l2]))).rejects.toThrow(/row-level security/);
  });
});

describe("Pagos y vigencia", () => {
  it("solo el superadministrador registra pagos; extiende la vigencia y reactiva", async () => {
    await db.query("update tenants set subscription_status='past_due', current_period_end=now() - interval '2 days' where id=$1", [ids.a]);
    await expect(asUser(db, ids.adminA, () => db.query("select record_payment($1,350000,'transferencia')", [ids.a]))).rejects.toThrow(/No autorizado/);
    await expect(asUser(db, ids.adminA, () => db.query("insert into payments(tenant_id,amount,period_start,period_end,method) values ($1,1,'2026-01-01','2026-02-01','otro')", [ids.a]))).rejects.toThrow(/row-level security/);
    const r = (await asUser(db, ids.super, () => db.query("select record_payment($1,350000,'transferencia','TRX-1') r", [ids.a]))).rows[0].r;
    const t = await q1("select subscription_status, current_period_end::date as end from tenants where id=$1", [ids.a]);
    expect(t.subscription_status).toBe("active");
    expect(new Date(t.end).getTime()).toBeGreaterThan(Date.now() + 25 * 864e5);
    expect(r.period_end).toBeTruthy();
    expect((await q1("select currency from payments limit 1")).currency).toBe("PYG");
    // La empresa ve su historial; otra empresa no
    expect((await asUser(db, ids.adminA, () => db.query("select 1 from payments"))).rows).toHaveLength(1);
    expect((await asUser(db, ids.adminB, () => db.query("select 1 from payments"))).rows).toHaveLength(0);
    expect((await asUser(db, ids.l1, () => db.query("select 1 from payments"))).rows).toHaveLength(0);
  });

  it("un segundo pago anticipado se suma al período vigente", async () => {
    const before = await q1("select current_period_end::date as e from tenants where id=$1", [ids.a]);
    const r = (await asUser(db, ids.super, () => db.query("select record_payment($1,3500000,'tarjeta',null,12) r", [ids.a]))).rows[0].r;
    expect(r.period_start).toBe(new Date(before.e).toISOString().slice(0, 10));
  });

  it("vence, pasa a pago pendiente y luego se suspende tras la gracia", async () => {
    await db.query("update tenants set subscription_status='active', current_period_end=now() - interval '1 day' where id=$1", [ids.b]);
    let r = (await q1("select refresh_subscription_states() r")).r;
    expect(r.past_due).toBe(1);
    expect((await q1("select subscription_status s from tenants where id=$1", [ids.b])).s).toBe("past_due");
    await db.query("update tenants set current_period_end=now() - interval '6 days' where id=$1", [ids.b]); // gracia 5 días
    r = (await q1("select refresh_subscription_states() r")).r;
    expect(r.suspended).toBe(1);
    expect((await q1("select subscription_status s from tenants where id=$1", [ids.b])).s).toBe("suspended");
    await expect(asUser(db, ids.super, () => db.query("select refresh_subscription_states()"))).rejects.toThrow(/permission denied/);
  });

  it("vista de clientes solo para el superadministrador", async () => {
    const rows = (await asUser(db, ids.super, () => db.query("select * from platform_tenants_overview()"))).rows;
    const a = rows.find((x) => x.id === ids.a);
    expect(a).toMatchObject({ active_employees: 4, user_limit: 50, plan_code: "p" });
    expect(Number(a.total_paid)).toBe(3850000);
    expect(a.currency).toBe("PYG");
    await expect(asUser(db, ids.adminA, () => db.query("select * from platform_tenants_overview()"))).rejects.toThrow(/No autorizado/);
  });
});

describe("Planes públicos", () => {
  it("la portada lee planes activos y públicos sin iniciar sesión", async () => {
    const rows = (await asUser(db, null, () => db.query("select * from public_plans()"))).rows;
    expect(rows[0]).toMatchObject({ code: "p", currency: "PYG" });
    expect(Number(rows[0].price_monthly)).toBe(350000);
  });
});
