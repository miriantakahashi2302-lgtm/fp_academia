import type { Course } from "../types";

const course: Course = {
  code: "IA-002",
  academy: "IA",
  title: "ChatGPT y herramientas de IA para el trabajo",
  description:
    "Curso práctico para usar asistentes conversacionales de inteligencia artificial —como ChatGPT y otras herramientas equivalentes— en tareas laborales " +
    "cotidianas: redactar, resumir, analizar información, generar ideas y verificar resultados. Las técnicas aplican a cualquier asistente aprobado por su empresa.",
  audience: "Funcionarios administrativos, comerciales, de atención al cliente, RRHH, jefaturas y cualquier persona que redacte o analice información.",
  level: "basico",
  durationMinutes: 150,
  objectives: [
    "Elaborar instrucciones claras para obtener resultados útiles de un asistente de IA.",
    "Redactar y mejorar documentos laborales con apoyo de IA manteniendo el control del contenido.",
    "Usar la IA para resumir, comparar y extraer información de textos.",
    "Generar y evaluar ideas y alternativas con apoyo de IA.",
    "Verificar los resultados antes de usarlos y respetar las políticas de la empresa.",
  ],
  prerequisites: ["IA-001 Introducción a la inteligencia artificial en las empresas.", "Recomendado: IA-004 Inteligencia artificial responsable y confidencialidad."],
  competencies: ["Uso productivo de herramientas de IA", "Comunicación escrita", "Pensamiento crítico y verificación"],
  passingScore: 70,
  disclaimer:
    "ChatGPT es una marca de su respectivo titular. Este curso no está afiliado ni respaldado por ningún proveedor; las técnicas son aplicables a cualquier asistente de IA aprobado por su organización. " +
    "Las funciones y nombres de los productos cambian con frecuencia.",
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Elaboración de instrucciones",
      summary:
        "La calidad de la respuesta depende de la calidad de la instrucción. Una buena instrucción indica el rol, el contexto, la tarea, el formato, " +
        "el tono y las restricciones. La conversación se refina en varias vueltas en lugar de esperar un resultado perfecto al primer intento.",
      lessons: [
        {
          title: "Anatomía de una buena instrucción",
          minutes: 25,
          content: `## Los asistentes no leen la mente

Un asistente de IA no conoce su empresa, su cliente ni su intención. Cuanto más claro sea, mejor será el resultado.

## Seis elementos de una buena instrucción

| Elemento | Pregunta que responde | Ejemplo |
|---|---|---|
| **Rol** | ¿Desde qué perspectiva debe responder? | "Actúa como asistente de atención al cliente de una distribuidora" |
| **Contexto** | ¿Qué situación debe conocer? | "Un cliente reclama un retraso de 3 días en una entrega" |
| **Tarea** | ¿Qué debe hacer exactamente? | "Redacta una respuesta" |
| **Formato** | ¿Cómo debe presentarse? | "Correo de máximo 120 palabras, con asunto" |
| **Tono** | ¿Con qué estilo? | "Formal, empático, sin prometer fechas que no podemos garantizar" |
| **Restricciones** | ¿Qué debe evitar o cumplir? | "No ofrecer descuentos; incluir el canal de seguimiento" |

**Instrucción débil:** "Escribe un correo para un cliente enojado".

**Instrucción sólida:** "Actúa como asistente de atención al cliente de una distribuidora de materiales eléctricos. Un cliente reclama que su pedido llegó con 3 días de retraso y que eso detuvo una obra. Redacta un correo de respuesta formal y empático, de máximo 120 palabras, con asunto. Reconoce el problema, explica que estamos revisando la causa con logística y ofrece el contacto directo de su ejecutivo. No ofrezcas descuentos ni prometas fechas".

## Iterar

La primera respuesta es un **borrador**. Mejórela con pedidos concretos:
- "Hazlo más breve."
- "Usa un tono menos técnico."
- "Agrega una lista de los próximos pasos."
- "Dame tres versiones distintas del asunto."

## Proporcionar ejemplos

Si tiene un modelo del estilo deseado, compártalo (sin datos confidenciales): "Usa un estilo similar a este ejemplo: …".`,
          example:
            "Una analista de compras pedía \"un correo para un proveedor\" y obtenía textos genéricos. Al incluir contexto (pedido atrasado, relación de cinco años, necesidad de una fecha firme) y formato (máximo 100 palabras, tres puntos concretos), los borradores pasaron a necesitar solo ajustes menores.",
          activity:
            "Tome una tarea de redacción que haya hecho esta semana y escriba la instrucción completa con los seis elementos. Pruébela en la herramienta aprobada por su empresa, sin incluir datos confidenciales.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál de estos elementos ayuda a definir cómo debe presentarse la respuesta?", options: ["Rol", "Formato", "Contexto", "Tono"], correct: 1, explanation: "El formato indica extensión, estructura y presentación." },
        { prompt: "La primera respuesta de un asistente debe considerarse:", options: ["Definitiva", "Un borrador para refinar", "Inútil", "Oficial"], correct: 1, explanation: "Se mejora iterando con pedidos concretos." },
        { prompt: "¿Qué instrucción es más efectiva?", options: ["\"Escribe un informe\"", "\"Redacta un resumen ejecutivo de una página sobre las ventas del trimestre para la gerencia, con tres conclusiones y tono formal\"", "\"Hazlo bien\"", "\"Escribe algo útil\""], correct: 1, explanation: "Incluye tarea, destinatario, formato y tono." },
      ],
    },
    {
      title: "Redacción de documentos",
      summary:
        "La IA acelera la redacción de correos, informes, procedimientos y comunicaciones: crea borradores, mejora la claridad, adapta el tono y corrige. " +
        "Usted aporta los datos correctos, revisa el contenido y asume la responsabilidad del texto final.",
      lessons: [
        {
          title: "Del borrador al documento final",
          minutes: 25,
          content: `## Usos frecuentes

- **Borradores:** correos, comunicados, minutas, propuestas, descripciones de cargo.
- **Mejora de textos propios:** claridad, concisión, ortografía, tono.
- **Adaptación:** convertir un texto técnico en uno para clientes, o un informe largo en un resumen ejecutivo.
- **Estructura:** proponer índices para procedimientos, manuales o presentaciones.
- **Traducción** de textos no confidenciales, con revisión.

## Técnica: usted aporta la sustancia, la IA la forma

1. Escriba **los puntos clave** (hechos, cifras, decisiones) con sus palabras.
2. Pida a la IA que los **organice y redacte** con el formato y tono indicados.
3. **Revise**: ¿están todos los puntos? ¿agregó algo que usted no dijo? ¿el tono es adecuado?
4. **Ajuste** y finalice usted.

Ejemplo de instrucción: *"Con estos puntos, redacta una minuta de reunión con secciones Asistentes, Temas tratados, Acuerdos y Próximos pasos (con responsable y fecha): [puntos]"*.

## Mejorar un texto propio

*"Revisa este texto: corrige ortografía y gramática, hazlo más claro y breve, mantén el significado y el tono formal. Señala los cambios importantes que hiciste."*

## Riesgos al redactar con IA

- **Contenido agregado** que usted no aportó (datos, compromisos, fechas).
- **Tono inadecuado** o excesivamente genérico.
- **Errores en nombres** de personas, productos o cifras.
- **Textos similares** entre sí si todos usan la misma instrucción: personalice.
- Información **confidencial** incluida en la instrucción en herramientas no aprobadas.`,
          example:
            "El área de calidad de una planta debía actualizar 20 procedimientos. Un técnico escribía los pasos reales en forma de lista y la IA los convertía al formato estándar de la empresa (objetivo, alcance, responsables, pasos, registros). Cada procedimiento era revisado por el responsable del proceso antes de aprobarse.",
          caseStudy:
            "Un supervisor pidió a una IA un comunicado anunciando un cambio de turno. El texto final, enviado sin revisar, decía que el cambio \"incluye un incremento salarial por adaptación\", algo que nunca se había decidido. " +
            "¿Qué falló en el proceso? ¿Cómo debió trabajar?",
          activity:
            "Escriba los puntos clave de una comunicación real de su área y use la técnica de cuatro pasos para obtener el documento final. Compare el tiempo con su método habitual.",
        },
      ],
      quiz: [
        { prompt: "En la técnica recomendada, ¿quién aporta los hechos y cifras?", options: ["La IA", "Usted", "Un proveedor", "Nadie"], correct: 1, explanation: "La IA organiza y redacta; usted aporta la sustancia correcta." },
        { prompt: "¿Qué riesgo es típico al redactar con IA?", options: ["Que el texto sea demasiado preciso", "Que agregue contenido o compromisos que usted no aportó", "Que no use palabras", "Que solo escriba en inglés"], correct: 1, explanation: "Por eso se revisa que no haya información agregada." },
        { prompt: "¿Qué conviene pedir al mejorar un texto propio?", options: ["Que cambie el significado", "Que señale los cambios importantes realizados", "Que agregue datos inventados", "Que lo haga más largo siempre"], correct: 1, explanation: "Facilita la revisión y mantiene el control." },
      ],
    },
    {
      title: "Análisis de información y generación de ideas",
      summary:
        "Los asistentes ayudan a resumir documentos, extraer datos, comparar alternativas, clasificar comentarios y generar ideas. Funcionan mejor cuando " +
        "se les proporciona el material, se pide que se basen solo en él y se solicita una estructura clara para revisar el resultado.",
      lessons: [
        {
          title: "Resumir, extraer y comparar",
          minutes: 20,
          content: `## Resúmenes útiles

En lugar de "resume esto", indique **para quién y para qué**:
- *"Resume este informe en 5 puntos para la gerencia, destacando riesgos y decisiones pendientes."*
- *"Extrae de este contrato (no confidencial o en herramienta aprobada) las fechas, plazos y penalidades en una tabla."*

## Extraer y clasificar

- Clasificar comentarios de una encuesta por tema y sentimiento.
- Extraer datos de textos a una tabla (fechas, montos, responsables).
- Identificar preguntas frecuentes en un conjunto de consultas de clientes.

**Consejo:** pida que **cite el fragmento** del que obtuvo cada dato para verificar rápido.

## Comparar alternativas

*"Compara estas tres propuestas de proveedores en una tabla con: precio, plazo de entrega, garantía, condiciones de pago y riesgos. Luego indica qué información falta para decidir."*

## Trabajar con datos

Algunas herramientas pueden analizar planillas. Úselas con cuidado:
- Verifique cálculos importantes en la planilla original.
- No suba bases con datos personales o confidenciales a herramientas no aprobadas.
- Pida que explique **cómo** calculó cada resultado.

## Límites

- Si el documento es muy extenso, la herramienta puede **omitir partes**.
- Puede **interpretar mal** tablas complejas o documentos escaneados.
- El resumen refleja lo que el modelo consideró importante: **revise el original** cuando la decisión sea relevante.`,
          example:
            "Un jefe de atención al cliente exportó 400 comentarios anónimos de una encuesta de satisfacción y pidió a la herramienta corporativa clasificarlos por tema. Identificó que el 30% se refería a demoras en la línea telefónica, lo que confirmó revisando una muestra de 40 comentarios.",
          activity:
            "Tome un documento público o interno no confidencial de su área y pida un resumen orientado a un destinatario específico. Compare con el original y anote qué omitió o interpretó mal.",
        },
        {
          title: "Generar ideas",
          minutes: 15,
          content: `## La IA como compañera de lluvia de ideas

Es útil para **ampliar opciones** y superar el bloqueo inicial:
- Nombres para un programa interno.
- Ideas para mejorar un proceso.
- Preguntas para una entrevista o encuesta.
- Objeciones posibles de un cliente y cómo responderlas.
- Riesgos de un proyecto que quizás no consideró.

## Técnicas

- **Cantidad primero:** *"Dame 15 ideas distintas para…"*; luego filtre.
- **Restricciones creativas:** *"…con presupuesto menor a USD 500"*, *"…aplicables en una semana"*.
- **Perspectivas:** *"¿Cómo lo vería un cliente nuevo? ¿Y un operario de planta?"*
- **Abogado del diablo:** *"¿Qué podría salir mal con esta propuesta?"*

## Evaluar las ideas

Las ideas generadas pueden ser **genéricas, poco realistas o ya conocidas**. Evalúelas con criterios propios: impacto, costo, factibilidad, alineación con la estrategia. **La decisión es del equipo.**`,
          caseStudy:
            "Un equipo de RRHH pidió a una IA ideas para reducir la rotación en el área de depósito y recibió 20 propuestas. El jefe quiere implementar las cinco primeras de la lista directamente. " +
            "¿Qué pasos faltan antes de decidir? ¿Qué información propia de la empresa debería considerarse?",
          activity:
            "Use la técnica de \"abogado del diablo\" con una propuesta real de su área y anote los riesgos que la IA identificó y que usted no había considerado.",
        },
      ],
      quiz: [
        { prompt: "¿Qué mejora un pedido de resumen?", options: ["Pedirlo sin indicaciones", "Indicar para quién y para qué es el resumen", "Pedirlo en mayúsculas", "Pedirlo varias veces igual"], correct: 1, explanation: "Orienta qué información destacar." },
        { prompt: "¿Por qué pedir que cite el fragmento de origen de cada dato?", options: ["Para alargar la respuesta", "Para verificar rápidamente los datos extraídos", "Porque es obligatorio", "No sirve"], correct: 1, explanation: "Facilita la verificación con el original." },
        { prompt: "¿Qué hacer con las ideas generadas por IA?", options: ["Implementarlas todas", "Evaluarlas con criterios propios antes de decidir", "Descartarlas siempre", "Publicarlas"], correct: 1, explanation: "Pueden ser genéricas o poco realistas para su contexto." },
        { prompt: "En documentos muy extensos, un resumen de IA puede:", options: ["Ser siempre perfecto", "Omitir partes relevantes", "Agregar páginas", "Cambiar el archivo original"], correct: 1, explanation: "Por eso se revisa el original en decisiones relevantes." },
      ],
    },
    {
      title: "Verificación de resultados y uso responsable",
      summary:
        "Todo resultado de IA se revisa antes de usarse: exactitud de datos, ausencia de información inventada, adecuación al contexto, tono y cumplimiento de " +
        "políticas. La regla es simple: si usted lo envía o lo firma, usted responde por su contenido.",
      lessons: [
        {
          title: "Lista de verificación antes de usar un resultado",
          minutes: 20,
          content: `## Lista de verificación de 7 puntos

1. **Exactitud:** ¿los datos, cifras, nombres y fechas son correctos? ¿Los verifiqué en la fuente?
2. **Nada inventado:** ¿hay afirmaciones, citas, normas o compromisos que yo no aporté?
3. **Completitud:** ¿están todos los puntos importantes?
4. **Contexto:** ¿es aplicable a mi empresa, mi país y mi cliente?
5. **Tono y estilo:** ¿corresponde al destinatario y a la imagen de la empresa?
6. **Confidencialidad:** ¿usé una herramienta aprobada y no expuse información indebida?
7. **Transparencia:** ¿corresponde informar que usé IA según la política o el contexto?

## Señales de alerta en una respuesta

- Cifras demasiado redondas o precisas sin fuente.
- Referencias a leyes, estudios o casos que usted no conoce.
- Generalidades que podrían aplicarse a cualquier empresa.
- Afirmaciones absolutas ("siempre", "nunca", "garantiza").

## Buenas prácticas de uso continuo

- Guarde **instrucciones que funcionan** para reutilizarlas (sin datos sensibles) y compártalas con su equipo.
- Mida el **tiempo ahorrado** y los errores detectados.
- Comparta aprendizajes y casos de uso con su jefatura.
- Mantenga actualizados sus conocimientos: las herramientas cambian rápido.`,
          example:
            "Un equipo comercial creó una biblioteca de instrucciones probadas para propuestas, seguimiento de clientes y respuestas a objeciones. Cada instrucción incluye una nota de qué verificar antes de enviar. Los nuevos vendedores las usan desde el primer día.",
          caseStudy:
            "Un analista entrega a la gerencia un informe de mercado preparado con IA que menciona que \"el sector creció 18,7% el último año según el ente regulador\". Nadie verificó el dato y la gerencia lo usa en una presentación a inversores. " +
            "Aplique la lista de verificación e indique qué debió hacerse.",
          activity:
            "Cree una biblioteca personal con tres instrucciones que le resulten útiles en su trabajo, cada una con una nota de qué verificar antes de usar el resultado.",
        },
      ],
      quiz: [
        { prompt: "¿Qué señal indica que una respuesta requiere verificación especial?", options: ["Que sea breve", "Que cite normas o estudios que usted no conoce", "Que esté en español", "Que tenga viñetas"], correct: 1, explanation: "Las referencias pueden ser inventadas." },
        { prompt: "Si envía un correo redactado con IA, ¿quién responde por su contenido?", options: ["La herramienta", "Usted", "El proveedor de la herramienta", "El destinatario"], correct: 1, explanation: "Quien envía o firma es responsable." },
        { prompt: "¿Qué práctica ayuda a aprovechar mejor la IA en un equipo?", options: ["No compartir aprendizajes", "Crear una biblioteca de instrucciones probadas sin datos sensibles", "Usar cuentas personales", "No medir resultados"], correct: 1, explanation: "Permite reutilizar lo que funciona." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué elementos componen una buena instrucción?", options: ["Solo la tarea", "Rol, contexto, tarea, formato, tono y restricciones", "Solo el tono", "Solo palabras clave"], correct: 1, explanation: "Juntos orientan al asistente hacia el resultado esperado." },
      { prompt: "La respuesta no es lo que esperaba. ¿Qué hace?", options: ["Abandona la herramienta", "Refina la instrucción con pedidos concretos", "La usa igual", "Repite la misma instrucción sin cambios"], correct: 1, explanation: "La iteración mejora los resultados." },
      { prompt: "¿Qué técnica reduce el riesgo de que la IA invente contenido en un documento?", options: ["Pedirle que invente libremente", "Aportar usted los hechos y pedir que solo los organice y redacte", "No revisar", "Pedir textos más largos"], correct: 1, explanation: "Usted controla la sustancia." },
      { prompt: "Para analizar comentarios de clientes con IA, conviene:", options: ["Subir la base con nombres y teléfonos a cualquier herramienta", "Usar datos anonimizados en una herramienta aprobada y verificar con una muestra", "No verificar", "Publicar los resultados sin revisión"], correct: 1, explanation: "Protege los datos y valida el resultado." },
      { prompt: "¿Qué es la técnica del abogado del diablo?", options: ["Pedir que identifique qué podría salir mal en una propuesta", "Pedir textos ofensivos", "Contratar un abogado", "Eliminar riesgos automáticamente"], correct: 0, explanation: "Ayuda a detectar riesgos no considerados." },
      { prompt: "¿Qué hacer con cálculos importantes hechos por una herramienta de IA?", options: ["Aceptarlos", "Verificarlos en la planilla o fuente original", "Redondearlos", "Ignorarlos"], correct: 1, explanation: "Pueden contener errores." },
      { prompt: "Un resumen de IA destinado a la gerencia debe:", options: ["Enviarse sin leer el original", "Revisarse contra el original si la decisión es relevante", "Tener más de diez páginas", "Incluir datos inventados para completar"], correct: 1, explanation: "El resumen puede omitir o interpretar mal información." },
      { prompt: "¿Qué afirmación sobre las marcas de herramientas de IA es correcta en este curso?", options: ["El curso está respaldado por un proveedor", "Las técnicas aplican a cualquier asistente aprobado por la organización", "Solo funciona con una herramienta", "Las marcas pertenecen a la empresa del alumno"], correct: 1, explanation: "El enfoque es independiente del proveedor." },
      { prompt: "¿Cuál de estas afirmaciones en una respuesta de IA debe generar alerta?", options: ["\"Le sugiero revisar con el área legal\"", "\"Esta medida garantiza el 100% de éxito\"", "\"Faltan datos para concluir\"", "\"Estos son tres borradores posibles\""], correct: 1, explanation: "Las afirmaciones absolutas suelen ser exageradas o falsas." },
      { prompt: "¿Para qué sirve proporcionar un ejemplo de estilo en la instrucción?", options: ["Para que copie datos confidenciales", "Para que el resultado se ajuste al estilo deseado", "Para alargar la instrucción", "No sirve"], correct: 1, explanation: "Los ejemplos orientan el formato y el tono." },
      { prompt: "¿Qué punto de la lista de verificación se refiere a no exponer información indebida?", options: ["Tono", "Confidencialidad", "Completitud", "Formato"], correct: 1, explanation: "Verifica que se usó una herramienta aprobada y datos permitidos." },
      { prompt: "¿Cuál es un buen uso de IA para RRHH?", options: ["Decidir despidos automáticamente", "Proponer un borrador de descripción de cargo que luego se revisa", "Evaluar personas sin criterios", "Publicar datos de postulantes"], correct: 1, explanation: "Es una tarea de redacción con revisión humana." },
    ],
  },
  resources: [
    { title: "Plantilla de instrucción en seis elementos", description: "Formato para completar rol, contexto, tarea, formato, tono y restricciones." },
    { title: "Biblioteca inicial de 20 instrucciones por área", description: "Ejemplos para atención al cliente, ventas, RRHH, administración y calidad." },
    { title: "Lista de verificación de 7 puntos", description: "Para revisar cualquier resultado antes de usarlo." },
  ],
  references: [
    { title: "Prompt engineering overview (documentación pública)", publisher: "Anthropic", url: "https://docs.anthropic.com/" },
    { title: "Prompt engineering guide (documentación pública)", publisher: "OpenAI", url: "https://platform.openai.com/docs/" },
    { title: "Artificial Intelligence Risk Management Framework (AI RMF 1.0)", publisher: "National Institute of Standards and Technology (NIST, EE. UU.)", year: 2023, url: "https://www.nist.gov/itl/ai-risk-management-framework" },
  ],
};

export default course;
