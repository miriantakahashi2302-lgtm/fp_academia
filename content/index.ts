import type { Course } from "./types";
import { withShuffledOptions } from "./shuffle";
import cs001 from "./courses/CS-001-ciberseguridad-para-todos";
import cs002 from "./courses/CS-002-phishing-ingenieria-social";
import cs005 from "./courses/CS-005-fraudes-digitales-empresariales";
import ia001 from "./courses/IA-001-introduccion-ia-empresas";
import ia004 from "./courses/IA-004-ia-responsable-confidencialidad";
import ca001 from "./courses/CA-001-metodologia-5s";
import cs003 from "./courses/CS-003-proteccion-datos-confidencialidad";
import cs004 from "./courses/CS-004-uso-seguro-internet";
import cs006 from "./courses/CS-006-gestion-reporte-incidentes";
import ia002 from "./courses/IA-002-herramientas-ia-trabajo";
import ia003 from "./courses/IA-003-ingenieria-prompts";
import ia005 from "./courses/IA-005-productividad-automatizacion-ia";
import ca002 from "./courses/CA-002-kaizen-mejora-continua";
import ca003 from "./courses/CA-003-ciclo-pdca";
import ca004 from "./courses/CA-004-introduccion-gestion-calidad";
import ca005 from "./courses/CA-005-causa-raiz";
import ca007 from "./courses/CA-007-auditorias-internas";
import hb001 from "./courses/HB-001-atencion-al-cliente";
import hb002 from "./courses/HB-002-liderazgo";
import hb003 from "./courses/HB-003-inteligencia-emocional";
import hb004 from "./courses/HB-004-comunicacion-interna";
import hb005 from "./courses/HB-005-trabajo-en-equipo";
import hb006 from "./courses/HB-006-gestion-del-tiempo";
import hb007 from "./courses/HB-007-conflictos-negociacion";

/** Cursos con contenido completo listos para revisión editorial y carga. */
export const COURSES: Course[] = [ca001, ca002, ca003, ca004, ca005, ca007, cs001, cs002, cs003, cs004, cs005, cs006, hb001, hb002, hb003, hb004, hb005, hb006, hb007, ia001, ia002, ia003, ia004, ia005].map(withShuffledOptions);
