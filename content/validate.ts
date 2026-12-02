import type { Course, Question } from "./types";

/** Reglas editoriales mínimas exigidas por la especificación del catálogo. */
export function validateCourse(c: Course): string[] {
  const e: string[] = [];
  const checkQ = (q: Question, where: string) => {
    if (q.options.length < 2 || q.options.length > 6) e.push(`${where}: entre 2 y 6 opciones`);
    if (q.correct < 0 || q.correct >= q.options.length) e.push(`${where}: índice correcto fuera de rango`);
    if (new Set(q.options.map((o) => o.trim().toLowerCase())).size !== q.options.length) e.push(`${where}: opciones duplicadas`);
    if (q.explanation.trim().length < 10) e.push(`${where}: falta explicación`);
  };
  if (!/^(CS|IA|CA|BM|HB)-\d{3}$/.test(c.code)) e.push("código inválido");
  if (!c.code.startsWith(c.academy)) e.push("academia no coincide con el código");
  if (c.modules.length < 4 || c.modules.length > 8) e.push(`debe tener entre 4 y 8 módulos (tiene ${c.modules.length})`);
  if (c.objectives.length < 3) e.push("mínimo 3 objetivos de aprendizaje");
  if (c.references.length < 1) e.push("debe incluir referencias");
  if (c.resources.length < 1) e.push("debe incluir material complementario");
  if (c.passingScore < 50 || c.passingScore > 100) e.push("nota mínima fuera de rango");
  if (!/^\d+\.\d+\.\d+$/.test(c.version)) e.push("versión semántica requerida");
  if (!/^\d{4}-\d{2}-\d{2}$/.test(c.updatedAt)) e.push("fecha de actualización inválida");
  c.modules.forEach((m, i) => {
    const w = `módulo ${i + 1}`;
    if (m.lessons.length < 1) e.push(`${w}: sin lecciones`);
    if (m.summary.length < 80) e.push(`${w}: resumen insuficiente`);
    if (m.quiz.length < 3) e.push(`${w}: mínimo 3 preguntas de evaluación`);
    m.quiz.forEach((q, j) => checkQ(q, `${w} pregunta ${j + 1}`));
    m.lessons.forEach((l, j) => {
      if (l.content.length < 600) e.push(`${w} lección ${j + 1}: contenido insuficiente`);
      if (!l.example && !l.caseStudy) e.push(`${w} lección ${j + 1}: requiere ejemplo o caso práctico`);
      if (!l.activity) e.push(`${w} lección ${j + 1}: requiere actividad`);
    });
  });
  if (!c.modules.some((m) => m.lessons.some((l) => l.example))) e.push("requiere ejemplos empresariales");
  if (!c.modules.some((m) => m.lessons.some((l) => l.caseStudy))) e.push("requiere casos prácticos");
  if (c.finalExam.questions.length < 10) e.push("la evaluación final requiere al menos 10 preguntas");
  if (c.finalExam.questionsPerAttempt > c.finalExam.questions.length) e.push("muestra mayor que el banco");
  c.finalExam.questions.forEach((q, j) => checkQ(q, `final pregunta ${j + 1}`));
  // Distribución de respuestas correctas: evitar patrones obvios (todas en la misma posición).
  const all = [...c.modules.flatMap((m) => m.quiz), ...c.finalExam.questions];
  const share = Math.max(...[0, 1, 2, 3].map((k) => all.filter((q) => q.correct === k).length)) / all.length;
  if (share > 0.8) e.push(`respuestas correctas concentradas en una posición (${Math.round(share * 100)}%)`);
  if (c.isRegulatory && !c.disclaimer) e.push("curso regulatorio sin advertencia de alcance");
  return e;
}
