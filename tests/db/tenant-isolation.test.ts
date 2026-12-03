import { afterAll, beforeAll, describe, expect, it } from "vitest";
import type { Client } from "pg";
import { asUser, createTestDb } from "./helpers";

/**
 * Pruebas de aislamiento multiempresa y control de acceso a nivel de base de datos.
 * Se ejecutan contra PostgreSQL real con las mismas políticas RLS de producción.
 */

let db: Client;
let drop: () => Promise<void>;

const ids: Record<string, string> = {};

async function user(name: string) {
  const r = await db.query("insert into auth.users(email) values ($1) returning id", [`${name}@test.local`]);
  ids[name] = r.rows[0].id;
  return ids[name];
}

beforeAll(async () => {
  ({ db, drop } = await createTestDb());

  const plan = await db.query(
    "insert into plans(code,name,max_users,max_storage_mb,max_ai_tokens_month) values ('test','Test',5,100,1000) returning id",
  );
  ids.plan = plan.rows[0].id;
  for (const slug of ["empresa-a", "empresa-b"]) {
    const t = await db.query(
      "insert into tenants(slug,legal_name,trade_name,plan_id,subscription_status) values ($1,$1,$1,$2,'active') returning id",
      [slug, ids.plan],
    );
    ids[slug] = t.rows[0].id;
  }
  const A = ids["empresa-a"], B = ids["empresa-b"];

  for (const u of ["superadmin", "adminA", "hrA", "instructorA", "auditorA", "supervisorA", "learnerA1", "learnerA2", "adminB", "learnerB"]) {
    await user(u);
  }
  await db.query("insert into platform_admins(user_id) values ($1)", [ids.superadmin]);
  const m = (t: string, u: string, r: string) =>
    db.query("insert into memberships(tenant_id,user_id,role) values ($1,$2,$3)", [t, ids[u], r]);
  await m(A, "adminA", "company_admin");
  await m(A, "hrA", "hr_manager");
  await m(A, "instructorA", "instructor");
  await m(A, "auditorA", "auditor");
  await m(A, "supervisorA", "supervisor");
  await m(A, "learnerA1", "learner");
  await m(A, "learnerA2", "learner");
  await m(B, "adminB", "company_admin");
  await m(B, "learnerB", "learner");

  const sec = await db.query("insert into sectors(tenant_id,name) values ($1,'Logística') returning id", [A]);
  ids.sectorA = sec.rows[0].id;
  const secB = await db.query("insert into sectors(tenant_id,name) values ($1,'Ventas') returning id", [B]);
  ids.sectorB = secB.rows[0].id;

  const emp = async (t: string, code: string, u: string | null, sup: string | null = null) => {
    const r = await db.query(
      `insert into employees(tenant_id,internal_code,first_name,last_name,document_id,user_id,supervisor_id)
       values ($1,$2,$2,'Prueba',$2,$3,$4) returning id`,
      [t, code, u ? ids[u] : null, sup],
    );
    return r.rows[0].id as string;
  };
  ids.empSupA = await emp(A, "SUP-A", "supervisorA");
  ids.empA1 = await emp(A, "A1", "learnerA1", ids.empSupA);
  ids.empA2 = await emp(A, "A2", "learnerA2");
  ids.empB = await emp(B, "B1", "learnerB");

  // Curso global publicado: 1 módulo, 2 lecciones, evaluación de módulo y final.
  const c = await db.query(
    "insert into courses(code,title,status,passing_score) values ('TST-001','Curso global','published',70) returning id",
  );
  ids.course = c.rows[0].id;
  const mod = await db.query("insert into course_modules(course_id,position,title) values ($1,1,'M1') returning id", [ids.course]);
  ids.module = mod.rows[0].id;
  for (const p of [1, 2]) {
    const l = await db.query("insert into lessons(module_id,position,title) values ($1,$2,$3) returning id", [ids.module, p, `L${p}`]);
    ids[`lesson${p}`] = l.rows[0].id;
  }
  const am = await db.query(
    "insert into assessments(course_id,module_id,kind,title) values ($1,$2,'module','Eval M1') returning id",
    [ids.course, ids.module],
  );
  ids.assessModule = am.rows[0].id;
  const af = await db.query(
    "insert into assessments(course_id,kind,title,max_attempts) values ($1,'final','Final',2) returning id",
    [ids.course],
  );
  ids.assessFinal = af.rows[0].id;
  for (const [a, key] of [[ids.assessModule, "qm"], [ids.assessFinal, "qf"]] as const) {
    for (const p of [1, 2]) {
      const q = await db.query(
        `insert into questions(assessment_id,position,prompt,options) values ($1,$2,'¿?','["a","b","c"]') returning id`,
        [a, p],
      );
      ids[`${key}${p}`] = q.rows[0].id;
      await db.query("insert into question_keys(question_id,correct_option,explanation) values ($1,1,'Porque b')", [q.rows[0].id]);
    }
  }
  // Curso privado de la empresa B.
  const cb = await db.query(
    "insert into courses(tenant_id,code,title,status) values ($1,'B-INT','Procedimiento interno B','published') returning id",
    [B],
  );
  ids.courseB = cb.rows[0].id;
}, 60_000);

