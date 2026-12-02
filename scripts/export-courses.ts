/**
 * Exporta cada curso completo a una página HTML autocontenida en docs/cursos/
 * para lectura y revisión editorial (incluye clave de respuestas: uso interno).
 * Uso: npm run content:export
 */
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { COURSES } from "../content";
import { ACADEMIES } from "../content/types";
import { renderMarkdown } from "../src/lib/content/markdown";

const esc = (s: string) => s.replace(/[&<>"']/g, (c) => `&#${c.charCodeAt(0)};`);
const L = "ABCDEF";
const quiz = (qs: { prompt: string; options: string[]; correct: number; explanation: string }[]) =>
  `<ol class="quiz">${qs.map((q) => `<li><p><b>${esc(q.prompt)}</b></p><ul>${q.options.map((o, i) =>
    `<li class="${i === q.correct ? "ok" : ""}">${L[i]}) ${esc(o)}${i === q.correct ? " ✔" : ""}</li>`).join("")}</ul><p class="exp">${esc(q.explanation)}</p></li>`).join("")}</ol>`;

const CSS = `:root{--b:#0b3d91;--bg:#f8fafc;--fg:#0f172a;--mut:#64748b;--card:#fff;--line:#e2e8f0}
@media (prefers-color-scheme:dark){:root{--bg:#0b1220;--fg:#e2e8f0;--mut:#94a3b8;--card:#111827;--line:#1f2937;--b:#7aa2ff}}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--fg);font:16px/1.65 ui-sans-serif,system-ui,"Segoe UI",Roboto,Arial,sans-serif}
main{max-width:860px;margin:0 auto;padding:24px 16px 64px}h1{font-size:1.9rem;line-height:1.2;margin:.2rem 0}
h2{color:var(--b);margin-top:2.2rem;border-bottom:2px solid var(--line);padding-bottom:.3rem}h3{margin-top:1.6rem}
.meta{color:var(--mut);font-size:.9rem}.card{background:var(--card);border:1px solid var(--line);border-radius:10px;padding:14px 18px;margin:14px 0}
.box{border-left:4px solid;border-radius:6px;padding:10px 14px;margin:12px 0;background:var(--card)}.ex{border-color:var(--b)}.cs{border-color:#f59e0b}.ac{border-color:#059669}
table{border-collapse:collapse;width:100%;display:block;overflow-x:auto;font-size:.92rem}th,td{border:1px solid var(--line);padding:6px 9px;text-align:left}
blockquote{border-left:4px solid var(--b);margin:12px 0;padding:6px 12px}.quiz>li{margin-bottom:14px}.quiz ul{list-style:none;padding-left:8px}
.ok{color:#059669;font-weight:600}.exp{color:var(--mut);font-size:.9rem;margin:.2rem 0 0}nav a{color:var(--b)}code{background:#94a3b833;padding:0 4px;border-radius:4px}
pre{background:#94a3b826;border-radius:6px;padding:10px 12px;overflow-x:auto;font-size:.85rem}pre code{background:none}
.warn{background:#fef3c7;color:#78350f;border-radius:8px;padding:8px 12px;font-size:.9rem}`;

const out = join(__dirname, "..", "docs", "cursos");
mkdirSync(out, { recursive: true });
for (const c of COURSES) {
  const body = `
<p class="meta">${esc(ACADEMIES[c.academy].name)} · ${esc(c.code)} · v${esc(c.version)} · actualizado ${esc(c.updatedAt)}</p>
<h1>${esc(c.title)}</h1>
<p class="warn">Documento interno de revisión editorial: incluye la clave de respuestas.</p>
<div class="card"><p>${esc(c.description)}</p>
<p class="meta"><b>Público:</b> ${esc(c.audience)}<br><b>Nivel:</b> ${c.level} · <b>Duración:</b> ${Math.round(c.durationMinutes / 6) / 10} h · <b>Aprobación:</b> ${c.passingScore}/100${c.certificateValidityMonths ? ` · <b>Vigencia del certificado:</b> ${c.certificateValidityMonths} meses` : ""}</p>
${c.disclaimer ? `<p class="warn">${esc(c.disclaimer)}</p>` : ""}
<p><b>Objetivos de aprendizaje</b></p><ul>${c.objectives.map((o) => `<li>${esc(o)}</li>`).join("")}</ul>
<p><b>Requisitos previos:</b> ${c.prerequisites.map(esc).join(" ")}</p>
<p><b>Competencias:</b> ${c.competencies.map(esc).join(" · ")}</p></div>
<nav class="card"><b>Contenido</b><ol>${c.modules.map((m, i) => `<li><a href="#m${i + 1}">${esc(m.title)}</a></li>`).join("")}<li><a href="#final">Evaluación final</a></li></ol></nav>
${c.modules.map((m, i) => `
<h2 id="m${i + 1}">Módulo ${i + 1}. ${esc(m.title)}</h2>
${m.lessons.map((l, j) => `<h3>${i + 1}.${j + 1} ${esc(l.title)} <span class="meta">(${l.minutes} min)</span></h3>
${renderMarkdown(l.content)}
${l.example ? `<div class="box ex"><b>Ejemplo empresarial</b><p>${esc(l.example)}</p></div>` : ""}
${l.caseStudy ? `<div class="box cs"><b>Caso práctico</b><p>${esc(l.caseStudy)}</p></div>` : ""}
${l.activity ? `<div class="box ac"><b>Actividad de aprendizaje</b><p>${esc(l.activity)}</p></div>` : ""}`).join("")}
<div class="card"><b>Resumen del módulo</b><p>${esc(m.summary)}</p></div>
<h3>Evaluación del módulo ${i + 1}</h3>${quiz(m.quiz)}`).join("")}
<h2 id="final">Evaluación final</h2>
<p class="meta">Banco de ${c.finalExam.questions.length} preguntas; ${c.finalExam.questionsPerAttempt} al azar por intento.</p>
${quiz(c.finalExam.questions)}
<h2>Material complementario</h2><ul>${c.resources.map((r) => `<li><b>${esc(r.title)}:</b> ${esc(r.description)}</li>`).join("")}</ul>
<h2>Referencias</h2><ul>${c.references.map((r) => `<li>${esc(r.title)}. ${esc(r.publisher)}${r.year ? `, ${r.year}` : ""}${r.url ? `. <a href="${esc(r.url)}">${esc(r.url)}</a>` : ""}</li>`).join("")}</ul>`;
  writeFileSync(join(out, `${c.code}.html`),
    `<!doctype html><html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>${esc(c.code)} · ${esc(c.title)}</title><style>${CSS}</style></head><body><main>${body}</main></body></html>`);
}
console.log(`Exportados ${COURSES.length} cursos a ${out}`);
