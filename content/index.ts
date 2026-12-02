import type { Course } from "./types";
import { withShuffledOptions } from "./shuffle";
import cs001 from "./courses/CS-001-ciberseguridad-para-todos";
import ca001 from "./courses/CA-001-metodologia-5s";

/** Cursos con contenido completo listos para revisión editorial y carga. */
export const COURSES: Course[] = [cs001, ca001].map(withShuffledOptions);