afterAll(async () => {
  await drop?.();
});

const count = async (sql: string, params: unknown[] = []) => Number((await db.query(sql, params)).rows.length);

describe("Aislamiento multiempresa", () => {
  it("el administrador de A solo ve funcionarios de A", async () => {
    const rows = await asUser(db, ids.adminA, () => db.query("select tenant_id from employees"));
    expect(rows.rows.length).toBe(3);
    expect(rows.rows.every((r) => r.tenant_id === ids["empresa-a"])).toBe(true);
  });

  it("el administrador de B no ve ningún dato privado de A", async () => {
    await asUser(db, ids.adminB, async () => {
      expect(await count("select 1 from employees where tenant_id = $1", [ids["empresa-a"]])).toBe(0);
      expect(await count("select 1 from tenants where id = $1", [ids["empresa-a"]])).toBe(0);
      expect(await count("select 1 from memberships where tenant_id = $1", [ids["empresa-a"]])).toBe(0);
      expect(await count("select 1 from sectors where tenant_id = $1", [ids["empresa-a"]])).toBe(0);
    });
  });

  it("el administrador de B no puede crear funcionarios en A", async () => {
    await expect(
      asUser(db, ids.adminB, () =>
        db.query("insert into employees(tenant_id,internal_code,first_name,last_name,document_id) values ($1,'X','X','X','X')", [ids["empresa-a"]]),
      ),
    ).rejects.toThrow(/row-level security/);
  });

  it("el administrador de B no puede modificar ni borrar funcionarios de A", async () => {
    await asUser(db, ids.adminB, async () => {
      const u = await db.query("update employees set first_name='Hack' where id = $1", [ids.empA1]);
      expect(u.rowCount).toBe(0);
      const d = await db.query("delete from employees where id = $1", [ids.empA1]);
      expect(d.rowCount).toBe(0);
    });
  });

  it("no se pueden mezclar referencias organizativas entre empresas", async () => {
    await expect(
      asUser(db, ids.adminA, () => db.query("update employees set sector_id = $1 where id = $2", [ids.sectorB, ids.empA1])),
    ).rejects.toThrow(/no pertenece a la empresa/);
  });

  it("los cursos privados de B no son visibles para A", async () => {
    await asUser(db, ids.adminA, async () => {
      expect(await count("select 1 from courses where id = $1", [ids.courseB])).toBe(0);
    });
    await asUser(db, ids.learnerB, async () => {
      expect(await count("select 1 from courses where id = $1", [ids.courseB])).toBe(1);
    });
  });

  it("los usuarios anónimos no leen tablas", async () => {
    await expect(asUser(db, null, () => db.query("select * from tenants"))).rejects.toThrow(/permission denied/);
  });
});

