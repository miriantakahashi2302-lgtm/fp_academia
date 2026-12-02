import type { Course } from "../types";

const course: Course = {
  code: "CA-007",
  academy: "CA",
  title: "Auditorías internas y gestión de no conformidades",
  description:
    "Curso para participar en auditorías internas de sistemas de gestión —como auditor o como área auditada— y para gestionar no conformidades: planificación, " +
    "recolección de evidencias, redacción de hallazgos, acciones correctivas y seguimiento hasta verificar su eficacia.",
  audience: "Auditores internos en formación, responsables de calidad, jefaturas y funcionarios de áreas que serán auditadas.",
  level: "intermedio",
  durationMinutes: 200,
  objectives: [
    "Explicar el propósito de una auditoría interna y los principios que la guían.",
    "Planificar un programa y un plan de auditoría, y preparar listas de verificación.",
    "Recolectar evidencias objetivas mediante entrevistas, observación y revisión de registros.",
    "Clasificar y redactar hallazgos claros, verificables y basados en evidencia.",
    "Gestionar no conformidades con análisis de causa y acciones correctivas.",
    "Dar seguimiento y verificar la eficacia de las acciones.",
  ],
  prerequisites: ["CA-004 Introducción a la gestión de calidad.", "Recomendado: CA-005 Resolución de problemas y análisis de causa raíz."],
  competencies: ["Auditoría interna", "Análisis de evidencias", "Comunicación objetiva", "Gestión de acciones correctivas"],
  passingScore: 75,
  disclaimer:
    "Este curso brinda una formación introductoria en auditoría interna basada en prácticas generalmente aceptadas. No constituye una certificación de auditor " +
    "ni reemplaza las normas aplicables, cuyos textos deben consultarse en sus fuentes oficiales.",
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Planificación de la auditoría",
      summary:
        "Una auditoría interna es un proceso sistemático, independiente y documentado para obtener evidencias y evaluar en qué medida se cumplen los criterios. " +
        "Se planifica en dos niveles: el programa anual, basado en riesgos, y el plan de cada auditoría, con objetivo, alcance, criterios, equipo y agenda.",
      lessons: [
        {
          title: "Propósito, principios y programa",
          minutes: 25,
          content: `## ¿Qué es una auditoría interna?

Un **proceso sistemático, independiente y documentado** para obtener **evidencias objetivas** y evaluarlas con el fin de determinar en qué medida se cumplen los **criterios de auditoría** (requisitos de una norma, procedimientos internos, requisitos legales o del cliente).

**No es** una inspección para buscar culpables: es una herramienta de la dirección para conocer el estado real del sistema y **mejorar**.

## Términos clave

| Término | Significado |
|---|---|
| Criterios | Requisitos contra los que se compara (norma, procedimiento, contrato) |
| Evidencia objetiva | Datos verificables: registros, observaciones, declaraciones confirmadas |
| Hallazgo | Resultado de comparar la evidencia con los criterios |
| Conclusión | Resultado de la auditoría tras considerar todos los hallazgos |
| Alcance | Procesos, áreas, sedes y período cubiertos |

## Principios del auditor

Las directrices internacionales para auditar sistemas de gestión (por ejemplo, la norma ISO 19011) destacan principios como:
- **Integridad**: honestidad, imparcialidad y responsabilidad.
- **Presentación ecuánime**: informar con veracidad y exactitud.
- **Debido cuidado profesional.**
- **Confidencialidad** de la información.
- **Independencia**: no auditar el propio trabajo.
- **Enfoque basado en evidencia.**
- **Enfoque basado en riesgos.**

## Programa de auditoría

Planificación de las auditorías de un período (generalmente un año). Considera:
- **Importancia y riesgos** de cada proceso.
- **Resultados de auditorías anteriores** y no conformidades abiertas.
- **Cambios** en procesos, personal o requisitos.
- **Reclamos** y desempeño.

Los procesos críticos o con problemas se auditan con mayor frecuencia.`,
          example:
            "Una empresa de alimentos organizó su programa anual auditando dos veces el proceso de recepción de materias primas (por los reclamos del año anterior) y una vez los procesos de apoyo como compras y capacitación.",
          activity:
            "Haga un listado de los procesos de su empresa y clasifíquelos por riesgo (alto, medio, bajo) para proponer cuántas veces al año auditaría cada uno.",
        },
        {
          title: "Plan de auditoría y lista de verificación",
          minutes: 25,
          content: `## Plan de una auditoría

| Elemento | Ejemplo |
|---|---|
| Objetivo | Verificar el cumplimiento del procedimiento de despacho y su eficacia |
| Alcance | Proceso de despacho, depósito central, último trimestre |
| Criterios | Procedimiento de despacho v3, requisitos del cliente X |
| Equipo auditor | Auditor líder y un auditor, ninguno del área de logística |
| Fecha y agenda | Reunión de apertura, entrevistas, recorrido, revisión de registros, cierre |
| Documentos a revisar | Procedimiento, registros de despacho, reclamos |

El plan se **comunica con anticipación** al área auditada.

## Preparación

- **Leer** los criterios y la documentación del proceso.
- **Revisar** resultados de auditorías anteriores, indicadores y reclamos.
- **Preparar una lista de verificación**: preguntas y evidencias a buscar.

## Lista de verificación

Ayuda a no omitir aspectos importantes. Buenas preguntas son **abiertas** y orientadas a evidencias:

- ❌ "¿Cumplen el procedimiento?" (respuesta sí/no, sin evidencia)
- ✅ "¿Cómo verifican que el pedido está completo antes de cargarlo? ¿Dónde queda registrado? Muéstreme los registros de la última semana."

La lista es una guía, no un límite: si aparecen otros temas relevantes durante la auditoría, se investigan dentro del alcance.

## Reunión de apertura

Breve (10 a 15 minutos): presentar al equipo, confirmar objetivo, alcance y agenda, explicar cómo se informarán los hallazgos y aclarar dudas.`,
          caseStudy:
            "Un auditor interno de compras va a auditar el proceso de compras, que él mismo coordina, \"porque es quien mejor lo conoce\". Su lista de verificación tiene diez preguntas de respuesta sí/no. " +
            "Identifique los problemas y proponga cómo corregirlos.",
          activity:
            "Prepare el plan y una lista de verificación de 10 preguntas abiertas para auditar un proceso que conozca, sin que sea el suyo.",
        },
      ],
      quiz: [
        { prompt: "¿Qué son los criterios de auditoría?", options: ["Las opiniones del auditor", "Los requisitos contra los que se compara la evidencia", "Los nombres de los auditados", "Los horarios"], correct: 1, explanation: "Normas, procedimientos, requisitos legales o del cliente." },
        { prompt: "¿Qué principio impide que una persona audite su propio trabajo?", options: ["Confidencialidad", "Independencia", "Debido cuidado", "Presentación ecuánime"], correct: 1, explanation: "La independencia asegura objetividad." },
        { prompt: "¿Qué procesos se auditan con mayor frecuencia en un programa basado en riesgos?", options: ["Los más simples", "Los críticos o con problemas recientes", "Los que nadie conoce", "Ninguno"], correct: 1, explanation: "Se prioriza según riesgo e importancia." },
        { prompt: "¿Cuál es una buena pregunta de auditoría?", options: ["\"¿Cumplen el procedimiento?\"", "\"¿Cómo verifican el pedido antes de cargarlo? Muéstreme los registros.\"", "\"¿Está todo bien?\"", "\"¿Les gusta su trabajo?\""], correct: 1, explanation: "Es abierta y orientada a evidencia." },
      ],
    },
    {
      title: "Evidencias",
      summary:
        "La evidencia objetiva se obtiene combinando entrevistas, observación de actividades y revisión de documentos y registros, con muestreo adecuado. " +
        "Todo lo que se afirma en un hallazgo debe poder verificarse y quedar registrado en las notas del auditor.",
      lessons: [
        {
          title: "Recolectar evidencia objetiva",
          minutes: 30,
          content: `## Tres fuentes de evidencia

| Fuente | Ejemplo | Cuidado |
|---|---|---|
| **Entrevistas** | Preguntar al operario cómo realiza la tarea | Confirmar lo dicho con registros u observación |
| **Observación** | Ver cómo se prepara un despacho | Observar sin interferir |
| **Documentos y registros** | Procedimiento vigente, planillas de control, informes del sistema | Verificar versión, fecha, firmas, completitud |

**Triangulación**: una evidencia es más sólida cuando varias fuentes coinciden.

## Técnicas de entrevista

- Entrevistar a **quien realiza el trabajo**, no solo al jefe.
- Presentarse, explicar el propósito y generar confianza.
- Preguntas **abiertas**: qué, cómo, cuándo, quién, dónde, muéstreme.
- **Escuchar** más de lo que se habla.
- No discutir, no juzgar, no sugerir respuestas.
- Agradecer y confirmar lo entendido.

## Muestreo

No se revisa todo: se toma una **muestra** representativa.
- Defina el **tamaño** según el volumen y el riesgo (por ejemplo, 10 a 25 registros).
- Seleccione registros de **distintos períodos, turnos o personas**.
- No deje que el auditado elija la muestra.
- Registre qué se revisó: "Se revisaron 20 órdenes de despacho de octubre (números …)".

## Notas del auditor

Registre durante la auditoría:
- Qué se revisó y a quién se entrevistó (cargo, no necesariamente nombre).
- Identificación de documentos y registros (número, fecha, versión).
- Observaciones concretas.

Las notas permiten **fundamentar** los hallazgos y responder preguntas posteriores.

## Evidencia insuficiente

Rumores, opiniones o suposiciones **no son evidencia**. Si algo no puede verificarse, se puede mencionar como aspecto a investigar, pero no como hallazgo.`,
          example:
            "Durante una auditoría de mantenimiento, el jefe aseguró que todas las máquinas tenían mantenimiento mensual. El auditor seleccionó 15 órdenes de trabajo de distintas máquinas y meses: 4 máquinas no tenían registro en dos de los últimos tres meses. Esa fue la evidencia del hallazgo.",
          caseStudy:
            "Un auditor escucha en el comedor que \"en el turno noche nunca se hace el control de temperatura\". Al día siguiente quiere incluirlo como no conformidad en el informe. " +
            "¿Es correcto? ¿Qué debería hacer para determinar si existe un hallazgo?",
          activity:
            "Practique una entrevista de 10 minutos con un colega sobre una tarea de su proceso, usando solo preguntas abiertas, y registre notas como lo haría un auditor.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es la triangulación de evidencias?", options: ["Usar tres auditores", "Confirmar un hecho con varias fuentes coincidentes", "Dibujar un triángulo", "Revisar tres documentos al azar"], correct: 1, explanation: "Fortalece la evidencia." },
        { prompt: "¿Quién debe elegir la muestra de registros?", options: ["El auditado", "El auditor", "El cliente", "Nadie"], correct: 1, explanation: "Evita sesgos en la selección." },
        { prompt: "Un comentario escuchado en el comedor es:", options: ["Evidencia objetiva suficiente", "Información a verificar, no evidencia por sí sola", "Una no conformidad", "Una conclusión"], correct: 1, explanation: "Debe confirmarse con registros u observación." },
        { prompt: "¿A quién conviene entrevistar?", options: ["Solo al gerente", "A quien realiza efectivamente el trabajo", "A un proveedor", "A nadie"], correct: 1, explanation: "Conoce cómo se hace en la práctica." },
      ],
    },
    {
      title: "Hallazgos",
      summary:
        "Los hallazgos resultan de comparar la evidencia con los criterios: pueden ser conformidades, no conformidades, observaciones u oportunidades de mejora. " +
        "Una no conformidad bien redactada indica el requisito, la evidencia y el incumplimiento, de forma objetiva y sin culpar a personas.",
      lessons: [
        {
          title: "Clasificar y redactar hallazgos",
          minutes: 30,
          content: `## Tipos de hallazgos

| Tipo | Significado |
|---|---|
| **Conformidad** | Se cumple el requisito |
| **No conformidad mayor** | Incumplimiento que afecta la capacidad del sistema de lograr sus resultados, o ausencia total de un requisito, o riesgo significativo para el cliente |
| **No conformidad menor** | Incumplimiento puntual que no compromete el sistema |
| **Observación** | Situación que podría derivar en no conformidad si no se atiende |
| **Oportunidad de mejora** | Sugerencia para mejorar, aunque se cumpla el requisito |

La clasificación exacta y sus nombres varían según la organización: lo importante es que estén **definidos** y se apliquen de forma **consistente**.

## Redacción de una no conformidad

Tres partes:
1. **Requisito**: qué se exige (citar el criterio).
2. **Evidencia**: qué se encontró, con datos verificables.
3. **Incumplimiento**: por qué la evidencia no cumple el requisito.

**Ejemplo bien redactado:**
> **Requisito**: el procedimiento de despacho v3, punto 5.2, establece que cada pedido debe tener registrada la verificación de cantidades antes de la carga.
> **Evidencia**: de 20 órdenes de despacho de octubre revisadas, 6 (números 4512, 4520, 4533, 4541, 4547 y 4560) no tienen registro de verificación.
> **Incumplimiento**: no se registra la verificación de cantidades en todos los pedidos según lo exige el procedimiento.

**Mal redactado:**
> "El personal de despacho no cumple los procedimientos y trabaja desordenado."
(Generaliza, no tiene evidencia concreta, juzga a personas.)

## Reunión de cierre

- Agradecer la colaboración.
- Presentar las **conclusiones** y los hallazgos, comenzando por fortalezas.
- Confirmar que los hallazgos se **entienden** y que están basados en evidencia (el área puede aportar evidencia adicional).
- Explicar los **próximos pasos**: informe, plazos para acciones correctivas, seguimiento.

## Informe de auditoría

Incluye objetivo, alcance, criterios, equipo, fechas, resumen de conclusiones, hallazgos clasificados, fortalezas y distribución. Debe emitirse en un **plazo breve** acordado.`,
          example:
            "En una auditoría a un laboratorio, el auditor encontró una balanza con la etiqueta de calibración vencida hacía dos meses y registros de mediciones realizadas con ella. Redactó la no conformidad citando el requisito interno de calibración, identificando la balanza, las fechas y los registros afectados.",
          caseStudy:
            "Redacte correctamente esta no conformidad: \"En RRHH no capacitan a la gente\". Datos: el procedimiento de inducción exige capacitación en seguridad dentro de los primeros 5 días; de 12 legajos de ingresos del último semestre revisados, 4 no tienen registro de esa capacitación.",
          activity:
            "Redacte una no conformidad y una oportunidad de mejora a partir de la entrevista o la lista de verificación que preparó en módulos anteriores.",
        },
      ],
      quiz: [
        { prompt: "¿Qué tres partes tiene una no conformidad bien redactada?", options: ["Nombre, cargo y sanción", "Requisito, evidencia e incumplimiento", "Fecha, hora y lugar", "Problema, culpable y castigo"], correct: 1, explanation: "Permite que sea objetiva y verificable." },
        { prompt: "Una sugerencia para mejorar aunque se cumpla el requisito es:", options: ["No conformidad mayor", "Oportunidad de mejora", "No conformidad menor", "Conclusión"], correct: 1, explanation: "No implica incumplimiento." },
        { prompt: "¿Qué hace inadecuada la frase \"el personal trabaja desordenado\"?", options: ["Es demasiado precisa", "Generaliza, no aporta evidencia y juzga a personas", "Es muy breve", "Cita el requisito"], correct: 1, explanation: "Los hallazgos deben ser objetivos y concretos." },
        { prompt: "En la reunión de cierre se recomienda:", options: ["Comenzar por las sanciones", "Presentar conclusiones y hallazgos, comenzando por fortalezas", "No explicar los próximos pasos", "Discutir quién tuvo la culpa"], correct: 1, explanation: "Favorece la aceptación y la mejora." },
      ],
    },
    {
      title: "Gestión de no conformidades y acciones correctivas",
      summary:
        "Cada no conformidad se gestiona en un circuito: registro, contención y corrección, análisis de causa raíz, plan de acciones correctivas con responsables " +
        "y plazos, e implementación. Las no conformidades pueden provenir de auditorías, reclamos, controles internos o incidentes.",
      lessons: [
        {
          title: "Del hallazgo a la acción",
          minutes: 25,
          content: `## Fuentes de no conformidades

- Auditorías internas y externas.
- Reclamos de clientes.
- Controles de calidad e inspecciones.
- Incidentes y accidentes.
- Incumplimiento de indicadores u objetivos.
- Detección por los propios funcionarios.

## Circuito de gestión

1. **Registrar**: descripción, fuente, fecha, área, clasificación.
2. **Contener y corregir**: limitar el impacto inmediato (por ejemplo, segregar producto, completar registros faltantes cuando corresponda).
3. **Analizar la causa raíz** (cinco porqués, Ishikawa, datos; ver CA-005).
4. **Evaluar** si existen o podrían ocurrir no conformidades similares en otros lugares.
5. **Definir acciones correctivas** que eliminen la causa.
6. **Implementar** con responsables y plazos.
7. **Verificar la eficacia** (siguiente módulo).
8. **Actualizar** documentación y riesgos si corresponde.

## Responsabilidades

- El **área auditada** es responsable de analizar causas y proponer acciones.
- El **auditor** no impone soluciones (preserva su independencia), pero puede evaluar si el plan es razonable.
- **Calidad** administra el registro y el seguimiento.
- La **dirección** asegura recursos y revisa los resultados.

## Ejemplo de plan

| No conformidad | Causa raíz | Acción correctiva | Responsable | Plazo |
|---|---|---|---|---|
| 6 de 20 pedidos sin verificación registrada | El campo de verificación no es obligatorio en el sistema y en picos de trabajo se omite | Hacer el campo obligatorio para habilitar la carga; ajustar dotación en picos | Jefe de logística / Sistemas | 30 días |

## Errores frecuentes

- Proponer solo la corrección ("completar los registros faltantes").
- "Capacitar nuevamente" como única acción.
- Plazos irreales o sin responsable.
- Cerrar la no conformidad apenas se implementa la acción, sin verificar eficacia.`,
          example:
            "Tras una no conformidad por registros de limpieza incompletos, el área analizó la causa: las planillas estaban en una oficina alejada del área de producción. La acción correctiva fue ubicar la planilla en el punto de uso con un soporte y un bolígrafo atado. Los registros se completaron de forma consistente desde entonces.",
          caseStudy:
            "Un área responde a una no conformidad con el plan: \"Acción: se completarán los registros faltantes. Responsable: el área. Plazo: a la brevedad\". " +
            "Evalúe el plan y reescríbalo de forma adecuada, suponiendo una causa raíz razonable.",
          activity:
            "Para la no conformidad que redactó en el módulo anterior, complete el circuito: contención, análisis de causa raíz y plan de acciones correctivas.",
        },
      ],
      quiz: [
        { prompt: "¿Quién es responsable de proponer las acciones correctivas?", options: ["El auditor", "El área auditada", "El cliente", "Un proveedor"], correct: 1, explanation: "El auditor preserva su independencia." },
        { prompt: "\"Completar los registros faltantes\" es:", options: ["Una acción correctiva completa", "Una corrección que no elimina la causa", "Una acción preventiva", "Una auditoría"], correct: 1, explanation: "Hay que atacar por qué no se registró." },
        { prompt: "¿Qué paso sigue a la contención y corrección?", options: ["Cerrar la no conformidad", "Analizar la causa raíz", "Sancionar", "Archivar"], correct: 1, explanation: "Sin causa raíz no hay acción eficaz." },
        { prompt: "¿Por qué evaluar si existen no conformidades similares en otros lugares?", options: ["Para ampliar sanciones", "Para extender las acciones y prevenir repeticiones", "No es necesario", "Para alargar el informe"], correct: 1, explanation: "El mismo problema puede existir en otras áreas." },
      ],
    },
    {
      title: "Seguimiento",
      summary:
        "El seguimiento confirma que las acciones se implementaron en plazo y, sobre todo, que fueron eficaces: el problema no se repite. Se gestiona con un registro " +
        "de no conformidades, indicadores del proceso de auditoría y la revisión periódica por la dirección.",
      lessons: [
        {
          title: "Verificar eficacia y cerrar",
          minutes: 25,
          content: `## Dos verificaciones distintas

| Verificación | Pregunta | Cuándo |
|---|---|---|
| **Implementación** | ¿Se hizo lo planificado? | Al vencer el plazo de la acción |
| **Eficacia** | ¿Se eliminó la causa? ¿El problema dejó de ocurrir? | Después de un período suficiente de funcionamiento |

Una no conformidad se **cierra** cuando se verificó la **eficacia**, no solo la implementación.

## Cómo verificar la eficacia

- Revisar una **nueva muestra** de registros posteriores a la acción.
- Analizar la **tendencia** del indicador relacionado.
- Comprobar que **no hubo reclamos** o incidentes del mismo tipo.
- Observar en el lugar que el nuevo método se aplica.

Si no fue eficaz: **reabrir**, revisar el análisis de causa y definir nuevas acciones.

## Registro de no conformidades

| N.º | Fecha | Fuente | Área | Descripción | Clasificación | Causa raíz | Acción | Responsable | Plazo | Implementada | Eficaz | Cierre |
|---|---|---|---|---|---|---|---|---|---|---|---|---|

## Indicadores del proceso de auditoría y acciones

- % de auditorías del programa realizadas en plazo.
- % de acciones correctivas implementadas en plazo.
- % de no conformidades cerradas como eficaces.
- No conformidades **repetidas** (mismo problema, misma área).
- Antigüedad promedio de las no conformidades abiertas.

## Revisión por la dirección

Los resultados de auditorías y el estado de las acciones se presentan periódicamente a la dirección, que evalúa el desempeño del sistema, asigna recursos y define prioridades.

## Cultura

Las auditorías aportan valor cuando las áreas las ven como **ayuda para mejorar** y no como una amenaza. Auditores respetuosos, hallazgos objetivos y acciones útiles construyen esa confianza.`,
          example:
            "Tres meses después de hacer obligatorio el campo de verificación de cantidades, el auditor revisó 25 nuevas órdenes de despacho: todas tenían la verificación registrada, y los reclamos por cantidades incorrectas bajaron de 11 a 2 por mes. La no conformidad se cerró como eficaz.",
          caseStudy:
            "El registro de no conformidades de una empresa muestra 48 no conformidades abiertas, 15 con más de un año de antigüedad, y la misma no conformidad de calibración repetida en las tres últimas auditorías. " +
            "Analice la situación y proponga medidas de gestión para el responsable de calidad y la dirección.",
          activity:
            "Diseñe el registro de no conformidades para su área y defina cómo y cuándo verificaría la eficacia de la acción que planificó.",
        },
      ],
      quiz: [
        { prompt: "¿Cuándo se cierra una no conformidad?", options: ["Al registrarla", "Cuando se implementa la acción", "Cuando se verifica la eficacia de la acción", "Al final del año"], correct: 2, explanation: "Implementar no garantiza resolver." },
        { prompt: "Una no conformidad que se repite en varias auditorías indica:", options: ["Buen funcionamiento", "Que las acciones no fueron eficaces o no atacaron la causa", "Que el auditor se equivoca", "Nada relevante"], correct: 1, explanation: "Debe reabrirse el análisis." },
        { prompt: "¿Qué indicador mide la gestión de acciones?", options: ["Ventas por mes", "% de acciones correctivas implementadas en plazo", "Temperatura de la oficina", "Cantidad de empleados"], correct: 1, explanation: "Refleja la capacidad de respuesta." },
        { prompt: "¿Quién revisa periódicamente los resultados de auditorías para decidir recursos y prioridades?", options: ["Un proveedor", "La dirección", "El cliente", "Solo el auditor"], correct: 1, explanation: "Forma parte de la revisión por la dirección." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Una auditoría interna es:", options: ["Una búsqueda de culpables", "Un proceso sistemático, independiente y documentado para evaluar el cumplimiento de criterios", "Una reunión informal", "Una inspección policial"], correct: 1, explanation: "Es una herramienta de mejora para la dirección." },
      { prompt: "¿Qué define el alcance de una auditoría?", options: ["El sueldo del auditor", "Procesos, áreas, sedes y período cubiertos", "El color del informe", "La cantidad de preguntas"], correct: 1, explanation: "Delimita qué se audita." },
      { prompt: "El programa de auditoría se basa principalmente en:", options: ["Sorteo", "Importancia y riesgos de los procesos y resultados anteriores", "Preferencias personales", "Orden alfabético"], correct: 1, explanation: "Enfoque basado en riesgos." },
      { prompt: "¿Qué es evidencia objetiva?", options: ["Una opinión", "Datos verificables como registros, observaciones y declaraciones confirmadas", "Un rumor", "Una suposición del auditor"], correct: 1, explanation: "Es la base de todo hallazgo." },
      { prompt: "Al revisar registros, el auditor debe:", options: ["Revisar los que el área elige", "Seleccionar una muestra representativa él mismo", "Revisar solo uno", "No revisar registros"], correct: 1, explanation: "Evita sesgos." },
      { prompt: "Un incumplimiento que compromete la capacidad del sistema se clasifica habitualmente como:", options: ["Oportunidad de mejora", "No conformidad mayor", "Conformidad", "Observación"], correct: 1, explanation: "Por su impacto en el sistema." },
      { prompt: "¿Cuál es una no conformidad bien redactada?", options: ["\"Mantenimiento no hace su trabajo\"", "\"El plan exige mantenimiento mensual; 4 de 15 órdenes revisadas no tienen registro en septiembre; no se cumple la frecuencia\"", "\"Todo está mal\"", "\"Faltan cosas\""], correct: 1, explanation: "Incluye requisito, evidencia e incumplimiento." },
      { prompt: "¿Por qué el auditor no impone las acciones correctivas?", options: ["Porque no le interesa", "Para preservar su independencia; el área es responsable", "Porque está prohibido opinar", "Porque no sabe"], correct: 1, explanation: "El área auditada analiza y propone." },
      { prompt: "Completar registros faltantes sin analizar por qué faltaban es:", options: ["Una acción correctiva eficaz", "Solo una corrección", "Una acción preventiva", "Un cierre válido"], correct: 1, explanation: "No elimina la causa." },
      { prompt: "¿Cómo se verifica la eficacia de una acción?", options: ["Preguntando si se implementó", "Revisando registros posteriores, tendencias y ausencia de repetición", "Firmando el plan", "No se verifica"], correct: 1, explanation: "La eficacia se demuestra con resultados." },
      { prompt: "En la reunión de apertura se:", options: ["Presentan las sanciones", "Confirman objetivo, alcance y agenda", "Redactan los hallazgos", "Cierra la auditoría"], correct: 1, explanation: "Prepara el trabajo de auditoría." },
      { prompt: "¿Qué actitud construye confianza en el proceso de auditoría?", options: ["Hallazgos objetivos y trato respetuoso", "Buscar culpables", "Hallazgos sin evidencia", "Ocultar el informe"], correct: 0, explanation: "Las áreas ven la auditoría como ayuda para mejorar." },
    ],
  },
  resources: [
    { title: "Plantilla de programa anual de auditorías", description: "Procesos, riesgo, frecuencia, fechas y equipo auditor." },
    { title: "Plantilla de plan de auditoría", description: "Objetivo, alcance, criterios, equipo y agenda." },
    { title: "Lista de verificación modelo", description: "Preguntas abiertas y evidencias a buscar por proceso." },
    { title: "Formulario de no conformidad y acción correctiva", description: "Requisito, evidencia, incumplimiento, causa, acciones y verificación de eficacia." },
    { title: "Registro de no conformidades", description: "Planilla con indicadores de seguimiento." },
  ],
  references: [
    { title: "ISO 19011 — Directrices para la auditoría de los sistemas de gestión (referencia general)", publisher: "International Organization for Standardization (ISO)" },
    { title: "The ASQ Auditing Handbook (4.ª ed.)", publisher: "J. P. Russell (ed.). ASQ Quality Press", year: 2013 },
    { title: "Juran's Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)", publisher: "Joseph A. De Feo (ed.). McGraw-Hill", year: 2016 },
  ],
};

export default course;
