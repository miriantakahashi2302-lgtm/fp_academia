import type { Course } from "../types";

const course: Course = {
  code: "HB-006",
  academy: "HB",
  title: "Gestión del tiempo y organización personal",
  description:
    "Curso práctico para organizar el trabajo diario con menos estrés y mejores resultados: priorizar lo importante, planificar la semana y el día, " +
    "manejar interrupciones, construir hábitos productivos y cuidar el equilibrio entre la vida laboral y personal.",
  audience: "Todos los funcionarios, especialmente quienes manejan múltiples tareas, plazos o interrupciones frecuentes.",
  level: "basico",
  durationMinutes: 150,
  objectives: [
    "Distinguir lo urgente de lo importante y priorizar con criterios claros.",
    "Planificar la semana y el día con una lista única de pendientes y bloques de tiempo.",
    "Reducir el impacto de interrupciones, reuniones y mensajes.",
    "Aplicar técnicas y hábitos que favorecen la concentración y el avance.",
    "Cuidar el equilibrio y la energía personal para sostener el desempeño.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Planificación", "Priorización", "Autogestión", "Productividad personal"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Prioridades",
      summary:
        "No todo lo urgente es importante. Priorizar consiste en dedicar el tiempo a lo que más contribuye a los objetivos, distinguiendo urgencia e importancia, " +
        "aclarando prioridades con el jefe y aprendiendo a renegociar o decir que no con alternativas.",
      lessons: [
        {
          title: "Urgente e importante",
          minutes: 30,
          content: `## La matriz urgente-importante

Popularizada por Stephen Covey a partir de una idea atribuida a Dwight Eisenhower:

| | **Urgente** | **No urgente** |
|---|---|---|
| **Importante** | **1. Hacer ya:** crisis, problemas con clientes, plazos inminentes | **2. Planificar:** prevención, mejora, capacitación, relaciones, planificación |
| **No importante** | **3. Delegar o acotar:** algunas interrupciones, ciertos correos y reuniones | **4. Eliminar:** distracciones, tareas sin valor |

- **Importante:** contribuye a los objetivos del puesto, del equipo o de la empresa.
- **Urgente:** exige atención inmediata.

## El cuadrante 2

Las personas más efectivas dedican **más tiempo al cuadrante 2**. Lo que no se planifica en el cuadrante 2 (mantenimiento, capacitación, revisión de procesos) termina convirtiéndose en crisis del cuadrante 1.

## Criterios para priorizar

1. **Impacto** en el cliente, la seguridad, la calidad o los resultados.
2. **Plazo** y consecuencias de no cumplirlo.
3. **Dependencias:** ¿otros esperan mi tarea para avanzar?
4. **Esfuerzo** requerido.

## Aclarar prioridades con el jefe

Cuando llegan pedidos que compiten:
"Tengo para hoy el informe de ventas y la conciliación bancaria. Me pidieron además preparar la presentación. ¿Cuál es la prioridad?"

## Decir que no o renegociar

"Hoy no llego con eso sin atrasar el cierre. Puedo tenerlo el jueves a las 10, ¿te sirve?"

## Las tres tareas más importantes

Cada día, identifique **las tres tareas que más impacto tienen** y asegure su avance antes de responder a todo lo demás.`,
          example:
            "Un jefe de mantenimiento pasaba el día atendiendo averías urgentes. Reservó dos mañanas por semana para mantenimiento preventivo (cuadrante 2). En seis meses, las averías urgentes disminuyeron y recuperó tiempo para planificar.",
          activity:
            "Liste todas sus tareas de la semana y ubíquelas en la matriz urgente-importante. Identifique dos tareas del cuadrante 4 que podría eliminar y una del cuadrante 2 que agendará.",
        },
      ],
      quiz: [
        { prompt: "¿Qué cuadrante incluye prevención, capacitación y planificación?", options: ["1. Urgente e importante", "2. Importante y no urgente", "3. Urgente y no importante", "4. Ni urgente ni importante"], correct: 1, explanation: "Es el cuadrante que previene crisis." },
        { prompt: "¿Qué ocurre si se descuida el cuadrante 2?", options: ["Desaparecen las crisis", "Las tareas terminan convirtiéndose en crisis urgentes", "Nada", "Se trabaja menos"], correct: 1, explanation: "Lo no prevenido se vuelve urgente." },
        { prompt: "Ante pedidos que compiten, conviene:", options: ["Hacer todo a medias", "Aclarar la prioridad con el jefe", "Elegir el más fácil", "Ignorar ambos"], correct: 1, explanation: "Alinea el trabajo con los objetivos." },
      ],
    },
    {
      title: "Planificación",
      summary:
        "Planificar es decidir de antemano qué hacer y cuándo. Una lista única de pendientes, la planificación semanal, los bloques de tiempo en la agenda y estimaciones " +
        "realistas permiten trabajar con menos improvisación y cumplir plazos.",
      lessons: [
        {
          title: "Planificar la semana y el día",
          minutes: 30,
          content: `## Una sola lista de pendientes

Tener tareas en papeles sueltos, correos marcados, mensajes y la memoria genera olvidos y estrés. David Allen, en su método de organización personal, propone **capturar** todos los pendientes en un sistema confiable y revisarlo con frecuencia.

Puede ser una libreta, una aplicación de tareas o el sistema que use su empresa: lo importante es que sea **una sola** y que la consulte.

## Cómo escribir una tarea

- Empezar con un **verbo de acción**: "Llamar a proveedor X por entrega atrasada".
- Ser **concreta**: "Preparar informe" → "Completar tabla de ventas por sucursal para el informe mensual".
- Dividir los proyectos en **pasos siguientes** visibles.

## Planificación semanal (20 a 30 minutos)

1. Revisar la lista de pendientes y el calendario.
2. Identificar objetivos y entregas de la semana.
3. Reservar **bloques de tiempo** para las tareas importantes.
4. Prever reuniones, plazos y ausencias.

## Planificación diaria (5 a 10 minutos)

- Elegir las **tres tareas más importantes**.
- Ubicarlas en los momentos de mayor energía.
- Dejar **margen** para imprevistos (no planificar el 100% del tiempo).

## Bloques de tiempo

Agendar el trabajo importante como si fuera una reunión: "9:00 a 10:30 — Conciliación bancaria". Proteger esos bloques.

## Estimar con realismo

Solemos subestimar cuánto llevan las tareas. Registre durante una semana cuánto tiempo le lleva realmente cada tipo de tarea y use esos datos para planificar.`,
          example:
            "Una asistente administrativa anotaba pendientes en papeles adhesivos y olvidaba tareas. Pasó a una única lista digital y a planificar cada lunes 20 minutos. En un mes, dejó de recibir recordatorios de tareas vencidas y redujo las horas extra.",
          caseStudy:
            "Un analista llega cada mañana y empieza respondiendo correos; al mediodía descubre que no avanzó en el informe que vence al día siguiente y termina trabajando hasta la noche. " +
            "Proponga un plan diario concreto para este analista, con bloques de tiempo y las tres tareas más importantes.",
          activity:
            "Haga una planificación semanal: lista única, objetivos de la semana y al menos tres bloques de tiempo en su agenda para tareas importantes.",
        },
      ],
      quiz: [
        { prompt: "¿Por qué conviene una sola lista de pendientes?", options: ["Porque se ve mejor", "Porque evita olvidos y reduce el estrés", "Porque es obligatorio", "No conviene"], correct: 1, explanation: "Un único sistema confiable." },
        { prompt: "¿Cuál es una tarea bien escrita?", options: ["\"Proveedor\"", "\"Llamar al proveedor X por la entrega atrasada\"", "\"Cosas varias\"", "\"Ver tema\""], correct: 1, explanation: "Empieza con verbo y es concreta." },
        { prompt: "Al planificar el día, conviene:", options: ["Ocupar el 100% del tiempo", "Dejar margen para imprevistos", "No planificar", "Planificar solo reuniones"], correct: 1, explanation: "Siempre surgen imprevistos." },
        { prompt: "Un bloque de tiempo es:", options: ["Un descanso largo", "Un espacio reservado en la agenda para una tarea importante", "Una reunión obligatoria", "Un tipo de licencia"], correct: 1, explanation: "Protege el trabajo importante." },
      ],
    },
    {
      title: "Interrupciones",
      summary:
        "Las interrupciones frecuentes fragmentan la atención y aumentan errores y estrés. Se reducen identificando su origen, agrupando la revisión de mensajes, " +
        "acordando horarios de concentración y manejando las reuniones con criterio.",
      lessons: [
        {
          title: "Proteger la concentración",
          minutes: 30,
          content: `## El costo de las interrupciones

Cada interrupción obliga a **retomar** la tarea, lo que consume tiempo y energía. Investigaciones sobre trabajo interrumpido, como las de Gloria Mark y colaboradores, observaron que las personas compensan trabajando más rápido, pero con **más estrés y frustración**.

## Identificar las interrupciones

Durante dos días, anote cada interrupción: **quién o qué**, **motivo**, **duración** y si era **urgente de verdad**. Suelen repetirse los mismos patrones.

## Estrategias

| Fuente | Estrategia |
|---|---|
| Notificaciones | Desactivar las no esenciales; revisar correo en horarios definidos (por ejemplo, 3 o 4 veces al día) |
| Consultas de compañeros | Acordar horarios de consulta; agrupar preguntas; documentar respuestas frecuentes |
| Teléfono y chat | Estado "concentrado" en horarios acordados; definir qué es urgente |
| Reuniones | Aceptar solo las necesarias; pedir agenda; proponer alternativas escritas (ver HB-004) |
| Autointerrupciones | Teléfono personal fuera de la vista; una sola pestaña o aplicación abierta |

## Acuerdos de equipo

Las interrupciones son un tema **de equipo**: acuerden horarios de concentración, canales para urgencias y tiempos de respuesta esperados.

## Atender una interrupción

- Si es urgente: atienda.
- Si no: "Ahora estoy terminando el cierre; ¿lo vemos a las 11?" y **anótelo** en su lista.
- Antes de cambiar de tarea, anote **dónde quedó** para retomar más rápido.

## Puestos de atención al público

En roles donde la interrupción es parte del trabajo (mostrador, soporte), se planifican las tareas de concentración para los momentos de menor demanda y se usan listas de verificación para no perder el hilo.`,
          example:
            "Un equipo de contabilidad acordó un horario sin reuniones ni consultas de 8 a 10 de la mañana, con un canal de chat solo para urgencias. Las conciliaciones, que antes se terminaban a última hora, empezaron a completarse antes del mediodía.",
          caseStudy:
            "Una analista de compras recibe en promedio 40 mensajes de chat y 60 correos por día, con notificaciones activas, y participa en cinco reuniones semanales sin agenda. Siente que \"nunca termina nada\". " +
            "Proponga un plan de cinco medidas para reducir interrupciones, incluyendo al menos un acuerdo con su equipo.",
          activity:
            "Registre sus interrupciones durante dos días y elija tres estrategias de la tabla para aplicar la semana siguiente.",
        },
      ],
      quiz: [
        { prompt: "¿Qué efecto tienen las interrupciones frecuentes?", options: ["Mejoran la concentración", "Aumentan el estrés y los errores", "No tienen efecto", "Reducen el trabajo"], correct: 1, explanation: "Fragmentan la atención." },
        { prompt: "Una buena práctica con el correo es:", options: ["Revisarlo cada minuto", "Revisarlo en horarios definidos", "No leerlo nunca", "Responder todo al instante"], correct: 1, explanation: "Reduce interrupciones." },
        { prompt: "Ante una consulta no urgente mientras se concentra:", options: ["Atenderla siempre de inmediato", "Proponer otro horario y anotarla", "Ignorarla", "Enojarse"], correct: 1, explanation: "Protege el foco sin desatender." },
        { prompt: "Antes de cambiar de tarea por una interrupción, conviene:", options: ["Cerrar todo", "Anotar dónde quedó para retomar", "Olvidarla", "Empezar otra"], correct: 1, explanation: "Facilita retomar la tarea." },
      ],
    },
    {
      title: "Hábitos productivos",
      summary:
        "Los hábitos reducen el esfuerzo de decidir y sostienen el avance. Técnicas como los bloques de trabajo con pausas, empezar por la tarea más difícil, la regla de los dos minutos " +
        "y la revisión semanal ayudan a terminar más y postergar menos.",
      lessons: [
        {
          title: "Técnicas para avanzar",
          minutes: 25,
          content: `## Técnica Pomodoro

Creada por Francesco Cirillo: trabajar en **bloques de 25 minutos** de concentración seguidos de **5 minutos de pausa**; cada cuatro bloques, una pausa más larga. Ayuda a empezar tareas pesadas y a medir el esfuerzo. Ajuste los tiempos a su trabajo.

## Trabajo profundo

Cal Newport llama así al trabajo concentrado, sin distracciones, en tareas que requieren pensar. Reserve para él bloques en sus horarios de mayor energía.

## Regla de los dos minutos

Si una tarea toma **menos de dos minutos**, hágala de inmediato en lugar de anotarla.

## Empezar por lo difícil

Hacer primero la tarea más importante o la que más se posterga, cuando la energía es mayor.

## Postergación

Suele aparecer cuando una tarea es **grande, poco clara o desagradable**. Estrategias:
- Dividirla en un **primer paso pequeño** ("abrir el archivo y completar la primera tabla").
- Comprometerse con **solo 10 minutos**.
- Fijar plazos intermedios.
- Pedir ayuda si la tarea no está clara.

## Construir hábitos

James Clear propone que los hábitos se facilitan cuando son **obvios** (recordatorios visibles), **atractivos**, **fáciles** (empezar pequeño) y **satisfactorios** (ver el avance). Un hábito nuevo se ancla mejor a uno existente: "después de servirme el café, planifico el día".

## Revisión semanal

Al final de la semana (15 minutos): ¿qué terminé?, ¿qué quedó pendiente y por qué?, ¿qué ajusto la semana próxima?

## Orden del espacio

Un escritorio y carpetas ordenados ahorran tiempo de búsqueda (ver CA-001 Metodología 5S).`,
          example:
            "Un diseñador postergaba durante semanas la actualización de manuales técnicos. Empezó a dedicar dos bloques Pomodoro cada mañana, antes de abrir el correo. En un mes terminó la actualización que llevaba tres meses pendiente.",
          activity:
            "Elija una tarea que viene postergando, defina su primer paso pequeño y dedíquele dos bloques de 25 minutos esta semana.",
        },
      ],
      quiz: [
        { prompt: "La técnica Pomodoro propone:", options: ["Trabajar 4 horas seguidas", "Bloques de concentración de unos 25 minutos con pausas breves", "Trabajar solo de noche", "Hacer varias tareas a la vez"], correct: 1, explanation: "Creada por Francesco Cirillo." },
        { prompt: "Según la regla de los dos minutos:", options: ["Toda tarea dura dos minutos", "Si una tarea toma menos de dos minutos, se hace de inmediato", "Se descansa cada dos minutos", "Se revisa el correo cada dos minutos"], correct: 1, explanation: "Evita acumular pequeñas tareas." },
        { prompt: "Una estrategia contra la postergación es:", options: ["Esperar inspiración", "Definir un primer paso pequeño", "Hacer la tarea entera de una vez sin plan", "Ignorarla"], correct: 1, explanation: "Reduce la resistencia inicial." },
        { prompt: "La revisión semanal sirve para:", options: ["Castigar los atrasos", "Analizar lo terminado y ajustar la planificación", "Hacer más reuniones", "Nada"], correct: 1, explanation: "Mejora la planificación siguiente." },
      ],
    },
    {
      title: "Equilibrio y energía",
      summary:
        "La productividad sostenible depende de la energía: descanso, pausas, límites razonables entre trabajo y vida personal, y una carga de trabajo realista. " +
        "Trabajar más horas no siempre significa lograr más resultados.",
      lessons: [
        {
          title: "Rendir sin agotarse",
          minutes: 25,
          content: `## Gestionar la energía, no solo el tiempo

Las mismas horas rinden distinto según la energía. Identifique sus **momentos de mayor energía** y reserve para ellos las tareas que requieren concentración.

## Pausas

Pausas breves cada 60 a 90 minutos (pararse, estirarse, hidratarse, mirar a lo lejos) ayudan a sostener la atención y cuidan el cuerpo.

## Límites saludables

- Definir un **horario de cierre** y respetarlo cuando sea posible.
- Desactivar notificaciones laborales fuera del horario, salvo guardias acordadas.
- Planificar el día siguiente antes de terminar para "cerrar" mentalmente.
- Usar las vacaciones para descansar de verdad.

## Señales de sobrecarga

Trabajar habitualmente fuera de horario, cansancio persistente, errores frecuentes, irritabilidad. Ante ellas:
1. Revisar prioridades y eliminar lo prescindible.
2. Conversar con el jefe con datos: tareas, tiempos estimados y propuesta de prioridades.
3. Pedir apoyo o redistribuir.
4. Si el malestar persiste, consultar con un profesional de la salud (ver HB-003).

## El rol del líder

Los líderes influyen en el equilibrio del equipo: carga realista, prioridades claras, respeto por los horarios y ejemplo personal.

## Equilibrio no es lo mismo para todos

Cada persona tiene responsabilidades y momentos de vida distintos. El objetivo es un ritmo **sostenible** que permita rendir bien y cuidar la salud y la vida personal.`,
          example:
            "Una supervisora respondía mensajes hasta medianoche y llegaba cansada. Acordó con su equipo que después de las 19 horas solo se usaría el teléfono para urgencias reales y empezó a planificar el día siguiente antes de salir. Mejoró su descanso y el equipo dejó de sentirse obligado a responder de noche.",
          caseStudy:
            "Un analista trabaja todos los días dos horas extra, aunque su jefe nunca se lo pidió, porque \"siempre hay algo pendiente\". Su desempeño empieza a bajar y comete errores. " +
            "Analice la situación y proponga cómo debería planificar su trabajo y qué conversación tener con su jefe.",
          activity:
            "Identifique su horario de mayor energía y defina dos límites saludables que aplicará durante el próximo mes.",
        },
      ],
      quiz: [
        { prompt: "¿Qué tareas conviene hacer en los momentos de mayor energía?", options: ["Las que requieren concentración", "Ninguna", "Solo revisar redes", "Las más fáciles"], correct: 0, explanation: "Aprovecha el mejor rendimiento." },
        { prompt: "Trabajar más horas habitualmente:", options: ["Siempre aumenta los resultados", "No siempre significa lograr más y puede aumentar errores y cansancio", "Es la única forma de progresar", "No tiene efecto"], correct: 1, explanation: "La energía es limitada." },
        { prompt: "Ante una sobrecarga persistente, conviene:", options: ["No decir nada", "Conversar con el jefe con datos y una propuesta de prioridades", "Trabajar más horas", "Abandonar tareas sin avisar"], correct: 1, explanation: "Permite ajustar la carga." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Una tarea importante y no urgente se debe:", options: ["Eliminar", "Planificar", "Delegar siempre", "Hacer en el último momento"], correct: 1, explanation: "Es el cuadrante 2." },
      { prompt: "Las distracciones sin valor pertenecen al cuadrante:", options: ["1", "2", "3", "4"], correct: 3, explanation: "Ni urgentes ni importantes: eliminar." },
      { prompt: "Un criterio para priorizar es:", options: ["El color de la carpeta", "El impacto en el cliente, la calidad o los resultados", "La tarea más divertida", "El orden de llegada siempre"], correct: 1, explanation: "Orienta el tiempo a lo que más aporta." },
      { prompt: "Una respuesta adecuada para renegociar un pedido es:", options: ["\"No\"", "\"Hoy no llego sin atrasar el cierre; puedo tenerlo el jueves a las 10\"", "Aceptar todo", "No responder"], correct: 1, explanation: "Dice que no con una alternativa." },
      { prompt: "La planificación semanal incluye:", options: ["Solo leer correos", "Revisar pendientes y calendario, y reservar bloques para tareas importantes", "Asistir a más reuniones", "Nada"], correct: 1, explanation: "Ordena la semana." },
      { prompt: "¿Por qué registrar cuánto llevan realmente las tareas?", options: ["Para controlar a otros", "Para estimar con realismo al planificar", "Por obligación", "No sirve"], correct: 1, explanation: "Solemos subestimar los tiempos." },
      { prompt: "Una buena estrategia contra las interrupciones del equipo es:", options: ["Acordar horarios de concentración y canales para urgencias", "Prohibir hablar", "Trabajar con todas las notificaciones activas", "Responder todo al instante"], correct: 0, explanation: "Es un tema de equipo." },
      { prompt: "Si una tarea toma menos de dos minutos:", options: ["Se agenda para la semana próxima", "Se hace de inmediato", "Se delega", "Se elimina"], correct: 1, explanation: "Regla de los dos minutos." },
      { prompt: "Para vencer la postergación de una tarea grande:", options: ["Esperar el último día", "Dividirla y empezar por un primer paso pequeño", "Hacerla de noche", "Evitarla"], correct: 1, explanation: "Reduce la resistencia." },
      { prompt: "Las pausas breves durante la jornada:", options: ["Reducen la productividad siempre", "Ayudan a sostener la atención y cuidan el cuerpo", "Están prohibidas", "No tienen efecto"], correct: 1, explanation: "Recuperan energía." },
      { prompt: "Un límite saludable es:", options: ["Responder mensajes a toda hora", "Definir un horario de cierre y desactivar notificaciones no urgentes fuera de él", "No tomar vacaciones", "Trabajar los fines de semana siempre"], correct: 1, explanation: "Protege el descanso." },
      { prompt: "Lo que no se atiende en el cuadrante 2:", options: ["Desaparece", "Tiende a convertirse en crisis urgentes", "Mejora solo", "No importa"], correct: 1, explanation: "La prevención evita urgencias." },
    ],
  },
  resources: [
    { title: "Plantilla de matriz urgente-importante", description: "Para clasificar tareas semanalmente." },
    { title: "Planificador semanal y diario", description: "Lista única, tres tareas más importantes y bloques de tiempo." },
    { title: "Registro de interrupciones", description: "Quién, motivo, duración y urgencia real, para dos días." },
    { title: "Guía de revisión semanal", description: "Tres preguntas en 15 minutos." },
  ],
  references: [
    { title: "The 7 Habits of Highly Effective People", publisher: "Stephen R. Covey. Free Press", year: 1989 },
    { title: "Getting Things Done: The Art of Stress-Free Productivity", publisher: "David Allen. Viking", year: 2001 },
    { title: "The Pomodoro Technique", publisher: "Francesco Cirillo. Currency", year: 2018 },
    { title: "Deep Work: Rules for Focused Success in a Distracted World", publisher: "Cal Newport. Grand Central Publishing", year: 2016 },
    { title: "Atomic Habits", publisher: "James Clear. Avery", year: 2018 },
    { title: "The Cost of Interrupted Work: More Speed and Stress", publisher: "Gloria Mark, Daniela Gudith y Ulrich Klocke. Proceedings of CHI 2008, ACM", year: 2008 },
  ],
};

export default course;