describe("Roles dentro de la empresa", () => {
  it("el alumno solo ve su propio registro de funcionario", async () => {
    const r = await asUser(db, ids.learnerA1, () => db.query("select id from employees"));
    expect(r.rows.map((x) => x.id)).toEqual([ids.empA1]);
  });

  it("el supervisor ve a su equipo y no a otros funcionarios", async () => {
    const r = await asUser(db, ids.supervisorA, () => db.query("select id from employees order by internal_code"));
    const seen = r.rows.map((x) => x.id).sort();
    expect(seen).toEqual([ids.empA1, ids.empSupA].sort());
    expect(seen).not.toContain(ids.empA2);
  });

  it("el alumno no puede leer la clave de respuestas", async () => {
    await asUser(db, ids.learnerA1, async () => {
      expect(await count("select 1 from question_keys")).toBe(0);
      expect(await count("select 1 from questions where assessment_id = $1", [ids.assessModule])).toBe(2);
    });
  });

  it("el alumno no puede auto-asignarse cursos ni emitir certificados", async () => {
    await expect(
      asUser(db, ids.learnerA1, () =>
        db.query("insert into enrollments(tenant_id,employee_id,course_id) values ($1,$2,$3)", [ids["empresa-a"], ids.empA1, ids.course]),
      ),
    ).rejects.toThrow(/row-level security/);
    await expect(
      asUser(db, ids.learnerA1, () =>
        db.query("insert into certificates(tenant_id,enrollment_id,employee_id,course_id) values ($1,$2,$2,$3)", [ids["empresa-a"], ids.empA1, ids.course]),
      ),
    ).rejects.toThrow(/permission denied/);
  });

  it("el auditor lee pero no modifica", async () => {
    await asUser(db, ids.auditorA, async () => {
      expect(await count("select 1 from employees")).toBe(3);
      const u = await db.query("update employees set first_name='X' where id=$1", [ids.empA1]);
      expect(u.rowCount).toBe(0);
    });
  });

  it("el administrador de empresa no puede cambiar su plan ni su estado de suscripción", async () => {
    await expect(
      asUser(db, ids.adminA, () => db.query("update tenants set subscription_status='active', max_users_override=9999 where id=$1", [ids["empresa-a"]])),
    ).rejects.toThrow(/Fusión Profesional/);
    // Sí puede cambiar su imagen institucional.
    const r = await asUser(db, ids.adminA, () => db.query("update tenants set primary_color='#112233' where id=$1", [ids["empresa-a"]]));
    expect(r.rowCount).toBe(1);
  });

  it("el instructor crea cursos pero no los publica; el administrador sí", async () => {
    const c = await asUser(db, ids.instructorA, () =>
      db.query("insert into courses(tenant_id,code,title,status) values ($1,'A-IND','Inducción A','in_review') returning id", [ids["empresa-a"]]),
    );
    const cid = c.rows[0].id;
    await expect(
      asUser(db, ids.instructorA, () => db.query("update courses set status='published' where id=$1", [cid])),
    ).rejects.toThrow(/publicar/);
    const ok = await asUser(db, ids.adminA, () => db.query("update courses set status='published' where id=$1", [cid]));
    expect(ok.rowCount).toBe(1);
  });

  it("el administrador de empresa no puede modificar cursos globales", async () => {
    const r = await asUser(db, ids.adminA, () => db.query("update courses set title='X' where id=$1", [ids.course]));
    expect(r.rowCount).toBe(0);
  });
});

describe("Superadministrador y acceso excepcional", () => {
  it("sin acceso de soporte no lee datos privados de clientes", async () => {
    await asUser(db, ids.superadmin, async () => {
      expect(await count("select 1 from employees")).toBe(0);
      expect(await count("select 1 from tenants")).toBe(2); // sí administra empresas
    });
  });

  it("con acceso justificado lee solo esa empresa y queda auditado", async () => {
    await asUser(db, ids.superadmin, async () => {
      await db.query("select grant_support_access($1, $2, 'TCK-1', 1)", [ids["empresa-a"], "Incidencia de importación reportada por el cliente"]);
      expect(await count("select 1 from employees where tenant_id=$1", [ids["empresa-a"]])).toBe(3);
      expect(await count("select 1 from employees where tenant_id=$1", [ids["empresa-b"]])).toBe(0);
    });
    const audit = await db.query("select justification from audit_log where action='support_access.granted'");
    expect(audit.rows[0].justification).toMatch(/Incidencia/);
    await db.query("delete from support_access_grants");
  });

  it("no permite justificar con textos triviales", async () => {
    await expect(
      asUser(db, ids.superadmin, () => db.query("select grant_support_access($1, 'ver', null, 1)", [ids["empresa-a"]])),
    ).rejects.toThrow();
  });

  it("los usuarios no pueden escribir en la auditoría", async () => {
    await expect(
      asUser(db, ids.adminA, () => db.query("insert into audit_log(action,entity) values ('x','y')")),
    ).rejects.toThrow(/permission denied/);
    await expect(
      asUser(db, ids.adminA, () => db.query("select app.audit(null,'x','y','z')")),
    ).rejects.toThrow(/permission denied/);
  });
});

