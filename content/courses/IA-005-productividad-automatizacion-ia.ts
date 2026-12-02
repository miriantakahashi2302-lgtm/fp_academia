import type { Course } from "../types";

const course: Course = {
  code: "IA-005",
  academy: "IA",
  title: "Productividad y automatización con IA",
  description:
    "Curso orientado a resultados: cómo identificar tareas repetitivas que pueden simplificarse o automatizarse con inteligencia artificial, diseñar " +
    "flujos de trabajo con control humano, elaborar informes más rápido, organizar mejor el trabajo y medir el impacto real de estas mejoras.",
  audience: "Funcionarios, analistas, jefaturas y responsables de procesos que desean mejorar la productividad de su área con IA.",
  level: "intermedio",
  durationMinutes: 160,
  objectives: [
    "Identificar y priorizar tareas repetitivas candidatas a simplificación o automatización.",
    "Diseñar un flujo de trabajo con IA que mantenga puntos de control humano.",
    "Elaborar informes y reportes periódicos con apoyo de IA de forma confiable.",
    "Organizar el trabajo personal y del equipo con herramientas asistidas.",
    "Medir resultados con una línea base e indicadores de tiempo, calidad y adopción.",
  ],
  prerequisites: ["IA-002 ChatGPT y herramientas de IA para el trabajo.", "IA-004 Inteligencia artificial responsable y confidencialidad."],
  competencies: ["Mejora de procesos con IA", "Gestión del tiempo", "Medición de resultados"],
  passingScore: 75,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Identificación de tareas repetitivas",
      summary:
        "Las mejores oportunidades están en tareas frecuentes, basadas en reglas o en texto, que consumen tiempo y tienen un resultado verificable. " +
        "Un inventario de tareas con frecuencia, tiempo, riesgo y valor permite priorizar dónde aplicar IA primero.",
      lessons: [
        {
          title: "Inventario y priorización de tareas",
          minutes: 25,
          content: `## ¿Qué tareas son buenas candidatas?

| Característica | Ejemplos |
|---|---|
| Frecuentes | Respuestas a consultas similares, reportes semanales |
| Basadas en texto | Redactar, resumir, clasificar, traducir |
| Con reglas claras | Verificar que un formulario esté completo |
| Que consumen tiempo pero aportan poco valor | Copiar datos entre sistemas, dar formato |
| Con resultado verificable | Una minuta, una clasificación, un borrador |

**Malas candidatas** (al menos al comienzo): decisiones de alto impacto sobre personas, tareas que requieren juicio experto sin posibilidad de verificación, procesos con datos restringidos sin herramienta aprobada.

## Inventario de tareas

Durante una o dos semanas, registre:

| Tarea | Frecuencia | Tiempo por vez | Tiempo mensual | Tipo | Riesgo | Valor percibido |
|---|---|---|---|---|---|---|

**Tiempo mensual** = frecuencia mensual × tiempo por vez.

## Matriz de priorización

Ubique cada tarea según **impacto** (tiempo ahorrable, mejora de calidad) y **facilidad** (herramientas disponibles, datos permitidos, complejidad):

- **Alto impacto / alta facilidad:** comenzar aquí (victorias rápidas).
- **Alto impacto / baja facilidad:** planificar como proyecto.
- **Bajo impacto / alta facilidad:** hacer si sobra tiempo.
- **Bajo impacto / baja facilidad:** descartar.

## Primero simplificar, después automatizar

Antes de aplicar IA, pregunte: **¿esta tarea es necesaria? ¿Se puede eliminar o simplificar?** Automatizar un proceso innecesario solo produce desperdicio más rápido.`,
          example:
            "Un equipo de cuentas por cobrar registró sus tareas durante dos semanas. Descubrió que redactar recordatorios de pago personalizados le llevaba 18 horas al mes. Con plantillas e IA para borradores que luego revisaban, bajó a 5 horas, y la tasa de respuesta de los clientes no cambió.",
          activity:
            "Registre durante cinco días hábiles sus tareas repetitivas con frecuencia y tiempo. Calcule el tiempo mensual y ubique las cinco principales en la matriz de priorización.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es una buena tarea candidata para IA?", options: ["Decidir despidos", "Redactar borradores de respuestas frecuentes", "Firmar contratos", "Aprobar pagos sin control"], correct: 1, explanation: "Es frecuente, basada en texto y verificable." },
        { prompt: "Una tarea toma 15 minutos y se hace 40 veces al mes. ¿Cuál es su tiempo mensual?", options: ["4 horas", "10 horas", "6 horas", "40 horas"], correct: 1, explanation: "15 × 40 = 600 minutos = 10 horas." },
        { prompt: "¿Por dónde conviene comenzar según la matriz?", options: ["Bajo impacto y baja facilidad", "Alto impacto y alta facilidad", "Cualquier tarea", "Las tareas de mayor riesgo"], correct: 1, explanation: "Generan resultados rápidos y aprendizaje." },
        { prompt: "¿Qué preguntar antes de automatizar una tarea?", options: ["Si se puede eliminar o simplificar", "Cuánto cuesta la computadora", "Quién la inventó", "Nada"], correct: 0, explanation: "Automatizar lo innecesario es desperdicio." },
      ],
    },
    {
      title: "Automatización de procesos con control humano",
      summary:
        "La automatización con IA combina tres niveles: asistencia (la IA sugiere, la persona hace), semiautomatización (la IA prepara, la persona aprueba) " +
        "y automatización supervisada (el sistema actúa con controles y revisión por muestreo). El nivel depende del riesgo de la tarea.",
      lessons: [
        {
          title: "Diseñar flujos de trabajo con IA",
          minutes: 25,
          content: `## Niveles de automatización

| Nivel | Descripción | Ejemplo |
|---|---|---|
| 1. Asistencia | La persona usa la IA como ayuda puntual | Pedir un borrador de correo |
| 2. Semiautomatización | Un flujo prepara el resultado; la persona revisa y aprueba | Clasificación automática de reclamos con validación del analista |
| 3. Automatización supervisada | El sistema ejecuta; las personas controlan por muestreo y excepciones | Etiquetado de documentos internos de bajo riesgo |

Cuanto mayor el **riesgo** (clientes, dinero, personas, seguridad, cumplimiento), **más control humano** se requiere.

## Herramientas habituales

- Funciones de IA integradas en el correo, la suite de oficina, el CRM o la mesa de ayuda.
- Plataformas de automatización de flujos (conectan aplicaciones con reglas "si ocurre esto, haz aquello").
- Asistentes corporativos con acceso controlado a documentos internos.

Use solo las aprobadas por la empresa y con el área de tecnología involucrada.

## Diseño de un flujo en 6 pasos

1. **Describir el proceso actual** (entradas, pasos, salidas, responsables, tiempos).
2. **Marcar** qué pasos son candidatos para IA.
3. **Definir el punto de control humano**: quién revisa, qué revisa y con qué criterio.
4. **Definir excepciones**: qué casos van siempre a una persona (montos altos, clientes clave, baja confianza).
5. **Probar** con casos reales anonimizados y medir.
6. **Documentar** el flujo, responsables y cómo detenerlo si falla.

## Errores frecuentes

- Automatizar sin dueño del proceso.
- No prever qué pasa cuando la IA se equivoca.
- Eliminar la revisión humana porque "funcionó bien la primera semana".
- Conectar herramientas a datos sensibles sin evaluación de seguridad.`,
          example:
            "La mesa de ayuda interna de una empresa clasifica los pedidos con IA y propone una respuesta para consultas frecuentes (nivel 2). Los pedidos sobre accesos, bajas de usuarios o seguridad se derivan siempre a un técnico. Mensualmente se revisa una muestra de clasificaciones.",
          caseStudy:
            "Un área de compras quiere que la IA lea las facturas de proveedores, las cargue al sistema y las apruebe automáticamente si el monto coincide con la orden de compra. " +
            "Identifique los riesgos (incluidos los de fraude, ver CS-005), proponga el nivel de automatización adecuado y los puntos de control.",
          activity:
            "Dibuje el flujo de una tarea priorizada en el módulo anterior aplicando los seis pasos, y marque claramente el punto de control humano y las excepciones.",
        },
      ],
      quiz: [
        { prompt: "En la semiautomatización:", options: ["La IA decide sola sin revisión", "La IA prepara y una persona revisa y aprueba", "No se usa IA", "El cliente aprueba"], correct: 1, explanation: "Combina eficiencia con control humano." },
        { prompt: "¿Qué determina el nivel de control humano necesario?", options: ["El color de la herramienta", "El riesgo de la tarea", "La hora del día", "El tamaño del archivo"], correct: 1, explanation: "A mayor riesgo, más control." },
        { prompt: "¿Qué son las excepciones en un flujo automatizado?", options: ["Errores sin importancia", "Casos que siempre deben ir a una persona", "Casos que se ignoran", "Días feriados"], correct: 1, explanation: "Por ejemplo, montos altos o clientes clave." },
        { prompt: "¿Cuál es un error frecuente al automatizar?", options: ["Definir un dueño del proceso", "Eliminar la revisión humana tras una semana sin errores", "Probar con casos reales anonimizados", "Documentar el flujo"], correct: 1, explanation: "El buen desempeño inicial no garantiza ausencia de errores." },
      ],
    },
    {
      title: "Elaboración de informes y organización del trabajo",
      summary:
        "La IA acelera los informes periódicos cuando los datos provienen de fuentes confiables, la estructura está estandarizada y las conclusiones las valida una persona. " +
        "También ayuda a planificar, priorizar y preparar reuniones, siempre que se mantenga el criterio propio sobre prioridades.",
      lessons: [
        {
          title: "Informes confiables en menos tiempo",
          minutes: 20,
          content: `## Flujo recomendado para informes periódicos

1. **Datos de fuentes oficiales** (sistema, planilla controlada). La IA no inventa ni completa datos faltantes.
2. **Cálculos** en la herramienta de datos (planilla, sistema de reportes), no "a ojo" de la IA.
3. **Estructura fija** del informe: resumen, indicadores, variaciones, causas, acciones.
4. **IA para redactar**: a partir de la tabla de indicadores y las notas del responsable, redacta el texto con la estructura definida.
5. **Validación** del responsable: cifras, interpretación y conclusiones.

## Instrucción modelo

*"Con la tabla de indicadores del mes (entre etiquetas) y mis notas sobre causas, redacta el informe mensual con las secciones: Resumen (3 líneas), Indicadores destacados, Desvíos y causas, Acciones propuestas. No calcules nuevos valores ni agregues causas que no estén en mis notas; si falta información, márcala con [COMPLETAR]."*

## Qué no delegar

- La **interpretación final** y las recomendaciones a la dirección.
- La **validación** de cifras.
- La decisión sobre qué **comunicar** y a quién.`,
          example:
            "El jefe de producción de una planta de envases preparaba su informe semanal en dos horas. Con la estructura fija, la tabla exportada del sistema y la IA para redactar, lo hace en 40 minutos, dedicando ese tiempo a revisar las causas con su equipo.",
          activity:
            "Defina la estructura fija de un informe periódico de su área y redacte la instrucción modelo correspondiente.",
        },
        {
          title: "Organizar el trabajo",
          minutes: 20,
          content: `## Usos para la organización personal y del equipo

- **Planificar la semana:** a partir de una lista de pendientes con fechas, pedir una propuesta de agenda por bloques.
- **Priorizar:** clasificar tareas por urgencia e importancia (matriz de Eisenhower), revisando usted el resultado.
- **Preparar reuniones:** agenda con objetivos y tiempos; preguntas clave; materiales previos.
- **Después de las reuniones:** minutas con acuerdos, responsables y fechas a partir de sus notas o de una transcripción autorizada.
- **Dividir proyectos** en tareas y estimar esfuerzos como punto de partida.
- **Correo:** resumir hilos largos, proponer respuestas, identificar pendientes.

## Cuidados

- Las herramientas de **transcripción y resumen de reuniones** requieren informar y, cuando corresponda, obtener el consentimiento de los participantes; respete la política de la empresa.
- La IA **no conoce sus prioridades** estratégicas: valide siempre la priorización.
- No convierta la organización en otra tarea: use plantillas simples y constantes.

## Hábitos de productividad que la IA potencia (pero no reemplaza)

- Bloques de concentración sin interrupciones.
- Revisión semanal de pendientes.
- Acuerdos claros al cierre de cada reunión.
- Decir "no" o renegociar plazos cuando la carga excede la capacidad.`,
          caseStudy:
            "Una coordinadora usa una herramienta para transcribir y resumir automáticamente todas las reuniones del equipo, incluidas las conversaciones individuales de desempeño, sin avisar a los participantes. " +
            "¿Qué problemas identifica? ¿Cómo debería usar la herramienta?",
          activity:
            "Pida a la herramienta aprobada que organice su lista de pendientes de la próxima semana en una agenda por bloques. Ajuste la propuesta según sus prioridades reales.",
        },
      ],
      quiz: [
        { prompt: "En un informe asistido por IA, ¿dónde deben hacerse los cálculos?", options: ["Los estima la IA", "En la herramienta de datos (planilla o sistema)", "Se inventan si faltan", "No hacen falta"], correct: 1, explanation: "Asegura exactitud y trazabilidad." },
        { prompt: "¿Qué no se debe delegar a la IA en un informe?", options: ["Dar formato", "La validación de cifras y las conclusiones finales", "Corregir ortografía", "Organizar secciones"], correct: 1, explanation: "La responsabilidad analítica es del responsable." },
        { prompt: "Antes de transcribir una reunión con IA, conviene:", options: ["Hacerlo en secreto", "Informar a los participantes y respetar la política", "Publicar la transcripción", "Grabar solo a algunos"], correct: 1, explanation: "Protege la privacidad y la confianza." },
        { prompt: "¿Qué marca [COMPLETAR] en la instrucción modelo?", options: ["Datos inventados", "Información faltante que el responsable debe agregar", "Un error de la IA", "El título"], correct: 1, explanation: "Evita que la IA complete con suposiciones." },
      ],
    },
    {
      title: "Medición de resultados",
      summary:
        "Sin medición no hay mejora demostrable. Se establece una línea base antes del cambio y se miden tiempo, calidad, adopción y satisfacción. " +
        "Los resultados se comparan con honestidad, incluidos los costos y el tiempo de revisión, para decidir si escalar, ajustar o abandonar la iniciativa.",
      lessons: [
        {
          title: "Indicadores y retorno",
          minutes: 25,
          content: `## Línea base

Antes de cambiar el proceso, mida durante un período representativo:
- **Tiempo** por tarea o por ciclo.
- **Volumen** procesado.
- **Calidad:** errores, retrabajos, reclamos.
- **Satisfacción** de clientes internos o externos (si aplica).

## Indicadores después del cambio

| Dimensión | Indicador | Ejemplo |
|---|---|---|
| Tiempo | Minutos por tarea (incluida la revisión) | De 15 a 6 minutos por respuesta |
| Calidad | Tasa de errores o correcciones | Correcciones del revisor por cada 100 documentos |
| Volumen | Tareas procesadas por persona | Consultas resueltas por día |
| Adopción | % del equipo que usa el flujo | 8 de 10 analistas |
| Satisfacción | Encuesta breve | Satisfacción del cliente interno |
| Costo | Licencias, consumo, horas de configuración | USD por mes |

> Incluya siempre el **tiempo de revisión**: un borrador que se genera en 10 segundos pero requiere 20 minutos de corrección quizás no ahorre tiempo.

## Cálculo simple del ahorro

**Horas ahorradas al mes** = (tiempo antes − tiempo después) × cantidad mensual de tareas.

Ejemplo: (15 − 6) minutos × 400 respuestas = 3.600 minutos = **60 horas al mes**.

Compare con los **costos** (licencias, consumo, configuración, capacitación) para estimar el retorno.

## Decidir con datos

- **Escalar** si mejora tiempo y calidad con riesgos controlados.
- **Ajustar** si el tiempo mejora pero la calidad empeora (más revisión, mejores instrucciones).
- **Abandonar** si no hay beneficio neto o los riesgos superan el ahorro.

## Comunicar resultados

Informe a la jefatura con datos: línea base, resultados, costos, riesgos y próximos pasos. Reconozca al equipo y comparta lo aprendido con otras áreas.`,
          example:
            "El área de RRHH de una empresa de servicios midió durante un mes el tiempo de redacción de descripciones de cargo (promedio 90 minutos). Con IA y revisión bajó a 35 minutos, sin aumento de correcciones de la gerencia. Con 12 descripciones mensuales, ahorró 11 horas al mes y decidió extender la práctica a los avisos de empleo.",
          caseStudy:
            "Un equipo informa que \"la IA nos ahorra muchísimo tiempo\", pero no tiene mediciones. La gerencia debe decidir si contratar licencias para 50 personas. " +
            "Diseñe un piloto de un mes con línea base, indicadores y criterio de decisión.",
          activity:
            "Para la tarea que diseñó en el módulo 2, defina la línea base, tres indicadores y el criterio para decidir si escalarla.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es la línea base?", options: ["La primera línea de un informe", "La medición del proceso antes del cambio", "Un tipo de gráfico", "La meta final"], correct: 1, explanation: "Permite comparar el antes y el después." },
        { prompt: "Una tarea pasa de 20 a 8 minutos y se hace 300 veces al mes. ¿Cuántas horas se ahorran?", options: ["36 horas", "60 horas", "24 horas", "100 horas"], correct: 1, explanation: "(20 − 8) × 300 = 3.600 minutos = 60 horas." },
        { prompt: "¿Por qué incluir el tiempo de revisión?", options: ["No es necesario", "Porque puede reducir o anular el ahorro aparente", "Para aumentar el ahorro", "Por formalidad"], correct: 1, explanation: "El tiempo total incluye generar y revisar." },
        { prompt: "Si el tiempo mejora pero aumentan los errores, conviene:", options: ["Escalar de inmediato", "Ajustar instrucciones y revisión antes de escalar", "Ignorar los errores", "Eliminar la revisión"], correct: 1, explanation: "La calidad no debe sacrificarse." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué característica hace que una tarea sea buena candidata para IA?", options: ["Ser poco frecuente y de alto riesgo", "Ser frecuente, basada en texto y verificable", "Requerir juicio experto sin verificación", "Involucrar datos restringidos sin herramienta aprobada"], correct: 1, explanation: "Permite beneficios con riesgo controlado." },
      { prompt: "¿Qué indica \"primero simplificar, después automatizar\"?", options: ["Que no hay que automatizar", "Eliminar o simplificar pasos innecesarios antes de aplicar IA", "Comprar herramientas simples", "Automatizar todo rápido"], correct: 1, explanation: "Evita automatizar desperdicios." },
      { prompt: "Un flujo clasifica reclamos y un analista valida. ¿Qué nivel es?", options: ["Asistencia", "Semiautomatización", "Automatización total sin control", "Ninguno"], correct: 1, explanation: "La IA prepara y la persona aprueba." },
      { prompt: "¿Qué casos deberían ir siempre a una persona en un flujo de pagos?", options: ["Ninguno", "Montos altos, cambios de datos bancarios y excepciones", "Solo los pagos pequeños", "Solo los lunes"], correct: 1, explanation: "Son casos de alto riesgo y fraude." },
      { prompt: "En un informe mensual asistido por IA, ¿quién valida las conclusiones?", options: ["La IA", "El responsable del informe", "El proveedor", "Nadie"], correct: 1, explanation: "La responsabilidad analítica es humana." },
      { prompt: "¿Qué cuidado exige la transcripción automática de reuniones?", options: ["Ninguno", "Informar a los participantes y respetar la política de la empresa", "Publicarla siempre", "Hacerla solo en secreto"], correct: 1, explanation: "Protege privacidad y confianza." },
      { prompt: "¿Qué dimensión mide el porcentaje del equipo que usa el nuevo flujo?", options: ["Calidad", "Adopción", "Costo", "Volumen"], correct: 1, explanation: "Una mejora que nadie usa no genera resultados." },
      { prompt: "Una tarea de 12 minutos baja a 4 y se hace 150 veces al mes. Horas ahorradas:", options: ["20 horas", "12 horas", "30 horas", "8 horas"], correct: 0, explanation: "(12 − 4) × 150 = 1.200 minutos = 20 horas." },
      { prompt: "¿Qué hacer si una iniciativa no muestra beneficio neto?", options: ["Escalarla igual", "Abandonarla o replantearla", "Ocultar los datos", "Aumentar las licencias"], correct: 1, explanation: "Las decisiones deben basarse en datos." },
      { prompt: "¿Qué herramientas de automatización deben usarse?", options: ["Cualquiera gratuita", "Las aprobadas por la empresa, con tecnología involucrada", "Las de uso personal", "Extensiones desconocidas"], correct: 1, explanation: "Garantiza seguridad y soporte." },
      { prompt: "¿Qué error es frecuente al automatizar?", options: ["Documentar el flujo", "No prever qué pasa cuando la IA se equivoca", "Definir un dueño", "Probar con casos reales"], correct: 1, explanation: "Todo flujo necesita manejo de errores." },
      { prompt: "¿Qué debe incluir la comunicación de resultados a la jefatura?", options: ["Solo opiniones", "Línea base, resultados, costos, riesgos y próximos pasos", "Solo el nombre de la herramienta", "Nada"], correct: 1, explanation: "Permite decidir con información completa." },
    ],
  },
  resources: [
    { title: "Plantilla de inventario de tareas", description: "Registro de frecuencia, tiempo, tipo, riesgo y valor, con cálculo de tiempo mensual." },
    { title: "Matriz de priorización impacto/facilidad", description: "Herramienta para elegir las primeras iniciativas." },
    { title: "Plantilla de diseño de flujo con IA (6 pasos)", description: "Incluye punto de control humano y excepciones." },
    { title: "Tablero de medición de piloto", description: "Línea base, indicadores, costos y criterio de decisión." },
  ],
  references: [
    { title: "Artificial Intelligence Risk Management Framework (AI RMF 1.0)", publisher: "National Institute of Standards and Technology (NIST, EE. UU.)", year: 2023, url: "https://www.nist.gov/itl/ai-risk-management-framework" },
    { title: "OECD AI Principles", publisher: "Organización para la Cooperación y el Desarrollo Económicos (OCDE)", url: "https://oecd.ai/en/ai-principles" },
    { title: "The 7 Habits of Highly Effective People (matriz urgente/importante)", publisher: "Stephen R. Covey. Free Press", year: 1989 },
  ],
};

export default course;
