import type { Course } from "../types";

const course: Course = {
  code: "CA-003",
  academy: "CA",
  title: "Ciclo PDCA",
  description:
    "Curso práctico sobre el ciclo PDCA —Planificar, Hacer, Verificar, Actuar—, el método base de la mejora continua y de los sistemas de gestión. " +
    "Recorre cada fase con herramientas concretas y un caso que se desarrolla de principio a fin en contextos administrativos, industriales y de servicios.",
  audience: "Funcionarios, supervisores, líderes de proyectos de mejora y responsables de procesos de cualquier área.",
  level: "basico",
  durationMinutes: 180,
  objectives: [
    "Explicar el propósito y la lógica del ciclo PDCA y su relación con la mejora continua.",
    "Planificar una mejora: definir el problema, la meta, analizar causas y elaborar un plan de acción.",
    "Ejecutar el plan de forma controlada, a pequeña escala y registrando datos.",
    "Verificar resultados comparando con la línea base y la meta.",
    "Actuar: estandarizar lo que funcionó o ajustar y reiniciar el ciclo.",
    "Aplicar el PDCA a problemas reales de la empresa y a la gestión diaria.",
  ],
  prerequisites: ["Ninguno. Recomendado: CA-002 Mejora continua y metodología Kaizen."],
  competencies: ["Resolución de problemas", "Planificación", "Gestión basada en datos", "Mejora continua"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Planificar (Plan)",
      summary:
        "Planificar es la fase más importante del ciclo: se define el problema con datos, se establece la meta, se analizan las causas y se diseña un plan de " +
        "acción con responsables y fechas. Un buen plan también define cómo se medirá el resultado.",
      lessons: [
        {
          title: "Qué es el PDCA y cómo se planifica",
          minutes: 30,
          content: `## Origen y lógica

El ciclo PDCA se asocia a **Walter Shewhart** y fue difundido por **W. Edwards Deming**, que más adelante prefirió llamarlo **PDSA** (Plan-Do-Study-Act, con "estudiar" en lugar de "verificar") para destacar el aprendizaje. Es un método **científico aplicado a la gestión**: plantear una hipótesis de mejora, probarla, analizar el resultado y decidir.

| Fase | Pregunta clave |
|---|---|
| **P**lanificar | ¿Qué queremos lograr, por qué ocurre el problema y qué haremos? |
| **H**acer (Do) | ¿Ejecutamos lo planificado de forma controlada? |
| **V**erificar (Check/Study) | ¿Funcionó? ¿Qué aprendimos? |
| **A**ctuar (Act) | ¿Estandarizamos o ajustamos? |

El ciclo **gira continuamente**: cada vuelta eleva el nivel de desempeño, y el estándar alcanzado se convierte en el punto de partida de la siguiente.

## Pasos de la fase Planificar

1. **Seleccionar y definir el problema**: qué, dónde, cuándo, cuánto, impacto.
2. **Medir la línea base**: datos de la situación actual.
3. **Fijar la meta**: concreta, medible y con plazo. Ejemplo: "Reducir los errores de facturación del 4% al 1,5% en tres meses".
4. **Analizar las causas**: cinco porqués, Ishikawa, Pareto (ver CA-005). Verificar las causas con datos.
5. **Elaborar el plan de acción**.
6. **Definir cómo se medirá**: indicador, frecuencia y responsable.

## Plan de acción 5W2H

| Pregunta | Contenido |
|---|---|
| ¿Qué? (What) | Acción concreta |
| ¿Por qué? (Why) | Causa que ataca |
| ¿Dónde? (Where) | Lugar o proceso |
| ¿Cuándo? (When) | Fecha de inicio y fin |
| ¿Quién? (Who) | Responsable |
| ¿Cómo? (How) | Forma de hacerlo |
| ¿Cuánto? (How much) | Costo o recursos |

## Error frecuente

Saltar de "Planificar" a "Hacer" sin analizar causas. Se ejecutan soluciones que atacan síntomas y el problema vuelve.`,
          example:
            "Una empresa de servicios tenía un 4% de facturas emitidas con errores. Antes de actuar, el equipo midió durante un mes y clasificó los errores: el 65% se debía a datos de clientes desactualizados. El plan se enfocó en esa causa en lugar de \"capacitar más al personal de facturación\", que era la primera idea.",
          activity:
            "Elija un problema de su área y complete los pasos 1 a 3 de la fase Planificar: definición, línea base (aunque sea estimada) y meta medible con plazo.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significan las siglas PDCA?", options: ["Producir, Distribuir, Controlar, Ajustar", "Planificar, Hacer, Verificar, Actuar", "Pensar, Decidir, Corregir, Aprobar", "Planificar, Diseñar, Calcular, Auditar"], correct: 1, explanation: "Plan, Do, Check, Act." },
        { prompt: "¿Cuál es una meta bien formulada?", options: ["\"Mejorar la calidad\"", "\"Reducir los reclamos del 5% al 2% en seis meses\"", "\"Trabajar más\"", "\"Ser los mejores\""], correct: 1, explanation: "Es concreta, medible y tiene plazo." },
        { prompt: "¿Qué herramienta organiza el plan con qué, por qué, dónde, cuándo, quién, cómo y cuánto?", options: ["Pareto", "5W2H", "Histograma", "Kanban"], correct: 1, explanation: "Asegura que cada acción esté completamente definida." },
        { prompt: "¿Qué error es frecuente en la fase Planificar?", options: ["Medir la línea base", "Pasar a ejecutar soluciones sin analizar causas", "Fijar una meta", "Asignar responsables"], correct: 1, explanation: "Atacar síntomas hace que el problema vuelva." },
      ],
    },
    {
      title: "Hacer (Do)",
      summary:
        "Hacer es ejecutar el plan de forma controlada: comunicar y capacitar a los involucrados, implementar preferentemente a pequeña escala, registrar lo que ocurre " +
        "y recoger los datos definidos en la planificación, incluidos los problemas inesperados.",
      lessons: [
        {
          title: "Ejecutar de forma controlada",
          minutes: 25,
          content: `## Preparar la ejecución

- **Comunicar** el objetivo y las acciones a todas las personas involucradas.
- **Capacitar** en los nuevos pasos, formularios o herramientas.
- **Asegurar recursos**: materiales, tiempo, autorizaciones.

## Empezar en pequeño

Siempre que sea posible, pruebe primero:
- En **un turno**, una línea, una sucursal o un tipo de cliente.
- Durante un **período acotado** (una o dos semanas).

Ventajas: menor riesgo, aprendizaje rápido, facilidad para corregir, evidencia para convencer.

## Registrar todo

Durante la ejecución:
- Recoja los **datos del indicador** definido, con la frecuencia establecida.
- Anote **qué se hizo realmente** (puede diferir del plan).
- Registre **problemas, imprevistos y observaciones** de las personas.
- Mantenga constantes las demás condiciones para poder atribuir el resultado a la acción.

## Seguimiento del plan

Un tablero simple con cada acción del plan y su estado (pendiente, en curso, terminada, atrasada) permite detectar desvíos a tiempo.

| Acción | Responsable | Fecha | Estado | Observaciones |
|---|---|---|---|---|

## Errores frecuentes

- Implementar en toda la empresa sin prueba previa.
- No registrar datos durante la prueba.
- Cambiar varias cosas a la vez sin saber cuál produjo el efecto.
- No informar a los involucrados, que luego resisten el cambio.`,
          example:
            "Para reducir errores de facturación, la empresa probó durante dos semanas, solo con clientes corporativos, una validación de datos al momento de tomar el pedido. El equipo registró cada factura, los errores detectados y las demoras que generaba la validación.",
          caseStudy:
            "Una gerencia quiere implementar de inmediato en sus 20 sucursales un nuevo procedimiento de cierre de caja propuesto por un analista, sin prueba piloto, \"porque es urgente\". " +
            "¿Qué riesgos tiene esta decisión? Proponga cómo ejecutar la fase Hacer de forma controlada sin perder demasiado tiempo.",
          activity:
            "Para el problema elegido en el módulo anterior, defina dónde y durante cuánto tiempo haría la prueba piloto, y qué datos registraría.",
        },
      ],
      quiz: [
        { prompt: "¿Por qué conviene probar a pequeña escala?", options: ["Para demorar el proyecto", "Para reducir riesgos y aprender rápido", "Porque es obligatorio", "Para no medir"], correct: 1, explanation: "Permite corregir antes de extender." },
        { prompt: "Durante la fase Hacer, ¿qué se debe registrar?", options: ["Nada", "Datos del indicador, lo que realmente se hizo e imprevistos", "Solo los éxitos", "Solo las opiniones"], correct: 1, explanation: "Sin registros no se puede verificar." },
        { prompt: "¿Qué problema genera cambiar muchas cosas a la vez?", options: ["Ninguno", "No se sabe qué cambio produjo el efecto", "Se ahorra tiempo siempre", "Mejora la medición"], correct: 1, explanation: "Dificulta aprender del resultado." },
      ],
    },
    {
      title: "Verificar (Check)",
      summary:
        "Verificar es comparar los resultados con la línea base y la meta, usando datos y gráficos de tendencia; confirmar si las acciones se ejecutaron como se planificaron, " +
        "analizar efectos no deseados y extraer aprendizajes, tanto si se logró la meta como si no.",
      lessons: [
        {
          title: "¿Funcionó? Datos y aprendizajes",
          minutes: 25,
          content: `## Preguntas de verificación

1. ¿Se ejecutaron las acciones **como se planificaron**?
2. ¿Cuál es el **resultado** del indicador comparado con la **línea base** y la **meta**?
3. ¿El resultado se mantiene **en el tiempo** o fue puntual?
4. ¿Hubo **efectos no deseados** (más demoras, más costos, otros errores)?
5. ¿Qué **aprendimos** sobre las causas del problema?

## Herramientas

- **Gráfico de tendencia** o de control: muestra la evolución antes, durante y después.
- **Comparación antes/después** con el mismo método de medición.
- **Pareto antes/después**: ¿bajó la causa que se atacó?
- **Opinión de los involucrados** y clientes.

## Interpretar con cuidado

- Una sola medición favorable **no prueba** la mejora: busque varias mediciones consecutivas.
- Considere factores externos (estacionalidad, cambios de demanda, otros proyectos).
- Si no se alcanzó la meta, **no es un fracaso**: es información. Pregunte si la causa era la correcta, si la acción fue suficiente o si se ejecutó bien.

## Resultados posibles

| Resultado | Interpretación | Siguiente paso |
|---|---|---|
| Meta alcanzada y sostenida | La hipótesis era correcta | Estandarizar (Actuar) |
| Mejora parcial | La causa era correcta, la acción insuficiente | Ajustar la acción |
| Sin mejora | Causa equivocada o mala ejecución | Volver a Planificar |
| Empeoramiento | Efecto no previsto | Revertir y analizar |`,
          example:
            "Tras la prueba de dos semanas, los errores de facturación de clientes corporativos bajaron del 4,1% al 1,2%. Pero la toma de pedidos se alargó un minuto promedio. El equipo lo registró como efecto no deseado para resolverlo en el siguiente paso.",
          caseStudy:
            "Un equipo aplicó una mejora para reducir accidentes leves y, en el primer mes, los accidentes bajaron de 6 a 2. El gerente quiere declarar el éxito y cerrar el proyecto. En los dos años anteriores, el mismo mes del año registró entre 1 y 3 accidentes. " +
            "¿Es suficiente la evidencia? ¿Qué haría para verificar correctamente?",
          activity:
            "Defina, para su caso, cómo verificaría el resultado: qué gráfico usaría, cuántas mediciones consideraría suficientes y qué efectos no deseados vigilaría.",
        },
      ],
      quiz: [
        { prompt: "¿Una sola medición favorable prueba que la mejora funciona?", options: ["Sí", "No, se requieren varias mediciones que muestren tendencia sostenida", "Solo si es muy buena", "Solo en producción"], correct: 1, explanation: "Puede ser variación casual." },
        { prompt: "Si la causa era correcta pero la mejora fue parcial, conviene:", options: ["Abandonar", "Ajustar o reforzar la acción", "Estandarizar igual", "Cambiar de problema"], correct: 1, explanation: "La hipótesis era buena; la acción, insuficiente." },
        { prompt: "¿Por qué Deming prefirió \"Study\" (estudiar) en lugar de \"Check\"?", options: ["Por una moda", "Para destacar el análisis y el aprendizaje, no solo el control", "Porque es más corto", "No hay diferencia de sentido"], correct: 1, explanation: "Verificar es también aprender." },
        { prompt: "¿Qué debe considerarse al interpretar resultados?", options: ["Solo la opinión del jefe", "Factores externos como estacionalidad", "Nada más que el último dato", "El color del gráfico"], correct: 1, explanation: "Evita conclusiones equivocadas." },
      ],
    },
    {
      title: "Actuar (Act)",
      summary:
        "Actuar consiste en decidir con base en la verificación: si funcionó, estandarizar, capacitar y difundir; si no, ajustar y reiniciar el ciclo. " +
        "Cada vuelta termina con un nuevo estándar y con la selección del siguiente problema a mejorar.",
      lessons: [
        {
          title: "Estandarizar o ajustar",
          minutes: 25,
          content: `## Si funcionó: estandarizar

1. **Documentar** el nuevo método: procedimiento, instructivo visual, lista de verificación, cambios en el sistema.
2. **Capacitar** a todas las personas involucradas, incluidos turnos y reemplazos.
3. **Extender** gradualmente al resto de las áreas o sucursales aplicables.
4. **Incorporar controles** para que el estándar se cumpla (verificaciones, indicadores en el tablero).
5. **Resolver los efectos no deseados** detectados.

## Si no funcionó: ajustar

- Revisar el análisis de causas.
- Modificar la acción o probar otra.
- **Iniciar un nuevo ciclo** con lo aprendido.

## Cerrar el ciclo

- **Comunicar** resultados y aprendizajes.
- **Reconocer** al equipo.
- **Registrar** la experiencia (por ejemplo, en una hoja A3).
- **Seleccionar** el próximo problema: siempre hay una siguiente vuelta.

## El estándar como escalón

Una imagen habitual es la de una **rueda que sube por una rampa**: el PDCA hace subir el desempeño y el **estándar actúa como cuña** que impide que la rueda retroceda. Sin estandarización, lo ganado se pierde.

## SDCA: mantener antes de mejorar

En la gestión diaria se usa también el ciclo **SDCA** (Estandarizar, Hacer, Verificar, Actuar) para **mantener** el estándar vigente. Cuando el proceso es estable con SDCA, se aplica PDCA para **mejorarlo**.`,
          example:
            "Con los resultados de la prueba, la empresa incorporó la validación de datos al sistema de pedidos para todos los clientes, agregó un campo con autocompletado que eliminó el minuto extra y capacitó a todos los vendedores. Tres meses después, los errores se mantenían en 1,3%.",
          caseStudy:
            "Un taller de mantenimiento mejoró el tiempo de reparación con un nuevo orden de herramientas, pero el cambio solo lo conocen los técnicos del turno mañana. El turno tarde sigue trabajando como antes. " +
            "¿Qué paso del Actuar se omitió? Elabore un plan de estandarización.",
          activity:
            "Para su caso, describa qué documentaría, a quién capacitaría y qué control establecería si la mejora funcionara.",
        },
      ],
      quiz: [
        { prompt: "Si la mejora funcionó, ¿qué se hace en la fase Actuar?", options: ["Se olvida", "Se estandariza, se capacita y se extiende", "Se vuelve a la situación anterior", "Se cambia el indicador"], correct: 1, explanation: "Así se sostiene la mejora." },
        { prompt: "¿Qué representa la cuña en la imagen de la rueda en la rampa?", options: ["El presupuesto", "El estándar que impide retroceder", "El gerente", "El cliente"], correct: 1, explanation: "Sin estándar, el desempeño vuelve atrás." },
        { prompt: "¿Para qué sirve el ciclo SDCA?", options: ["Para mantener el estándar vigente", "Para despedir personal", "Para innovar radicalmente", "Para auditar finanzas"], correct: 0, explanation: "Estabiliza antes de mejorar." },
      ],
    },
    {
      title: "Aplicación empresarial",
      summary:
        "El PDCA se aplica en proyectos de mejora, en la gestión diaria, en la planificación anual y en los sistemas de gestión. Su potencia está en usarlo de forma " +
        "disciplinada y repetida, con datos, en problemas reales y con la participación de quienes hacen el trabajo.",
      lessons: [
        {
          title: "PDCA en la práctica",
          minutes: 30,
          content: `## Niveles de aplicación

| Nivel | Ejemplo | Duración típica de un ciclo |
|---|---|---|
| Gestión diaria | Ajuste de un problema en la línea o en el mostrador | Horas o días |
| Proyecto de mejora | Reducir errores de despacho | Semanas o meses |
| Gestión del área | Plan anual con metas e indicadores | Un año, revisado mensualmente |
| Sistema de gestión | Normas de gestión de calidad, ambiente o seguridad estructuradas en PDCA | Continuo |

## Ejemplos por tipo de organización

**Administración:** reducción del tiempo de cierre contable mensual de 10 a 6 días. P: mapeo del cierre y causas de demora; H: prueba de conciliaciones semanales; V: medición de dos cierres; A: nuevo calendario estándar.

**Industria:** reducción de mermas en una línea de envasado. P: Pareto de causas de merma; H: ajuste de parámetros en un turno; V: comparación de mermas; A: nueva hoja de parámetros y capacitación.

**Servicios:** reducción de reclamos en un call center. P: clasificación de reclamos; H: guion mejorado para el motivo principal; V: reclamos y satisfacción; A: actualización del guion y capacitación.

**Salud y seguridad:** reducción de incidentes por manipulación de cargas. P: análisis de incidentes; H: ayudas mecánicas en un sector; V: incidentes y opinión de los operarios; A: extensión y procedimiento.

## Consejos para que funcione

- Comience con **problemas acotados** y visibles.
- Use **datos simples** pero reales.
- Haga **ciclos cortos**: es mejor dar varias vueltas rápidas que una sola muy larga.
- **Documente** en una hoja (A3 o equivalente).
- Involucre a **quienes hacen el trabajo**.
- Revise el avance en **reuniones periódicas breves**.

## Señales de un PDCA mal aplicado

- Planes sin metas medibles.
- Acciones sin responsables ni fechas.
- Nadie mide después de implementar.
- Las mejoras no se estandarizan.
- El ciclo "termina" y no se elige el siguiente problema.`,
          example:
            "Un hotel aplicó ciclos PDCA mensuales sobre los comentarios de huéspedes. En el primer ciclo atacó las demoras del check-in; en el segundo, el ruido en ciertas habitaciones; en el tercero, la variedad del desayuno. Cada mes tenía una meta, un responsable y un indicador visible en la sala del personal.",
          caseStudy:
            "Desarrolle un ciclo PDCA completo para este problema: en una distribuidora, el 9% de los pedidos se entrega fuera del horario acordado con el cliente. Indique para cada fase qué haría, con qué herramienta y qué resultado esperaría (puede suponer datos razonables).",
          activity:
            "Presente a su supervisor o equipo un ciclo PDCA completo para el problema que trabajó en este curso, usando una sola página.",
        },
      ],
      quiz: [
        { prompt: "¿Por qué conviene hacer ciclos cortos?", options: ["Porque generan aprendizaje más rápido y menos riesgo", "Porque son obligatorios", "Para evitar medir", "No conviene"], correct: 0, explanation: "Varias vueltas rápidas suelen superar a una sola muy larga." },
        { prompt: "¿Cuál es una señal de un PDCA mal aplicado?", options: ["Metas medibles", "Acciones sin responsables ni fechas", "Datos reales", "Estandarización"], correct: 1, explanation: "Sin responsables, las acciones no se ejecutan." },
        { prompt: "Muchos sistemas de gestión normalizados se estructuran según:", options: ["El ciclo PDCA", "Un sorteo", "El organigrama", "El presupuesto"], correct: 0, explanation: "El PDCA es su lógica de base." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿En qué fase se analizan las causas del problema?", options: ["Planificar", "Hacer", "Verificar", "Actuar"], correct: 0, explanation: "El análisis de causas forma parte de la planificación." },
      { prompt: "¿Quién difundió ampliamente el ciclo PDCA?", options: ["Henry Ford", "W. Edwards Deming", "Frederick Taylor", "Peter Drucker"], correct: 1, explanation: "Deming lo difundió a partir de las ideas de Shewhart." },
      { prompt: "¿Qué es la línea base?", options: ["La meta final", "La medición de la situación antes de la mejora", "El presupuesto", "El responsable"], correct: 1, explanation: "Permite comparar resultados." },
      { prompt: "En la fase Hacer, lo recomendable es:", options: ["Implementar en toda la empresa de inmediato", "Ejecutar a pequeña escala registrando datos", "No informar a nadie", "Cambiar la meta"], correct: 1, explanation: "Reduce riesgos y genera evidencia." },
      { prompt: "Si no se logró la meta, ¿qué significa?", options: ["Que el PDCA no sirve", "Que hay información para revisar causas o acciones", "Que hay que despedir al responsable", "Que se debe ocultar el resultado"], correct: 1, explanation: "Todo resultado genera aprendizaje." },
      { prompt: "¿Qué se hace en Actuar si la mejora funcionó?", options: ["Estandarizar, capacitar y extender", "Volver al método anterior", "Nada", "Eliminar el indicador"], correct: 0, explanation: "Consolida la mejora." },
      { prompt: "En el 5W2H, \"¿Quién?\" corresponde a:", options: ["El costo", "El responsable", "El lugar", "La fecha"], correct: 1, explanation: "Toda acción necesita un responsable." },
      { prompt: "Una mejora redujo errores pero aumentó el tiempo de atención. Esto es:", options: ["Irrelevante", "Un efecto no deseado que debe resolverse", "Una prueba de fracaso total", "Un éxito sin matices"], correct: 1, explanation: "Se identifica en Verificar y se trata en Actuar." },
      { prompt: "¿Qué ciclo se usa para mantener un estándar vigente?", options: ["SDCA", "ABC", "FIFO", "5S"], correct: 0, explanation: "Estandarizar, Hacer, Verificar, Actuar." },
      { prompt: "¿Cuál es una meta medible?", options: ["\"Mejorar la atención\"", "\"Reducir el tiempo de espera de 20 a 10 minutos en dos meses\"", "\"Ser más eficientes\"", "\"Trabajar mejor\""], correct: 1, explanation: "Tiene indicador, valor y plazo." },
      { prompt: "¿Qué ocurre si no se estandariza una mejora?", options: ["Se mantiene sola", "Lo ganado tiende a perderse", "Mejora más", "Nada"], correct: 1, explanation: "El estándar sostiene la mejora." },
      { prompt: "Después de cerrar un ciclo PDCA, corresponde:", options: ["Terminar la mejora continua", "Seleccionar el siguiente problema e iniciar otra vuelta", "Esperar un año", "Cambiar de método"], correct: 1, explanation: "El ciclo es continuo." },
    ],
  },
  resources: [
    { title: "Plantilla de ciclo PDCA en una página", description: "Secciones para cada fase con espacio para datos y gráficos." },
    { title: "Plan de acción 5W2H", description: "Tabla editable con seguimiento de estado." },
    { title: "Tablero de seguimiento de acciones", description: "Pendiente, en curso, terminada, atrasada." },
  ],
  references: [
    { title: "Out of the Crisis", publisher: "W. Edwards Deming. MIT Press", year: 1986 },
    { title: "The New Economics for Industry, Government, Education", publisher: "W. Edwards Deming. MIT Press", year: 1993 },
    { title: "Statistical Method from the Viewpoint of Quality Control", publisher: "Walter A. Shewhart. Graduate School of the Department of Agriculture (Washington)", year: 1939 },
    { title: "Kaizen: The Key to Japan's Competitive Success", publisher: "Masaaki Imai. McGraw-Hill", year: 1986 },
  ],
};

export default course;