describe("Flujo de aprendizaje completo", () => {
  it("no se asignan cursos globales no activados por la empresa", async () => {
    await expect(
      asUser(db, ids.adminA, () =>
        db.query("insert into enrollments(tenant_id,employee_id,course_id) values ($1,$2,$3)", [ids["empresa-a"], ids.empA1, ids.course]),
      ),
    ).rejects.toThrow(/row-level security/);
  });

  it("activa, asigna, avanza, evalúa y certifica", async () => {
    const A = ids["empresa-a"];
    await asUser(db, ids.adminA, async () => {
      await db.query("insert into tenant_courses(tenant_id,course_id) values ($1,$2)", [A, ids.course]);
      await db.query("insert into enrollments(tenant_id,employee_id,course_id) values ($1,$2,$3)", [A, ids.empA1, ids.course]);
    });

    // Otro alumno no puede marcar progreso en una inscripción ajena.
    await expect(asUser(db, ids.learnerA2, () => db.query("select complete_lesson($1)", [ids.lesson1]))).rejects.toThrow(/inscripción vigente/);

    const p1 = await asUser(db, ids.learnerA1, () => db.query("select complete_lesson($1) as p", [ids.lesson1]));
    expect(p1.rows[0].p).toBe(50);

    // Final bloqueada hasta aprobar módulos.
    await expect(
      asUser(db, ids.learnerA1, () => db.query("select submit_assessment($1, $2)", [ids.assessFinal, { [ids.qf1]: 1, [ids.qf2]: 1 }])),
    ).rejects.toThrow(/módulos/);

    // Respuestas vacías no aprueban (el total no se puede reducir omitiendo preguntas).
    const empty = await asUser(db, ids.learnerA1, () => db.query("select submit_assessment($1, '{}'::jsonb) r", [ids.assessModule]));
    expect(empty.rows[0].r.passed).toBe(false);
    expect(empty.rows[0].r.score).toBe(0);

    const mod = await asUser(db, ids.learnerA1, () =>
      db.query("select submit_assessment($1, $2) r", [ids.assessModule, { [ids.qm1]: 1, [ids.qm2]: 1 }]),
    );
    expect(mod.rows[0].r.passed).toBe(true);

    const fin = await asUser(db, ids.learnerA1, () =>
      db.query("select submit_assessment($1, $2) r", [ids.assessFinal, { [ids.qf1]: 1, [ids.qf2]: 0 }]),
    );
    expect(fin.rows[0].r.score).toBe(50);
    expect(fin.rows[0].r.passed).toBe(false);

    const fin2 = await asUser(db, ids.learnerA1, () =>
      db.query("select submit_assessment($1, $2) r", [ids.assessFinal, { [ids.qf1]: 1, [ids.qf2]: 1 }]),
    );
    expect(fin2.rows[0].r.passed).toBe(true);
    const code = fin2.rows[0].r.certificate_code as string;
    expect(code).toMatch(/^[0-9A-F]{16}$/);

    // Verificación pública por QR
    const v = await asUser(db, null, () => db.query("select verify_certificate($1) v", [code.toLowerCase()]));
    expect(v.rows[0].v).toMatchObject({ valid: true, status: "vigente", course_code: "TST-001" });
    const bad = await asUser(db, null, () => db.query("select verify_certificate('NOEXISTE') v"));
    expect(bad.rows[0].v.valid).toBe(false);

    // Aislamiento de certificados
    await asUser(db, ids.adminB, async () => {
      expect(await count("select 1 from certificates")).toBe(0);
    });
    await asUser(db, ids.learnerA2, async () => {
      expect(await count("select 1 from certificates")).toBe(0);
    });
    await asUser(db, ids.supervisorA, async () => {
      expect(await count("select 1 from certificates")).toBe(1);
    });

    const report = await asUser(db, ids.adminA, () => db.query("select * from tenant_compliance($1)", [A]));
    expect(report.rows[0]).toMatchObject({ course_code: "TST-001", completed: 1 });
    await expect(asUser(db, ids.adminB, () => db.query("select * from tenant_compliance($1)", [A]))).rejects.toThrow(/No autorizado/);
  });

  it("aplica reglas de asignación automática por sector", async () => {
    const A = ids["empresa-a"];
    await asUser(db, ids.hrA, async () => {
      await db.query("insert into assignment_rules(tenant_id,course_id,sector_id,due_days) values ($1,$2,$3,15)", [A, ids.course, ids.sectorA]);
      await db.query("update employees set sector_id=$1 where id=$2", [ids.sectorA, ids.empA2]);
    });
    const r = await db.query("select due_date from enrollments where employee_id=$1", [ids.empA2]);
    expect(r.rows.length).toBe(1);
    const hist = await db.query("select changes from employee_history where employee_id=$1", [ids.empA2]);
    expect(hist.rows[0].changes).toHaveProperty("sector_id");
  });
});

