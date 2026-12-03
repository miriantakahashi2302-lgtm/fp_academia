/**
 * Catálogo inicial de la biblioteca global. Los cursos con `status: "complete"` tienen
 * contenido desarrollado en content/courses y se cargan en la base. Los `planned`
 * tienen su temario aprobado y quedan en la hoja de ruta editorial (docs/ROADMAP.md);
 * NO se publican hasta tener contenido completo y revisión editorial y técnica.
 */
export type CatalogEntry = {
  code: string;
  title: string;
  topics: string[];
  status: "complete" | "planned";
  regulatory?: boolean;
  note?: string;
};

export const CATALOG: CatalogEntry[] = [
  // ACADEMIA 1 — Ciberseguridad y Cultura Digital
  { code: "CS-001", title: "Ciberseguridad para todos los funcionarios", status: "complete", topics: ["Conceptos fundamentales", "Amenazas informáticas", "Contraseñas seguras", "Autenticación multifactor", "Protección de dispositivos", "Responsabilidad del funcionario"] },
  { code: "CS-002", title: "Prevención de phishing e ingeniería social", status: "complete", topics: ["Correos fraudulentos", "Suplantación de identidad", "Enlaces maliciosos", "Fraudes por WhatsApp", "Ingeniería social", "Cómo reportar incidentes"] },
  { code: "CS-003", title: "Protección de datos y confidencialidad", status: "complete", regulatory: true, topics: ["Información confidencial", "Clasificación de información", "Manejo de datos personales", "Intercambio seguro de documentos", "Protección de información empresarial"] },
  { code: "CS-004", title: "Uso seguro de Internet y herramientas digitales", status: "complete", topics: ["Navegación segura", "Descargas", "Redes Wi-Fi", "Dispositivos personales", "Trabajo remoto", "Buenas prácticas digitales"] },
  { code: "CS-005", title: "Prevención de fraudes digitales empresariales", status: "complete", topics: ["Fraudes financieros", "Suplantación de proveedores", "Solicitudes de transferencias fraudulentas", "Verificación de instrucciones", "Protocolos de prevención"] },
  { code: "CS-006", title: "Gestión y reporte de incidentes de seguridad", status: "complete", topics: ["Identificación de incidentes", "Canales de comunicación", "Acciones iniciales", "Preservación de evidencias", "Responsabilidades"] },
  // ACADEMIA 2 — Inteligencia Artificial y Productividad
  { code: "IA-001", title: "Introducción a la inteligencia artificial en las empresas", status: "complete", topics: ["Conceptos básicos", "Aplicaciones empresariales", "Beneficios", "Limitaciones", "Riesgos", "Uso responsable"] },
  { code: "IA-002", title: "ChatGPT y herramientas de IA para el trabajo", status: "complete", topics: ["Elaboración de instrucciones", "Redacción de documentos", "Análisis de información", "Generación de ideas", "Verificación de resultados"], note: "Mantener enfoque multi-herramienta; las marcas citadas pertenecen a sus titulares." },
  { code: "IA-003", title: "Ingeniería de prompts para funcionarios", status: "complete", topics: ["Contexto", "Objetivos", "Restricciones", "Formatos de salida", "Ejemplos prácticos", "Evaluación de respuestas"] },
  { code: "IA-004", title: "Inteligencia artificial responsable y confidencialidad", status: "complete", topics: ["Protección de información", "Alucinaciones", "Sesgos", "Privacidad", "Validación humana", "Políticas empresariales"] },
  { code: "IA-005", title: "Productividad y automatización con IA", status: "complete", topics: ["Identificación de tareas repetitivas", "Automatización de procesos", "Elaboración de informes", "Organización del trabajo", "Medición de resultados"] },
  // ACADEMIA 3 — Calidad y Mejora Continua
  { code: "CA-001", title: "Metodología 5S", status: "complete", topics: ["Seiri", "Seiton", "Seiso", "Seiketsu", "Shitsuke", "Implementación práctica", "Auditorías 5S", "Indicadores", "Casos administrativos, industriales y logísticos"] },
  { code: "CA-002", title: "Mejora continua y metodología Kaizen", status: "complete", topics: ["Filosofía Kaizen", "Identificación de oportunidades", "Participación de funcionarios", "Mejoras incrementales", "Seguimiento de resultados"] },
  { code: "CA-003", title: "Ciclo PDCA", status: "complete", topics: ["Planificar", "Hacer", "Verificar", "Actuar", "Aplicación empresarial"] },
  { code: "CA-004", title: "Introducción a la gestión de calidad", status: "complete", topics: ["Calidad de productos y servicios", "Satisfacción del cliente", "Enfoque basado en procesos", "Indicadores", "Mejora continua"] },
  { code: "CA-005", title: "Resolución de problemas y análisis de causa raíz", status: "complete", topics: ["Cinco porqués", "Diagrama de Ishikawa", "Pareto", "Identificación de causas", "Acciones correctivas"] },
  { code: "CA-006", title: "Introducción a ISO 9001", status: "complete", regulatory: true, topics: ["Principios de gestión de calidad", "Enfoque a procesos", "Información documentada", "Riesgos y oportunidades", "Mejora continua"], note: "No es una certificación oficial ISO. No reproducir texto normativo protegido por derechos de autor." },
  { code: "CA-007", title: "Auditorías internas y gestión de no conformidades", status: "complete", topics: ["Planificación", "Evidencias", "Hallazgos", "Acciones correctivas", "Seguimiento"] },
  { code: "CA-008", title: "Lean Management y eliminación de desperdicios", status: "complete", topics: ["Valor", "Flujo", "Desperdicios", "Sobreproducción", "Esperas", "Movimientos innecesarios", "Retrabajos"] },
  // ACADEMIA 4 — Buenas Prácticas de Manufactura e Inocuidad
  { code: "BM-001", title: "Buenas Prácticas de Manufactura — BPM", status: "complete", regulatory: true, topics: ["Principios generales", "Higiene personal", "Instalaciones", "Equipos", "Manipulación", "Almacenamiento", "Control de contaminación", "Registros"] },
  { code: "BM-002", title: "Manipulación higiénica de alimentos", status: "complete", regulatory: true, topics: ["Lavado de manos", "Contaminación cruzada", "Higiene", "Temperaturas seguras", "Conservación", "Buenas prácticas"] },
  { code: "BM-003", title: "Limpieza y desinfección", status: "complete", regulatory: true, topics: ["Diferencias entre limpieza y desinfección", "Procedimientos", "Frecuencias", "Responsabilidades", "Registros", "Verificación"] },
  { code: "BM-004", title: "Introducción a HACCP", status: "complete", regulatory: true, topics: ["Peligros biológicos, físicos y químicos", "Principios HACCP", "Puntos críticos de control", "Monitoreo", "Acciones correctivas"] },
  { code: "BM-005", title: "Trazabilidad de productos", status: "complete", regulatory: true, topics: ["Lotes", "Registros", "Identificación", "Seguimiento", "Retiro de productos"] },
  { code: "BM-006", title: "Gestión de alérgenos alimentarios", status: "complete", regulatory: true, topics: ["Alergias y alérgenos principales", "Identificación", "Contaminación cruzada", "Rotulado y comunicación", "Gestión de incidentes"], note: "El temario recibido estaba incompleto; los módulos 1, 4 y 5 fueron propuestos por el equipo editorial y deben validarse con el cliente." },
  // ACADEMIA 5 — Habilidades y Desarrollo Profesional
  { code: "HB-001", title: "Atención al cliente (ATC) de excelencia", status: "complete", topics: ["Cliente y experiencia", "Comunicación con el cliente", "Atención presencial, telefónica y digital", "Clientes difíciles y reclamos", "Calidad de servicio y fidelización"] },
  { code: "HB-002", title: "Liderazgo para jefes y supervisores", status: "complete", topics: ["Rol del líder", "Estilos de liderazgo", "Delegación", "Retroalimentación", "Motivación y desarrollo del equipo", "Seguimiento de resultados"] },
  { code: "HB-003", title: "Inteligencia emocional en el trabajo", status: "complete", topics: ["Autoconocimiento", "Autorregulación", "Motivación", "Empatía", "Habilidades sociales", "Manejo del estrés"] },
  { code: "HB-004", title: "Comunicación interna eficiente", status: "complete", topics: ["Proceso de comunicación", "Canales internos", "Reuniones efectivas", "Comunicación escrita", "Escucha activa", "Comunicación entre áreas"] },
  { code: "HB-005", title: "Trabajo en equipo y colaboración", status: "complete", topics: ["Equipos de alto desempeño", "Roles y responsabilidades", "Confianza", "Colaboración entre áreas", "Herramientas colaborativas"] },
  { code: "HB-006", title: "Gestión del tiempo y organización personal", status: "complete", topics: ["Prioridades", "Planificación", "Interrupciones", "Hábitos productivos", "Equilibrio"] },
  { code: "HB-007", title: "Manejo de conflictos y negociación", status: "complete", topics: ["Origen de los conflictos", "Estilos de respuesta", "Conversaciones difíciles", "Negociación colaborativa", "Acuerdos"] },
  { code: "HB-008", title: "Ética, valores y conducta profesional", status: "complete", topics: ["Ética en el trabajo", "Código de conducta", "Conflictos de interés", "Respeto y no discriminación", "Canales de denuncia"] },
];

export const REGULATORY_DISCLAIMER =
  "Este curso tiene fines formativos y de concienciación. No reemplaza la normativa vigente en su país, " +
  "las indicaciones de la autoridad competente ni el asesoramiento de un profesional especializado. " +
  "Su contenido debe ser revisado por especialistas antes de utilizarse como parte de un programa de cumplimiento.";
