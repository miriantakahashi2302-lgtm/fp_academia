import { describe, expect, it } from "vitest";
import { can } from "@/lib/auth/permissions";

describe("Matriz de permisos", () => {
  it("el alumno solo gestiona su propio aprendizaje", () => {
    expect(can(["learner"], "learning.self")).toBe(true);
    expect(can(["learner"], "employees.read")).toBe(false);
    expect(can(["learner"], "reports.read")).toBe(false);
  });
  it("el auditor es de solo lectura", () => {
    expect(can(["auditor"], "employees.read")).toBe(true);
    expect(can(["auditor"], "employees.manage")).toBe(false);
    expect(can(["auditor"], "enrollments.manage")).toBe(false);
  });
  it("el instructor no publica", () => {
    expect(can(["instructor"], "courses.author")).toBe(true);
    expect(can(["instructor"], "courses.publish")).toBe(false);
  });
  it("los roles se combinan", () => {
    expect(can(["instructor", "supervisor"], "team.read")).toBe(true);
  });
});
