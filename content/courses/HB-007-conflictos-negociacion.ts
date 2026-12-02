import type { Course } from "../types";

const course: Course = {
  code: "HB-007",
  academy: "HB",
  title: "Manejo de conflictos y negociación",
  description:
    "Curso práctico para abordar los desacuerdos del trabajo de forma constructiva: comprender el origen de los conflictos, elegir el estilo de respuesta adecuado, " +
    "conducir conversaciones difíciles, negociar buscando intereses comunes y cerrar acuerdos claros que se cumplan.",
  audience: "Funcionarios, supervisores, jefaturas y personas que negocian con colegas, otras áreas, clientes o proveedores.",
  level: "intermedio",
  durationMinutes: 170,
  objectives: [
    "Identificar las fuentes más frecuentes de conflicto en el trabajo.",
    "Reconocer los cinco estilos de respuesta al conflicto y cuándo usar cada uno.",
    "Preparar y conducir una conversación difícil con respeto y foco en soluciones.",
    "Aplicar los principios de la negociación basada en intereses.",
    "Redactar acuerdos claros y darles seguimiento.",
  ],
  prerequisites: ["Recomendado: HB-003 Inteligencia emocional en el trabajo."],
  competencies: ["Manejo de conflictos", "Negociación", "Comunicación asertiva", "Resolución de problemas"],
  passingScore: 75,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Origen de los conflictos",
      summary:
        "Los conflictos son parte natural del trabajo. Surgen de diferencias en objetivos, recursos, información, valores, roles o estilos personales. Bien manejados, " +
        "mejoran decisiones; ignorados, escalan y deterioran el clima y los resultados.",
      lessons: [
        {
          title: "Por qué surgen los conflictos",
          minutes: 25,
          content: `## El conflicto no es necesariamente negativo

Un conflicto es una situación en la que personas o grupos perciben que sus **intereses, necesidades u opiniones** son incompatibles. Puede:
- **Mejorar** decisiones al poner en debate distintas perspectivas.
- **Deteriorar** relaciones y resultados si se maneja mal o se evita.

## Fuentes frecuentes en el trabajo

| Fuente | Ejemplo |
|---|---|
| Objetivos distintos | Ventas quiere entregar rápido; Calidad quiere más controles |
| Recursos escasos | Dos áreas necesitan el mismo vehículo el mismo día |
| Información | Cada uno tiene datos diferentes o incompletos |
| Roles poco claros | Nadie sabe quién decide; dos personas hacen lo mismo |
| Valores y estilos | Uno prioriza el detalle; otro, la rapidez |
| Relación | Malentendidos previos, desconfianza |
| Cambios | Reorganizaciones, nuevos procesos, nuevas jefaturas |

## Escalada del conflicto

Si no se aborda a tiempo, el conflicto suele **escalar**:
1. Diferencia de opiniones.
2. Tensión y desconfianza.
3. Se buscan aliados; aparecen bandos.
4. Ataques personales.
5. Ruptura de la relación o de la colaboración.

**Cuanto antes se aborde, más fácil es resolverlo.**

## Personas y problemas

Separar **la persona del problema** es clave: el objetivo es resolver la situación, no ganarle al otro.`,
          example:
            "En una empresa de distribución, Ventas y Crédito discutían a diario porque Crédito bloqueaba pedidos de clientes con deudas. Al analizar el origen descubrieron que Ventas no tenía acceso al estado de cuenta de los clientes. Al compartir esa información, la mayoría de los conflictos desapareció.",
          activity:
            "Piense en un conflicto reciente de su trabajo e identifique su fuente principal según la tabla. ¿En qué etapa de escalada se encuentra?",
        },
      ],
      quiz: [
        { prompt: "Un conflicto bien manejado puede:", options: ["Siempre destruir relaciones", "Mejorar decisiones al incorporar perspectivas distintas", "Ser ignorado sin consecuencias", "Evitarse siempre"], correct: 1, explanation: "El conflicto constructivo enriquece." },
        { prompt: "Dos áreas que necesitan el mismo vehículo el mismo día es un conflicto por:", options: ["Valores", "Recursos escasos", "Información", "Estilos"], correct: 1, explanation: "Compiten por un recurso limitado." },
        { prompt: "¿Cuándo es más fácil resolver un conflicto?", options: ["Cuando ya hay bandos", "Lo antes posible", "Después de la ruptura", "Nunca"], correct: 1, explanation: "Evita la escalada." },
      ],
    },
    {
      title: "Estilos de respuesta al conflicto",
      summary:
        "Ante un conflicto se puede competir, evitar, acomodarse, transigir o colaborar. Ningún estilo es siempre correcto: la elección depende de la importancia del tema, " +
        "de la relación y del tiempo disponible. La colaboración suele ofrecer los mejores resultados en temas importantes.",
      lessons: [
        {
          title: "Cinco formas de responder",
          minutes: 30,
          content: `## El modelo de Thomas-Kilmann

Kenneth Thomas y Ralph Kilmann describieron cinco estilos según dos dimensiones: **asertividad** (cuánto se busca satisfacer lo propio) y **cooperación** (cuánto se busca satisfacer al otro).

| Estilo | Qué hace | Cuándo puede ser útil | Riesgo si se abusa |
|---|---|---|---|
| **Competir** | Impone su posición | Emergencias, seguridad, decisiones impopulares necesarias | Resentimiento, pérdida de colaboración |
| **Evitar** | Posterga o elude | Temas triviales, cuando hace falta tiempo para calmarse | Problemas que crecen sin resolverse |
| **Acomodarse** | Cede ante el otro | Cuando el tema importa más al otro, o para preservar la relación | Sentirse usado, acumulación de malestar |
| **Transigir** | Cada uno cede algo | Tiempo limitado, poder similar, soluciones temporales | Soluciones mediocres |
| **Colaborar** | Busca una solución que satisfaga a ambos | Temas importantes, relaciones a largo plazo | Requiere tiempo y confianza |

## Elegir el estilo

Pregúntese:
1. ¿Qué **tan importante** es el tema para mí y para la organización?
2. ¿Qué **tan importante** es la relación?
3. ¿Cuánto **tiempo** hay?
4. ¿Hay riesgos de **seguridad o legales**? (en ese caso, no se negocia el estándar).

## Conozca su estilo habitual

Cada persona tiende a usar uno o dos estilos por costumbre. Reconocerlo permite elegir conscientemente cuando la situación requiere otro.`,
          example:
            "Un jefe de planta siempre evitaba los conflictos entre turnos. Cuando un desacuerdo sobre la limpieza de las máquinas terminó en una discusión fuerte, cambió de estilo: reunió a ambos turnos para colaborar en un estándar común. El tema que había evitado durante meses se resolvió en una reunión de una hora.",
          caseStudy:
            "Analice qué estilo conviene en cada caso y por qué: (a) un operario quiere omitir un paso de seguridad para terminar más rápido; (b) dos compañeros discuten por la temperatura del aire acondicionado; (c) Compras y Producción no se ponen de acuerdo sobre el nivel de stock mínimo de un insumo crítico.",
          activity:
            "Recuerde tres conflictos recientes e identifique qué estilo usó en cada uno. ¿Cuál es su estilo habitual? ¿En qué situación le convendría usar otro?",
        },
      ],
      quiz: [
        { prompt: "El estilo que busca una solución que satisfaga a ambas partes es:", options: ["Competir", "Colaborar", "Evitar", "Acomodarse"], correct: 1, explanation: "Combina alta asertividad y alta cooperación." },
        { prompt: "Ante un riesgo de seguridad, el estilo adecuado suele ser:", options: ["Acomodarse", "Competir: sostener el estándar de seguridad", "Evitar", "Transigir"], correct: 1, explanation: "La seguridad no se negocia." },
        { prompt: "¿Cuál es el riesgo de evitar los conflictos habitualmente?", options: ["Que se resuelvan rápido", "Que los problemas crezcan sin resolverse", "Que todos estén conformes", "Ninguno"], correct: 1, explanation: "Lo evitado suele escalar." },
        { prompt: "Transigir puede llevar a:", options: ["Soluciones óptimas siempre", "Soluciones intermedias o mediocres", "Rupturas inmediatas", "Imposiciones"], correct: 1, explanation: "Cada parte cede algo, a veces sin resolver el fondo." },
      ],
    },
    {
      title: "Conversaciones difíciles",
      summary:
        "Una conversación difícil se prepara: definir el objetivo, separar hechos de interpretaciones, elegir el momento y el lugar, abrir con respeto, escuchar la otra versión " +
        "y buscar juntos una solución. Mantener la calma y el foco en el problema es más importante que tener razón.",
      lessons: [
        {
          title: "Preparar y conducir la conversación",
          minutes: 30,
          content: `## Tres conversaciones en una

Douglas Stone, Bruce Patton y Sheila Heen describieron que toda conversación difícil incluye tres niveles:
1. **¿Qué pasó?** Cada uno tiene su versión de los hechos e interpreta intenciones.
2. **Los sentimientos** que están en juego.
3. **La identidad:** lo que la situación dice de nosotros ("¿soy competente?", "¿soy justo?").

## Preparación

- **Objetivo:** ¿qué quiero lograr? (resolver, entender, acordar un cambio).
- **Hechos vs. interpretaciones:** "Entregaste el informe dos días tarde" (hecho) vs. "No te importa el equipo" (interpretación).
- **Mi aporte al problema:** ¿qué hice yo que contribuyó?
- **Momento y lugar:** privado, sin apuro, con ánimo calmado.

## Estructura sugerida

1. **Apertura respetuosa:** "Quiero hablar del cierre de la semana pasada porque me preocupa cómo nos afecta a los dos".
2. **Hechos y efecto:** describir lo observado y su impacto (ver la fórmula asertiva en HB-003).
3. **Escuchar** su versión sin interrumpir; preguntar para entender.
4. **Reconocer** lo que es válido de su punto de vista.
5. **Buscar soluciones juntos:** "¿Qué podemos hacer para que no se repita?".
6. **Acordar** pasos concretos y fecha de revisión.

## Si la conversación se complica

- Bajar el ritmo, respirar (técnica PARAR, HB-003).
- Volver al objetivo común: "Los dos queremos que el cliente reciba a tiempo".
- Proponer una pausa y retomar.
- Si no hay avance, acordar pedir la intervención de un tercero (jefe, RRHH).

## Frases útiles

- "Ayúdame a entender cómo lo ves."
- "Puede que yo también haya contribuido a esto."
- "¿Qué necesitarías para que esto funcione?"`,
          example:
            "Una coordinadora debía hablar con un técnico que no cumplía los registros de mantenimiento. Preparó los hechos (12 de 30 órdenes sin registro) y abrió la conversación preguntando qué dificultades tenía. El técnico explicó que el formulario en papel quedaba lejos del taller. Acordaron cargar el registro desde el teléfono y revisar en dos semanas.",
          caseStudy:
            "Usted debe hablar con un compañero que en las reuniones suele interrumpirle y descalificar sus propuestas. Hasta ahora no dijo nada y está muy molesto. " +
            "Prepare la conversación: objetivo, hechos, posible aporte propio, momento y las frases de apertura y de búsqueda de soluciones.",
          activity:
            "Identifique una conversación difícil que viene postergando y complete la preparación con los cuatro elementos. Fije una fecha para tenerla.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es un hecho y no una interpretación?", options: ["\"No te importa el equipo\"", "\"Entregaste el informe dos días después de la fecha acordada\"", "\"Eres desorganizado\"", "\"Lo haces a propósito\""], correct: 1, explanation: "Describe algo observable." },
        { prompt: "Antes de una conversación difícil conviene preguntarse:", options: ["Cómo ganar la discusión", "Qué hice yo que contribuyó al problema", "Cómo evitarla para siempre", "A quién contárselo"], correct: 1, explanation: "Reconocer el propio aporte abre el diálogo." },
        { prompt: "Si la conversación se complica, una opción es:", options: ["Levantar la voz", "Proponer una pausa y retomar", "Abandonar sin decir nada", "Amenazar"], correct: 1, explanation: "Permite bajar la tensión." },
        { prompt: "¿Dónde conviene tener una conversación difícil?", options: ["Frente a todo el equipo", "En privado y sin apuro", "Por el grupo de chat", "En el pasillo"], correct: 1, explanation: "Protege a ambas partes." },
      ],
    },
    {
      title: "Negociación colaborativa",
      summary:
        "La negociación basada en intereses busca acuerdos que satisfagan las necesidades de ambas partes. Sus principios son separar las personas del problema, " +
        "concentrarse en intereses y no en posiciones, generar opciones de beneficio mutuo, usar criterios objetivos y conocer la mejor alternativa a un acuerdo.",
      lessons: [
        {
          title: "Intereses, no posiciones",
          minutes: 30,
          content: `## El método de Harvard

Roger Fisher y William Ury, del Proyecto de Negociación de Harvard, propusieron en *Getting to Yes* (*Obtenga el sí*) cuatro principios:

1. **Separar las personas del problema.** Ser suave con las personas y firme con el problema.
2. **Concentrarse en los intereses, no en las posiciones.**
3. **Generar opciones de beneficio mutuo** antes de decidir.
4. **Insistir en usar criterios objetivos** (precios de mercado, normas, datos, precedentes).

## Posición e interés

- **Posición:** lo que la parte dice que quiere. "Necesito el informe el lunes."
- **Interés:** por qué lo quiere. "Tengo una reunión con el directorio el martes a las 9."

Al conocer el interés aparecen nuevas opciones: "Si te envío el lunes a las 18 los datos clave y el informe completo el martes a las 8, ¿te sirve?".

**Pregunta clave:** "¿Para qué lo necesita?" o "¿Qué es lo más importante para usted en esto?".

## La mejor alternativa (MAAN)

**MAAN**: mejor alternativa a un acuerdo negociado (en inglés, BATNA). Es lo que hará si no llega a un acuerdo. Conocerla:
- Le indica cuándo **conviene aceptar** y cuándo **retirarse**.
- Le da **tranquilidad** para negociar.

## Preparación de una negociación

| Pregunta | Mi lado | El otro lado |
|---|---|---|
| ¿Qué intereses hay detrás? | | |
| ¿Cuál es la mejor alternativa si no hay acuerdo? | | |
| ¿Qué opciones podrían servir a ambos? | | |
| ¿Qué criterios objetivos podemos usar? | | |
| ¿Qué es lo mínimo aceptable para mí? | | |

## Negociaciones internas

En la empresa se negocia a diario: plazos, recursos, prioridades, vacaciones. Como la relación continúa, **colaborar** suele ser la mejor estrategia.`,
          example:
            "Producción pedía (posición) que Mantenimiento no detuviera la línea en horario de trabajo. Mantenimiento pedía (posición) dos horas semanales de parada. Al explorar intereses —cumplir el plan de producción y evitar averías graves— acordaron hacer el mantenimiento en los cambios de formato y en la última hora del viernes, con menor producción planificada.",
          caseStudy:
            "Un proveedor de transporte quiere aumentar su tarifa un 20%. Su empresa necesita mantener el costo logístico y asegurar entregas puntuales. " +
            "Prepare la negociación con la tabla: intereses de ambos, MAAN de cada parte, al menos tres opciones de beneficio mutuo y criterios objetivos.",
          activity:
            "Piense en una negociación que tendrá pronto (interna o externa) y complete la tabla de preparación.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es un interés en una negociación?", options: ["Lo que la parte dice que quiere", "El motivo o necesidad detrás de lo que pide", "El precio final", "La tasa bancaria"], correct: 1, explanation: "Conocer intereses abre opciones." },
        { prompt: "¿Qué significa MAAN?", options: ["Máximo acuerdo aceptable negociado", "Mejor alternativa a un acuerdo negociado", "Mínimo aceptable de ambas partes", "Método de análisis de negociación"], correct: 1, explanation: "Es lo que hará si no hay acuerdo." },
        { prompt: "Un criterio objetivo puede ser:", options: ["\"Porque lo digo yo\"", "Los precios de mercado o una norma técnica", "El humor del día", "La antigüedad del negociador"], correct: 1, explanation: "Da legitimidad al acuerdo." },
        { prompt: "\"Ser suave con las personas y firme con el problema\" corresponde al principio de:", options: ["Separar las personas del problema", "Usar la MAAN", "Competir", "Evitar"], correct: 0, explanation: "Cuida la relación sin ceder en lo sustancial." },
      ],
    },
    {
      title: "Acuerdos",
      summary:
        "Un buen acuerdo es claro, específico, realista y verificable: indica qué se hará, quién, cuándo y cómo se revisará. Escribirlo, comunicarlo a los involucrados " +
        "y darle seguimiento evita que el conflicto reaparezca.",
      lessons: [
        {
          title: "Cerrar y sostener acuerdos",
          minutes: 25,
          content: `## Características de un buen acuerdo

- **Específico:** qué se hará exactamente.
- **Con responsables y fechas.**
- **Realista:** ambas partes pueden cumplirlo.
- **Verificable:** se puede comprobar si se cumplió.
- **Equilibrado:** atiende los intereses principales de ambos.
- **Con fecha de revisión.**

## Ejemplo

❌ "Vamos a coordinar mejor."
✅ "A partir del lunes 15, Ventas cargará los pedidos hasta las 15:30. Logística confirmará la fecha de entrega en un máximo de 2 horas. Revisamos el funcionamiento el viernes 26 con el indicador de entregas a tiempo."

## Formalizar

- Resumir el acuerdo al final de la conversación y **confirmar** que ambos entienden lo mismo.
- **Enviarlo por escrito** (correo o minuta) a los involucrados.
- Si afecta a otros, **comunicarlo**.

## Seguimiento

- Revisar en la fecha acordada.
- Reconocer el cumplimiento.
- Si no se cumple, **volver a conversar** sobre las causas antes de escalar.

## Cuándo pedir ayuda

Si después de intentarlo no hay acuerdo, o si el conflicto involucra **acoso, discriminación, violencia o faltas éticas**, recurra a su jefe, RRHH o los canales de denuncia de la empresa (ver HB-008). Estos casos no se "negocian" entre las partes.

## Mediación

Un tercero neutral (jefe, RRHH, mediador) puede ayudar a que las partes conversen, identifiquen intereses y construyan opciones. No decide por ellas: facilita.`,
          example:
            "Dos supervisores de turno discutían por el estado en que recibían las máquinas. Con la ayuda de RRHH como mediador, acordaron una lista de verificación de entrega de turno firmada por ambos y una revisión mensual. A los tres meses, las quejas habían desaparecido y la lista se extendió a toda la planta.",
          caseStudy:
            "Después de una reunión tensa, dos jefes de área dicen haber llegado a un acuerdo: \"vamos a comunicarnos mejor\". Dos semanas después, el conflicto vuelve. " +
            "Reescriba el acuerdo con las características de un buen acuerdo y proponga cómo darle seguimiento.",
          activity:
            "Revise un acuerdo reciente de su trabajo y evalúelo con las seis características. Reescríbalo si hace falta.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es un acuerdo bien formulado?", options: ["\"Vamos a mejorar\"", "\"Desde el lunes 15, los pedidos se cargan hasta las 15:30 y se revisa el viernes 26 con el indicador de entregas\"", "\"Haremos lo posible\"", "\"Nos comunicaremos más\""], correct: 1, explanation: "Es específico, con fechas y verificable." },
        { prompt: "¿Para qué escribir el acuerdo?", options: ["Por formalidad", "Para confirmar que todos entienden lo mismo y facilitar el seguimiento", "Para sancionar", "No es necesario"], correct: 1, explanation: "Evita malentendidos posteriores." },
        { prompt: "Ante un caso de acoso o discriminación:", options: ["Se negocia entre las partes", "Se recurre a los canales formales de la empresa", "Se ignora", "Se resuelve por chat"], correct: 1, explanation: "No son conflictos a negociar." },
        { prompt: "El rol de un mediador es:", options: ["Decidir por las partes", "Facilitar que las partes construyan un acuerdo", "Sancionar", "Representar a una parte"], correct: 1, explanation: "Es un tercero neutral." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Un conflicto originado en que cada área tiene datos diferentes es un conflicto de:", options: ["Valores", "Información", "Recursos", "Estilos"], correct: 1, explanation: "Compartir información suele resolverlo." },
      { prompt: "Separar la persona del problema significa:", options: ["Ignorar a la persona", "Enfocarse en resolver la situación sin atacar a la persona", "Cambiar de compañero", "Evitar el tema"], correct: 1, explanation: "Cuida la relación." },
      { prompt: "Ceder ante el otro para preservar la relación es el estilo de:", options: ["Competir", "Acomodarse", "Colaborar", "Evitar"], correct: 1, explanation: "Útil cuando el tema importa más al otro." },
      { prompt: "Para un tema importante con una relación a largo plazo, conviene:", options: ["Competir", "Evitar", "Colaborar", "Acomodarse siempre"], correct: 2, explanation: "Busca satisfacer a ambas partes." },
      { prompt: "En una conversación difícil, lo primero es:", options: ["Acusar", "Una apertura respetuosa que explique el objetivo", "Exigir disculpas", "Hablar del pasado lejano"], correct: 1, explanation: "Crea condiciones para dialogar." },
      { prompt: "\"Necesito el informe el lunes\" es:", options: ["Un interés", "Una posición", "Una MAAN", "Un criterio objetivo"], correct: 1, explanation: "El interés es el motivo detrás." },
      { prompt: "Conocer su MAAN le permite:", options: ["Aceptar cualquier propuesta", "Saber cuándo conviene aceptar o retirarse", "Evitar negociar", "Imponer condiciones"], correct: 1, explanation: "Da referencia y tranquilidad." },
      { prompt: "Generar opciones de beneficio mutuo se hace:", options: ["Después de firmar", "Antes de decidir", "Nunca", "Solo si la otra parte lo pide"], correct: 1, explanation: "Amplía las posibilidades de acuerdo." },
      { prompt: "Un acuerdo verificable:", options: ["No tiene fechas", "Permite comprobar si se cumplió", "Es solo verbal", "Es ambiguo"], correct: 1, explanation: "Facilita el seguimiento." },
      { prompt: "Si un acuerdo no se cumple, primero conviene:", options: ["Escalar de inmediato", "Volver a conversar sobre las causas", "Romper la relación", "Ignorarlo"], correct: 1, explanation: "Entender antes de escalar." },
      { prompt: "La escalada de un conflicto puede terminar en:", options: ["Mejores relaciones automáticamente", "Ataques personales y ruptura de la colaboración", "Más productividad", "Nada"], correct: 1, explanation: "Por eso conviene abordarlo temprano." },
      { prompt: "La frase \"Ayúdame a entender cómo lo ves\" sirve para:", options: ["Cerrar la conversación", "Abrir la escucha de la otra versión", "Imponer la propia idea", "Terminar la relación"], correct: 1, explanation: "Invita al diálogo." },
    ],
  },
  resources: [
    { title: "Autodiagnóstico de estilos ante el conflicto", description: "Reflexión sobre el estilo habitual y situaciones de uso." },
    { title: "Guía de preparación de conversaciones difíciles", description: "Objetivo, hechos, aporte propio, momento y frases útiles." },
    { title: "Tabla de preparación de negociaciones", description: "Intereses, MAAN, opciones y criterios objetivos." },
    { title: "Plantilla de acuerdo", description: "Qué, quién, cuándo, cómo se verifica y fecha de revisión." },
  ],
  references: [
    { title: "Getting to Yes: Negotiating Agreement Without Giving In", publisher: "Roger Fisher, William Ury y Bruce Patton. Penguin Books", year: 1991 },
    { title: "Thomas-Kilmann Conflict Mode Instrument", publisher: "Kenneth W. Thomas y Ralph H. Kilmann. Xicom", year: 1974 },
    { title: "Difficult Conversations: How to Discuss What Matters Most", publisher: "Douglas Stone, Bruce Patton y Sheila Heen. Viking", year: 1999 },
    { title: "Crucial Conversations: Tools for Talking When Stakes Are High", publisher: "Kerry Patterson, Joseph Grenny, Ron McMillan y Al Switzler. McGraw-Hill", year: 2002 },
  ],
};

export default course;
