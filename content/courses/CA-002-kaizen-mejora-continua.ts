import type { Course } from "../types";

const course: Course = {
  code: "CA-002",
  academy: "CA",
  title: "Mejora continua y metodología Kaizen",
  description:
    "Curso práctico sobre la filosofía Kaizen: mejorar todos los días, un poco, con la participación de todos. Enseña a identificar oportunidades " +
    "en el lugar de trabajo, organizar la participación de los funcionarios, implementar mejoras incrementales y dar seguimiento a sus resultados.",
  audience: "Funcionarios de todas las áreas, supervisores, líderes de equipo y responsables de procesos administrativos, industriales y de servicios.",
  level: "basico",
  durationMinutes: 180,
  objectives: [
    "Explicar los principios de la filosofía Kaizen y su diferencia con la innovación por grandes saltos.",
    "Identificar oportunidades de mejora observando el lugar de trabajo (gemba) y los desperdicios.",
    "Organizar la participación de los funcionarios mediante sistemas de sugerencias y equipos de mejora.",
    "Ejecutar mejoras incrementales con un método estructurado y la hoja de mejora A3 simplificada.",
    "Medir, estandarizar y reconocer las mejoras para sostenerlas en el tiempo.",
  ],
  prerequisites: ["Recomendado: CA-001 Metodología 5S."],
  competencies: ["Mejora continua", "Trabajo en equipo", "Resolución de problemas", "Orientación a resultados"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Filosofía Kaizen",
      summary:
        "Kaizen significa mejora continua: cambios pequeños, frecuentes y de bajo costo realizados por todas las personas de la organización. " +
        "Se apoya en ir al lugar donde ocurre el trabajo, en datos, en estándares y en el respeto por las personas que hacen el trabajo.",
      lessons: [
        {
          title: "Mejorar un poco, todos los días",
          minutes: 25,
          content: `## Significado

**Kaizen** es una palabra japonesa que puede traducirse como "cambio para mejor". En gestión se usa para describir la **mejora continua, gradual y con participación de todos**: directivos, mandos medios y personal operativo. La difundió internacionalmente Masaaki Imai a partir de la década de 1980.

## Kaizen e innovación

| Kaizen | Innovación |
|---|---|
| Pasos pequeños y frecuentes | Saltos grandes y ocasionales |
| Bajo costo, mucho esfuerzo de las personas | Alta inversión en tecnología o equipos |
| Participan todos | Participan especialistas |
| Mejora el proceso existente | Lo reemplaza |
| Resultados acumulativos | Resultados inmediatos pero puntuales |

Ambos son necesarios. Sin Kaizen, los beneficios de una innovación **se deterioran** con el tiempo; con Kaizen, se mantienen y amplían.

## Principios

1. **El proceso es mejorable siempre**: no hay "estado final".
2. **Ir al gemba**: el lugar real donde se crea valor (la línea, el mostrador, la ruta de reparto, la oficina). Observar los hechos reales, no suponer desde el escritorio.
3. **Datos antes que opiniones.**
4. **Estandarizar** lo que funciona: no hay mejora sin estándar que mejorar.
5. **Atacar las causas**, no culpar a las personas.
6. **Calidad primero**: no se sacrifica la calidad por velocidad.
7. **Respeto por las personas**: quien hace el trabajo es quien mejor lo conoce.

## Mantener y mejorar

La gestión diaria tiene dos funciones:
- **Mantener**: cumplir los estándares actuales.
- **Mejorar**: elevar los estándares.

Cuanto más alto el nivel jerárquico, más tiempo dedicado a mejorar; pero **todos** dedican parte de su tiempo a ambas.`,
          example:
            "En una distribuidora de bebidas, cada equipo de reparto propone una mejora por mes. En un año acumularon 140 cambios pequeños: rutas reordenadas, carga del camión según el orden de entrega, una lista de verificación de salida. Ninguno fue costoso, pero juntos redujeron el tiempo promedio por ruta.",
          activity:
            "Durante una semana, anote cada vez que algo en su trabajo le genera una pequeña molestia, demora o error. Al final, elija la que más se repite como primera oportunidad de mejora.",
        },
      ],
      quiz: [
        { prompt: "¿Qué caracteriza a Kaizen frente a la innovación?", options: ["Grandes inversiones tecnológicas", "Cambios pequeños, frecuentes y con participación de todos", "Cambios solo de la gerencia", "Reemplazar todos los procesos"], correct: 1, explanation: "Kaizen se basa en mejoras incrementales y participativas." },
        { prompt: "¿Qué significa ir al gemba?", options: ["Ir a una reunión", "Ir al lugar real donde se realiza el trabajo", "Contratar un consultor", "Revisar informes en la oficina"], correct: 1, explanation: "Permite observar hechos reales." },
        { prompt: "¿Por qué es necesario estandarizar en Kaizen?", options: ["Para impedir cambios", "Porque sin estándar no hay base para mejorar ni para sostener la mejora", "Por exigencia legal", "No es necesario"], correct: 1, explanation: "El estándar fija el nivel actual y permite mejorarlo." },
        { prompt: "Ante un error, el enfoque Kaizen busca:", options: ["Al culpable", "La causa en el proceso", "Ignorarlo", "Sancionar al equipo"], correct: 1, explanation: "Se ataca la causa, no a las personas." },
      ],
    },
    {
      title: "Identificación de oportunidades",
      summary:
        "Las oportunidades de mejora se encuentran observando el trabajo real, buscando desperdicios, escuchando a clientes y funcionarios y revisando datos " +
        "de errores, demoras y reclamos. Cada oportunidad se describe como un problema concreto y medible antes de pensar en soluciones.",
      lessons: [
        {
          title: "Ver los desperdicios y los problemas",
          minutes: 25,
          content: `## Fuentes de oportunidades

- **Observación directa** en el gemba.
- **Datos**: errores, retrabajos, demoras, reclamos, accidentes, horas extra.
- **Voz del cliente** (externo o interno).
- **Voz de los funcionarios**: quienes hacen el trabajo detectan lo que no funciona.
- **Comparación** con otras áreas o sucursales que lo hacen mejor.

## Los desperdicios (muda)

En la tradición Lean se identifican tipos de desperdicio, es decir, actividades que consumen recursos sin agregar valor para el cliente:

| Desperdicio | Ejemplo administrativo | Ejemplo operativo |
|---|---|---|
| Esperas | Aprobaciones que demoran días | Máquina parada esperando material |
| Transporte | Documentos que pasan por muchas manos | Traslados innecesarios de materiales |
| Movimientos | Buscar archivos, ir a la impresora lejana | Agacharse a buscar herramientas |
| Sobreprocesamiento | Informes que nadie lee, firmas duplicadas | Pasos de control repetidos |
| Inventario | Bandejas llenas de pendientes | Stock excesivo |
| Sobreproducción | Copias impresas "por las dudas" | Producir antes de lo necesario |
| Defectos | Datos mal cargados que hay que corregir | Productos no conformes |
| Talento no aprovechado | Ideas del personal que nadie escucha | Operarios sin participación en mejoras |

## Las 3M

Además de **muda** (desperdicio), se mencionan **mura** (irregularidad: picos y valles de trabajo) y **muri** (sobrecarga de personas o equipos). Las tres se relacionan: la irregularidad provoca sobrecargas, y estas generan errores y desperdicios.

## Describir el problema antes que la solución

Una oportunidad bien planteada responde:
- **¿Qué** ocurre? (hecho observable)
- **¿Dónde y cuándo?**
- **¿Cuánto?** (magnitud medida)
- **¿Qué impacto** tiene en el cliente, la seguridad, la calidad o el costo?

- ❌ "Hay que comprar un sistema nuevo." (es una solución)
- ✅ "El 18% de los pedidos de la sucursal Centro se despacha con al menos un error de cantidad; cada error genera en promedio 2 horas de retrabajo." (es un problema medible)`,
          example:
            "Una supervisora de administración observó durante dos días el circuito de facturas de proveedores. Descubrió que cada factura recorría cinco escritorios y esperaba en total 6 días, aunque el trabajo real sumaba menos de 30 minutos. La espera, no el trabajo, era el problema.",
          caseStudy:
            "En un centro de atención telefónica, los agentes se quejan de que \"el sistema es lento\". El jefe propone cambiar de proveedor de software. " +
            "Antes de decidir, ¿qué observaciones y datos recogería en el gemba? Redacte el problema en forma concreta y medible con datos supuestos razonables.",
          activity:
            "Recorra su área durante 20 minutos con la tabla de desperdicios e identifique al menos uno de cada tipo. Elija uno y descríbalo respondiendo qué, dónde, cuánto e impacto.",
        },
      ],
      quiz: [
        { prompt: "Una aprobación que demora tres días es un desperdicio de tipo:", options: ["Transporte", "Espera", "Inventario", "Defectos"], correct: 1, explanation: "El trabajo queda detenido esperando." },
        { prompt: "¿Qué es muri?", options: ["Desperdicio", "Irregularidad", "Sobrecarga de personas o equipos", "Un tipo de estándar"], correct: 2, explanation: "Muri es la sobrecarga." },
        { prompt: "¿Cuál es un problema bien planteado?", options: ["\"Necesitamos más personal\"", "\"El 12% de las órdenes llega incompleto y genera 3 horas diarias de retrabajo\"", "\"Todo funciona mal\"", "\"Comprar un software\""], correct: 1, explanation: "Es concreto y medible, sin proponer aún una solución." },
        { prompt: "Las ideas del personal que nadie escucha corresponden al desperdicio de:", options: ["Sobreproducción", "Talento no aprovechado", "Transporte", "Inventario"], correct: 1, explanation: "No aprovechar el conocimiento de las personas es una pérdida." },
      ],
    },
    {
      title: "Participación de los funcionarios",
      summary:
        "Kaizen funciona cuando todos participan. Los sistemas de sugerencias con respuesta rápida, los equipos de mejora, los eventos Kaizen y las reuniones " +
        "diarias breves canalizan las ideas. El papel del líder es facilitar, remover obstáculos y reconocer, no imponer soluciones.",
      lessons: [
        {
          title: "Mecanismos de participación",
          minutes: 25,
          content: `## Sistema de sugerencias

Un buen sistema:
- Es **simple**: un formulario breve (problema, idea, beneficio esperado) en papel o digital.
- Da **respuesta rápida**: idealmente en días, no meses.
- **Prioriza la implementación** por el propio proponente o su equipo, con apoyo.
- **Reconoce** la participación, no solo las grandes ideas.
- Publica las mejoras implementadas.

> Un sistema de sugerencias sin respuesta es peor que no tenerlo: enseña que opinar no sirve.

## Equipos de mejora

Grupos pequeños (4 a 8 personas) del mismo proceso que se reúnen periódicamente para resolver problemas de su área con un método estructurado. Tradicionalmente se los llamó **círculos de calidad**.

## Evento Kaizen (Kaizen blitz)

Un equipo multidisciplinario se dedica intensivamente, durante **2 a 5 días**, a mejorar un proceso acotado: observa, mide, rediseña, prueba y estandariza. Útil para problemas con mucho impacto que requieren foco. Requiere preparación previa y seguimiento posterior.

## Reuniones diarias breves

Reuniones de **10 a 15 minutos**, de pie, frente a un tablero visual del área:
- Resultados de ayer (seguridad, calidad, entregas).
- Problemas detectados y responsables.
- Ideas de mejora en curso.

## El rol del líder

- **Preguntar** antes que responder: "¿Qué observaste? ¿Qué propondrías?"
- **Remover obstáculos**: recursos, autorizaciones, tiempo.
- **Dar el ejemplo** participando.
- **Reconocer** públicamente.
- **No castigar** los errores de quien intenta mejorar.

## Reconocimiento

Más valioso que los premios económicos suele ser el **reconocimiento visible**: tablero de mejoras, mención en reuniones, presentación de la mejora a la dirección.`,
          example:
            "Una planta de alimentos implementó un tablero de ideas en cada sector. Cada idea recibe respuesta en 72 horas: se aprueba, se pide más información o se explica por qué no. En el primer semestre, el 70% de las ideas aprobadas fueron implementadas por los mismos proponentes.",
          caseStudy:
            "Una empresa tiene un buzón de sugerencias desde hace tres años. Recibe pocas ideas y la mayoría nunca obtuvo respuesta. El gerente concluye que \"al personal no le interesa mejorar\". " +
            "¿Está de acuerdo con su conclusión? Rediseñe el sistema de sugerencias aplicando lo visto.",
          activity:
            "Diseñe un formulario de sugerencias de una página para su área y defina quién responde, en qué plazo y cómo se reconoce la participación.",
        },
      ],
      quiz: [
        { prompt: "¿Qué hace fracasar un sistema de sugerencias?", options: ["Responder rápido", "No dar respuesta a las ideas", "Reconocer la participación", "Un formulario simple"], correct: 1, explanation: "Sin respuesta, las personas dejan de participar." },
        { prompt: "¿Qué es un evento Kaizen?", options: ["Una fiesta de fin de año", "Trabajo intensivo de 2 a 5 días de un equipo para mejorar un proceso acotado", "Una auditoría externa", "Una capacitación teórica"], correct: 1, explanation: "Concentra esfuerzo en un problema de alto impacto." },
        { prompt: "¿Cuál es el rol del líder en Kaizen?", options: ["Imponer soluciones", "Facilitar, remover obstáculos y reconocer", "Evitar participar", "Castigar los errores"], correct: 1, explanation: "El líder habilita la participación." },
        { prompt: "¿Cuánto debería durar una reunión diaria de equipo?", options: ["2 horas", "10 a 15 minutos", "Todo el turno", "1 minuto"], correct: 1, explanation: "Son breves y enfocadas en resultados y problemas." },
      ],
    },
    {
      title: "Mejoras incrementales",
      summary:
        "Una mejora incremental sigue un método: entender la situación actual, analizar causas, proponer contramedidas simples, probarlas a pequeña escala, " +
        "verificar resultados y estandarizar. La hoja A3 resume este recorrido en una sola página.",
      lessons: [
        {
          title: "Método paso a paso y hoja A3",
          minutes: 30,
          content: `## Método de mejora en siete pasos

1. **Definir el problema** (qué, dónde, cuánto, impacto) y la meta.
2. **Comprender la situación actual**: observar, mapear el proceso, medir la línea base.
3. **Analizar causas**: cinco porqués, diagrama de Ishikawa, datos (ver CA-005).
4. **Proponer contramedidas** simples, de bajo costo y rápidas de probar.
5. **Probar** a pequeña escala (un turno, una sucursal, un tipo de pedido).
6. **Verificar** resultados contra la línea base.
7. **Estandarizar y difundir** si funcionó; si no, volver al paso 3.

Este método aplica el ciclo **PDCA** (Planificar, Hacer, Verificar, Actuar), desarrollado en el curso CA-003.

## Ideas de mejora de bajo costo

- Eliminar pasos o firmas innecesarias.
- Combinar tareas o cambiar su orden.
- Simplificar formularios.
- Acercar materiales al punto de uso.
- Agregar ayudas visuales y listas de verificación.
- **Poka-yoke** (a prueba de errores): dispositivos o diseños que impiden el error o lo hacen evidente. Por ejemplo, conectores que solo encajan en una posición, campos obligatorios en un formulario, plantillas con la forma de la pieza.

## La hoja A3

Resume la mejora en una página (originalmente del tamaño de papel A3):

| Lado izquierdo | Lado derecho |
|---|---|
| Título y responsable | Contramedidas propuestas |
| Antecedentes (por qué importa) | Plan de implementación (qué, quién, cuándo) |
| Situación actual (datos, gráfico) | Resultados (antes y después) |
| Meta | Seguimiento y estandarización |
| Análisis de causas | Lecciones aprendidas |

Ventajas: obliga a pensar con orden, facilita la conversación con el líder y deja registro del aprendizaje.`,
          example:
            "En la recepción de un hospital privado, los pacientes esperaban en promedio 22 minutos para la admisión. El equipo observó que el 40% del tiempo se perdía buscando órdenes médicas incompletas. Probaron durante una semana una llamada de confirmación el día anterior con la lista de documentos a traer. La espera bajó a 11 minutos y se estandarizó en todas las sedes.",
          caseStudy:
            "Un depósito tiene un 6% de errores de despacho por confusión entre productos de envase similar. Desarrolle una hoja A3 simplificada: problema, situación actual, causas probables, dos contramedidas de bajo costo (al menos una poka-yoke), plan de prueba y cómo mediría el resultado.",
          activity:
            "Complete una hoja A3 sobre la oportunidad que identificó en el módulo 2. Si es posible, revísela con su supervisor.",
        },
      ],
      quiz: [
        { prompt: "¿Qué paso va después de proponer contramedidas?", options: ["Estandarizar en toda la empresa", "Probar a pequeña escala", "Definir el problema", "Celebrar"], correct: 1, explanation: "La prueba piloto reduce riesgos." },
        { prompt: "¿Qué es un poka-yoke?", options: ["Un tipo de reunión", "Un diseño o dispositivo que impide o evidencia el error", "Un indicador financiero", "Un premio"], correct: 1, explanation: "Previene errores en la fuente." },
        { prompt: "¿Qué ventaja tiene la hoja A3?", options: ["Ocupa muchas páginas", "Obliga a pensar con orden y resume la mejora en una página", "Reemplaza los datos", "Evita hablar con el líder"], correct: 1, explanation: "Es una herramienta de pensamiento y comunicación." },
        { prompt: "Si la prueba no da resultado, ¿qué hace?", options: ["Estandariza igual", "Vuelve a analizar causas y prueba otra contramedida", "Abandona la mejora continua", "Culpa al equipo"], correct: 1, explanation: "El ciclo continúa hasta lograr la mejora." },
      ],
    },
    {
      title: "Seguimiento de resultados",
      summary:
        "Una mejora existe cuando sus resultados se miden, se sostienen y se convierten en el nuevo estándar. El seguimiento incluye indicadores antes y después, " +
        "verificaciones periódicas, tableros visuales, difusión a otras áreas y reconocimiento al equipo.",
      lessons: [
        {
          title: "Medir, sostener y difundir",
          minutes: 25,
          content: `## Medir antes y después

Para cada mejora defina:
- **Indicador** (por ejemplo, tiempo de ciclo, % de errores, reclamos por mes).
- **Línea base** (valor antes).
- **Meta**.
- **Frecuencia** de medición y responsable.

Muestre la evolución en un **gráfico de tendencia**: un dato aislado puede ser casualidad; varias mediciones consecutivas muestran si la mejora se sostiene.

## Sostener la mejora

- **Actualizar el estándar**: procedimiento, instructivo visual, lista de verificación.
- **Capacitar** a todos los que realizan el proceso, incluidos turnos y reemplazos.
- **Verificar** periódicamente que el estándar se cumple (por ejemplo, en recorridos del líder).
- **Revisar** si el indicador vuelve a empeorar y reaccionar rápido.

## Tablero de mejora continua

Un tablero visual del área puede incluir:
- Indicadores clave con su tendencia.
- Ideas recibidas, en análisis, en prueba e implementadas.
- Hojas A3 en curso.
- Reconocimientos.

## Indicadores del programa Kaizen

| Indicador | Qué muestra |
|---|---|
| Ideas por persona por año | Nivel de participación |
| % de ideas respondidas en plazo | Salud del sistema de sugerencias |
| % de ideas implementadas | Capacidad de ejecución |
| Resultados acumulados (tiempo, costo, errores) | Impacto en el negocio |

## Difundir (yokoten)

Una mejora probada en un área puede **replicarse** en otras con procesos similares. Compartir las hojas A3 y presentar las mejoras multiplica su valor.

## Reconocer

Celebre los logros del equipo y comunique los resultados. El reconocimiento refuerza la cultura de mejora continua.`,
          example:
            "Una cadena de farmacias redujo los errores de reposición en una sucursal con etiquetas de color por laboratorio y una lista de verificación. Tras tres meses de resultados estables, el gerente regional pidió presentar la mejora en la reunión mensual y la replicaron en 14 sucursales.",
          caseStudy:
            "Un equipo de producción logró bajar el tiempo de cambio de formato de 50 a 25 minutos en una prueba. Seis meses después, el tiempo promedio volvió a 45 minutos. " +
            "Identifique qué falló en el seguimiento y proponga un plan para sostener la mejora.",
          activity:
            "Defina indicador, línea base, meta, frecuencia y responsable para la mejora de su hoja A3, y diseñe cómo la mostraría en un tablero visual.",
        },
      ],
      quiz: [
        { prompt: "¿Por qué usar un gráfico de tendencia?", options: ["Por estética", "Porque varias mediciones muestran si la mejora se sostiene", "Para ocultar datos", "No es útil"], correct: 1, explanation: "Un dato aislado puede ser casualidad." },
        { prompt: "¿Qué significa yokoten?", options: ["Sancionar", "Difundir y replicar una mejora probada en otras áreas", "Reducir el personal", "Un tipo de desperdicio"], correct: 1, explanation: "Multiplica el valor de cada mejora." },
        { prompt: "¿Qué indicador muestra la salud del sistema de sugerencias?", options: ["Ventas", "% de ideas respondidas en plazo", "Temperatura", "Ausentismo"], correct: 1, explanation: "Refleja si las ideas son atendidas." },
        { prompt: "Una mejora se deteriora con el tiempo. ¿Qué faltó probablemente?", options: ["Más presupuesto", "Actualizar el estándar, capacitar y verificar su cumplimiento", "Cambiar de equipo", "Nada"], correct: 1, explanation: "Sin estandarización y verificación, las mejoras se pierden." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Kaizen significa:", options: ["Innovación radical", "Cambio para mejor, mejora continua", "Control estadístico", "Reducción de personal"], correct: 1, explanation: "Mejora continua con participación de todos." },
      { prompt: "¿Quiénes participan en Kaizen?", options: ["Solo la gerencia", "Solo los ingenieros", "Todas las personas de la organización", "Solo consultores externos"], correct: 2, explanation: "Es una mejora participativa." },
      { prompt: "¿Qué es el gemba?", options: ["Un software", "El lugar real donde se crea valor", "Un indicador", "Una reunión mensual"], correct: 1, explanation: "Allí se observan los hechos." },
      { prompt: "Documentos que pasan innecesariamente por muchas manos son un desperdicio de:", options: ["Transporte", "Inventario", "Defectos", "Sobreproducción"], correct: 0, explanation: "Movimiento innecesario de información o materiales." },
      { prompt: "Antes de proponer soluciones, conviene:", options: ["Comprar equipos", "Describir el problema de forma concreta y medible", "Culpar a alguien", "Esperar"], correct: 1, explanation: "Un buen planteo orienta el análisis." },
      { prompt: "¿Qué hace exitoso a un sistema de sugerencias?", options: ["Respuesta rápida, implementación y reconocimiento", "Buzón cerrado", "Formularios largos", "Premios solo a ideas grandes"], correct: 0, explanation: "Motiva la participación continua." },
      { prompt: "¿Cuál es una contramedida de bajo costo?", options: ["Construir una planta nueva", "Una lista de verificación o una ayuda visual", "Contratar 10 personas", "Cambiar todo el sistema"], correct: 1, explanation: "Kaizen privilegia mejoras simples." },
      { prompt: "Un campo obligatorio que impide enviar un formulario incompleto es un ejemplo de:", options: ["Muda", "Poka-yoke", "Mura", "Yokoten"], correct: 1, explanation: "Previene el error en la fuente." },
      { prompt: "¿Qué contiene una hoja A3?", options: ["Solo la solución", "Problema, situación actual, meta, causas, contramedidas, plan y resultados", "Solo gráficos", "Solo firmas"], correct: 1, explanation: "Resume todo el recorrido de la mejora." },
      { prompt: "¿Por qué probar a pequeña escala?", options: ["Para reducir riesgos y aprender antes de extender", "Para demorar", "Por obligación legal", "No conviene"], correct: 0, explanation: "Permite ajustar sin grandes costos." },
      { prompt: "¿Qué asegura que una mejora se sostenga?", options: ["Un correo de felicitación", "Estándar actualizado, capacitación y verificación periódica", "Olvidarla", "Cambiar el indicador"], correct: 1, explanation: "Son los mecanismos de sostenimiento." },
      { prompt: "El porcentaje de ideas implementadas mide:", options: ["La participación", "La capacidad de ejecución del programa", "El clima", "Las ventas"], correct: 1, explanation: "Indica si las ideas se convierten en cambios reales." },
      { prompt: "¿Qué relación tiene Kaizen con la innovación?", options: ["Son incompatibles", "Son complementarias: Kaizen sostiene y amplía los beneficios de la innovación", "Kaizen reemplaza la innovación", "No tienen relación"], correct: 1, explanation: "Ambas son necesarias." },
    ],
  },
  resources: [
    { title: "Formulario de sugerencias de una página", description: "Problema, idea, beneficio esperado y responsable de respuesta." },
    { title: "Plantilla de hoja A3 simplificada", description: "Formato editable para documentar mejoras." },
    { title: "Lista de observación de desperdicios", description: "Guía para recorrer el gemba con los ocho tipos de desperdicio." },
    { title: "Modelo de tablero de mejora continua", description: "Indicadores, ideas por estado y reconocimientos." },
  ],
  references: [
    { title: "Kaizen: The Key to Japan's Competitive Success", publisher: "Masaaki Imai. McGraw-Hill", year: 1986 },
    { title: "Gemba Kaizen: A Commonsense, Low-Cost Approach to Management", publisher: "Masaaki Imai. McGraw-Hill", year: 1997 },
    { title: "Toyota Production System: Beyond Large-Scale Production", publisher: "Taiichi Ohno. Productivity Press", year: 1988 },
    { title: "Managing to Learn: Using the A3 Management Process", publisher: "John Shook. Lean Enterprise Institute", year: 2008 },
  ],
};

export default course;
