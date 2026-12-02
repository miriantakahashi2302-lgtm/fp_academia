import type { Course } from "../types";
import { REGULATORY_DISCLAIMER } from "../catalog";

const course: Course = {
  code: "CS-003",
  academy: "CS",
  title: "Protección de datos y confidencialidad",
  description:
    "Curso para comprender qué información de la empresa es confidencial, cómo se clasifica, cómo tratar correctamente los datos personales " +
    "de clientes, funcionarios y proveedores, y cómo compartir documentos de forma segura en el trabajo diario.",
  audience: "Todos los funcionarios que acceden a información de clientes, personal, proveedores o información interna de la empresa.",
  level: "basico",
  durationMinutes: 150,
  objectives: [
    "Reconocer la información confidencial y su valor para la empresa.",
    "Aplicar un esquema de clasificación de la información y sus reglas de manejo.",
    "Tratar los datos personales respetando los principios generales de protección de datos.",
    "Compartir documentos de forma segura por medios digitales y físicos.",
    "Actuar correctamente ante una fuga o exposición de información.",
  ],
  prerequisites: ["Recomendado: CS-001 Ciberseguridad para todos los funcionarios."],
  competencies: ["Manejo seguro de la información", "Protección de datos personales", "Discreción profesional"],
  passingScore: 75,
  certificateValidityMonths: 12,
  isRegulatory: true,
  disclaimer: REGULATORY_DISCLAIMER +
    " Las obligaciones legales sobre datos personales varían según el país; consulte la normativa vigente y al responsable de protección de datos de su empresa.",
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Información confidencial",
      summary:
        "La información confidencial es aquella cuya divulgación no autorizada puede causar daños a la empresa, a sus clientes o a las personas. " +
        "Incluye información comercial, financiera, técnica, de personal y de terceros confiada a la empresa. Su protección es un deber de todos los funcionarios.",
      lessons: [
        {
          title: "¿Qué es confidencial y por qué protegerlo?",
          minutes: 20,
          content: `## Información confidencial en la empresa

Es toda información que **no debe divulgarse fuera de las personas autorizadas** porque su conocimiento por terceros podría causar perjuicios. Ejemplos habituales:

- **Comercial:** listas de clientes, precios y márgenes, condiciones negociadas, propuestas, planes de marketing.
- **Financiera:** estados contables no publicados, flujos de caja, deudas, inversiones.
- **Técnica:** fórmulas, procesos, diseños, código fuente, especificaciones de productos.
- **Estratégica:** proyectos de expansión, fusiones, cambios organizacionales.
- **De personal:** sueldos, evaluaciones, legajos, sanciones, información de salud.
- **De terceros:** información que clientes o proveedores confían a la empresa, frecuentemente bajo acuerdos de confidencialidad.

## Consecuencias de una divulgación

| Tipo de impacto | Ejemplo |
|---|---|
| Económico | Un competidor conoce los precios de una licitación |
| Legal | Incumplimiento de un acuerdo de confidencialidad o de normas de protección de datos |
| Reputacional | Publicación de datos de clientes |
| Personal | Exposición del sueldo o la salud de un colega |
| Operativo | Divulgación de procedimientos de seguridad |

## El deber de confidencialidad

Los funcionarios suelen tener un **deber de confidencialidad** establecido en el contrato, el reglamento interno o acuerdos específicos, que en muchos casos **continúa después de terminar la relación laboral**.

## Situaciones cotidianas de riesgo

- Conversaciones sobre clientes en ascensores, restaurantes o transporte público.
- Llamadas laborales en lugares públicos.
- Pantallas visibles para terceros, documentos sobre el escritorio.
- Publicaciones en redes sociales con fotos del lugar de trabajo.
- Comentar temas internos en grupos de mensajería familiares o de amigos.`,
          example:
            "Un vendedor comentó en una reunión social el descuento especial que la empresa daría a un cliente importante. Un asistente trabajaba para la competencia, que mejoró su oferta y ganó el contrato.",
          activity:
            "Haga una lista de cinco tipos de información confidencial que usted maneja y, para cada una, indique qué daño causaría su divulgación.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es un ejemplo de información confidencial?", options: ["El horario de atención publicado en el sitio web", "Los márgenes de ganancia por cliente", "La dirección de la casa matriz", "El catálogo público de productos"], correct: 1, explanation: "Los márgenes son información comercial sensible." },
        { prompt: "¿El deber de confidencialidad termina al renunciar?", options: ["Sí, siempre", "En muchos casos continúa después de la relación laboral", "Solo si la empresa lo pide verbalmente", "No existe"], correct: 1, explanation: "Contratos y acuerdos suelen extender la obligación." },
        { prompt: "¿Qué situación representa un riesgo de divulgación?", options: ["Guardar documentos bajo llave", "Hablar de un cliente en un transporte público", "Bloquear la pantalla", "Usar herramientas aprobadas"], correct: 1, explanation: "Terceros pueden escuchar información confidencial." },
      ],
    },
    {
      title: "Clasificación de la información",
      summary:
        "Clasificar la información según su sensibilidad permite aplicar el nivel de protección adecuado. Un esquema simple de cuatro niveles —pública, interna, " +
        "confidencial y restringida— define reglas de acceso, almacenamiento, envío, impresión y destrucción.",
      lessons: [
        {
          title: "Niveles y reglas de manejo",
          minutes: 25,
          content: `## Un esquema de cuatro niveles

| Nivel | Definición | Ejemplos |
|---|---|---|
| **Pública** | Autorizada para difusión externa | Sitio web, catálogos, avisos publicados |
| **Interna** | Para uso del personal; su divulgación tendría bajo impacto | Procedimientos generales, comunicados internos |
| **Confidencial** | Acceso limitado a quienes la necesitan; impacto significativo | Contratos, precios, datos de clientes, planillas de sueldos |
| **Restringida** | Acceso muy limitado; impacto grave | Datos de salud, credenciales, estrategias críticas, información sujeta a secreto |

Cada empresa adapta los nombres y criterios. Lo importante es que **todos sepan aplicarlos**.

## Reglas de manejo por nivel

| Acción | Interna | Confidencial | Restringida |
|---|---|---|---|
| Acceso | Personal de la empresa | Solo quien lo necesita | Personas nominadas |
| Almacenamiento | Ubicaciones corporativas | Carpetas con permisos limitados | Ubicaciones cifradas y controladas |
| Envío externo | Con criterio | Solo autorizado y por medio seguro | Solo con autorización expresa y cifrado |
| Impresión | Permitida | Retirar de inmediato, no dejar en la impresora | Evitar; si es necesario, control estricto |
| Destrucción | Papelera de reciclaje | Trituradora / borrado seguro | Destrucción certificada |

## Principio de necesidad de conocer

Acceda solo a la información **que necesita para su trabajo**, aunque el sistema le permita ver más. Si detecta que tiene accesos que no corresponden, infórmelo.

## Etiquetado

Marcar los documentos ("CONFIDENCIAL") en el encabezado, el nombre del archivo o las propiedades ayuda a que quienes los reciben sepan cómo tratarlos.

## ¿Quién clasifica?

Generalmente el **dueño de la información** (el área que la genera o es responsable). Ante dudas, trate la información con el nivel más alto que razonablemente le corresponda y consulte.`,
          example:
            "Una empresa de alimentos clasificó sus fórmulas como restringidas: solo tres personas tienen acceso, las fórmulas están en una carpeta cifrada y la planta trabaja con códigos de mezcla que no revelan los ingredientes exactos.",
          caseStudy:
            "En una carpeta compartida llamada \"Varios\" hay planillas de sueldos, presentaciones comerciales públicas, contratos con clientes y fotos de un evento. Todo el personal tiene acceso. " +
            "Clasifique cada tipo de documento y proponga cómo reorganizar la carpeta y sus permisos.",
          activity:
            "Revise tres documentos que creó o recibió esta semana y asigne a cada uno un nivel de clasificación, justificando su decisión.",
        },
      ],
      quiz: [
        { prompt: "Una planilla con los sueldos de todo el personal corresponde, como mínimo, al nivel:", options: ["Pública", "Interna", "Confidencial", "No requiere clasificación"], correct: 2, explanation: "Su divulgación tiene un impacto significativo sobre las personas y la empresa." },
        { prompt: "¿Qué indica el principio de necesidad de conocer?", options: ["Acceder a todo lo que el sistema permite", "Acceder solo a la información necesaria para su trabajo", "Compartir todo con su equipo", "Preguntar a la competencia"], correct: 1, explanation: "Limita la exposición de la información." },
        { prompt: "Ante la duda sobre la clasificación de un documento, conviene:", options: ["Tratarlo como público", "Tratarlo con el nivel más alto razonable y consultar", "Publicarlo", "Borrarlo"], correct: 1, explanation: "Es preferible sobreproteger que exponer." },
        { prompt: "¿Cómo se destruye un documento confidencial en papel?", options: ["En la papelera común", "Con trituradora u otro método seguro", "Rompiéndolo en dos", "Reutilizándolo como borrador"], correct: 1, explanation: "Los documentos en la basura común pueden recuperarse." },
      ],
    },
    {
      title: "Manejo de datos personales",
      summary:
        "Los datos personales identifican o permiten identificar a una persona. Su tratamiento se rige por principios ampliamente reconocidos —licitud, finalidad, " +
        "proporcionalidad, calidad, seguridad, confidencialidad y respeto de los derechos de los titulares— que se concretan en la normativa de cada país.",
      lessons: [
        {
          title: "Principios y derechos",
          minutes: 25,
          content: `## ¿Qué es un dato personal?

Cualquier información sobre una **persona identificada o identificable**: nombre, número de documento, dirección, teléfono, correo, fotografía, voz, datos de ubicación, número de cuenta, entre otros.

**Datos sensibles:** aquellos cuyo uso indebido puede causar discriminación o daños graves, como salud, origen étnico, opiniones políticas, convicciones religiosas, vida sexual, datos biométricos o genéticos. Requieren protección reforzada.

## Principios generales

Las normativas de protección de datos de distintos países, y estándares de referencia regionales, coinciden en principios como:

1. **Licitud y lealtad:** tratar datos con una base legítima (consentimiento, contrato, obligación legal u otra prevista en la ley).
2. **Finalidad:** usarlos solo para los fines informados.
3. **Proporcionalidad o minimización:** solo los datos necesarios.
4. **Calidad:** datos exactos y actualizados.
5. **Conservación limitada:** no guardarlos más tiempo del necesario.
6. **Seguridad:** medidas técnicas y organizativas adecuadas.
7. **Confidencialidad:** deber de reserva de quienes acceden a ellos.
8. **Responsabilidad:** poder demostrar el cumplimiento.

## Derechos de los titulares

Las personas suelen tener derecho a **acceder** a sus datos, **rectificarlos**, solicitar su **supresión** u **oponerse** a ciertos tratamientos, entre otros, según la normativa aplicable. Si recibe un pedido de este tipo, **derívelo al área responsable** de la empresa: suele haber plazos legales para responder.

## En la práctica

- No use datos de clientes para fines personales ni para fines no informados.
- No comparta bases de datos por correo o mensajería sin autorización.
- No consulte datos de personas (clientes, colegas) por curiosidad.
- No pida más datos de los necesarios en formularios.
- Cuide los datos en papel: formularios, legajos, recetas, fotocopias de documentos.`,
          example:
            "Una clínica capacitó a su personal de recepción para no anunciar en voz alta el motivo de la consulta de los pacientes y para no dejar planillas de turnos visibles en el mostrador.",
          caseStudy:
            "Un empleado de atención al cliente usa el teléfono de una clienta, obtenido de la base de datos de la empresa, para escribirle por motivos personales. " +
            "¿Qué principios se vulneraron? ¿Qué consecuencias puede tener para el empleado y la empresa?",
          activity:
            "Revise un formulario que use su área (alta de clientes, postulación, encuesta) e identifique si solicita datos innecesarios para su finalidad.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál de estos es un dato sensible?", options: ["El nombre de la empresa", "Información de salud de una persona", "El horario de atención", "El precio de un producto"], correct: 1, explanation: "Los datos de salud requieren protección reforzada." },
        { prompt: "¿Qué indica el principio de finalidad?", options: ["Usar los datos para cualquier fin", "Usar los datos solo para los fines informados", "Guardar los datos para siempre", "Vender los datos"], correct: 1, explanation: "El uso debe ser coherente con el propósito por el que se recolectaron." },
        { prompt: "Un cliente pide saber qué datos suyos tiene la empresa. ¿Qué hace?", options: ["Lo ignora", "Deriva el pedido al área responsable", "Le envía toda la base de clientes", "Le dice que no tiene derecho"], correct: 1, explanation: "Suele existir un derecho de acceso con plazos de respuesta." },
        { prompt: "Consultar datos de un colega en el sistema por curiosidad es:", options: ["Aceptable si nadie se entera", "Un uso indebido de datos personales", "Parte del trabajo", "Recomendable"], correct: 1, explanation: "Solo se accede a datos con una finalidad laboral legítima." },
      ],
    },
    {
      title: "Intercambio seguro de documentos y protección de la información empresarial",
      summary:
        "Compartir información de forma segura implica elegir el canal correcto, verificar destinatarios, limitar permisos y plazos, proteger archivos " +
        "y cuidar los documentos físicos. Ante una fuga o envío erróneo, se reporta de inmediato para limitar el daño.",
      lessons: [
        {
          title: "Compartir sin exponer",
          minutes: 25,
          content: `## Antes de enviar

1. **¿Debe compartirse?** ¿El destinatario necesita esta información o solo una parte?
2. **¿Por qué canal?** Prefiera los medios corporativos aprobados (enlaces de la nube corporativa con permisos) sobre adjuntos o mensajería personal.
3. **¿A quién?** Verifique la dirección: el **autocompletado** del correo es una causa frecuente de envíos erróneos.
4. **¿Con qué permisos?** Solo lectura cuando no se requiere edición; enlaces **nominales** (no "cualquiera con el enlace"); fecha de **vencimiento** del acceso.
5. **¿Está protegido?** Para archivos confidenciales, cifrado o contraseña enviada **por otro canal**.

## Errores frecuentes

- Usar "Responder a todos" con información sensible.
- Poner muchos destinatarios externos en "Para" o "CC" en lugar de "CCO", exponiendo sus correos.
- Compartir carpetas completas cuando solo se necesitaba un archivo.
- Enviar documentos con **metadatos, comentarios o control de cambios** que revelan información.
- Subir archivos de la empresa a servicios personales.

## Documentos físicos

- **Escritorio limpio:** guarde documentos al retirarse.
- Retire de inmediato las impresiones.
- Use sobres cerrados y registros para documentos confidenciales.
- Destruya con trituradora.

## Si ocurre una fuga o envío erróneo

1. **Reporte de inmediato** al responsable de seguridad o protección de datos.
2. Si es posible, **revoque el acceso** al enlace o pida al destinatario que elimine el mensaje (por escrito).
3. **No intente ocultarlo:** la empresa puede tener obligaciones de notificación a autoridades o personas afectadas en plazos cortos, según la normativa aplicable.`,
          example:
            "Un analista de RRHH debía enviar el recibo de sueldo a un funcionario y el autocompletado eligió a otra persona con el mismo nombre. Lo reportó de inmediato, se contactó al receptor, que confirmó la eliminación por escrito, y la empresa revisó el caso con su responsable de protección de datos.",
          caseStudy:
            "Para trabajar desde su casa el fin de semana, una contadora reenvía a su correo personal una planilla con datos bancarios de 300 proveedores. " +
            "Identifique los riesgos y proponga cómo podría haber trabajado de forma segura.",
          activity:
            "Revise los enlaces compartidos de su nube corporativa: identifique alguno con acceso \"cualquiera con el enlace\" o sin vencimiento y corrija sus permisos si corresponde.",
        },
      ],
      quiz: [
        { prompt: "¿Qué opción es más segura para compartir un documento confidencial?", options: ["Adjunto por mensajería personal", "Enlace corporativo nominal con permisos limitados y vencimiento", "Enlace público", "Subirlo a una red social privada"], correct: 1, explanation: "Permite controlar quién accede y por cuánto tiempo." },
        { prompt: "Al enviar un correo a muchos clientes externos, conviene usar:", options: ["Para", "CC", "CCO", "Responder a todos"], correct: 2, explanation: "CCO evita exponer las direcciones de los destinatarios." },
        { prompt: "Envió información confidencial al destinatario equivocado. ¿Qué hace?", options: ["Esperar que no lo lea", "Reportarlo de inmediato y gestionar la eliminación", "Enviar otro correo pidiendo que lo ignore y no avisar a nadie", "Nada"], correct: 1, explanation: "El reporte rápido permite mitigar y cumplir eventuales obligaciones de notificación." },
        { prompt: "¿Qué información pueden revelar los metadatos de un archivo?", options: ["Ninguna", "Autor, comentarios o versiones anteriores", "Solo el tamaño", "Solo la fecha de hoy"], correct: 1, explanation: "Conviene revisarlos antes de enviar documentos externos." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué es la información confidencial?", options: ["Toda la información de Internet", "La que no debe divulgarse fuera de las personas autorizadas", "Solo los documentos en papel", "Solo la información financiera"], correct: 1, explanation: "Su divulgación puede causar perjuicios." },
      { prompt: "¿Qué nivel corresponde a un catálogo publicado en el sitio web?", options: ["Restringida", "Confidencial", "Pública", "Interna"], correct: 2, explanation: "Está autorizado para difusión externa." },
      { prompt: "¿Qué es un dato personal?", options: ["Solo el número de documento", "Cualquier información sobre una persona identificada o identificable", "Solo los datos de salud", "Solo los datos de empleados"], correct: 1, explanation: "Incluye nombre, contacto, imagen, ubicación y más." },
      { prompt: "¿Qué principio indica no guardar datos más tiempo del necesario?", options: ["Conservación limitada", "Calidad", "Licitud", "Transparencia"], correct: 0, explanation: "Los datos deben eliminarse cuando ya no son necesarios, respetando plazos legales." },
      { prompt: "Usar la base de clientes para enviar ofertas de un negocio personal es:", options: ["Aceptable", "Una violación de la finalidad y la confidencialidad", "Una buena práctica comercial", "Obligatorio"], correct: 1, explanation: "Los datos solo se usan para fines legítimos de la empresa." },
      { prompt: "¿Qué hacer con una impresión confidencial?", options: ["Dejarla en la impresora", "Retirarla de inmediato", "Dejarla en la sala de reuniones", "Reutilizarla como borrador"], correct: 1, explanation: "Las impresiones abandonadas son una fuente frecuente de fugas." },
      { prompt: "La contraseña de un archivo cifrado debe enviarse:", options: ["En el mismo correo", "Por otro canal", "En el nombre del archivo", "No hace falta contraseña"], correct: 1, explanation: "Si ambos viajan juntos, la protección no sirve." },
      { prompt: "Un sistema le permite ver legajos de todo el personal, pero usted solo necesita los de su área. ¿Qué hace?", options: ["Los consulta todos", "Accede solo a lo necesario e informa el exceso de permisos", "Los descarga", "Los comparte con su jefe"], correct: 1, explanation: "Principio de necesidad de conocer." },
      { prompt: "¿Qué hace ante un pedido de supresión de datos de un cliente?", options: ["Lo resuelve borrando todo de inmediato por su cuenta", "Lo deriva al área responsable", "Lo ignora", "Le pide que lo haga él mismo"], correct: 1, explanation: "El área responsable evalúa el pedido según la normativa y los plazos legales de conservación." },
      { prompt: "¿Por qué no ocultar una fuga de datos?", options: ["Porque siempre se descubre", "Porque la empresa puede tener obligaciones de notificación en plazos cortos", "Porque no importa", "Porque la ley prohíbe trabajar"], correct: 1, explanation: "El reporte oportuno permite cumplir y mitigar." },
      { prompt: "¿Qué práctica reduce riesgos con documentos físicos?", options: ["Escritorio limpio al retirarse", "Dejar carpetas abiertas", "Fotocopiar documentos de identidad de más", "Tirar documentos en la basura común"], correct: 0, explanation: "Evita accesos no autorizados fuera del horario." },
      { prompt: "Reenviar información de la empresa al correo personal para trabajar en casa:", options: ["Es recomendable", "Expone la información fuera de los controles de la empresa", "Es obligatorio", "No tiene riesgos"], correct: 1, explanation: "Deben usarse los medios corporativos de trabajo remoto." },
    ],
  },
  resources: [
    { title: "Matriz de clasificación y reglas de manejo", description: "Tabla editable de niveles y acciones permitidas." },
    { title: "Lista de verificación antes de enviar información", description: "Cinco preguntas para cada envío de documentos." },
    { title: "Procedimiento de reporte de fugas de información", description: "Modelo de flujo y contactos responsables." },
  ],
  references: [
    { title: "Estándares de Protección de Datos Personales para los Estados Iberoamericanos", publisher: "Red Iberoamericana de Protección de Datos (RIPD)", year: 2017, url: "https://www.redipd.org/" },
    { title: "NIST Privacy Framework: A Tool for Improving Privacy through Enterprise Risk Management, Version 1.0", publisher: "National Institute of Standards and Technology (NIST, EE. UU.)", year: 2020, url: "https://www.nist.gov/privacy-framework" },
    { title: "ISO/IEC 27001 — Sistemas de gestión de la seguridad de la información (referencia general)", publisher: "International Organization for Standardization (ISO) / IEC" },
    { title: "Protege tu empresa — guías sobre protección de la información", publisher: "Instituto Nacional de Ciberseguridad (INCIBE, España)", url: "https://www.incibe.es/empresas" },
  ],
};

export default course;
