import { createHash } from "node:crypto";
import type { Course, Question } from "./types";

/**
 * Mezcla las opciones de forma determinista (semilla = código + enunciado) para que la
 * posición de la respuesta correcta no siga patrones. Al ser determinista, los IDs y la
 * clave de respuestas son estables entre regeneraciones de la semilla.
 */
export function shuffleQuestion(q: Question, salt: string): Question {
  const order = q.options.map((_, i) => i);
  let h = createHash("sha256").update(`${salt}|${q.prompt}`).digest();
  for (let i = order.length - 1; i > 0; i--) {
    if (i >= h.length) h = createHash("sha256").update(h).digest();
    const j = h[i] % (i + 1);
    [order[i], order[j]] = [order[j], order[i]];
  }
  return { ...q, options: order.map((i) => q.options[i]), correct: order.indexOf(q.correct) };
}

export function withShuffledOptions(c: Course): Course {
  return {
    ...c,
    modules: c.modules.map((m) => ({ ...m, quiz: m.quiz.map((q) => shuffleQuestion(q, c.code)) })),
    finalExam: { ...c.finalExam, questions: c.finalExam.questions.map((q) => shuffleQuestion(q, c.code)) },
  };
}
