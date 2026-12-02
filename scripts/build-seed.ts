/**
 * Genera supabase/seed.sql a partir de:
 *  - planes comerciales iniciales
 *  - academias (categorías)
 *  - cursos con contenido completo de /content
 * Uso: npm run seed:build
 */
import { writeFileSync } from "node:fs";
import { join } from "node:path";
import { createHash } from "node:crypto";
import { COURSES } from "../content";
import { ACADEMIES } from "../content/types";
import { REGULATORY_DISCLAIMER } from "../content/catalog";
import { validateCourse } from "../content/validate";

const q = (v: unknown): string => {
  if (v === null || v === undefined) return "null";
  if (typeof v === "number" || typeof v === "boolean") return String(v);
  return `'${String(v).replace(/'/g, "''")}'`;
};
const arr = (a: string[]) => `array[${a.map(q).join(",")}]::text[]`;
const json = (o: unknown) => `${q(JSON.stringify(o))}::jsonb`;
/** UUID determinista para que la semilla sea idempotente y reproducible. */
const uid = (...parts: (string | number)[]) => {
  const h = createHash("sha256").update(parts.join("|")).digest("hex");
  return `${h.slice(0, 8)}-${h.slice(8, 12)}-4${h.slice(13, 16)}-a${h.slice(17, 20)}-${h.slice(20, 32)}`;
};

const out: string[] = [
  "-- GENERADO AUTOMÁTICAMENTE por scripts/build-seed.ts — no editar a mano.",
  "begin;",
  "",
  "-- Planes comerciales iniciales (precios de referencia, editables por el superadministrador)",
  "-- PRECIOS DE EJEMPLO en guaraníes: el superadministrador los ajusta en /admin/planes.",
  `insert into public.plans (code, name, description, currency, price_monthly, price_yearly, max_users, max_storage_mb, max_ai_tokens_month, allows_custom_subdomain, features) values
  ('trial', 'Prueba gratuita', 'Prueba de 14 días con biblioteca global', 'PYG', 0, 0, 25, 500, 50000, false, '{"trial_days":14}'),
  ('esencial', 'Esencial', 'Pymes que inician su programa de capacitación', 'PYG', 350000, 3500000, 50, 2048, 200000, false, '{}'),
  ('profesional', 'Profesional', 'Empresas en crecimiento con contenidos propios', 'PYG', 1050000, 10500000, 250, 10240, 1000000, false, '{"advanced_reports":true}'),
  ('corporativo', 'Corporativo', 'Organizaciones con varias sucursales', 'PYG', 2800000, 28000000, 1000, 51200, 5000000, true, '{"advanced_reports":true,"custom_domain":true,"priority_support":true}')
on conflict (code) do nothing;`,
  "",
  "-- Academias",
];
for (const [code, a] of Object.entries(ACADEMIES)) {
  out.push(`insert into public.course_categories (id, code, name, sort_order) values (${q(uid("cat", code))}, ${q(code)}, ${q(a.name)}, ${a.order}) on conflict (code) do update set name = excluded.name;`);
}

for (const c of COURSES) {
  const errors = validateCourse(c);
  if (errors.length) throw new Error(`${c.code}: ${errors.join("; ")}`);
  const cid = uid("course", c.code);
  out.push("", `-- ${c.code} · ${c.title} (v${c.version})`);
  out.push(`delete from public.courses where id = ${q(cid)};`);
  out.push(
    `insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values (` +
      [cid, null, c.code, c.title].map(q).join(", ") +
      `, (select id from public.course_categories where code = ${q(c.academy)}), ${q(c.description)}, ${q(c.audience)}, ${q(c.level)}, ${c.durationMinutes}, ` +
      `${arr(c.objectives)}, ${arr(c.prerequisites)}, ${arr(c.competencies)}, ${c.passingScore}, ${q(c.certificateValidityMonths ?? null)}, ` +
      `${c.isRegulatory ? "true" : "false"}, ${q(c.isRegulatory ? (c.disclaimer ?? REGULATORY_DISCLAIMER) : (c.disclaimer ?? null))}, ` +
      `${json({ references: c.references, resources: c.resources, updated_at: c.updatedAt })}, ${q(c.version)}, ` +
      // Se cargan como 'in_review': el superadministrador publica tras la revisión editorial y técnica.
      `'in_review', true);`,
  );
  c.modules.forEach((m, mi) => {
    const mid = uid("module", c.code, mi);
    out.push(`insert into public.course_modules (id, course_id, position, title, summary) values (${q(mid)}, ${q(cid)}, ${mi + 1}, ${q(m.title)}, ${q(m.summary)});`);
    m.lessons.forEach((l, li) => {
      out.push(
        `insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values (` +
          [uid("lesson", c.code, mi, li), mid].map(q).join(", ") +
          `, ${li + 1}, ${q(l.title)}, ${q(l.content)}, ${q(l.example ?? null)}, ${q(l.caseStudy ?? null)}, ${q(l.activity ?? null)}, ${l.minutes});`,
      );
    });
    const aid = uid("assess", c.code, mi);
    out.push(`insert into public.assessments (id, course_id, module_id, kind, title) values (${q(aid)}, ${q(cid)}, ${q(mid)}, 'module', ${q(`Evaluación: ${m.title}`)});`);
    m.quiz.forEach((qq, qi) => {
      const qid = uid("q", c.code, mi, qi);
      out.push(`insert into public.questions (id, assessment_id, position, prompt, options) values (${q(qid)}, ${q(aid)}, ${qi + 1}, ${q(qq.prompt)}, ${json(qq.options)});`);
      out.push(`insert into public.question_keys (question_id, correct_option, explanation) values (${q(qid)}, ${qq.correct}, ${q(qq.explanation)});`);
    });
  });
  const fid = uid("assess", c.code, "final");
  out.push(`insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values (${q(fid)}, ${q(cid)}, 'final', ${q(`Evaluación final: ${c.title}`)}, ${c.finalExam.questionsPerAttempt}, 3);`);
  c.finalExam.questions.forEach((qq, qi) => {
    const qid = uid("q", c.code, "final", qi);
    out.push(`insert into public.questions (id, assessment_id, position, prompt, options) values (${q(qid)}, ${q(fid)}, ${qi + 1}, ${q(qq.prompt)}, ${json(qq.options)});`);
    out.push(`insert into public.question_keys (question_id, correct_option, explanation) values (${q(qid)}, ${qq.correct}, ${q(qq.explanation)});`);
  });
}
out.push("", "commit;", "");
const target = join(__dirname, "..", "supabase", "seed.sql");
writeFileSync(target, out.join("\n"));
console.log(`seed.sql generado con ${COURSES.length} cursos → ${target}`);
