import type { Course } from "./types";
import { withShuffledOptions } from "./shuffle";
import cs001 from "./courses/CS-001-ciberseguridad-para-todos";
import cs002 from "./courses/CS-002-phishing-ingenieria-social";
import cs005 from "./courses/CS-005-fraudes-digitales-empresariales";
import ia001 from "./courses/IA-001-introduccion-ia-empresas";
import ia004 from "./courses/IA-004-ia-responsable-confidencialidad";
import ca001 from "./courses/CA-001-metodologia-5s";

/** Cursos con contenido completo listos para revisión editorial y carga. */
export const COURSES: Course[] = [cs001, cs002, cs005, ia001, ia004, ca001].map(withShuffledOptions);
