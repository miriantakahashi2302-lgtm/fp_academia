import type { Course } from "../types";

const course: Course = {
  code: "IA-001",
  academy: "IA",
  title: "Introducción a la inteligencia artificial en las empresas",
  description:
    "Curso introductorio que explica, sin tecnicismos innecesarios, qué es la inteligencia artificial, cómo funcionan los modelos de lenguaje, " +
    "dónde aporta valor en una empresa, cuáles son sus límites y riesgos, y qué principios guían su uso responsable.",
  audience: "Todos los funcionarios, mandos medios y directivos que usan o evaluarán herramientas de inteligencia artificial.",
  level: "basico",
  durationMinutes: 150,
  objectives: [
    "Explicar con lenguaje claro qué es la inteligencia artificial y qué es la IA generativa.",
    "Identificar aplicaciones empresariales concretas por área.",
    "Distinguir beneficios reales de expectativas exageradas.",
    "Reconocer las limitaciones de los modelos, como las alucinaciones y la falta de actualización.",
    "Describir los principales riesgos y los principios de uso responsable.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Alfabetización en inteligencia artificial", "Pensamiento crítico", "Uso responsable de la tecnología"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Conceptos básicos",
      summary:
        "La inteligencia artificial agrupa técnicas que permiten a los sistemas realizar tareas que asociamos con la inteligencia humana. La mayoría de las " +
        "herramientas actuales aprenden patrones a partir de datos. La IA generativa produce textos, imágenes o código nuevos a partir de instrucciones.",
      lessons: [
        {
          title: "¿Qué es (y qué no es) la inteligencia artificial?",
          minutes: 25,
          content: `## Una definición práctica

La **inteligencia artificial (IA)** es el conjunto de técnicas que permiten a un sistema informático realizar tareas como reconocer imágenes, comprender textos, hacer predicciones o generar contenido, que antes requerían intervención humana.

## Conceptos clave

- **Algoritmo:** conjunto de pasos que sigue un programa.
- **Aprendizaje automático (machine learning):** en lugar de programar cada regla, el sistema **aprende patrones a partir de ejemplos** (datos). Por ejemplo, a partir de miles de transacciones etiquetadas como "normales" o "sospechosas", aprende a clasificar transacciones nuevas.
- **Modelo:** el resultado del aprendizaje; es lo que luego se usa para predecir o generar.
- **Datos de entrenamiento:** la información con la que se entrenó el modelo. Su calidad determina en gran parte la calidad de los resultados.

## Tipos de uso frecuentes

| Tipo | Qué hace | Ejemplo empresarial |
|---|---|---|
| Clasificación | Asigna categorías | Detectar correos no deseados |
| Predicción | Estima un valor futuro | Pronóstico de ventas o demanda |
| Recomendación | Sugiere opciones | Productos relacionados en una tienda en línea |
| Visión por computadora | Interpreta imágenes | Control de calidad visual en una línea de producción |
| Procesamiento de lenguaje | Comprende y produce texto | Clasificar reclamos, resumir documentos |
| IA generativa | Crea contenido nuevo | Borradores de correos, informes, imágenes |

## Lo que la IA no es

- **No piensa ni comprende como una persona.** Identifica y reproduce patrones.
- **No es infalible.** Puede equivocarse con total seguridad aparente.
- **No reemplaza el juicio profesional** ni la responsabilidad de quien toma decisiones.`,
          example:
            "Una cadena de supermercados usa un modelo de predicción para estimar la demanda diaria de productos frescos por sucursal. El jefe de compras revisa la sugerencia y la ajusta según eventos locales que el modelo desconoce, como un feriado o una feria en la zona.",
          activity:
            "Identifique tres herramientas que usa en su vida diaria o laboral que probablemente incorporan IA (por ejemplo, filtros de correo, traductores, recomendaciones) y describa qué tipo de uso aplica cada una.",
        },
        {
          title: "Cómo funcionan los modelos de lenguaje",
          minutes: 20,
          content: `## IA generativa y modelos de lenguaje

Los **modelos de lenguaje de gran tamaño** (LLM, por sus siglas en inglés) son la base de los asistentes conversacionales actuales. Fueron entrenados con enormes cantidades de texto y aprendieron a **predecir qué palabras tienen sentido a continuación** de un texto dado.

## Consecuencias prácticas de cómo funcionan

1. **Generan texto plausible, no necesariamente verdadero.** Si no "saben" algo, pueden inventar una respuesta convincente.
2. **Tienen una fecha de corte de conocimiento.** Lo ocurrido después puede desconocerse, salvo que la herramienta consulte fuentes actualizadas.
3. **Dependen de la instrucción** (el *prompt*): instrucciones claras, con contexto y formato esperado, producen mejores resultados.
4. **No tienen memoria de su empresa** salvo que se les proporcione información o estén conectados a sus sistemas de forma controlada.
5. **Las respuestas pueden variar** ante la misma pregunta.

## Herramientas disponibles

Existen asistentes de propósito general ofrecidos por distintos proveedores, funciones de IA integradas en aplicaciones de oficina, correo, CRM o ERP, y soluciones especializadas por industria. La elección debe considerar seguridad, privacidad de datos, costos y políticas de la empresa.`,
          caseStudy:
            "Un analista pidió a un asistente de IA un resumen de la normativa laboral vigente sobre vacaciones en su país y lo envió a todos los supervisores sin revisarlo. Días después se detectó que el resumen citaba un artículo inexistente. " +
            "Explique, con lo visto en esta lección, por qué ocurrió y qué debió hacerse.",
          activity:
            "Pida a un asistente de IA autorizado por su empresa que explique un tema que usted domine bien. Evalúe la respuesta: ¿qué es correcto, qué es impreciso y qué falta?",
        },
      ],
      quiz: [
        { prompt: "¿Qué es el aprendizaje automático?", options: ["Programar cada regla manualmente", "Que el sistema aprenda patrones a partir de datos", "Un tipo de computadora", "Un antivirus"], correct: 1, explanation: "El modelo aprende de ejemplos en lugar de reglas escritas una por una." },
        { prompt: "¿Por qué un modelo de lenguaje puede dar una respuesta falsa con seguridad?", options: ["Porque miente intencionalmente", "Porque genera texto plausible, no necesariamente verdadero", "Porque está desconectado de Internet", "Porque el usuario escribió mal"], correct: 1, explanation: "Predice texto probable; si no tiene la información, puede inventarla." },
        { prompt: "Pronosticar la demanda de un producto es un ejemplo de:", options: ["Clasificación", "Predicción", "Visión por computadora", "Generación de imágenes"], correct: 1, explanation: "Estima un valor futuro a partir de datos históricos." },
        { prompt: "¿Qué afirmación sobre la IA es correcta?", options: ["Reemplaza la responsabilidad de quien decide", "No reemplaza el juicio profesional", "Nunca se equivoca", "Comprende igual que una persona"], correct: 1, explanation: "La responsabilidad sigue siendo de las personas." },
      ],
    },
    {
      title: "Aplicaciones empresariales y beneficios",
      summary:
        "La IA aporta valor en tareas repetitivas, de gran volumen de información o de redacción y análisis. Los beneficios típicos son ahorro de tiempo, " +
        "mayor consistencia y mejores decisiones, siempre que el caso de uso esté bien elegido y se mida el resultado.",
      lessons: [
        {
          title: "Dónde aporta valor, área por área",
          minutes: 25,
          content: `## Aplicaciones por área

| Área | Aplicaciones frecuentes |
|---|---|
| Atención al cliente | Respuestas sugeridas, clasificación de reclamos, asistentes para preguntas frecuentes |
| Ventas y marketing | Borradores de propuestas y publicaciones, análisis de clientes, segmentación |
| Recursos humanos | Redacción de descripciones de cargo, materiales de capacitación, análisis de encuestas |
| Finanzas | Detección de anomalías, conciliaciones asistidas, resúmenes de informes |
| Operaciones y logística | Pronóstico de demanda, optimización de rutas, mantenimiento predictivo |
| Calidad | Inspección visual, análisis de causas en reclamos |
| Legal y cumplimiento | Búsqueda en contratos, resúmenes (con revisión profesional) |
| Tecnología | Asistencia en programación, documentación, análisis de registros |

## Beneficios esperables

- **Ahorro de tiempo** en tareas de borrador, resumen y búsqueda.
- **Escalabilidad:** procesar más información con el mismo equipo.
- **Consistencia** en tareas repetitivas.
- **Apoyo a decisiones** con análisis de datos.
- **Accesibilidad:** traducción, transcripción, explicación de documentos complejos.

## Cómo elegir un buen caso de uso

Un buen primer caso de uso:
1. Resuelve una **tarea frecuente** y bien definida.
2. Tiene un **resultado verificable** por una persona.
3. **No involucra** decisiones de alto impacto sobre personas sin revisión humana.
4. Usa **datos que se pueden compartir** con la herramienta según la política de la empresa.
5. Permite **medir** el antes y el después (tiempo, errores, satisfacción).`,
          example:
            "El área de atención al cliente de una aseguradora usa IA para clasificar los correos entrantes por tipo de trámite y sugerir un borrador de respuesta. Los agentes revisan y envían. El tiempo promedio de primera respuesta se redujo de forma significativa, y la calidad se controla con muestreos semanales.",
          activity:
            "Proponga un caso de uso de IA para su área y evalúelo con los cinco criterios de un buen caso de uso.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es un buen primer caso de uso de IA?", options: ["Despedir personal automáticamente", "Redactar borradores de respuestas que una persona revisa", "Aprobar créditos sin revisión", "Firmar contratos"], correct: 1, explanation: "Es una tarea frecuente, verificable y con revisión humana." },
        { prompt: "¿Por qué es importante medir el antes y el después?", options: ["Para justificar la compra sin evidencia", "Para saber si el caso de uso realmente aporta valor", "Porque lo exige la ley", "No es importante"], correct: 1, explanation: "Sin medición no se sabe si hay beneficio real." },
        { prompt: "El mantenimiento predictivo es una aplicación típica de:", options: ["Recursos humanos", "Operaciones", "Marketing", "Legal"], correct: 1, explanation: "Anticipa fallas de equipos a partir de datos de funcionamiento." },
      ],
    },
    {
      title: "Limitaciones y riesgos",
      summary:
        "La IA tiene limitaciones técnicas —alucinaciones, sesgos, desactualización, falta de contexto— y genera riesgos de confidencialidad, " +
        "propiedad intelectual, seguridad, cumplimiento y reputación. Gestionarlos requiere políticas, herramientas aprobadas y validación humana.",
      lessons: [
        {
          title: "Límites técnicos y riesgos empresariales",
          minutes: 25,
          content: `## Limitaciones técnicas

- **Alucinaciones:** respuestas inventadas presentadas con seguridad (datos, citas, normas, cifras).
- **Sesgos:** los modelos pueden reproducir prejuicios presentes en los datos de entrenamiento.
- **Desactualización:** conocimiento con fecha de corte.
- **Falta de contexto:** desconoce las particularidades de su empresa, cliente o país salvo que se le informen.
- **Errores de cálculo o razonamiento** en problemas de varios pasos.
- **Variabilidad:** respuestas diferentes ante la misma consulta.

## Riesgos para la empresa

| Riesgo | Ejemplo |
|---|---|
| Confidencialidad | Pegar datos de clientes o contratos en una herramienta no aprobada |
| Calidad y exactitud | Enviar a un cliente información incorrecta generada por IA |
| Propiedad intelectual | Usar contenido generado sin verificar derechos o licencias |
| Seguridad | Instrucciones maliciosas ocultas en documentos procesados por IA; código inseguro |
| Discriminación | Uso de IA para filtrar candidatos con criterios sesgados |
| Cumplimiento | Tratamiento de datos personales sin base legal |
| Reputación | Contenido inadecuado publicado en nombre de la empresa |
| Dependencia | Pérdida de habilidades o dependencia de un único proveedor |

## Cómo se gestionan

- **Política de uso** de IA aprobada por la dirección.
- **Herramientas aprobadas** con condiciones contractuales sobre los datos.
- **Clasificación de información:** qué puede y qué no puede ingresarse.
- **Validación humana** proporcional al impacto.
- **Capacitación** y canal para consultas y reportes.`,
          example:
            "Una empresa de software detectó que un desarrollador había pegado fragmentos de código propietario y credenciales de prueba en un asistente público. La empresa adoptó una herramienta corporativa con condiciones de no uso de datos para entrenamiento, y publicó una guía sobre qué información no debe ingresarse.",
          caseStudy:
            "Recursos humanos quiere usar IA para ordenar automáticamente 500 postulaciones y entrevistar solo a las 20 mejor puntuadas. " +
            "Identifique los riesgos de esta propuesta y sugiera cómo rediseñarla para un uso responsable.",
          activity:
            "Averigüe si su empresa tiene una política de uso de IA y cuáles son las herramientas aprobadas. Si no existe, anote tres reglas que propondría.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es una alucinación en IA?", options: ["Un error de conexión", "Una respuesta inventada presentada como verdadera", "Una imagen generada", "Una actualización del modelo"], correct: 1, explanation: "El modelo produce contenido falso con apariencia de veracidad." },
        { prompt: "¿Cuál es un riesgo de confidencialidad?", options: ["Usar IA para corregir ortografía de un texto público", "Pegar datos de clientes en una herramienta no aprobada", "Leer un artículo sobre IA", "Usar un traductor con un texto propio sin datos sensibles"], correct: 1, explanation: "Los datos ingresados pueden quedar fuera del control de la empresa." },
        { prompt: "¿De dónde provienen los sesgos de un modelo?", options: ["Del teclado", "Principalmente de los datos de entrenamiento y del diseño del sistema", "De la velocidad de Internet", "No existen"], correct: 1, explanation: "Si los datos reflejan prejuicios, el modelo puede reproducirlos." },
        { prompt: "¿Qué medida ayuda a gestionar los riesgos de IA?", options: ["Prohibir toda tecnología", "Una política de uso con herramientas aprobadas y validación humana", "Usar cualquier herramienta gratuita", "Ocultar su uso"], correct: 1, explanation: "Combina reglas claras, herramientas controladas y supervisión." },
      ],
    },
    {
      title: "Uso responsable",
      summary:
        "Usar IA de forma responsable significa aplicarla con un propósito legítimo, proteger la información, verificar los resultados, ser transparente, " +
        "evitar daños y mantener la responsabilidad humana. Los marcos internacionales de referencia coinciden en estos principios.",
      lessons: [
        {
          title: "Principios y buenas prácticas",
          minutes: 20,
          content: `## Principios de referencia

Distintos organismos internacionales —como la OCDE y la UNESCO— y marcos de gestión de riesgos —como el del NIST— coinciden en principios como:

- **Beneficio y propósito legítimo:** usar la IA para objetivos válidos para la organización y la sociedad.
- **Equidad y no discriminación.**
- **Transparencia:** informar cuando corresponde que se usó IA.
- **Robustez y seguridad.**
- **Privacidad y protección de datos.**
- **Responsabilidad humana:** siempre hay una persona responsable del resultado.

## Diez buenas prácticas para el funcionario

1. Use solo **herramientas aprobadas** por la empresa.
2. **No ingrese** información confidencial, datos personales ni credenciales salvo autorización expresa.
3. Dé **instrucciones claras** con contexto, objetivo y formato.
4. **Verifique** datos, cifras, citas y normas en fuentes confiables.
5. **Revise** el tono y la adecuación antes de enviar o publicar.
6. **Declare** el uso de IA cuando la política o el contexto lo exijan.
7. No use IA para **decisiones de alto impacto sobre personas** sin revisión humana.
8. Respete la **propiedad intelectual**.
9. **Reporte** resultados inadecuados o incidentes.
10. Siga **aprendiendo**: las herramientas cambian rápidamente.

## La regla de la firma

> Si usted firma, envía o publica un contenido generado con ayuda de IA, **el contenido es suyo**: su exactitud y sus consecuencias son su responsabilidad.`,
          example:
            "Un equipo de marketing usa IA para generar ideas de publicaciones. Cada pieza pasa por revisión de un responsable que verifica datos, derechos de imágenes y coherencia con la marca antes de publicarse.",
          activity:
            "Elija una tarea que haya hecho recientemente con IA (o que haría) y revísela con las diez buenas prácticas: ¿cuáles cumplió y cuáles no?",
        },
      ],
      quiz: [
        { prompt: "Si usted envía un informe redactado con ayuda de IA, ¿quién es responsable de su contenido?", options: ["El proveedor de la IA", "Usted", "Nadie", "El área de tecnología"], correct: 1, explanation: "Quien firma o envía asume la responsabilidad." },
        { prompt: "¿Qué principio implica informar cuando se usó IA si corresponde?", options: ["Transparencia", "Velocidad", "Rentabilidad", "Automatización"], correct: 0, explanation: "La transparencia genera confianza y permite evaluar el contenido." },
        { prompt: "¿Qué debe verificarse siempre en una respuesta de IA?", options: ["El color del texto", "Datos, cifras, citas y normas", "Solo la ortografía", "Nada si suena convincente"], correct: 1, explanation: "Son los elementos más propensos a errores o invenciones." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Un modelo de lenguaje genera texto:", options: ["Consultando siempre fuentes verificadas", "Prediciendo palabras plausibles según patrones aprendidos", "Copiando un único documento", "Al azar"], correct: 1, explanation: "Por eso puede ser convincente sin ser correcto." },
      { prompt: "¿Qué significa que un modelo tenga fecha de corte?", options: ["Que dejó de funcionar", "Que puede desconocer hechos posteriores a su entrenamiento", "Que tiene vencimiento comercial", "Que solo funciona de día"], correct: 1, explanation: "Debe verificarse información reciente en fuentes actualizadas." },
      { prompt: "Clasificar reclamos por tipo es un ejemplo de:", options: ["Clasificación", "Predicción numérica", "Generación de imágenes", "Robótica"], correct: 0, explanation: "Asigna categorías a textos." },
      { prompt: "¿Cuál NO es un buen criterio para un primer caso de uso?", options: ["Tarea frecuente", "Resultado verificable", "Decisión automática de alto impacto sobre personas sin revisión", "Beneficio medible"], correct: 2, explanation: "Las decisiones de alto impacto requieren supervisión humana." },
      { prompt: "Una respuesta de IA cita un artículo de ley. ¿Qué hace?", options: ["Lo da por válido", "Lo verifica en la fuente oficial", "Pide a la IA que lo confirme y lo acepta", "Lo publica"], correct: 1, explanation: "Las citas normativas son propensas a alucinaciones." },
      { prompt: "¿Qué información NO debe ingresarse en herramientas no aprobadas?", options: ["Una pregunta general", "Datos personales de clientes y contratos", "Un texto público", "Una receta de cocina"], correct: 1, explanation: "Es información confidencial o protegida." },
      { prompt: "El sesgo en IA puede causar:", options: ["Resultados discriminatorios", "Mayor velocidad", "Menor consumo eléctrico", "Mejor ortografía"], correct: 0, explanation: "Por eso se evalúan los resultados en usos que afectan a personas." },
      { prompt: "¿Qué organismo internacional publicó principios sobre IA confiable adoptados por numerosos países?", options: ["La OCDE", "La FIFA", "La OPEP", "Ninguno"], correct: 0, explanation: "Los Principios de IA de la OCDE son una referencia internacional." },
      { prompt: "¿Qué medida reduce el riesgo de confidencialidad?", options: ["Usar herramientas aprobadas con condiciones sobre los datos", "Usar cualquier herramienta gratuita", "Compartir contraseñas con la IA", "Desactivar el antivirus"], correct: 0, explanation: "Las herramientas corporativas establecen cómo se tratan los datos." },
      { prompt: "¿La IA comprende los textos como una persona?", options: ["Sí, exactamente igual", "No, identifica y reproduce patrones", "Solo en español", "Solo con imágenes"], correct: 1, explanation: "Su funcionamiento se basa en patrones estadísticos." },
      { prompt: "¿Cuál es un beneficio realista de la IA generativa?", options: ["Eliminar todos los errores", "Ahorrar tiempo en borradores y resúmenes que luego se revisan", "Reemplazar la responsabilidad profesional", "Garantizar ventas"], correct: 1, explanation: "Acelera tareas, pero requiere revisión." },
      { prompt: "Una política de uso de IA debería incluir:", options: ["Herramientas aprobadas, información permitida y validación requerida", "Solo el logo de la empresa", "La lista de proveedores de café", "Nada, cada uno decide"], correct: 0, explanation: "Son los elementos básicos para un uso controlado." },
    ],
  },
  resources: [
    { title: "Glosario de inteligencia artificial para no especialistas", description: "Definiciones breves de los términos más usados." },
    { title: "Plantilla de evaluación de casos de uso", description: "Cinco criterios con puntaje para priorizar iniciativas." },
    { title: "Modelo de política de uso de IA", description: "Estructura base para adaptar con asesoramiento legal y de seguridad." },
  ],
  references: [
    { title: "OECD AI Principles", publisher: "Organización para la Cooperación y el Desarrollo Económicos (OCDE)", url: "https://oecd.ai/en/ai-principles" },
    { title: "Recomendación sobre la ética de la inteligencia artificial", publisher: "UNESCO", year: 2021, url: "https://www.unesco.org/es/artificial-intelligence/recommendation-ethics" },
    { title: "Artificial Intelligence Risk Management Framework (AI RMF 1.0)", publisher: "National Institute of Standards and Technology (NIST, EE. UU.)", year: 2023, url: "https://www.nist.gov/itl/ai-risk-management-framework" },
  ],
};

export default course;