describe("Límites del plan y suscripción", () => {
  it("bloquea altas por encima del límite de usuarios", async () => {
    const A = ids["empresa-a"];
    // Plan con 5 usuarios: A tiene 3 activos.
    await asUser(db, ids.hrA, async () => {
      await db.query("insert into employees(tenant_id,internal_code,first_name,last_name,document_id) values ($1,'N4','a','b','N4')", [A]);
      await db.query("insert into employees(tenant_id,internal_code,first_name,last_name,document_id) values ($1,'N5','a','b','N5')", [A]);
    });
    await expect(
      asUser(db, ids.hrA, () =>
        db.query("insert into employees(tenant_id,internal_code,first_name,last_name,document_id) values ($1,'N6','a','b','N6')", [A]),
      ),
    ).rejects.toThrow(/límite de usuarios/);
  });

  it("una empresa suspendida no puede escribir", async () => {
    await db.query("update tenants set subscription_status='suspended' where id=$1", [ids["empresa-b"]]);
    await expect(
      asUser(db, ids.adminB, () =>
        db.query("insert into sectors(tenant_id,name) values ($1,'Nuevo')", [ids["empresa-b"]]),
      ),
    ).rejects.toThrow(/row-level security/);
    await db.query("update tenants set subscription_status='active' where id=$1", [ids["empresa-b"]]);
  });
});

describe("Retroalimentación de evaluaciones", () => {
  it("no revela respuestas correctas mientras queden intentos", async () => {
    const A = ids["empresa-a"];
    const c = await db.query("insert into courses(code,title,status) values ('TST-002','Otro','published') returning id");
    const cid = c.rows[0].id;
    const a = await db.query("insert into assessments(course_id,kind,title,max_attempts) values ($1,'final','F',2) returning id", [cid]);
    const q = await db.query(`insert into questions(assessment_id,position,prompt,options) values ($1,1,'¿?','["a","b"]') returning id`, [a.rows[0].id]);
    await db.query("insert into question_keys(question_id,correct_option,explanation) values ($1,0,'Porque a')", [q.rows[0].id]);
    await db.query("insert into tenant_courses(tenant_id,course_id) values ($1,$2)", [A, cid]);
    await db.query("insert into enrollments(tenant_id,employee_id,course_id) values ($1,$2,$3)", [A, ids.empA2, cid]);
    const r1 = await asUser(db, ids.learnerA2, () => db.query("select submit_assessment($1,$2) r", [a.rows[0].id, { [q.rows[0].id]: 1 }]));
    expect(r1.rows[0].r.feedback[q.rows[0].id]).toEqual({ correct: false });
    const r2 = await asUser(db, ids.learnerA2, () => db.query("select submit_assessment($1,$2) r", [a.rows[0].id, { [q.rows[0].id]: 1 }]));
    expect(r2.rows[0].r.feedback[q.rows[0].id]).toMatchObject({ correct_option: 0, explanation: "Porque a" });
    await expect(asUser(db, ids.learnerA2, () => db.query("select submit_assessment($1,$2) r", [a.rows[0].id, { [q.rows[0].id]: 0 }]))).rejects.toThrow(/inscripción vigente|intentos/);
  });
});

describe("Rol de servicio (service_role)", () => {
  it("puede operar tablas que usan tipos y funciones del esquema app", async () => {
    await db.query("begin");
    try {
      await db.query("set local role service_role");
      const r = await db.query("update courses set status = 'published' where code = 'TST-001' returning status");
      expect(r.rows[0].status).toBe("published");
      await db.query("insert into ai_usage(tenant_id, provider, model, feature) values ($1, 'mock', 'mock-1', 'test')", [ids["empresa-a"]]);
      await db.query("select refresh_subscription_states()");
    } finally {
      await db.query("rollback");
    }
  });
});
