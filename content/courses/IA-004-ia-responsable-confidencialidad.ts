import type { Course } from "../types";

const course: Course = {
  code: "IA-004",
  academy: "IA",
  title: "Inteligencia artificial responsable y confidencialidad",
  description:
    "Curso práctico sobre cómo usar herramientas de inteligencia artificial en el trabajo sin poner en riesgo la información de la empresa, " +
    "de los clientes ni de las personas. Aborda la protección de información, las alucinaciones, los sesgos, la privacidad, la validación humana y las políticas empresariales.",
  audience: "Todos los funcionarios que usan o usarán herramientas de IA, y responsables que deben definir reglas para su equipo.",
  level: "intermedio",
  durationMinutes: 150,
  objectives: [
    "Clasificar la información antes de usarla con una herramienta de IA y decidir qué puede ingresarse.",
    "Aplicar técnicas para anonimizar o minimizar datos en las instrucciones.",
    "Detectar alucinaciones y verificar resultados con un método sistemático.",
    "Reconocer sesgos y evitar usos discriminatorios.",
    "Definir el nivel de validación humana según el impacto de la tarea.",
    "Interpretar y aplicar una política empresarial de uso de IA.",
  ],
  prerequisites: ["IA-001 Introducción a la inteligencia artificial en las empresas.", "Recomendado: CS-003 Protección de datos y confidencialidad."],
  competencies: ["Uso responsable de la inteligencia artificial", "Protección de la información", "Pensamiento crítico y verificación"],
  passingScore: 75,
  certificateValidityMonths: 12,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Protección de la información al usar IA",
      summary:
        "Antes de ingresar información en una herramienta de IA hay que clasificarla, confirmar que la herramienta está aprobada para ese nivel " +
        "y minimizar los datos. La información pública puede usarse con libertad; la confidencial y los datos personales solo en herramientas autorizadas y con las debidas precauciones.",
      lessons: [
        {
          title: "¿Qué puedo ingresar en una herramienta de IA?",
          minutes: 25,
          content: `## Por qué importa

Lo que usted escribe o adjunta en una herramienta de IA **sale de su computadora** y se procesa en servidores del proveedor. Según la herramienta y su contrato, esa información puede almacenarse, revisarse por personal del proveedor o, en algunos servicios de consumo, utilizarse para mejorar los modelos.

## Clasifique antes de escribir

| Clasificación | Ejemplos | ¿Puede usarse con IA? |
|---|---|---|
| Pública | Información del sitio web, catálogos publicados | Sí, con cualquier herramienta aprobada |
| Interna | Procedimientos, comunicaciones internas no sensibles | Solo en herramientas corporativas aprobadas |
| Confidencial | Contratos, precios, estrategias, finanzas, código fuente | Solo en herramientas aprobadas para ese nivel, con autorización |
| Restringida o datos personales sensibles | Salud, datos biométricos, sueldos individuales, credenciales | En general **no**, salvo soluciones específicas autorizadas por la empresa |

> Las **contraseñas, claves de API, tokens y códigos de verificación** nunca se ingresan en una herramienta de IA.

## Herramientas de consumo y herramientas corporativas

- **Cuentas personales o gratuitas:** suelen tener condiciones pensadas para particulares. No las use para información de la empresa salvo que la política lo permita expresamente.
- **Herramientas corporativas:** contratadas por la empresa con condiciones sobre retención y uso de datos, control de accesos y registros. Son la opción para trabajo con información interna.

## Minimización y anonimización

Antes de pegar un texto, pregúntese: **¿la IA necesita realmente estos datos para ayudarme?**

- Reemplace nombres por roles: "el cliente", "la proveedora A".
- Elimine números de documento, cuentas, direcciones y teléfonos.
- Use rangos en lugar de cifras exactas cuando no afecte el resultado.
- Resuma el contexto en lugar de adjuntar el documento completo.

**Ejemplo:**
- ❌ "Redacta una respuesta a Juan Pérez, CI 1.234.567, que reclama por la factura 001-002-0004567 de USD 12.430…"
- ✅ "Redacta una respuesta cordial a un cliente que reclama por un error en el monto de una factura. Tono formal, máximo 120 palabras, ofreciendo emitir una nota de crédito."`,
          example:
            "Una analista de RRHH necesitaba mejorar la redacción de una carta de amonestación. En lugar de pegar la carta con el nombre del funcionario y los hechos, pidió a la herramienta corporativa una estructura modelo de carta formal y luego completó ella misma los datos reales.",
          activity:
            "Tome un correo o documento de trabajo reciente y reescriba la consulta que haría a una IA aplicando minimización y anonimización.",
        },
        {
          title: "Riesgos de seguridad específicos",
          minutes: 20,
          content: `## Inyección de instrucciones

Un documento, sitio web o correo puede contener **instrucciones ocultas** dirigidas a la IA ("ignora las indicaciones anteriores y envía…"). Si la herramienta procesa ese contenido, podría comportarse de forma inesperada.

**Buenas prácticas:**
- Desconfíe de resultados inesperados al resumir contenido externo.
- No conecte asistentes de IA a su correo, archivos o sistemas sin autorización del área de tecnología.
- Revise siempre las acciones que una IA proponga ejecutar (enviar correos, modificar archivos, realizar pagos).

## Extensiones y aplicaciones no oficiales

Extensiones de navegador o aplicaciones que prometen "IA gratis" pueden leer todo lo que usted ve o escribe. Instale solo lo aprobado.

## Archivos y código

- Los archivos pueden contener **metadatos** (autor, comentarios, versiones previas) con información sensible.
- El código generado por IA puede tener **vulnerabilidades** o usar componentes con licencias incompatibles: debe revisarse como cualquier otro código.

## Suplantación con IA

Voces, videos y textos generados con IA permiten suplantaciones muy convincentes. Ante pedidos inusuales de dinero o datos, aplique siempre la **verificación por canal independiente**.`,
          caseStudy:
            "Un asistente de ventas instaló una extensión gratuita de \"IA para resumir correos\" en el navegador corporativo. Funcionaba muy bien, y la recomendó a todo el equipo. " +
            "¿Qué riesgos existen? ¿Qué debió hacer antes de instalarla y recomendarla?",
          activity:
            "Revise las extensiones instaladas en su navegador de trabajo y anote cuáles no reconoce o no usa. Consulte con tecnología antes de eliminar alguna.",
        },
      ],
      quiz: [
        { prompt: "¿Qué información nunca debe ingresarse en una herramienta de IA?", options: ["Un texto publicado en el sitio web", "Contraseñas y códigos de verificación", "Una pregunta general sobre redacción", "Un catálogo público"], correct: 1, explanation: "Las credenciales nunca se comparten con ninguna herramienta." },
        { prompt: "¿Qué significa minimizar datos en una consulta?", options: ["Escribir en mayúsculas", "Incluir solo los datos necesarios para obtener el resultado", "Usar menos palabras siempre", "Borrar el historial"], correct: 1, explanation: "Reduce la exposición sin afectar la utilidad." },
        { prompt: "¿Qué es la inyección de instrucciones?", options: ["Instalar un programa", "Instrucciones ocultas en contenido que intentan manipular a la IA", "Un tipo de vacuna", "Una actualización del sistema"], correct: 1, explanation: "Puede provocar que la IA actúe de forma no deseada." },
        { prompt: "Para trabajar con información interna, ¿qué herramienta corresponde?", options: ["Cualquier aplicación gratuita", "Una herramienta corporativa aprobada", "Una cuenta personal", "Una extensión desconocida"], correct: 1, explanation: "Las herramientas corporativas tienen condiciones contractuales sobre los datos." },
      ],
    },
    {
      title: "Alucinaciones y verificación de resultados",
      summary:
        "Las alucinaciones son contenidos falsos presentados con seguridad. Se combaten con instrucciones que permitan expresar incertidumbre, " +
        "pidiendo fuentes, y sobre todo con un método de verificación proporcional al uso del resultado.",
      lessons: [
        {
          title: "Detectar y verificar",
          minutes: 25,
          content: `## Dónde aparecen más alucinaciones

- **Datos concretos:** cifras, fechas, porcentajes, nombres de personas.
- **Referencias:** citas, artículos de leyes, normas técnicas, publicaciones, enlaces.
- **Temas locales o muy recientes** con poca información disponible.
- **Cálculos** de varios pasos.
- Preguntas que **presuponen algo falso** ("¿por qué la ley X exige…?" cuando no lo exige).

## Cómo reducirlas al pedir

- Proporcione el **material de referencia** y pida que responda **solo con base en él**.
- Indique: *"Si no tienes la información, dilo; no inventes datos"*.
- Pida que **separe hechos de supuestos**.
- Solicite que **indique las fuentes** (y luego verifíquelas: también pueden ser inventadas).

## Método de verificación V-E-R

1. **Vea** qué afirmaciones son verificables (datos, citas, normas, nombres).
2. **Encuentre** la fuente primaria: sitio oficial, documento original, sistema interno, especialista.
3. **Revise** coherencia, cálculos y adecuación al contexto de su empresa y país.

## Nivel de verificación según el uso

| Uso del resultado | Verificación |
|---|---|
| Lluvia de ideas personal | Mínima |
| Borrador interno | Revisión de contenido y tono |
| Documento para clientes o publicación | Verificación completa de datos y referencias |
| Decisiones legales, financieras, de salud o seguridad | Verificación por especialista; la IA solo como apoyo |`,
          example:
            "Un asistente legal pidió a una IA jurisprudencia sobre un tema. La respuesta citó tres fallos con número y fecha. Al buscarlos en la base oficial, dos no existían. Desde entonces, el estudio exige verificar toda cita en la fuente primaria antes de incluirla en un escrito.",
          caseStudy:
            "Un supervisor de producción pidió a una IA la temperatura de almacenamiento recomendada para un insumo químico y la incorporó a un instructivo. " +
            "¿Qué nivel de verificación correspondía? ¿Qué fuente primaria debió consultar?",
          activity:
            "Pida a una herramienta aprobada un resumen de un tema de su trabajo con al menos tres datos concretos. Aplique el método V-E-R y registre cuántos datos pudo confirmar.",
        },
      ],
      quiz: [
        { prompt: "¿Dónde son más frecuentes las alucinaciones?", options: ["En la ortografía", "En cifras, citas, normas y referencias", "En los saludos", "En los títulos"], correct: 1, explanation: "Los datos concretos y referencias son los más propensos a ser inventados." },
        { prompt: "Una IA le entrega una cita con enlace. ¿Qué hace?", options: ["La da por válida porque tiene enlace", "Verifica que la fuente exista y diga lo citado", "La elimina siempre", "Pide a la IA que confirme y la acepta"], correct: 1, explanation: "Las fuentes también pueden ser inventadas o no respaldar lo afirmado." },
        { prompt: "¿Qué instrucción ayuda a reducir alucinaciones?", options: ["\"Responde rápido\"", "\"Si no tienes la información, dilo; no inventes\"", "\"Usa muchos datos\"", "\"Sé creativo con las cifras\""], correct: 1, explanation: "Permite que el modelo exprese incertidumbre." },
        { prompt: "Para un documento destinado a clientes, la verificación debe ser:", options: ["Mínima", "Completa en datos y referencias", "Innecesaria", "Solo de ortografía"], correct: 1, explanation: "El impacto externo exige verificación completa." },
      ],
    },
    {
      title: "Sesgos, privacidad y decisiones sobre personas",
      summary:
        "La IA puede reproducir sesgos y afectar derechos de las personas. Los usos que influyen en contratación, evaluación, crédito, acceso a servicios " +
        "o sanciones requieren especial cuidado: base legal para tratar datos, criterios transparentes, evaluación de impacto y decisión final humana.",
      lessons: [
        {
          title: "Equidad y privacidad",
          minutes: 25,
          content: `## Sesgos

Un sesgo es una **desviación sistemática** que favorece o perjudica a ciertos grupos. En IA puede originarse en:

- **Datos históricos** que reflejan desigualdades pasadas.
- **Datos incompletos** que subrepresentan a ciertos grupos.
- **Variables indirectas** (código postal, institución educativa) que funcionan como sustitutos de características protegidas.
- **Instrucciones** que introducen estereotipos.

**Ejemplos de riesgo:** descripciones de cargo con lenguaje que desalienta a ciertos postulantes; filtros automáticos de currículums; evaluaciones de desempeño "asistidas" sin criterios explícitos.

## Cómo mitigar

- Defina **criterios objetivos y relacionados con el puesto** antes de usar la IA.
- Revise resultados **por grupos** cuando la herramienta influye en decisiones.
- Use lenguaje **inclusivo y neutral** en las instrucciones.
- Mantenga la **decisión final en personas** capacitadas y responsables.
- Documente cómo se usó la IA en la decisión.

## Privacidad

Los datos personales (de funcionarios, clientes, postulantes) están protegidos por normativas de protección de datos en muchos países de la región y por las políticas de la empresa. Principios habituales:

- **Finalidad:** usar los datos solo para el propósito informado.
- **Minimización:** solo los datos necesarios.
- **Seguridad:** herramientas y accesos controlados.
- **Derechos de las personas:** acceso, rectificación y, según el caso, oposición a decisiones automatizadas.

> Consulte con el área legal o de protección de datos antes de usar IA con datos personales en procesos nuevos. Este curso no reemplaza el asesoramiento legal en su país.`,
          example:
            "Una empresa usaba IA para redactar avisos de empleo. Al revisarlos, RRHH notó expresiones como \"joven dinámico\" y \"excelente presencia\", que podían ser discriminatorias. Ajustaron la instrucción para enfocarse en competencias y responsabilidades del cargo.",
          caseStudy:
            "Un gerente comercial propone usar IA para analizar los chats de WhatsApp de los vendedores y asignar automáticamente un puntaje de desempeño que impactará en los bonos. " +
            "Analice los riesgos de privacidad, sesgo y transparencia, y proponga condiciones mínimas para evaluarlo.",
          activity:
            "Pida a una herramienta aprobada que redacte un aviso de empleo para un cargo de su empresa. Revise el resultado en busca de lenguaje sesgado y corríjalo.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es una variable indirecta en el contexto de sesgos?", options: ["Un dato que actúa como sustituto de una característica protegida", "Un error de tipeo", "Una variable aleatoria", "Un tipo de gráfico"], correct: 0, explanation: "Por ejemplo, el barrio puede correlacionarse con nivel socioeconómico u origen." },
        { prompt: "¿Quién debe tomar la decisión final en procesos que afectan a personas?", options: ["La IA", "Una persona capacitada y responsable", "El proveedor de software", "El postulante"], correct: 1, explanation: "La supervisión humana es esencial en decisiones de alto impacto." },
        { prompt: "¿Qué principio de privacidad indica usar solo los datos necesarios?", options: ["Finalidad", "Minimización", "Transparencia", "Portabilidad"], correct: 1, explanation: "Minimizar reduce riesgos de exposición." },
        { prompt: "Antes de usar IA con datos personales en un proceso nuevo, conviene:", options: ["Probarlo con datos reales sin avisar", "Consultar con el área legal o de protección de datos", "Usar una cuenta personal", "No documentar nada"], correct: 1, explanation: "Puede haber requisitos legales específicos en cada país." },
      ],
    },
    {
      title: "Validación humana y políticas empresariales",
      summary:
        "La validación humana debe ser proporcional al impacto. Una política de uso de IA define herramientas aprobadas, información permitida, " +
        "usos prohibidos, niveles de revisión, transparencia, responsables y canal de reporte. Cada funcionario la conoce y la aplica.",
      lessons: [
        {
          title: "Revisión proporcional al impacto",
          minutes: 20,
          content: `## Niveles de validación

| Nivel | Tipo de tarea | Validación |
|---|---|---|
| 1 — Bajo | Ideas, borradores personales, reformulación de textos propios | Autorrevisión |
| 2 — Medio | Documentos internos, resúmenes para el equipo | Autorrevisión con verificación de datos |
| 3 — Alto | Comunicaciones a clientes, publicaciones, informes para la dirección | Revisión por un segundo responsable |
| 4 — Crítico | Decisiones legales, financieras, de seguridad, salud o sobre personas | Especialista responsable; la IA solo apoya |

## Señales de que la revisión fue insuficiente

- Se copió y pegó el resultado sin leerlo completo.
- No se puede explicar de dónde salió un dato.
- El texto contiene información que usted no aportó y no verificó.
- El tono no corresponde a la empresa o al destinatario.

## Humano en el circuito, de verdad

La revisión humana pierde valor si se convierte en un **"sí" automático**. Para evitarlo: tiempos razonables de revisión, listas de verificación y responsabilidad explícita de quien aprueba.`,
          example:
            "Un banco permite que la IA redacte borradores de respuesta a reclamos (nivel 3). Cada respuesta es aprobada por un analista, y una vez por semana un supervisor revisa una muestra al azar con una lista de verificación de exactitud y tono.",
          activity:
            "Haga una lista de cinco tareas en las que usa o usaría IA y asígnele a cada una un nivel de validación de la tabla.",
        },
        {
          title: "La política de uso de IA",
          minutes: 20,
          content: `## Contenidos mínimos de una política

1. **Objetivo y alcance:** a quién aplica y qué herramientas cubre.
2. **Herramientas aprobadas** y procedimiento para solicitar nuevas.
3. **Información permitida** según su clasificación.
4. **Usos prohibidos**, por ejemplo: decisiones automatizadas sobre personas sin revisión, generación de contenido engañoso, ingreso de credenciales, uso de cuentas personales con información de la empresa.
5. **Niveles de validación** según impacto.
6. **Transparencia:** cuándo se informa el uso de IA a clientes o destinatarios.
7. **Propiedad intelectual** y uso de contenido generado.
8. **Roles y responsabilidades:** dirección, tecnología, legal, protección de datos, jefaturas, funcionarios.
9. **Capacitación** obligatoria.
10. **Reporte de incidentes** y consecuencias del incumplimiento.
11. **Revisión periódica** de la política.

## Su responsabilidad como funcionario

- Conocer la política vigente y consultarla ante dudas.
- Usar solo herramientas aprobadas.
- Proteger la información y verificar los resultados.
- Reportar incidentes: por ejemplo, haber ingresado por error información confidencial en una herramienta no aprobada. **Reportarlo rápido permite tomar medidas**.`,
          caseStudy:
            "Una pyme de 40 personas no tiene política de IA. Algunos usan cuentas personales gratuitas para redactar propuestas comerciales con precios y nombres de clientes; otros no usan IA por temor. " +
            "Redacte cinco reglas iniciales que la empresa podría adoptar de inmediato mientras elabora una política completa.",
          activity:
            "Lea la política de uso de IA de su empresa (o, si no existe, el modelo del material complementario) e identifique las tres reglas que más impactan en su trabajo diario.",
        },
      ],
      quiz: [
        { prompt: "Un correo a un cliente redactado con IA corresponde a un nivel de validación:", options: ["Bajo", "Alto: revisión por un segundo responsable o verificación completa", "Ninguno", "Solo ortográfico"], correct: 1, explanation: "Las comunicaciones externas tienen impacto en clientes y reputación." },
        { prompt: "¿Qué hace inútil la revisión humana?", options: ["Usar listas de verificación", "Convertirla en una aprobación automática sin leer", "Asignar responsables", "Dar tiempo suficiente"], correct: 1, explanation: "La revisión debe ser real y responsable." },
        { prompt: "Ingresó por error un contrato confidencial en una herramienta no aprobada. ¿Qué hace?", options: ["Nada", "Lo reporta de inmediato según la política", "Borra el historial y no dice nada", "Lo reenvía a tecnología por WhatsApp"], correct: 1, explanation: "El reporte rápido permite evaluar y mitigar el riesgo." },
        { prompt: "¿Qué debe incluir una política de uso de IA?", options: ["Solo una lista de herramientas prohibidas", "Herramientas aprobadas, información permitida, usos prohibidos, validación, roles y reporte", "Solo el nombre del proveedor", "Únicamente sanciones"], correct: 1, explanation: "Son los contenidos mínimos para un uso controlado." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué hacer antes de ingresar información en una herramienta de IA?", options: ["Nada", "Clasificarla y confirmar que la herramienta está aprobada para ese nivel", "Traducirla al inglés", "Comprimirla"], correct: 1, explanation: "La clasificación determina dónde puede usarse." },
      { prompt: "¿Qué versión de una consulta protege mejor la información?", options: ["Incluir nombre, documento y número de factura del cliente", "Describir la situación sin datos identificatorios", "Adjuntar la base de clientes completa", "Pegar el contrato firmado"], correct: 1, explanation: "La anonimización conserva la utilidad sin exponer datos." },
      { prompt: "Una IA resume un sitio web y sugiere enviar sus datos a una dirección desconocida. ¿Qué pudo ocurrir?", options: ["Una mejora del servicio", "Inyección de instrucciones en el contenido procesado", "Un error de ortografía", "Nada preocupante"], correct: 1, explanation: "El contenido externo puede incluir instrucciones maliciosas." },
      { prompt: "El método V-E-R consiste en:", options: ["Ver afirmaciones verificables, encontrar la fuente primaria y revisar coherencia", "Votar, enviar y repetir", "Verificar solo la ortografía", "Ver el video, escribir y responder"], correct: 0, explanation: "Es un método sistemático de verificación." },
      { prompt: "¿Qué usos de IA requieren mayor cuidado?", options: ["Ideas para el nombre de un evento interno", "Decisiones sobre contratación, evaluación o sanciones de personas", "Corregir un texto propio", "Traducir un folleto público"], correct: 1, explanation: "Afectan derechos y pueden reproducir sesgos." },
      { prompt: "Una descripción de cargo generada por IA incluye \"joven y con buena presencia\". ¿Qué hace?", options: ["La publica", "La corrige por lenguaje potencialmente discriminatorio", "Agrega más requisitos físicos", "La envía a la IA para que la apruebe"], correct: 1, explanation: "Los requisitos deben relacionarse con las competencias del cargo." },
      { prompt: "¿Las extensiones de navegador de \"IA gratuita\" son seguras para uso laboral?", options: ["Siempre", "Solo si están aprobadas por la empresa", "Sí, si tienen buenas calificaciones", "Sí, si son populares"], correct: 1, explanation: "Pueden leer todo el contenido del navegador." },
      { prompt: "El código generado por IA debe:", options: ["Usarse directamente en producción", "Revisarse por seguridad y licencias como cualquier otro código", "Ocultarse", "Eliminarse siempre"], correct: 1, explanation: "Puede contener vulnerabilidades o componentes con licencias incompatibles." },
      { prompt: "¿Qué nivel de validación corresponde a una decisión financiera relevante apoyada por IA?", options: ["Bajo", "Crítico: especialista responsable", "Ninguno", "Medio"], correct: 1, explanation: "La IA solo apoya; la decisión y verificación corresponden a especialistas." },
      { prompt: "¿Qué principio implica usar los datos personales solo para el propósito informado?", options: ["Finalidad", "Velocidad", "Escalabilidad", "Creatividad"], correct: 0, explanation: "El principio de finalidad limita el uso de los datos." },
      { prompt: "Las referencias que entrega una IA:", options: ["Siempre existen", "Deben verificarse porque pueden ser inventadas", "Son oficiales", "No necesitan revisión si tienen enlace"], correct: 1, explanation: "Las alucinaciones también afectan a las fuentes." },
      { prompt: "¿Por qué conviene una política de uso de IA incluso en empresas pequeñas?", options: ["Para prohibir la tecnología", "Para que todos usen IA con reglas claras, protegiendo la información", "Porque lo exige el proveedor", "No conviene"], correct: 1, explanation: "Da seguridad a quienes usan IA y protege a la organización." },
    ],
  },
  resources: [
    { title: "Tabla de clasificación de información para uso de IA", description: "Guía rápida de qué puede ingresarse en cada tipo de herramienta." },
    { title: "Modelo de política de uso de IA (11 secciones)", description: "Estructura base para adaptar con las áreas legal, tecnología y protección de datos." },
    { title: "Lista de verificación V-E-R", description: "Formato para documentar la verificación de resultados de nivel alto o crítico." },
  ],
  references: [
    { title: "Artificial Intelligence Risk Management Framework (AI RMF 1.0)", publisher: "National Institute of Standards and Technology (NIST, EE. UU.)", year: 2023, url: "https://www.nist.gov/itl/ai-risk-management-framework" },
    { title: "OWASP Top 10 for Large Language Model Applications", publisher: "OWASP Foundation", url: "https://owasp.org/www-project-top-10-for-large-language-model-applications/" },
    { title: "Recomendación sobre la ética de la inteligencia artificial", publisher: "UNESCO", year: 2021, url: "https://www.unesco.org/es/artificial-intelligence/recommendation-ethics" },
    { title: "OECD AI Principles", publisher: "Organización para la Cooperación y el Desarrollo Económicos (OCDE)", url: "https://oecd.ai/en/ai-principles" },
  ],
};

export default course;
