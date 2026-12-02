import { describe, expect, it } from "vitest";
import { COURSES } from "../../content";
import { CATALOG } from "../../content/catalog";
import { validateCourse } from "../../content/validate";

describe("Biblioteca global", () => {
  it.each(COURSES.map((c) => [c.code, c] as const))("%s cumple las reglas editoriales", (_code, c) => {
    expect(validateCourse(c)).toEqual([]);
  });
  it("todo curso completo está en el catálogo", () => {
    for (const c of COURSES) expect(CATALOG.find((x) => x.code === c.code)?.status).toBe("complete");
  });
  it("los códigos del catálogo son únicos", () => {
    expect(new Set(CATALOG.map((c) => c.code)).size).toBe(CATALOG.length);
  });
});

import { shuffleQuestion } from "../../content/shuffle";
describe("mezcla de opciones", () => {
  it("conserva la respuesta correcta y es determinista", () => {
    const q = { prompt: "¿p?", options: ["a", "b", "c", "d"], correct: 1, explanation: "explicación" };
    const s1 = shuffleQuestion(q, "X"), s2 = shuffleQuestion(q, "X");
    expect(s1).toEqual(s2);
    expect(s1.options[s1.correct]).toBe("b");
    expect([...s1.options].sort()).toEqual(["a", "b", "c", "d"]);
  });
});
