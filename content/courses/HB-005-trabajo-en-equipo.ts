import type { Course } from "../types";

const course: Course = {
  code: "HB-005",
  academy: "HB",
  title: "Trabajo en equipo y colaboración",
  description:
    "Curso práctico para formar parte de equipos que logran resultados: qué distingue a un equipo de un grupo, cómo se desarrolla, qué roles y acuerdos necesita, " +
    "cómo se construye la confianza y cómo colaborar con otras áreas y con herramientas digitales.",
  audience: "Todos los funcionarios, líderes de equipo y personas que participan en proyectos entre áreas.",
  level: "basico",
  durationMinutes: 170,
  objectives: [
    "Distinguir un grupo de un equipo y describir las características de los equipos de alto desempeño.",
    "Reconocer las etapas de desarrollo de un equipo y qué necesita en cada una.",
    "Definir roles, responsabilidades y acuerdos de funcionamiento del equipo.",
    "Contribuir a la confianza y la seguridad psicológica del equipo.",
    "Colaborar eficazmente con otras áreas y mediante herramientas digitales.",
  ],
  prerequisites: ["Recomendado: HB-004 Comunicación interna eficiente."],
  competencies: ["Trabajo en equipo", "Colaboración", "Compromiso", "Comunicación"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Equipos de alto desempeño",
      summary:
        "Un equipo es un grupo de personas con un objetivo común, roles complementarios y responsabilidad compartida por el resultado. Los equipos de alto desempeño " +
        "combinan objetivos claros, confianza, comunicación abierta, compromiso y foco en los resultados colectivos.",
      lessons: [
        {
          title: "De grupo a equipo",
          minutes: 30,
          content: `## Grupo y equipo

| Grupo | Equipo |
|---|---|
| Comparten espacio o área | Comparten un **objetivo común** |
| Cada uno responde por su tarea | **Responsabilidad compartida** por el resultado |
| Coordinación mínima | Roles **complementarios** e interdependientes |
| Éxito individual | Éxito **colectivo** |

## Características de los equipos de alto desempeño

1. **Propósito y objetivos claros**, conocidos por todos.
2. **Roles definidos** y complementarios.
3. **Confianza** y respeto entre sus miembros.
4. **Comunicación abierta**: se dicen las cosas a tiempo.
5. **Conflicto constructivo** sobre ideas, no sobre personas.
6. **Compromiso** con las decisiones, aunque no todos hayan estado de acuerdo inicialmente.
7. **Rendición de cuentas** mutua.
8. **Foco en resultados** del equipo, por encima de los individuales.

## Las cinco disfunciones

Patrick Lencioni describió cinco problemas que se encadenan y bloquean a los equipos:

1. **Falta de confianza** → las personas no muestran dudas ni errores.
2. **Temor al conflicto** → se evitan las discusiones necesarias.
3. **Falta de compromiso** → las decisiones no se asumen de verdad.
4. **Evitar rendir cuentas** → nadie señala incumplimientos.
5. **Falta de atención a los resultados** → priman los intereses individuales.

## Su aporte individual

- Cumplir lo que promete.
- Pedir y ofrecer ayuda.
- Compartir información útil.
- Reconocer los aportes de otros.
- Opinar con respeto y aceptar decisiones del equipo.`,
          example:
            "En una planta de envasado, cada operario cuidaba solo su máquina. Cuando se definió un objetivo común de la línea (unidades conformes por turno) y se rotaron tareas, los operarios empezaron a ayudarse en los cambios de formato y la productividad de la línea mejoró más que la de cualquier máquina individual.",
          activity:
            "Evalúe a su equipo con las ocho características de alto desempeño (escala de 1 a 5). Identifique las dos más débiles y una acción que usted podría impulsar para cada una.",
        },
      ],
      quiz: [
        { prompt: "¿Qué distingue a un equipo de un grupo?", options: ["Trabajar en el mismo lugar", "Un objetivo común y responsabilidad compartida por el resultado", "Tener el mismo jefe", "Usar el mismo uniforme"], correct: 1, explanation: "El equipo comparte objetivo y resultado." },
        { prompt: "Según Lencioni, la base de las disfunciones es:", options: ["La falta de presupuesto", "La falta de confianza", "El exceso de reuniones", "La tecnología"], correct: 1, explanation: "Sin confianza, no hay conflicto sano ni compromiso." },
        { prompt: "En un equipo de alto desempeño, el conflicto:", options: ["Se evita siempre", "Es constructivo y se centra en ideas", "Es personal", "No existe"], correct: 1, explanation: "Debatir ideas mejora las decisiones." },
      ],
    },
    {
      title: "Desarrollo del equipo",
      summary:
        "Los equipos atraviesan etapas: formación, conflicto, normalización, desempeño y cierre. Reconocer la etapa ayuda a entender lo que ocurre y a dar al equipo lo que necesita " +
        "para avanzar, en especial claridad al inicio y acuerdos durante el conflicto.",
      lessons: [
        {
          title: "Etapas de un equipo",
          minutes: 30,
          content: `## El modelo de Tuckman

Bruce Tuckman (1965) describió etapas por las que suelen pasar los equipos; en 1977 agregó la de cierre:

| Etapa | Qué ocurre | Qué necesita el equipo |
|---|---|---|
| **Formación** | Expectativa, cortesía, dudas sobre el rol | Claridad de objetivos, roles y reglas |
| **Conflicto** (*storming*) | Desacuerdos, choques de estilos, competencia | Escucha, acuerdos de funcionamiento, manejo de conflictos |
| **Normalización** | Se establecen normas y confianza | Consolidar acuerdos, reconocer avances |
| **Desempeño** | Autonomía, colaboración fluida, resultados | Desafíos, autonomía, apoyo para mejorar |
| **Cierre** | Fin del proyecto o cambio de integrantes | Reconocer logros, registrar aprendizajes |

## Aspectos clave

- La etapa de **conflicto es normal** y necesaria; evitarla solo la posterga.
- Cuando cambian integrantes u objetivos, el equipo puede **volver a etapas anteriores**.
- No todos los equipos llegan a la etapa de desempeño: requiere trabajo deliberado.

## Incorporar a un nuevo integrante

- Presentarlo al equipo y explicar su rol.
- Asignarle una persona de referencia.
- Compartir los acuerdos y la forma de trabajo.
- Incluirlo en reuniones y conversaciones informales.
- Revisar al mes cómo se siente y qué necesita.

## Cierre y aprendizaje

Al terminar un proyecto, una reunión breve de **lecciones aprendidas**: ¿qué funcionó?, ¿qué haríamos distinto?, ¿qué aplicamos en el próximo?`,
          example:
            "Un equipo de implementación de un nuevo sistema de ventas vivió fuertes discusiones en las primeras semanas entre el área comercial y tecnología. El coordinador reconoció la etapa de conflicto, organizó una reunión para acordar reglas de trabajo y prioridades, y en un mes el equipo empezó a entregar avances semanales sin roces.",
          caseStudy:
            "Un equipo que funcionaba muy bien incorpora a tres personas nuevas y cambia de jefe. Aparecen tensiones, reuniones largas y quejas. El gerente piensa que \"el equipo se rompió\". " +
            "Explique lo que ocurre según el modelo de Tuckman y proponga acciones para las próximas semanas.",
          activity:
            "Identifique en qué etapa está su equipo actual y qué necesita para avanzar. Proponga una acción concreta.",
        },
      ],
      quiz: [
        { prompt: "¿Qué ocurre en la etapa de conflicto?", options: ["Todo funciona sin problemas", "Aparecen desacuerdos y choques de estilos", "El equipo se disuelve", "Se celebran los logros"], correct: 1, explanation: "Es una etapa normal del desarrollo." },
        { prompt: "En la etapa de formación, el equipo necesita sobre todo:", options: ["Desafíos complejos", "Claridad de objetivos, roles y reglas", "Cierre", "Menos información"], correct: 1, explanation: "Reduce la incertidumbre inicial." },
        { prompt: "Si cambian integrantes, el equipo puede:", options: ["Saltear etapas", "Volver a etapas anteriores", "Mantenerse siempre igual", "Desaparecer"], correct: 1, explanation: "El desarrollo no es lineal." },
        { prompt: "¿Para qué sirve una reunión de lecciones aprendidas?", options: ["Para buscar culpables", "Para registrar qué funcionó y qué mejorar en el próximo proyecto", "Para cerrar sin hablar", "Para evaluar salarios"], correct: 1, explanation: "Capitaliza la experiencia." },
      ],
    },
    {
      title: "Roles, responsabilidades y acuerdos",
      summary:
        "Los equipos funcionan mejor cuando cada persona sabe qué se espera de ella, quién decide qué y cómo se trabajará en conjunto. La matriz de responsabilidades y " +
        "los acuerdos de funcionamiento evitan duplicaciones, vacíos y conflictos innecesarios.",
      lessons: [
        {
          title: "Quién hace qué y cómo trabajamos",
          minutes: 30,
          content: `## Roles en el equipo

Además del puesto formal, las personas cumplen **roles de equipo**. Meredith Belbin, a partir de sus investigaciones, describió roles como el **coordinador**, el **creativo**, el **analista**, el **implementador**, el **finalizador** (cuida los detalles), el **cohesionador** (cuida el clima) y el **especialista**. Un equipo equilibrado aprovecha esas diferencias.

## Matriz RACI

Aclara la participación de cada persona en cada tarea:

- **R — Responsable:** realiza la tarea.
- **A — Aprobador:** responde por el resultado y aprueba (uno solo por tarea).
- **C — Consultado:** aporta información antes de decidir.
- **I — Informado:** se le comunica el resultado.

| Tarea | Ana | Luis | Marta | Jefe |
|---|---|---|---|---|
| Preparar el inventario mensual | R | C | | A |
| Cargar ajustes en el sistema | | R | I | A |
| Informar diferencias a contabilidad | I | | R | A |

## Acuerdos de funcionamiento

Normas que el equipo define en conjunto, por ejemplo:
- Horarios y canales de comunicación (ver HB-004).
- Cómo se toman decisiones (consenso, mayoría, decide el responsable tras consultar).
- Cómo se manejan los desacuerdos.
- Cómo se cubren ausencias.
- Puntualidad y preparación de reuniones.
- Cómo se reconocen los logros.

**Escribirlos**, publicarlos y revisarlos cada cierto tiempo.

## Responsabilidad compartida

Cuando algo sale mal, el equipo se pregunta **qué falló en el proceso** y cómo mejorarlo, en lugar de buscar un culpable. Cada integrante señala con respeto los incumplimientos de los acuerdos: no es "acusar", es cuidar el resultado común.`,
          example:
            "En un área de administración había errores porque dos personas cargaban los mismos ajustes y otras tareas quedaban sin dueño. Con una matriz RACI de 15 tareas, descubrieron cuatro tareas duplicadas y tres sin responsable. En un mes desaparecieron los errores de doble carga.",
          caseStudy:
            "En un proyecto de mudanza de depósito, \"todos\" eran responsables de coordinar con el transportista. El día de la mudanza no llegó ningún camión porque nadie confirmó la reserva. " +
            "Elabore una matriz RACI para las cinco tareas principales de la mudanza y redacte tres acuerdos de funcionamiento para el equipo.",
          activity:
            "Elabore con su equipo una matriz RACI de las principales tareas del área e identifique duplicaciones o vacíos.",
        },
      ],
      quiz: [
        { prompt: "En la matriz RACI, ¿cuántos aprobadores (A) debe tener cada tarea?", options: ["Ninguno", "Uno solo", "Todos los del equipo", "Dos como mínimo"], correct: 1, explanation: "Un único responsable final evita ambigüedades." },
        { prompt: "La letra C en RACI significa:", options: ["Controlador", "Consultado", "Cliente", "Coordinador"], correct: 1, explanation: "Aporta información antes de decidir." },
        { prompt: "Los acuerdos de funcionamiento del equipo deben:", options: ["Imponerse sin consultar", "Definirse en conjunto, escribirse y revisarse", "Mantenerse en secreto", "Cambiarse a diario"], correct: 1, explanation: "Generan compromiso cuando se construyen juntos." },
        { prompt: "¿Qué problema evita la definición clara de roles?", options: ["Tareas duplicadas o sin dueño", "La creatividad", "La comunicación", "El crecimiento"], correct: 0, explanation: "Cada tarea tiene un responsable." },
      ],
    },
    {
      title: "Confianza y seguridad psicológica",
      summary:
        "La seguridad psicológica es la creencia compartida de que en el equipo se puede opinar, preguntar, admitir errores o proponer ideas sin temor a ser ridiculizado o castigado. " +
        "Es una condición para el aprendizaje y la mejora, y se construye con conductas cotidianas.",
      lessons: [
        {
          title: "Equipos donde se puede hablar",
          minutes: 25,
          content: `## Seguridad psicológica

La investigadora **Amy Edmondson** definió la seguridad psicológica como la creencia compartida de que el equipo es un lugar seguro para **asumir riesgos interpersonales**: preguntar, pedir ayuda, admitir errores, discrepar o proponer ideas.

Sus investigaciones mostraron que los equipos con mayor seguridad psicológica **reportan más errores** —no porque cometan más, sino porque los informan— y por eso **aprenden y mejoran** más.

## Seguridad psicológica no es

- Ser complaciente o evitar exigencias.
- Que todo esté permitido.
- Que nunca haya desacuerdos.

Es combinar **altos estándares** con **respeto** y apertura.

## Conductas que la construyen

| Quién | Conductas |
|---|---|
| Todos | Escuchar sin interrumpir, agradecer las preguntas, criticar ideas y no personas, cumplir compromisos |
| Líderes | Admitir sus propios errores, pedir opiniones ("¿qué estoy pasando por alto?"), responder bien a las malas noticias, no castigar errores de buena fe |

## Conductas que la destruyen

- Burlas o sarcasmo ante una pregunta.
- Culpar públicamente.
- "Matar al mensajero" que trae un problema.
- Chismes y comentarios a espaldas.
- Ignorar sistemáticamente las ideas de algunas personas.

## Confianza

Se construye con el tiempo a partir de **coherencia** (hacer lo que se dice), **competencia**, **transparencia** y **cuidado** por los demás. Se pierde rápidamente con una falta de lealtad o una promesa incumplida.`,
          example:
            "En un laboratorio, un técnico nuevo dudaba de un procedimiento pero no se animaba a preguntar por temor a parecer inexperto. Cuando la jefa empezó cada reunión semanal preguntando \"¿qué no está claro?\" y agradeciendo las dudas, el técnico planteó la pregunta y se detectó un error en el instructivo que afectaba a todos.",
          caseStudy:
            "En una reunión, una analista advierte que el plan de lanzamiento tiene un riesgo. El gerente responde con ironía: \"Siempre la pesimista del grupo\". En las reuniones siguientes, nadie plantea problemas. " +
            "Analice el efecto en la seguridad psicológica del equipo y proponga qué debería hacer el gerente.",
          activity:
            "Durante una semana, practique dos conductas que construyen seguridad psicológica (por ejemplo, agradecer una pregunta o admitir un error propio) y observe la reacción del equipo.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es la seguridad psicológica?", options: ["Un sistema de alarmas", "La creencia de que se puede opinar, preguntar o admitir errores sin temor", "Ausencia de exigencias", "Un seguro de salud"], correct: 1, explanation: "Concepto desarrollado por Amy Edmondson." },
        { prompt: "Los equipos con mayor seguridad psicológica:", options: ["Ocultan más errores", "Reportan más errores y aprenden más", "Nunca discrepan", "Trabajan menos"], correct: 1, explanation: "Informar errores permite aprender." },
        { prompt: "¿Qué conducta destruye la seguridad psicológica?", options: ["Agradecer preguntas", "Burlarse de quien plantea un problema", "Pedir opiniones", "Admitir errores"], correct: 1, explanation: "Desalienta que otros hablen." },
        { prompt: "La seguridad psicológica implica:", options: ["Bajar los estándares", "Altos estándares con respeto y apertura", "Que todo esté permitido", "Evitar conflictos"], correct: 1, explanation: "No es complacencia." },
      ],
    },
    {
      title: "Colaboración entre áreas y herramientas colaborativas",
      summary:
        "La colaboración se extiende más allá del propio equipo: proyectos entre áreas, trabajo híbrido y herramientas digitales compartidas. Objetivos comunes, información visible, " +
        "reglas de uso de herramientas y respeto por los tiempos de los demás hacen que la colaboración sea eficiente.",
      lessons: [
        {
          title: "Colaborar más allá del propio equipo",
          minutes: 30,
          content: `## Proyectos entre áreas

- Definir un **objetivo común** y un responsable del proyecto.
- Incluir a representantes con **capacidad de decisión** de cada área.
- Acordar cómo se reportan avances y se escalan problemas.
- Reconocer el aporte de cada área.

## Herramientas colaborativas

| Herramienta | Uso | Buenas prácticas |
|---|---|---|
| Documentos compartidos en la nube | Trabajar sobre una sola versión | Nombres claros, permisos adecuados, comentarios en lugar de reescribir el trabajo ajeno |
| Tableros de tareas | Visualizar pendientes, en curso y terminadas | Cada tarjeta con responsable y fecha; actualizar el estado |
| Chat de equipo | Coordinación rápida | Hilos por tema, canales oficiales, respetar horarios |
| Videollamadas | Reuniones remotas | Agenda, cámaras cuando sea posible, minuta |
| Calendarios compartidos | Disponibilidad y ausencias | Mantenerlos actualizados |

## Tablero visual simple

**Por hacer → En curso → En revisión → Terminado.** Limitar la cantidad de tareas "en curso" por persona ayuda a terminar antes de empezar otras.

## Trabajo híbrido o remoto

- Hacer visible el trabajo (estado de tareas, documentos compartidos).
- Acordar horarios de disponibilidad.
- Incluir a quienes están a distancia en las conversaciones y decisiones.
- Mantener espacios de encuentro (presenciales o virtuales) para el vínculo.

## Cuidar el tiempo de los demás

- Llegar preparado a las reuniones.
- No interrumpir con urgencias que no lo son.
- Responder en los plazos acordados.
- Avisar con anticipación si no podrá cumplir.

## Seguridad de la información

Comparta documentos solo con quienes los necesitan y con los permisos adecuados (ver CS-003).`,
          example:
            "Un equipo de lanzamiento de producto con integrantes de Marketing, Producción y Ventas usó un tablero compartido con responsables y fechas, y una reunión semanal de 20 minutos. Por primera vez en la empresa, un lanzamiento se completó en la fecha prevista y sin correos cruzados de reclamo entre áreas.",
          caseStudy:
            "Un equipo trabaja con una planilla de seguimiento que cada persona descarga, modifica y reenvía por correo. Hay cinco versiones distintas y nadie sabe cuál es la vigente. " +
            "Proponga cómo organizar el trabajo con herramientas colaborativas y qué reglas de uso acordaría.",
          activity:
            "Arme un tablero simple (por hacer, en curso, en revisión, terminado) con las tareas de su equipo para la próxima semana, cada una con responsable y fecha.",
        },
      ],
      quiz: [
        { prompt: "¿Qué ventaja tiene trabajar sobre un documento compartido?", options: ["Que hay muchas versiones", "Que todos trabajan sobre una sola versión vigente", "Que nadie puede editarlo", "Ninguna"], correct: 1, explanation: "Evita confusiones de versiones." },
        { prompt: "En un tablero de tareas, cada tarjeta debería tener:", options: ["Solo un color", "Responsable y fecha", "El sueldo de la persona", "Nada"], correct: 1, explanation: "Asegura seguimiento." },
        { prompt: "En el trabajo híbrido, conviene:", options: ["Excluir a quienes trabajan a distancia", "Hacer visible el trabajo e incluir a todos en las decisiones", "No usar herramientas", "Eliminar reuniones"], correct: 1, explanation: "Mantiene la colaboración y el vínculo." },
        { prompt: "Limitar las tareas \"en curso\" por persona ayuda a:", options: ["Empezar más tareas", "Terminar antes de comenzar otras", "Ocultar el trabajo", "Trabajar menos"], correct: 1, explanation: "Reduce la dispersión." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Un equipo se caracteriza por:", options: ["Compartir el espacio físico", "Un objetivo común y responsabilidad compartida", "Tener el mismo horario", "Usar el mismo sistema"], correct: 1, explanation: "Es la diferencia con un grupo." },
      { prompt: "¿Cuál es una característica de los equipos de alto desempeño?", options: ["Evitar todo conflicto", "Conflicto constructivo sobre ideas", "Objetivos individuales por encima del equipo", "Roles confusos"], correct: 1, explanation: "Debatir ideas mejora decisiones." },
      { prompt: "La etapa en que se establecen normas y confianza es:", options: ["Formación", "Conflicto", "Normalización", "Cierre"], correct: 2, explanation: "Sigue a la etapa de conflicto." },
      { prompt: "¿Qué hacer al incorporar a un nuevo integrante?", options: ["Dejarlo solo para que aprenda", "Presentarlo, asignarle una referencia y compartir los acuerdos", "No explicar su rol", "Esperar que pregunte"], correct: 1, explanation: "Facilita su integración." },
      { prompt: "En RACI, quien realiza la tarea es:", options: ["A", "R", "C", "I"], correct: 1, explanation: "R: responsable de ejecutar." },
      { prompt: "Una tarea asignada a \"todos\" sin responsable claro:", options: ["Siempre se cumple", "Tiene alto riesgo de no realizarse", "Es la mejor práctica", "No tiene riesgo"], correct: 1, explanation: "Cuando todos son responsables, nadie lo es." },
      { prompt: "¿Quién definió el concepto de seguridad psicológica en equipos?", options: ["Amy Edmondson", "Henry Ford", "Taiichi Ohno", "Kaoru Ishikawa"], correct: 0, explanation: "A partir de sus investigaciones en equipos de trabajo." },
      { prompt: "Un líder que responde mal a las malas noticias provoca:", options: ["Más reportes de problemas", "Que el equipo deje de informar problemas", "Más confianza", "Mejores decisiones"], correct: 1, explanation: "\"Matar al mensajero\" silencia al equipo." },
      { prompt: "La confianza en un equipo se construye con:", options: ["Coherencia, competencia, transparencia y cuidado", "Secretos", "Competencia interna", "Silencio"], correct: 0, explanation: "Son sus pilares." },
      { prompt: "Varias versiones de una planilla enviadas por correo provocan:", options: ["Mayor control", "Confusión sobre la versión vigente", "Mejor colaboración", "Más seguridad"], correct: 1, explanation: "Conviene un documento compartido único." },
      { prompt: "En un proyecto entre áreas, conviene:", options: ["Que cada área persiga su propio objetivo", "Definir un objetivo común y un responsable del proyecto", "No reportar avances", "Evitar incluir decisores"], correct: 1, explanation: "Alinea esfuerzos." },
      { prompt: "Cuando algo sale mal, un equipo maduro se pregunta:", options: ["¿Quién tiene la culpa?", "¿Qué falló en el proceso y cómo mejorarlo?", "¿A quién sancionar?", "¿Cómo ocultarlo?"], correct: 1, explanation: "La responsabilidad es compartida." },
    ],
  },
  resources: [
    { title: "Autoevaluación de equipo de alto desempeño", description: "Ocho características con escala de 1 a 5." },
    { title: "Plantilla de matriz RACI", description: "Tareas, integrantes y roles R, A, C, I." },
    { title: "Modelo de acuerdos de funcionamiento del equipo", description: "Comunicación, decisiones, desacuerdos, ausencias y reconocimiento." },
    { title: "Guía de reunión de lecciones aprendidas", description: "Tres preguntas y registro." },
  ],
  references: [
    { title: "Developmental Sequence in Small Groups", publisher: "Bruce W. Tuckman. Psychological Bulletin, 63(6)", year: 1965 },
    { title: "The Five Dysfunctions of a Team", publisher: "Patrick Lencioni. Jossey-Bass", year: 2002 },
    { title: "Psychological Safety and Learning Behavior in Work Teams", publisher: "Amy C. Edmondson. Administrative Science Quarterly, 44(2)", year: 1999 },
    { title: "Management Teams: Why They Succeed or Fail", publisher: "R. Meredith Belbin. Heinemann", year: 1981 },
  ],
};

export default course;
