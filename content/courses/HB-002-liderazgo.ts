import type { Course } from "../types";

const course: Course = {
  code: "HB-002",
  academy: "HB",
  title: "Liderazgo para jefes y supervisores",
  description:
    "Curso práctico para quienes conducen equipos: el rol del líder, la adaptación del estilo a cada colaborador, la delegación con seguimiento, " +
    "la retroalimentación que mejora el desempeño y la motivación y el desarrollo de las personas.",
  audience: "Jefes, supervisores, coordinadores, encargados de turno y funcionarios que asumirán la conducción de un equipo.",
  level: "intermedio",
  durationMinutes: 200,
  objectives: [
    "Describir las responsabilidades del líder y la transición de colaborador a jefe.",
    "Adaptar el estilo de liderazgo al nivel de competencia y compromiso de cada colaborador.",
    "Delegar tareas con claridad y realizar seguimiento sin microgestionar.",
    "Dar retroalimentación de reconocimiento y de mejora con un modelo estructurado.",
    "Aplicar prácticas que favorecen la motivación y el desarrollo del equipo.",
    "Conducir reuniones de seguimiento orientadas a resultados.",
  ],
  prerequisites: ["Recomendado: HB-003 Inteligencia emocional en el trabajo y HB-004 Comunicación interna eficiente."],
  competencies: ["Liderazgo de equipos", "Delegación", "Retroalimentación", "Desarrollo de personas", "Orientación a resultados"],
  passingScore: 75,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "El rol del líder",
      summary:
        "Liderar es lograr resultados a través de otras personas, creando las condiciones para que el equipo haga bien su trabajo. Implica pasar de hacer a lograr que se haga, " +
        "dar dirección, desarrollar personas, cuidar el clima y ser ejemplo de los valores de la organización.",
      lessons: [
        {
          title: "De colaborador a líder",
          minutes: 30,
          content: `## ¿Qué es liderar?

Liderar es **influir en un grupo de personas para alcanzar objetivos compartidos**. El jefe tiene autoridad formal; el líder, además, logra que las personas **quieran** comprometerse.

## Responsabilidades del líder

| Responsabilidad | Ejemplos de acciones |
|---|---|
| Dar dirección | Explicar objetivos, prioridades y el porqué |
| Organizar el trabajo | Asignar tareas, recursos y plazos |
| Desarrollar personas | Enseñar, dar retroalimentación, delegar para que crezcan |
| Hacer seguimiento | Medir avances, remover obstáculos, corregir el rumbo |
| Cuidar el clima | Respeto, confianza, manejo de conflictos |
| Ser ejemplo | Cumplir lo que pide a otros |
| Comunicar | Llevar información hacia arriba y hacia abajo |

## La transición más difícil

Muchos líderes llegan al puesto por ser **excelentes técnicos**. El desafío es:
- Pasar de **hacer** a **lograr que el equipo haga**.
- Dejar de ser "uno más" del grupo sin perder la cercanía.
- Tomar decisiones que no siempre serán populares.
- Medir su éxito por los **resultados del equipo**, no por los propios.

## Errores frecuentes de los nuevos líderes

- Seguir haciendo todo ellos mismos ("es más rápido").
- Evitar conversaciones difíciles.
- Tratar a todos por igual cuando necesitan cosas distintas.
- Comunicar solo cuando algo sale mal.
- No pedir ayuda ni capacitarse.

## Autoridad y credibilidad

La autoridad viene del cargo; la **credibilidad** se construye con **coherencia**, **competencia**, **justicia** y **cumplimiento de la palabra**.`,
          example:
            "María era la mejor vendedora de la sucursal y fue promovida a supervisora. Los primeros meses seguía cerrando ella las ventas difíciles y el equipo dejó de esforzarse. Cuando empezó a acompañar a cada vendedor en sus visitas y a enseñarles sus técnicas, las ventas del equipo superaron las de su mejor año individual.",
          activity:
            "Haga una lista de cómo distribuye su tiempo en una semana típica. Clasifique las actividades en \"hago yo\" y \"logro a través del equipo\", y proponga dos tareas que podría delegar.",
        },
      ],
      quiz: [
        { prompt: "¿Qué distingue al líder del jefe?", options: ["Solo el cargo", "Que logra que las personas quieran comprometerse con los objetivos", "Que trabaja más horas", "Que no toma decisiones"], correct: 1, explanation: "La autoridad formal no garantiza compromiso." },
        { prompt: "¿Cuál es un error frecuente del nuevo líder?", options: ["Delegar con claridad", "Seguir haciendo todo él mismo", "Dar retroalimentación", "Pedir ayuda"], correct: 1, explanation: "Limita el desarrollo del equipo y sobrecarga al líder." },
        { prompt: "La credibilidad del líder se construye con:", options: ["El tamaño de la oficina", "Coherencia, competencia, justicia y cumplimiento de la palabra", "Gritos", "Distancia con el equipo"], correct: 1, explanation: "Es la base de la confianza." },
      ],
    },
    {
      title: "Estilos de liderazgo",
      summary:
        "No existe un único estilo correcto. El liderazgo situacional propone adaptar el grado de dirección y de apoyo según la competencia y el compromiso de cada colaborador " +
        "para cada tarea. Un buen líder dispone de varios estilos y elige el adecuado.",
      lessons: [
        {
          title: "Liderazgo situacional",
          minutes: 30,
          content: `## Dos dimensiones del comportamiento del líder

- **Dirección:** decir qué, cómo y cuándo; supervisar de cerca.
- **Apoyo:** escuchar, alentar, involucrar en decisiones.

## El modelo situacional

Desarrollado por **Paul Hersey y Ken Blanchard**, propone ajustar la combinación de dirección y apoyo al **nivel de desarrollo** del colaborador **para una tarea específica**:

| Situación del colaborador | Estilo recomendado | Qué hace el líder |
|---|---|---|
| Nuevo en la tarea, entusiasta pero sin experiencia | **Dirigir** | Instrucciones claras, demostración, seguimiento cercano |
| Algo de experiencia, pero se desanima o comete errores | **Entrenar** | Dirección y mucho apoyo: explica, escucha, alienta |
| Competente, pero inseguro o poco motivado | **Apoyar** | Menos dirección, más escucha y participación en decisiones |
| Competente y comprometido | **Delegar** | Confía, da autonomía, acuerda resultados y controles |

**Importante:** una misma persona puede necesitar "delegar" en una tarea y "dirigir" en otra nueva.

## Otros estilos frecuentes

Daniel Goleman describió estilos que los líderes eficaces combinan según la situación: **visionario** (da sentido y dirección), **coach** (desarrolla), **afiliativo** (cuida vínculos), **democrático** (consulta), **ejemplar** (marca el ritmo) y **autoritario/coercitivo** (útil solo en crisis). Los dos últimos, usados en exceso, deterioran el clima.

## Diagnóstico

Antes de elegir el estilo, pregúntese:
1. ¿Qué **tarea** concreta?
2. ¿Qué tan **competente** es la persona en esa tarea?
3. ¿Qué tan **comprometida** o segura se siente?`,
          example:
            "En un depósito, el supervisor usaba el mismo estilo con todos: instrucciones detalladas y control permanente. Los operarios antiguos se sentían desvalorizados y los nuevos, en cambio, agradecían la guía. Al adaptar el estilo, delegando el control de inventario en los más experimentados, mejoró el clima y liberó tiempo para entrenar a los nuevos.",
          caseStudy:
            "Analice tres colaboradores: (a) Carlos, 10 años en el área, experto, pero desmotivado desde que no lo promovieron; (b) Lucía, recién ingresada, muy entusiasta; (c) Pedro, competente en ventas, ahora debe aprender el nuevo sistema de pedidos y se frustra. " +
            "Indique qué estilo aplicaría con cada uno y qué acciones concretas tomaría.",
          activity:
            "Elija dos personas de su equipo y una tarea importante para cada una. Diagnostique su nivel de competencia y compromiso y defina el estilo que aplicará.",
        },
      ],
      quiz: [
        { prompt: "En el liderazgo situacional, el estilo depende de:", options: ["El humor del líder", "La competencia y el compromiso del colaborador en una tarea", "La antigüedad del líder", "El día de la semana"], correct: 1, explanation: "Se adapta a cada persona y tarea." },
        { prompt: "Para un colaborador nuevo y entusiasta, el estilo recomendado es:", options: ["Delegar", "Dirigir", "Apoyar", "Ignorar"], correct: 1, explanation: "Necesita instrucciones claras y seguimiento." },
        { prompt: "Para alguien competente y comprometido, conviene:", options: ["Dirigir de cerca", "Delegar con autonomía y resultados acordados", "Controlar cada paso", "No asignarle tareas"], correct: 1, explanation: "Valora su capacidad y la desarrolla." },
        { prompt: "¿Qué estilo es útil sobre todo en crisis y perjudica el clima si se abusa?", options: ["Coach", "Autoritario o coercitivo", "Democrático", "Afiliativo"], correct: 1, explanation: "Funciona en emergencias, no como estilo permanente." },
      ],
    },
    {
      title: "Delegación y seguimiento",
      summary:
        "Delegar es confiar a otra persona una tarea con la autoridad necesaria, manteniendo la responsabilidad final. Una delegación eficaz define resultado, plazo, recursos, " +
        "límites y puntos de control; el seguimiento acompaña sin microgestionar.",
      lessons: [
        {
          title: "Delegar bien",
          minutes: 30,
          content: `## Por qué delegar

- Libera tiempo del líder para tareas que solo él puede hacer.
- **Desarrolla** a los colaboradores.
- Aumenta el compromiso y la autonomía.
- Prepara reemplazos.

## Qué delegar y qué no

| Delegar | No delegar |
|---|---|
| Tareas operativas recurrentes | Evaluación de desempeño y decisiones sobre personas |
| Proyectos que desarrollan habilidades | Temas confidenciales |
| Tareas en las que otro tiene más conocimiento | Responsabilidades que la empresa asigna personalmente al líder |
| Representación en reuniones de rutina | Situaciones de crisis que requieren su autoridad |

## Conversación de delegación (5 elementos)

1. **Resultado esperado:** qué se debe lograr y cómo se verá "bien hecho".
2. **Plazo** y prioridades.
3. **Recursos y autoridad:** qué puede decidir solo y qué debe consultar.
4. **Puntos de control:** cuándo revisarán el avance.
5. **Confirmación:** pida a la persona que explique con sus palabras lo acordado.

## Niveles de autonomía

1. "Investigue y tráigame información."
2. "Propóngame opciones y una recomendación."
3. "Decida y avíseme antes de ejecutar."
4. "Decida, ejecute y luego infórmeme."
5. "Decida y ejecute; no necesita informarme."

Elija el nivel según el estilo situacional de la persona para esa tarea.

## Seguimiento sin microgestión

- Revise en los **puntos de control acordados**, no en todo momento.
- Pregunte por **resultados y obstáculos**, no por cada paso.
- Ofrezca ayuda; no "rescate" la tarea a la primera dificultad.
- Reconozca los logros.

## Reunión breve de seguimiento semanal (15 minutos por persona o equipo)

- Avances desde la última reunión.
- Indicadores y desvíos.
- Obstáculos y ayuda necesaria.
- Compromisos para la próxima semana (quién, qué, cuándo).`,
          example:
            "Un jefe de administración delegó por primera vez el cierre mensual de proveedores en una analista. Acordaron el resultado (conciliación sin diferencias), el plazo (día 5), el nivel de autonomía (decide ajustes menores a ₲ 500.000, consulta los mayores) y dos puntos de control. El primer cierre tuvo dos consultas; el tercero, ninguna.",
          caseStudy:
            "Un supervisor delega un informe diciendo: \"Haz el informe de ventas para el viernes\". El viernes recibe algo muy distinto a lo que esperaba y lo rehace él mismo durante el fin de semana, concluyendo que \"no se puede delegar\". " +
            "Analice qué falló y reescriba la conversación de delegación con los cinco elementos.",
          activity:
            "Elija una tarea que delegará este mes. Prepare la conversación con los cinco elementos y defina el nivel de autonomía y los puntos de control.",
        },
      ],
      quiz: [
        { prompt: "Al delegar, la responsabilidad final:", options: ["Pasa completamente al colaborador", "Sigue siendo del líder", "Desaparece", "Pasa a RRHH"], correct: 1, explanation: "Se delega la tarea y la autoridad, no la responsabilidad final." },
        { prompt: "¿Cuál NO debería delegarse habitualmente?", options: ["Tareas operativas recurrentes", "La evaluación de desempeño de los colaboradores", "Proyectos que desarrollan habilidades", "Reuniones de rutina"], correct: 1, explanation: "Las decisiones sobre personas corresponden al líder." },
        { prompt: "¿Para qué pedir al colaborador que explique lo acordado?", options: ["Para controlarlo", "Para confirmar que entendió el resultado, plazo y límites", "Por formalidad", "Para alargar la reunión"], correct: 1, explanation: "Evita malentendidos." },
        { prompt: "Seguimiento sin microgestión significa:", options: ["No revisar nunca", "Revisar en puntos acordados y enfocarse en resultados y obstáculos", "Revisar cada paso todo el día", "Rehacer la tarea"], correct: 1, explanation: "Equilibra control y autonomía." },
      ],
    },
    {
      title: "Retroalimentación",
      summary:
        "La retroalimentación es información sobre el desempeño que ayuda a repetir lo que funciona y corregir lo que no. Debe ser oportuna, específica, basada en hechos y orientada " +
        "al futuro. El modelo Situación-Comportamiento-Impacto ayuda a estructurarla.",
      lessons: [
        {
          title: "Reconocer y corregir con respeto",
          minutes: 30,
          content: `## Dos tipos de retroalimentación

- **De reconocimiento:** refuerza comportamientos positivos para que se repitan.
- **De mejora:** señala lo que debe cambiar y acuerda cómo.

Ambas son necesarias. Muchos líderes solo hablan cuando algo sale mal: el reconocimiento **específico** es una de las herramientas más poderosas y menos usadas.

## Características de una buena retroalimentación

- **Oportuna:** cerca del hecho.
- **Específica:** sobre conductas observables, no sobre la personalidad.
- **Basada en hechos:** "llegó 20 minutos tarde tres veces esta semana", no "siempre llega tarde".
- **Privada** cuando es de mejora; el reconocimiento puede ser público.
- **Orientada al futuro:** qué hacer distinto.
- **Bidireccional:** escuchar la versión del colaborador.

## Modelo SCI: Situación – Comportamiento – Impacto

Basado en el modelo *Situation-Behavior-Impact* difundido por el Center for Creative Leadership:

1. **Situación:** cuándo y dónde. "En la reunión con el cliente del martes…"
2. **Comportamiento:** qué hizo, de forma observable. "…presentaste los números sin haberlos revisado y había dos errores…"
3. **Impacto:** qué efecto tuvo. "…el cliente dudó de toda la propuesta y tuvimos que pedir otra reunión."
4. **Pregunta y acuerdo:** "¿Qué pasó? ¿Cómo podemos evitar que se repita?"

**Reconocimiento con SCI:** "En el cierre de ayer (S), te quedaste a ayudar a Juan con la conciliación pendiente (C), y gracias a eso entregamos el informe a tiempo a gerencia (I). ¡Gracias!"

## Errores frecuentes

- Generalizar ("siempre", "nunca").
- Juzgar la personalidad ("eres descuidado").
- El "sándwich" artificial (elogio-crítica-elogio) que diluye el mensaje.
- Dar retroalimentación de mejora en público.
- Esperar a la evaluación anual para decir algo importante.

## Recibir retroalimentación

El líder también debe **pedirla**: "¿Qué debería empezar, dejar o seguir haciendo para apoyarte mejor?"`,
          example:
            "Una supervisora de atención al cliente dedica los viernes 10 minutos a reconocer, con ejemplos concretos, una buena atención de la semana. En la conversación individual mensual, usa el modelo SCI para los aspectos a mejorar. Las encuestas de clima mostraron que el equipo se siente valorado y sabe qué se espera de él.",
          caseStudy:
            "Un jefe de taller dice frente a todo el equipo: \"Roberto, siempre haces todo mal, eres un desastre con las órdenes de trabajo\". " +
            "Identifique los errores y reescriba la retroalimentación con el modelo SCI, indicando dónde y cuándo debería darse.",
          activity:
            "Prepare una retroalimentación de reconocimiento y una de mejora para miembros de su equipo usando el modelo SCI. Si es posible, entréguelas esta semana.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa SCI?", options: ["Sistema de Control Interno", "Situación, Comportamiento, Impacto", "Supervisión, Control, Informe", "Saludo, Crítica, Incentivo"], correct: 1, explanation: "Estructura la retroalimentación en hechos y efectos." },
        { prompt: "La retroalimentación de mejora conviene darla:", options: ["En público", "En privado", "Por mensaje a todo el grupo", "Solo en la evaluación anual"], correct: 1, explanation: "Protege la dignidad de la persona." },
        { prompt: "¿Cuál es una retroalimentación específica?", options: ["\"Siempre llegas tarde\"", "\"Llegaste 20 minutos tarde el lunes y el miércoles; el turno empezó sin cobertura en caja\"", "\"Eres irresponsable\"", "\"Mejora\""], correct: 1, explanation: "Describe hechos y su impacto." },
        { prompt: "¿Por qué es importante el reconocimiento específico?", options: ["Porque ablanda antes de criticar", "Porque refuerza conductas positivas para que se repitan", "Porque es obligatorio", "No es importante"], correct: 1, explanation: "Es una herramienta poderosa y poco usada." },
      ],
    },
    {
      title: "Motivación y desarrollo del equipo",
      summary:
        "La motivación sostenida surge de un trabajo con sentido, autonomía, posibilidades de crecer, reconocimiento y un clima de respeto. El líder la favorece con objetivos claros, " +
        "conversaciones individuales, planes de desarrollo y un trato justo.",
      lessons: [
        {
          title: "Crear condiciones para la motivación",
          minutes: 30,
          content: `## Qué motiva en el trabajo

Distintas investigaciones coinciden en algunos puntos:

- **Frederick Herzberg** distinguió entre **factores de higiene** (salario, condiciones, políticas, relación con el jefe), cuya ausencia genera insatisfacción, y **factores motivadores** (logro, reconocimiento, responsabilidad, crecimiento, el trabajo en sí), que generan satisfacción y compromiso.
- **Daniel Pink** destacó tres impulsores de la motivación en tareas complejas: **autonomía**, **maestría** (mejorar en algo que importa) y **propósito** (sentido del trabajo).

El líder no controla todos los factores (por ejemplo, el salario), pero **sí influye** en muchos: claridad, reconocimiento, autonomía, aprendizaje, trato.

## Prácticas concretas

1. **Objetivos claros** y su conexión con el propósito del área.
2. **Reuniones individuales** periódicas (por ejemplo, 30 minutos al mes) para conversar sobre avances, dificultades y aspiraciones.
3. **Reconocimiento** frecuente y específico.
4. **Autonomía** creciente según la competencia.
5. **Oportunidades de aprendizaje**: cursos, rotación de tareas, proyectos.
6. **Trato justo** y coherente.
7. **Cuidado del clima**: respeto, manejo oportuno de conflictos.

## Plan de desarrollo individual

Para cada colaborador:

| Elemento | Ejemplo |
|---|---|
| Fortalezas | Excelente trato con clientes |
| Áreas de mejora | Manejo del sistema de facturación |
| Objetivo de desarrollo | Resolver de forma autónoma el 90% de las consultas de facturación |
| Acciones | Curso interno, acompañamiento de un compañero, práctica guiada |
| Plazo y seguimiento | 3 meses, revisión mensual |

Regla práctica: **70% del aprendizaje** suele venir de la experiencia en el trabajo, 20% de otras personas (mentoría, retroalimentación) y 10% de cursos formales. Es una referencia, no una medida exacta.

## Señales de desmotivación

Ausencias o llegadas tarde nuevas, menor calidad, aislamiento, comentarios negativos. Ante ellas: **conversar en privado**, escuchar y buscar causas antes de juzgar.`,
          example:
            "Un jefe de mantenimiento implementó reuniones individuales mensuales. Descubrió que un técnico quería aprender electrónica; lo incluyó en reparaciones de tableros junto a un especialista. Seis meses después ese técnico resolvía averías que antes requerían un proveedor externo.",
          caseStudy:
            "Una cajera con buen desempeño empieza a cometer errores y a llegar tarde. Su supervisor piensa aplicarle una sanción. " +
            "Proponga cómo debería abordar la situación y qué preguntas haría en una conversación individual.",
          activity:
            "Elabore un plan de desarrollo individual para un miembro de su equipo con los cinco elementos de la tabla y agéndele una reunión individual.",
        },
      ],
      quiz: [
        { prompt: "Según Herzberg, el reconocimiento y el crecimiento son factores:", options: ["De higiene", "Motivadores", "Irrelevantes", "Financieros"], correct: 1, explanation: "Generan satisfacción y compromiso." },
        { prompt: "Daniel Pink destacó como impulsores de la motivación:", options: ["Premios y castigos", "Autonomía, maestría y propósito", "Solo el salario", "Horarios fijos"], correct: 1, explanation: "Son clave en tareas complejas." },
        { prompt: "Ante señales de desmotivación, lo primero es:", options: ["Sancionar", "Conversar en privado y escuchar para encontrar causas", "Ignorarlas", "Cambiarlo de área sin avisar"], correct: 1, explanation: "Hay que entender antes de actuar." },
        { prompt: "¿Qué incluye un plan de desarrollo individual?", options: ["Solo un curso", "Fortalezas, áreas de mejora, objetivo, acciones, plazo y seguimiento", "Solo las sanciones", "El salario"], correct: 1, explanation: "Ordena el crecimiento del colaborador." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Liderar es principalmente:", options: ["Hacer todo uno mismo", "Lograr resultados a través de otras personas", "Dar órdenes", "Evitar decisiones"], correct: 1, explanation: "El éxito del líder es el del equipo." },
      { prompt: "Un experto con mucha antigüedad, pero desmotivado, necesita un estilo de:", options: ["Dirigir con instrucciones detalladas", "Apoyar: escuchar e involucrarlo", "Ignorarlo", "Sancionar"], correct: 1, explanation: "Es competente; necesita apoyo y participación." },
      { prompt: "¿Qué elemento NO forma parte de la conversación de delegación?", options: ["Resultado esperado", "Plazo", "Puntos de control", "Opinión sobre la vida personal del colaborador"], correct: 3, explanation: "La delegación se centra en la tarea." },
      { prompt: "\"Propóngame opciones y una recomendación\" es un nivel de:", options: ["Autonomía total", "Autonomía intermedia", "Sin autonomía", "Sanción"], correct: 1, explanation: "El colaborador analiza; el líder decide." },
      { prompt: "Microgestionar significa:", options: ["Delegar con confianza", "Controlar cada paso y no dejar autonomía", "Hacer reuniones breves", "Dar reconocimiento"], correct: 1, explanation: "Desmotiva y no desarrolla." },
      { prompt: "En el modelo SCI, \"el cliente dudó de toda la propuesta\" corresponde a:", options: ["Situación", "Comportamiento", "Impacto", "Acuerdo"], correct: 2, explanation: "Es el efecto del comportamiento." },
      { prompt: "¿Cuál es una retroalimentación adecuada?", options: ["\"Eres un desastre\"", "\"En el despacho de hoy faltaron tres controles de cantidad y dos pedidos salieron incompletos; ¿qué pasó?\"", "\"Siempre fallas\"", "\"Mejora o te vas\""], correct: 1, explanation: "Es específica, basada en hechos y abre diálogo." },
      { prompt: "El reconocimiento conviene que sea:", options: ["Genérico", "Específico y oportuno", "Solo anual", "Nunca público"], correct: 1, explanation: "Así refuerza la conducta concreta." },
      { prompt: "¿Qué factor de motivación depende en gran medida del líder?", options: ["El tipo de cambio", "La claridad de objetivos y el reconocimiento", "El clima del país", "La inflación"], correct: 1, explanation: "El líder influye directamente en ellos." },
      { prompt: "Las reuniones individuales periódicas sirven para:", options: ["Controlar asistencia", "Conversar sobre avances, dificultades y aspiraciones", "Sancionar", "Reemplazar el trabajo"], correct: 1, explanation: "Fortalecen la relación y el desarrollo." },
      { prompt: "El nuevo líder que sigue haciendo las tareas difíciles él mismo:", options: ["Desarrolla a su equipo", "Limita el desarrollo del equipo y se sobrecarga", "Es el líder ideal", "Ahorra tiempo a largo plazo"], correct: 1, explanation: "Debe enseñar y delegar." },
      { prompt: "Una misma persona puede necesitar estilos distintos:", options: ["Nunca", "Según la tarea y su nivel de desarrollo en ella", "Solo si cambia de jefe", "Solo los lunes"], correct: 1, explanation: "El diagnóstico es por tarea." },
    ],
  },
  resources: [
    { title: "Guía de diagnóstico situacional", description: "Preguntas para definir el estilo por colaborador y tarea." },
    { title: "Plantilla de conversación de delegación", description: "Resultado, plazo, recursos, autonomía, puntos de control y confirmación." },
    { title: "Tarjeta del modelo SCI", description: "Ejemplos de reconocimiento y de mejora." },
    { title: "Plan de desarrollo individual", description: "Formato editable con seguimiento mensual." },
    { title: "Agenda de reunión individual mensual", description: "Preguntas guía de 30 minutos." },
  ],
  references: [
    { title: "Management of Organizational Behavior: Utilizing Human Resources", publisher: "Paul Hersey y Kenneth H. Blanchard. Prentice Hall", year: 1969 },
    { title: "Leadership That Gets Results", publisher: "Daniel Goleman. Harvard Business Review", year: 2000 },
    { title: "One More Time: How Do You Motivate Employees?", publisher: "Frederick Herzberg. Harvard Business Review", year: 1968 },
    { title: "Drive: The Surprising Truth About What Motivates Us", publisher: "Daniel H. Pink. Riverhead Books", year: 2009 },
    { title: "Situation-Behavior-Impact (SBI) feedback model", publisher: "Center for Creative Leadership", url: "https://www.ccl.org/" },
  ],
};

export default course;
