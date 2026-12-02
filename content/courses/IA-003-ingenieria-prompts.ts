import type { Course } from "../types";

const course: Course = {
  code: "IA-003",
  academy: "IA",
  title: "Ingeniería de prompts para funcionarios",
  description:
    "Curso de nivel intermedio para diseñar instrucciones (prompts) de forma sistemática: cómo dar contexto, definir objetivos, fijar restricciones, " +
    "pedir formatos de salida útiles, usar ejemplos y evaluar la calidad de las respuestas. Incluye plantillas reutilizables por área.",
  audience: "Funcionarios que ya usan asistentes de IA y desean obtener resultados más precisos, consistentes y reutilizables.",
  level: "intermedio",
  durationMinutes: 160,
  objectives: [
    "Estructurar el contexto que un asistente necesita para resolver una tarea laboral.",
    "Formular objetivos y criterios de éxito verificables.",
    "Aplicar restricciones de contenido, extensión, tono y seguridad.",
    "Solicitar formatos de salida estructurados (tablas, listas, plantillas, JSON simple).",
    "Usar ejemplos y descomposición de tareas para mejorar la calidad.",
    "Evaluar respuestas con una rúbrica y mejorar las instrucciones de forma iterativa.",
  ],
  prerequisites: ["IA-002 ChatGPT y herramientas de IA para el trabajo, o experiencia equivalente.", "IA-004 Inteligencia artificial responsable y confidencialidad."],
  competencies: ["Diseño de instrucciones para IA", "Pensamiento estructurado", "Evaluación de calidad"],
  passingScore: 75,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Contexto",
      summary:
        "El contexto es la información que el asistente necesita y no tiene: quién es el destinatario, cuál es la situación, qué antecedentes existen y qué " +
        "material de referencia debe usar. Un contexto suficiente, delimitado y libre de datos innecesarios es la base de una buena respuesta.",
      lessons: [
        {
          title: "Dar el contexto justo",
          minutes: 25,
          content: `## ¿Qué es el contexto?

Todo lo que el asistente **no puede adivinar**: la situación, el público, los antecedentes, las reglas de su empresa y el material con el que debe trabajar.

## Componentes del contexto

| Componente | Ejemplo |
|---|---|
| Situación | "Somos una empresa de logística con 3 depósitos; implementaremos un nuevo sistema de inventario" |
| Destinatario | "Operarios de depósito con poca experiencia en sistemas" |
| Antecedentes | "En la implementación anterior hubo resistencia por falta de capacitación" |
| Reglas | "Usamos español neutro, tratamiento de usted, sin tecnicismos" |
| Material de referencia | El procedimiento vigente, una política, un informe (si está permitido compartirlo) |

## Delimitar el material de referencia

Cuando pegue textos, sepárelos claramente de la instrucción:

\`\`\`
Usa SOLO la información del procedimiento entre las etiquetas <procedimiento>.
Si algo no está en el procedimiento, responde "No figura en el procedimiento".
<procedimiento>
...texto...
</procedimiento>
\`\`\`

Esto ayuda a que el modelo distinga **instrucciones** de **datos** y reduce invenciones.

## Ni más ni menos

- **Poco contexto** → respuestas genéricas.
- **Contexto excesivo o irrelevante** → el asistente se distrae o mezcla temas.
- **Datos confidenciales innecesarios** → riesgo sin beneficio. Anonimice.

## Rol

Asignar un rol ("actúa como instructor de seguridad industrial") orienta vocabulario y enfoque, pero **no reemplaza** el contexto concreto ni otorga conocimientos que el modelo no tiene.`,
          example:
            "Un instructor pidió \"un cuestionario sobre el procedimiento de bloqueo de energía\" y obtuvo preguntas genéricas, algunas incorrectas para su planta. Al pegar el procedimiento interno entre etiquetas e indicar \"basa las preguntas solo en este texto\", todas las preguntas correspondieron a los pasos reales.",
          activity:
            "Elija una tarea recurrente de su puesto y escriba el bloque de contexto con los cinco componentes. Revise que no incluya datos confidenciales innecesarios.",
        },
      ],
      quiz: [
        { prompt: "¿Para qué delimitar el material de referencia con etiquetas?", options: ["Por estética", "Para separar datos de instrucciones y reducir invenciones", "Para que el texto sea más largo", "No sirve"], correct: 1, explanation: "Ayuda al modelo a trabajar solo con la información provista." },
        { prompt: "¿Qué ocurre con poco contexto?", options: ["Respuestas más precisas", "Respuestas genéricas", "Respuestas en otro idioma", "No hay respuesta"], correct: 1, explanation: "El modelo completa con suposiciones generales." },
        { prompt: "Asignar un rol al asistente:", options: ["Le otorga conocimientos que no tiene", "Orienta el enfoque pero no reemplaza el contexto concreto", "Es obligatorio", "Elimina errores"], correct: 1, explanation: "El rol ayuda, pero la información concreta es indispensable." },
      ],
    },
    {
      title: "Objetivos y restricciones",
      summary:
        "Un objetivo claro describe el resultado esperado y cómo se reconocerá que es bueno. Las restricciones delimitan lo que debe y no debe hacerse: " +
        "extensión, tono, contenido prohibido, supuestos permitidos y tratamiento de la incertidumbre.",
      lessons: [
        {
          title: "Definir el resultado y sus límites",
          minutes: 25,
          content: `## Objetivo con criterios de éxito

Un objetivo débil describe una actividad; uno fuerte describe un **resultado verificable**.

- ❌ "Ayúdame con la capacitación del nuevo sistema."
- ✅ "Necesito un guion de capacitación de 20 minutos para operarios, que al final les permita registrar un ingreso de mercadería sin ayuda. Debe incluir 3 ejercicios prácticos y 5 preguntas de control."

**Criterios de éxito** útiles: destinatario, extensión o duración, cantidad de elementos, nivel de detalle, qué debe poder hacer el lector después.

## Tipos de restricciones

| Tipo | Ejemplo |
|---|---|
| Extensión | "Máximo 150 palabras", "una página" |
| Tono y registro | "Formal, trato de usted, sin jerga" |
| Contenido | "No mencionar precios", "no prometer plazos" |
| Fuentes | "Usa solo el documento provisto" |
| Incertidumbre | "Si falta información, indícalo en lugar de suponer" |
| Supuestos | "Asume que el lector no conoce el sistema anterior" |
| Seguridad | "No incluyas datos personales en los ejemplos" |

## Restricciones positivas

Es más eficaz decir **qué hacer** que solo qué no hacer:
- En lugar de "no uses tecnicismos", diga "usa palabras que entienda alguien sin formación técnica; si un término técnico es indispensable, explícalo entre paréntesis".

## Prioridades

Si hay requisitos que podrían entrar en conflicto, indique cuál prevalece: *"Prioriza la claridad sobre la brevedad"*.`,
          example:
            "Un área legal pedía resúmenes de contratos y recibía textos que a veces interpretaban cláusulas. Agregaron la restricción: \"No interpretes ni opines; transcribe literalmente las cláusulas relevantes y señala con [REVISAR] las ambiguas\". Los resúmenes se volvieron confiables para la revisión del abogado.",
          caseStudy:
            "Un gerente pide: \"Haz una presentación sobre los resultados del año que motive al equipo\". Recibe 25 diapositivas con cifras inventadas. " +
            "Reescriba la instrucción con objetivo verificable, criterios de éxito y al menos cuatro restricciones.",
          activity:
            "Tome una instrucción que haya usado y agréguele criterios de éxito y tres restricciones positivas. Compare los resultados antes y después.",
        },
      ],
      quiz: [
        { prompt: "¿Qué caracteriza a un objetivo bien formulado?", options: ["Describe una actividad vaga", "Describe un resultado verificable con criterios de éxito", "Es muy breve siempre", "No menciona al destinatario"], correct: 1, explanation: "Permite evaluar si la respuesta cumple." },
        { prompt: "¿Cuál es una restricción sobre la incertidumbre?", options: ["\"Máximo 100 palabras\"", "\"Si falta información, indícalo en lugar de suponer\"", "\"Usa tono formal\"", "\"Incluye una tabla\""], correct: 1, explanation: "Reduce invenciones cuando el modelo no tiene datos." },
        { prompt: "¿Por qué preferir restricciones positivas?", options: ["Porque son más largas", "Porque indican qué hacer, lo que suele ser más eficaz", "Porque son obligatorias", "No hay diferencia"], correct: 1, explanation: "Orientan mejor el resultado." },
        { prompt: "Si dos requisitos pueden entrar en conflicto, conviene:", options: ["No decir nada", "Indicar cuál prevalece", "Eliminar ambos", "Repetir la instrucción"], correct: 1, explanation: "Evita resultados inconsistentes." },
      ],
    },
    {
      title: "Formatos de salida y ejemplos prácticos",
      summary:
        "Pedir un formato de salida explícito —tabla, lista, plantilla, estructura de secciones o datos estructurados— hace las respuestas más útiles y fáciles de revisar. " +
        "Los ejemplos (pocos y representativos) y la descomposición de tareas complejas en pasos mejoran la consistencia.",
      lessons: [
        {
          title: "Pedir el formato correcto",
          minutes: 20,
          content: `## Formatos útiles

| Formato | Cuándo usarlo | Cómo pedirlo |
|---|---|---|
| Tabla | Comparaciones, inventarios, planes | "En una tabla con columnas: Acción, Responsable, Fecha, Indicador" |
| Lista numerada | Procedimientos, pasos | "En pasos numerados, uno por línea, con verbo en infinitivo" |
| Secciones | Informes, minutas | "Con secciones: Resumen, Hallazgos, Riesgos, Recomendaciones" |
| Plantilla | Documentos repetitivos | "Usa exactamente esta plantilla: …" |
| Datos estructurados | Para copiar a otra herramienta | "Responde solo con JSON con las claves: nombre, fecha, monto" |

## Plantillas reutilizables

Una plantilla fija la estructura y permite comparar resultados:

\`\`\`
Asunto: [máximo 8 palabras]
Saludo: [formal]
Párrafo 1: reconocimiento del problema
Párrafo 2: acción que tomamos
Párrafo 3: próximo paso y contacto
Despedida: [formal]
\`\`\`

## Extensión y nivel de detalle

Especifique: "un párrafo", "5 puntos de máximo 15 palabras cada uno", "nivel de detalle para alguien que ya conoce el proceso".`,
          example:
            "El área de mantenimiento pidió a la IA convertir notas de los técnicos en órdenes de trabajo con la plantilla de la empresa (equipo, síntoma, causa probable, acción, repuestos, tiempo). Las órdenes quedaron uniformes y se cargaban sin reescritura al sistema.",
          activity:
            "Diseñe una plantilla de salida para un documento que su área produce con frecuencia y úsela en una instrucción.",
        },
        {
          title: "Ejemplos y descomposición de tareas",
          minutes: 25,
          content: `## Aprender de ejemplos (few-shot)

Mostrar **uno a tres ejemplos** de entrada y salida esperada mejora mucho la consistencia, especialmente para clasificar o dar formato:

\`\`\`
Clasifica cada reclamo en: Entrega, Facturación, Calidad, Atención u Otro.
Ejemplo: "Me cobraron dos veces" → Facturación
Ejemplo: "El producto llegó roto" → Calidad
Ahora clasifica: "El repartidor fue descortés" →
\`\`\`

Cuidados:
- Use ejemplos **variados y representativos**.
- No incluya datos reales sensibles en los ejemplos.
- Si todos los ejemplos son parecidos, el modelo puede imitarlos de más.

## Descomponer tareas complejas

En lugar de pedir todo en una instrucción, divida:

1. **Extraer:** "Lista los requisitos del pliego".
2. **Analizar:** "Para cada requisito, indica si cumplimos, con la evidencia".
3. **Redactar:** "Con el análisis anterior, redacta la sección de cumplimiento técnico".

Ventajas: puede revisar cada etapa, detectar errores temprano y reutilizar pasos.

## Pedir el razonamiento cuando conviene

Para análisis o cálculos, pida que **muestre los pasos** o los supuestos utilizados. Facilita detectar errores. Para tareas simples de redacción no es necesario.

## Ejemplos prácticos por área

- **RRHH:** "Con este perfil de cargo, genera 8 preguntas de entrevista por competencias, con lo que se espera de una buena respuesta."
- **Ventas:** "Lista las 5 objeciones más probables de un cliente de [rubro] ante [producto] y una respuesta breve para cada una."
- **Calidad:** "A partir de esta descripción de un reclamo, propone posibles causas usando las categorías del diagrama de Ishikawa."
- **Administración:** "Convierte estas notas de reunión en una minuta con acuerdos, responsables y fechas."`,
          caseStudy:
            "Un analista pide en una sola instrucción: \"Lee estos 3 informes, compáralos, saca conclusiones, propone un plan de acción y redacta un correo a la gerencia\". El resultado es superficial y mezcla datos de los informes. " +
            "Rediseñe el trabajo como una secuencia de instrucciones y explique qué revisaría en cada paso.",
          activity:
            "Cree una instrucción de clasificación con tres ejemplos para un tipo de texto que reciba su área (consultas, reclamos, solicitudes) y pruébela con cinco casos.",
        },
      ],
      quiz: [
        { prompt: "¿Qué formato conviene para comparar proveedores?", options: ["Un poema", "Una tabla con columnas definidas", "Un párrafo largo", "Una lista sin orden"], correct: 1, explanation: "Facilita la comparación y revisión." },
        { prompt: "¿Qué es la técnica few-shot?", options: ["Dar pocos ejemplos de entrada y salida esperada", "Hacer pocas preguntas", "Usar pocas palabras", "Pedir respuestas cortas"], correct: 0, explanation: "Los ejemplos mejoran la consistencia." },
        { prompt: "¿Qué ventaja tiene descomponer una tarea compleja?", options: ["Ninguna", "Permite revisar cada etapa y detectar errores temprano", "Es más lento sin beneficios", "Elimina la revisión"], correct: 1, explanation: "Cada paso es más simple y verificable." },
        { prompt: "¿Cuándo conviene pedir que muestre los pasos o supuestos?", options: ["En análisis o cálculos", "Nunca", "Solo en saludos", "Solo en traducciones"], correct: 0, explanation: "Facilita detectar errores de razonamiento." },
      ],
    },
    {
      title: "Evaluación de respuestas",
      summary:
        "Evaluar sistemáticamente las respuestas con una rúbrica —exactitud, cumplimiento de la instrucción, completitud, claridad, tono y seguridad— permite mejorar " +
        "las instrucciones, compararlas y documentar las que funcionan para reutilizarlas en el equipo.",
      lessons: [
        {
          title: "Rúbrica y mejora iterativa",
          minutes: 25,
          content: `## Rúbrica de evaluación (escala 1 a 4)

| Criterio | Pregunta |
|---|---|
| Exactitud | ¿Los datos y afirmaciones son correctos y verificables? |
| Cumplimiento | ¿Respetó formato, extensión y restricciones? |
| Completitud | ¿Cubre todo lo pedido? |
| Claridad | ¿Es comprensible para el destinatario? |
| Tono | ¿Es adecuado a la situación y a la empresa? |
| Seguridad | ¿Evita datos sensibles, sesgos o contenido inadecuado? |

Una respuesta útil debería obtener **al menos 3 en todos los criterios**; la exactitud y la seguridad no admiten valores bajos.

## Ciclo de mejora

1. **Ejecutar** la instrucción.
2. **Evaluar** con la rúbrica.
3. **Diagnosticar:** ¿el problema fue falta de contexto, objetivo ambiguo, restricción ausente, formato no especificado o falta de ejemplos?
4. **Ajustar** solo un aspecto a la vez para saber qué funcionó.
5. **Probar** con varios casos distintos, no con uno solo.

## Diagnóstico rápido

| Síntoma | Probable causa | Ajuste |
|---|---|---|
| Respuesta genérica | Falta de contexto | Agregar situación y destinatario |
| Demasiado larga | Sin restricción de extensión | Fijar límite |
| Datos inventados | Sin fuente ni regla de incertidumbre | Delimitar material y pedir que indique faltantes |
| Formato variable | Sin plantilla | Definir plantilla o ejemplos |
| Tono inadecuado | Sin indicación de registro | Especificar tono y destinatario |

## Documentar instrucciones que funcionan

Registre en una biblioteca del equipo: **nombre, propósito, instrucción, variables a completar, ejemplo de resultado, qué verificar y fecha de última prueba**. Revise periódicamente: los modelos cambian y una instrucción puede dejar de funcionar igual.`,
          example:
            "Un equipo de atención al cliente probó su instrucción de respuesta a reclamos con 10 casos reales anonimizados y la evaluó con la rúbrica. Detectaron que fallaba en el tono con clientes muy molestos; agregaron una restricción específica y repitieron la prueba hasta lograr 3 o más en todos los criterios.",
          caseStudy:
            "Dos analistas usan instrucciones distintas para el mismo informe semanal y obtienen resultados de calidad muy diferente. La jefatura quiere estandarizar. " +
            "Proponga cómo evaluar ambas instrucciones, elegir la mejor y documentarla para el equipo.",
          activity:
            "Evalúe con la rúbrica tres respuestas obtenidas para una misma tarea, identifique la causa de la peor puntuación y ajuste la instrucción.",
        },
      ],
      quiz: [
        { prompt: "Una respuesta es genérica. ¿Cuál es la causa más probable?", options: ["Exceso de ejemplos", "Falta de contexto", "Exceso de restricciones de tono", "El idioma"], correct: 1, explanation: "Sin contexto, el modelo responde en términos generales." },
        { prompt: "¿Por qué ajustar un aspecto a la vez?", options: ["Para tardar más", "Para saber qué cambio produjo la mejora", "Porque el sistema no permite más", "No es recomendable"], correct: 1, explanation: "Permite aprender qué funciona." },
        { prompt: "¿Qué criterios de la rúbrica no admiten valores bajos?", options: ["Tono y claridad", "Exactitud y seguridad", "Formato y extensión", "Ninguno"], correct: 1, explanation: "Un error de exactitud o seguridad puede causar daños." },
        { prompt: "¿Por qué revisar periódicamente las instrucciones documentadas?", options: ["Porque los modelos cambian y el resultado puede variar", "Por costumbre", "No es necesario", "Para borrarlas"], correct: 0, explanation: "Las actualizaciones de los modelos pueden alterar los resultados." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué componente del contexto describe a quién va dirigido el resultado?", options: ["Situación", "Destinatario", "Reglas", "Antecedentes"], correct: 1, explanation: "El destinatario orienta lenguaje, detalle y tono." },
      { prompt: "\"Si algo no está en el documento, responde 'No figura'\" es una restricción de:", options: ["Extensión", "Fuentes e incertidumbre", "Tono", "Formato"], correct: 1, explanation: "Limita las respuestas al material provisto." },
      { prompt: "¿Cuál es un objetivo verificable?", options: ["\"Mejora la capacitación\"", "\"Un guion de 20 minutos con 3 ejercicios y 5 preguntas de control\"", "\"Haz algo motivador\"", "\"Ayúdame\""], correct: 1, explanation: "Define resultado y criterios medibles." },
      { prompt: "¿Qué formato conviene para copiar datos a otra herramienta?", options: ["Un poema", "Datos estructurados con claves definidas", "Un texto libre", "Una imagen"], correct: 1, explanation: "Facilita la transferencia sin reescritura." },
      { prompt: "Al usar ejemplos en una instrucción, conviene que sean:", options: ["Idénticos entre sí", "Variados, representativos y sin datos sensibles", "Datos reales de clientes", "Muy largos"], correct: 1, explanation: "Evita que el modelo imite de más y protege la información." },
      { prompt: "Una tarea compleja da resultados superficiales. ¿Qué técnica aplica?", options: ["Repetir la misma instrucción", "Descomponerla en pasos", "Quitar el contexto", "Pedir más rapidez"], correct: 1, explanation: "Cada paso es más simple y revisable." },
      { prompt: "Las respuestas tienen formato distinto cada vez. ¿Qué ajuste corresponde?", options: ["Definir una plantilla o ejemplos", "Agregar más contexto histórico", "Cambiar de idioma", "No hacer nada"], correct: 0, explanation: "La plantilla fija la estructura." },
      { prompt: "¿Qué información conviene registrar al documentar una instrucción?", options: ["Solo el título", "Propósito, instrucción, variables, ejemplo, qué verificar y fecha de prueba", "Solo la respuesta", "Datos de clientes usados"], correct: 1, explanation: "Permite reutilizarla y mantenerla." },
      { prompt: "Asignar el rol \"actúa como abogado\":", options: ["Convierte la respuesta en asesoramiento legal válido", "Orienta el enfoque, pero no reemplaza la revisión profesional", "Es obligatorio", "Garantiza exactitud"], correct: 1, explanation: "El rol no otorga responsabilidad ni conocimiento verificado." },
      { prompt: "¿Por qué probar una instrucción con varios casos?", options: ["Porque un solo caso puede no representar la variedad real", "Para gastar más", "Porque el sistema lo exige", "No es necesario"], correct: 0, explanation: "Asegura que funcione de forma consistente." },
      { prompt: "Una respuesta contiene datos inventados. ¿Qué ajuste corresponde?", options: ["Pedir más creatividad", "Delimitar el material de referencia y pedir que indique información faltante", "Aumentar la extensión", "Cambiar el tono"], correct: 1, explanation: "Reduce las invenciones." },
      { prompt: "¿Qué es más eficaz?", options: ["\"No uses tecnicismos\"", "\"Usa palabras comprensibles para alguien sin formación técnica y explica entre paréntesis los términos indispensables\"", "\"Sé claro\"", "\"Escribe bien\""], correct: 1, explanation: "Las restricciones positivas y concretas orientan mejor." },
    ],
  },
  resources: [
    { title: "Plantilla maestra de instrucción", description: "Bloques de contexto, objetivo, restricciones, formato y ejemplos." },
    { title: "Rúbrica de evaluación de respuestas (6 criterios)", description: "Formato para puntuar y comparar instrucciones." },
    { title: "Plantilla de biblioteca de instrucciones del equipo", description: "Registro de instrucciones probadas, variables y verificaciones." },
  ],
  references: [
    { title: "Prompt engineering overview (documentación pública)", publisher: "Anthropic", url: "https://docs.anthropic.com/" },
    { title: "Prompt engineering guide (documentación pública)", publisher: "OpenAI", url: "https://platform.openai.com/docs/" },
    { title: "OWASP Top 10 for Large Language Model Applications", publisher: "OWASP Foundation", url: "https://owasp.org/www-project-top-10-for-large-language-model-applications/" },
  ],
};

export default course;
