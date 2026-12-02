/** Formato fuente de los cursos de la biblioteca global de Fusión Profesional. */
export type Question = {
  prompt: string;
  options: string[];
  correct: number; // índice de la opción correcta
  explanation: string;
};

export type Lesson = {
  title: string;
  minutes: number;
  content: string;          // Markdown (subconjunto seguro)
  example?: string;         // Ejemplo empresarial
  caseStudy?: string;       // Caso práctico
  activity?: string;        // Actividad de aprendizaje
};

export type Module = {
  title: string;
  summary: string;          // Resumen del módulo
  lessons: Lesson[];
  quiz: Question[];         // Evaluación del módulo
};

export type Reference = { title: string; publisher: string; url?: string; year?: number };

export type Course = {
  code: string;
  academy: "CS" | "IA" | "CA" | "BM" | "HB";
  title: string;
  description: string;
  audience: string;
  level: "basico" | "intermedio" | "avanzado";
  durationMinutes: number;
  objectives: string[];
  prerequisites: string[];
  competencies: string[];
  passingScore: number;
  certificateValidityMonths?: number;
  isRegulatory?: boolean;
  disclaimer?: string;
  version: string;
  updatedAt: string;        // AAAA-MM-DD
  modules: Module[];
  finalExam: { questionsPerAttempt: number; questions: Question[] };
  resources: { title: string; description: string }[];  // Material complementario
  references: Reference[];
};

export const ACADEMIES = {
  CS: { name: "Ciberseguridad y Cultura Digital", order: 1 },
  IA: { name: "Inteligencia Artificial y Productividad", order: 2 },
  CA: { name: "Calidad y Mejora Continua", order: 3 },
  BM: { name: "Buenas Prácticas de Manufactura e Inocuidad", order: 4 },
  HB: { name: "Habilidades y Desarrollo Profesional", order: 5 },
} as const;
