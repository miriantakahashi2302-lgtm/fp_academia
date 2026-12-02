/**
 * Actualiza docs/estado/index.html con el catálogo y conteos actuales.
 * Uso: npx tsx scripts/update-status.ts [cantidad_de_pruebas]
 */
import { readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { COURSES } from "../content";
import { CATALOG } from "../content/catalog";

const m = Object.fromEntries(COURSES.map((c) => [c.code, {
  mod: c.modules.length,
  les: c.modules.reduce((a, x) => a + x.lessons.length, 0),
  q: c.modules.reduce((a, x) => a + x.quiz.length, 0) + c.finalExam.questions.length,
}]));
const data = CATALOG.map((c) => ({ c: c.code, t: c.title, s: c.status === "complete" ? 1 : 0, r: c.regulatory ? 1 : 0, ...(m[c.code] ?? {}) }));
const p = join(__dirname, "..", "docs", "estado", "index.html");
let s = readFileSync(p, "utf8");
s = s.replace(/const C=\[[\s\S]*?\];/, `const C=${JSON.stringify(data)};`);
const tests = process.argv[2];
if (tests) s = s.replace(/\["\d+","pruebas automáticas en verde"\]/, `["${tests}","pruebas automáticas en verde"]`).replace(/\d+ pruebas automáticas en verde, (\d+)/, `${tests} pruebas automáticas en verde, $1`);
const done = data.filter((x) => x.s).length;
s = s.replace(/plataforma lista y \d+ de \d+ cursos completos/, `plataforma lista y ${done} de ${data.length} cursos completos`);
s = s.replace(/Los \d+ cursos cumplen las reglas editoriales/, `Los ${done} cursos cumplen las reglas editoriales`);
writeFileSync(p, s);
console.log(`Estado actualizado: ${done} cursos completos`);
