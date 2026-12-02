import type { Course } from "../types";

const course: Course = {
  code: "HB-008",
  academy: "HB",
  title: "Ética, valores y conducta profesional",
  description:
    "Curso para comprender y aplicar la ética en el trabajo diario: tomar decisiones correctas ante dilemas, conocer y cumplir el código de conducta, " +
    "identificar y declarar conflictos de interés, prevenir la discriminación y el acoso, y utilizar los canales de denuncia de forma responsable.",
  audience: "Todos los funcionarios, en especial quienes se relacionan con clientes, proveedores, autoridades o manejan recursos de la empresa.",
  level: "basico",
  durationMinutes: 150,
  objectives: [
    "Explicar la importancia de la ética y los valores en el trabajo.",
    "Aplicar un método simple para resolver dilemas éticos.",
    "Reconocer los temas habituales de un código de conducta y cómo aplicarlos.",
    "Identificar, declarar y gestionar conflictos de interés, regalos e invitaciones.",
    "Promover un ambiente de respeto, sin discriminación ni acoso.",
    "Usar los canales de denuncia y conocer las garantías para quien denuncia de buena fe.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Integridad", "Responsabilidad", "Respeto", "Juicio ético"],
  passingScore: 75,
  certificateValidityMonths: 24,
  disclaimer:
    "Este curso presenta principios generales de ética y conducta profesional. Cada organización debe complementarlo con su propio código de conducta y políticas, " +
    "y las obligaciones legales (por ejemplo, sobre acoso laboral, discriminación o anticorrupción) dependen de la normativa de cada país. Ante dudas, consulte al área legal o de cumplimiento.",
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Ética en el trabajo",
      summary:
        "La ética orienta qué es correcto hacer, más allá de lo que está permitido o conviene en el corto plazo. En el trabajo, la integridad protege a las personas, " +
        "a los clientes y a la reputación de la empresa. Un método simple ayuda a resolver dilemas cuando la respuesta no es evidente.",
      lessons: [
        {
          title: "Hacer lo correcto",
          minutes: 30,
          content: `## Ética, valores y normas

- **Ética:** reflexión sobre lo que está bien o mal y cómo actuar.
- **Valores:** principios que la organización y las personas consideran importantes (honestidad, respeto, responsabilidad, transparencia).
- **Normas:** leyes, reglamentos y políticas internas.

No todo lo **legal** es necesariamente **ético**, y no todo lo que "todos hacen" es correcto.

## Por qué importa

- **Confianza** de clientes, proveedores y colegas.
- **Reputación**: se construye en años y se pierde en un día.
- **Prevención** de sanciones legales y pérdidas económicas.
- **Clima laboral**: las personas prefieren trabajar donde se actúa con integridad.

## Racionalizaciones frecuentes

Frases que suelen anticipar una mala decisión:
- "Todos lo hacen."
- "Es solo esta vez."
- "Nadie se va a enterar."
- "No perjudica a nadie."
- "El jefe me lo pidió."
- "La empresa me lo debe."

## Método para dilemas éticos

1. **Identificar** el problema: ¿qué está en juego?
2. **Normas:** ¿es legal? ¿cumple el código de conducta y las políticas?
3. **Afectados:** ¿a quién beneficia o perjudica?
4. **Opciones:** ¿qué alternativas existen?
5. **Pruebas rápidas:**
   - **Transparencia:** ¿me sentiría cómodo si se publicara?
   - **Familia:** ¿lo explicaría tranquilo a mi familia?
   - **Reciprocidad:** ¿me parecería bien si otro lo hiciera conmigo?
6. **Consultar** ante la duda (jefe, cumplimiento, RRHH).
7. **Decidir y actuar**, asumiendo la responsabilidad.`,
          example:
            "Un vendedor podía cerrar una venta importante si prometía un plazo de entrega que sabía imposible. Aplicó la prueba de transparencia, informó el plazo real y ofreció una entrega parcial. El cliente aceptó y, meses después, le adjudicó un contrato anual destacando su honestidad.",
          activity:
            "Piense en una situación de su trabajo en la que haya escuchado alguna de las racionalizaciones de la lista. Analícela con el método de siete pasos.",
        },
      ],
      quiz: [
        { prompt: "Lo legal y lo ético:", options: ["Son siempre lo mismo", "No siempre coinciden", "No tienen relación", "Solo importa lo legal"], correct: 1, explanation: "Algo puede ser legal y aun así no ser correcto." },
        { prompt: "\"Nadie se va a enterar\" es:", options: ["Un buen argumento", "Una racionalización que anticipa una mala decisión", "Un valor", "Una norma"], correct: 1, explanation: "Es una señal de alerta." },
        { prompt: "La prueba de transparencia pregunta:", options: ["¿Cuánto gano?", "¿Me sentiría cómodo si se publicara?", "¿Lo hacen otros?", "¿Es rápido?"], correct: 1, explanation: "Ayuda a evaluar la decisión." },
      ],
    },
    {
      title: "Código de conducta",
      summary:
        "El código de conducta traduce los valores de la organización en reglas concretas de comportamiento. Aplica a todos, en todos los niveles, y abarca la relación " +
        "con colegas, clientes, proveedores, autoridades, la información y los bienes de la empresa.",
      lessons: [
        {
          title: "Temas habituales del código",
          minutes: 30,
          content: `## Qué es

Documento aprobado por la dirección que establece los **comportamientos esperados** y los **no aceptados**. Aplica a todas las personas de la organización, incluidos directivos, y muchas veces también a proveedores y contratistas.

## Temas frecuentes

| Tema | Conducta esperada |
|---|---|
| Respeto y no discriminación | Trato digno; cero tolerancia al acoso y la discriminación |
| Conflictos de interés | Declararlos y abstenerse de decidir |
| Regalos e invitaciones | Aceptar solo los permitidos por la política; registrar |
| Anticorrupción | No ofrecer ni aceptar sobornos ni pagos indebidos |
| Información confidencial | Protegerla y usarla solo para fines laborales (ver CS-003) |
| Bienes de la empresa | Usarlos con cuidado y para fines laborales |
| Registros y reportes | Exactos y veraces; nunca falsear datos |
| Seguridad y salud | Cumplir normas y reportar riesgos |
| Relación con clientes y proveedores | Honestidad, trato justo, selección por criterios objetivos |
| Competencia leal | No acordar precios con competidores, no difamar |
| Redes sociales | No divulgar información interna ni hablar en nombre de la empresa sin autorización |
| Medio ambiente y comunidad | Cumplir normas y actuar con responsabilidad |

## Corrupción y soborno

Un **soborno** es ofrecer, prometer, dar, aceptar o solicitar algo de valor para influir indebidamente en una decisión. Puede ser dinero, regalos, viajes, empleo para un familiar o favores. Las consecuencias pueden incluir **sanciones penales** para las personas y la empresa, según la ley de cada país.

**Pagos de facilitación** ("para agilizar un trámite"): muchas empresas los prohíben expresamente.

## Registros veraces

Alterar registros de calidad, de horas, de gastos, de inventario o de ventas es una falta grave, aunque "no se gane nada". Los registros son evidencia para clientes, auditores y autoridades.

## Consecuencias del incumplimiento

El código suele prever **medidas disciplinarias** proporcionales, que pueden llegar al despido, además de las consecuencias legales.`,
          example:
            "Un inspector municipal sugirió a un encargado de obra que podía \"acelerar\" la habilitación a cambio de un pago. El encargado no aceptó, informó a su jefe y al área de cumplimiento, y siguió el trámite regular. La empresa reforzó su política y capacitó a los encargados sobre cómo responder ante estos pedidos.",
          caseStudy:
            "Para cumplir con el indicador mensual, un supervisor de calidad pide a un operario que registre controles de temperatura que no se realizaron \"porque seguro estaban bien\". " +
            "Analice la situación con el código de conducta: qué normas se vulneran, qué riesgos implica y qué debería hacer el operario.",
          activity:
            "Lea el código de conducta de su empresa (o, si no existe, la tabla de temas) e identifique los tres temas más relevantes para su puesto. Anote una situación concreta de cada uno.",
        },
      ],
      quiz: [
        { prompt: "¿A quién aplica el código de conducta?", options: ["Solo a los operarios", "A todas las personas de la organización, incluidos directivos", "Solo a nuevos ingresos", "Solo a ventas"], correct: 1, explanation: "Aplica en todos los niveles." },
        { prompt: "Un soborno puede ser:", options: ["Solo dinero en efectivo", "Dinero, regalos, viajes, empleo para familiares o favores para influir indebidamente", "Un descuento comercial transparente", "Un salario"], correct: 1, explanation: "Cualquier cosa de valor con fin indebido." },
        { prompt: "Registrar controles que no se realizaron es:", options: ["Aceptable si todo estaba bien", "Una falsificación de registros y una falta grave", "Una mejora de eficiencia", "Un error menor"], correct: 1, explanation: "Los registros deben ser veraces." },
        { prompt: "Acordar precios con un competidor vulnera:", options: ["La competencia leal", "La seguridad", "Las redes sociales", "Nada"], correct: 0, explanation: "Es una práctica prohibida en muchos países." },
      ],
    },
    {
      title: "Conflictos de interés",
      summary:
        "Existe conflicto de interés cuando un interés personal puede influir, o parecer que influye, en una decisión de trabajo. No siempre es una falta: lo que corresponde " +
        "es declararlo a tiempo y abstenerse de decidir. Regalos e invitaciones deben respetar la política de la empresa.",
      lessons: [
        {
          title: "Declarar y abstenerse",
          minutes: 25,
          content: `## Definición

Un **conflicto de interés** aparece cuando un interés personal (económico, familiar, afectivo) puede **influir —o parecer que influye—** en el juicio o las decisiones que se toman en nombre de la empresa.

**Tener** un conflicto de interés no es una falta. **Ocultarlo** o decidir a pesar de él, sí.

## Situaciones frecuentes

- Un familiar es dueño o trabaja en un proveedor, cliente o competidor.
- Participación en la selección o evaluación de un familiar o pareja.
- Trabajos o negocios paralelos relacionados con la actividad de la empresa.
- Inversiones en proveedores o competidores.
- Uso de información interna para beneficio propio.
- Relación sentimental con alguien que se supervisa directamente.

## Qué hacer

1. **Declarar** el conflicto por escrito al jefe o al área designada, **antes** de participar en la decisión.
2. **Abstenerse** de intervenir en la decisión.
3. **Seguir** las indicaciones de la empresa (por ejemplo, transferir la tarea a otra persona).
4. **Actualizar** la declaración si cambian las circunstancias.

## Regalos e invitaciones

Criterios habituales en las políticas:
- **Valor moderado** y ocasional (muchas empresas fijan un monto máximo).
- **Nunca** dinero en efectivo o equivalentes (tarjetas de regalo).
- **Nunca** durante una licitación, negociación o decisión en curso con quien lo ofrece.
- **Registrar** y, si corresponde, informar.
- Ante la duda: **consultar** o rechazar con cortesía.

Frase útil: "Le agradezco mucho, pero la política de la empresa no me permite aceptarlo".`,
          example:
            "Una analista de compras descubrió que su cuñado era el nuevo gerente comercial de uno de los proveedores que participaban en una licitación. Lo declaró por escrito a su jefe, que asignó la evaluación de ofertas a otro analista. El proceso se completó sin cuestionamientos.",
          caseStudy:
            "Un proveedor de servicios de limpieza invita al jefe de administración y a su familia a pasar un fin de semana en un hotel, justo cuando se está por renovar el contrato. " +
            "Analice la situación aplicando los criterios sobre regalos e invitaciones y redacte la respuesta que debería dar el jefe.",
          activity:
            "Revise si tiene situaciones que podrían constituir un conflicto de interés en su trabajo. Si existe alguna, averigüe cómo declararla según el procedimiento de su empresa.",
        },
      ],
      quiz: [
        { prompt: "Tener un conflicto de interés:", options: ["Siempre es una falta grave", "No es una falta; ocultarlo o decidir a pesar de él sí lo es", "Es obligatorio", "No importa"], correct: 1, explanation: "Lo correcto es declararlo." },
        { prompt: "Ante un conflicto de interés, corresponde:", options: ["Decidir rápido para que no se note", "Declararlo y abstenerse de decidir", "Ocultarlo", "Pedir un regalo"], correct: 1, explanation: "Protege la transparencia de la decisión." },
        { prompt: "¿Qué regalo no se debería aceptar nunca?", options: ["Una lapicera institucional", "Dinero en efectivo o tarjetas de regalo", "Un calendario", "Una taza con logo"], correct: 1, explanation: "Son equivalentes a dinero." },
        { prompt: "Una invitación de un proveedor durante una licitación en curso:", options: ["Se acepta", "Se rechaza con cortesía según la política", "Se acepta en secreto", "Se negocia"], correct: 1, explanation: "Podría influir o parecer que influye en la decisión." },
      ],
    },
    {
      title: "Respeto, no discriminación y prevención del acoso",
      summary:
        "Todas las personas tienen derecho a trabajar en un ambiente de respeto, libre de discriminación, acoso y violencia. Reconocer estas conductas, no tolerarlas, " +
        "apoyar a quien las sufre y reportarlas son responsabilidades de todos, en especial de quienes conducen equipos.",
      lessons: [
        {
          title: "Un ambiente de respeto",
          minutes: 30,
          content: `## Discriminación

Trato desfavorable a una persona por motivos como sexo, edad, origen, discapacidad, religión, opinión, orientación sexual, estado civil, embarazo u otras condiciones protegidas, en la selección, el salario, la promoción, la asignación de tareas o el trato diario.

## Acoso laboral

Conductas **reiteradas** que humillan, intimidan, aíslan o desvalorizan a una persona: gritos, insultos, burlas, críticas públicas constantes, exclusión deliberada, asignación de tareas sin sentido, difundir rumores.

## Acoso sexual

Conductas de naturaleza sexual **no deseadas**: comentarios, chistes, insinuaciones, mensajes o imágenes, contacto físico, propuestas a cambio de beneficios laborales. Basta **una** situación grave para configurarlo, y lo que importa es que **no es deseado** por quien lo recibe.

## Marco internacional

El **Convenio 190 de la Organización Internacional del Trabajo** (2019) reconoce el derecho a un mundo del trabajo libre de violencia y acoso. Cada país establece sus propias leyes; consulte la normativa aplicable y la política de su empresa.

## Lo que no es acoso

Una **exigencia razonable** de desempeño, una retroalimentación de mejora dada con respeto o un desacuerdo profesional no son acoso. La diferencia está en el **respeto** y la **finalidad**.

## Qué hacer

| Si usted lo sufre | Si usted lo observa | Si usted lidera |
|---|---|---|
| Si es seguro, decir con claridad que la conducta no es aceptada | No reírse ni sumarse | Dar el ejemplo |
| Registrar fechas, hechos y testigos | Apoyar a la persona afectada | Intervenir de inmediato ante conductas inadecuadas |
| Reportar por los canales de la empresa | Reportar lo observado | Canalizar los reportes y proteger a quien denuncia |
| Buscar apoyo | | No minimizar ("es una broma") |

## Inclusión

Más allá de prevenir, se trata de **valorar la diversidad**: escuchar distintas opiniones, adaptar lo necesario para personas con discapacidad, usar un lenguaje respetuoso y garantizar igualdad de oportunidades.`,
          example:
            "En un depósito era habitual hacer bromas sobre el aspecto físico de una compañera. Un día, un operario dejó de reírse y dijo: \"Esto no está bien\". El supervisor intervino, habló con el equipo sobre el respeto y la conducta se detuvo. La compañera agradeció que alguien hubiera hablado.",
          caseStudy:
            "Una nueva analista recibe de un jefe de otra área mensajes personales fuera del horario laboral, con comentarios sobre su apariencia. Ella le pidió que no lo hiciera, pero continúan. Teme que denunciar afecte su período de prueba. " +
            "¿Qué opciones tiene? ¿Qué responsabilidades tienen su supervisor y RRHH si se enteran?",
          activity:
            "Averigüe cuál es la política de prevención del acoso de su empresa y a quién se reportan estas situaciones.",
        },
      ],
      quiz: [
        { prompt: "¿Qué caracteriza al acoso sexual?", options: ["Que sea deseado por ambas partes", "Conductas de naturaleza sexual no deseadas por quien las recibe", "Solo el contacto físico", "Solo cuando hay testigos"], correct: 1, explanation: "Lo determinante es que no es deseado." },
        { prompt: "Una retroalimentación de mejora dada con respeto:", options: ["Es acoso", "No es acoso", "Es discriminación", "Está prohibida"], correct: 1, explanation: "Es parte de la gestión del desempeño." },
        { prompt: "Si observa que se burlan reiteradamente de un compañero, debe:", options: ["Reírse para no quedar mal", "No sumarse, apoyar a la persona y reportar", "Ignorarlo", "Difundirlo"], correct: 1, explanation: "Todos tienen responsabilidad en el clima de respeto." },
        { prompt: "El Convenio 190 de la OIT trata sobre:", options: ["Jornada laboral", "Violencia y acoso en el mundo del trabajo", "Salario mínimo", "Vacaciones"], correct: 1, explanation: "Fue adoptado en 2019." },
      ],
    },
    {
      title: "Canales de denuncia",
      summary:
        "Los canales de denuncia permiten informar posibles faltas éticas o legales de forma segura, con confidencialidad y, cuando se prevé, anonimato. La organización " +
        "debe proteger a quien denuncia de buena fe contra represalias e investigar con objetividad.",
      lessons: [
        {
          title: "Reportar con seguridad",
          minutes: 25,
          content: `## Qué se puede reportar

- Fraudes, sobornos o corrupción.
- Acoso, discriminación o violencia.
- Falsificación de registros.
- Conflictos de interés no declarados.
- Incumplimientos graves de seguridad, calidad o medio ambiente.
- Uso indebido de bienes o información de la empresa.
- Represalias contra quien reportó.

## Canales habituales

- Jefe directo (si no está involucrado).
- RRHH o área de cumplimiento.
- Línea ética: teléfono, correo o formulario web, a veces gestionada por un tercero independiente.
- Buzón físico.

## Garantías

| Garantía | Significado |
|---|---|
| Confidencialidad | La identidad y la información se protegen |
| Anonimato (si el canal lo permite) | Se puede reportar sin identificarse |
| No represalias | No se puede sancionar, despedir ni perjudicar a quien reporta de buena fe |
| Objetividad | La investigación es imparcial y respeta el derecho a defensa del denunciado |

**Buena fe:** quien reporta cree razonablemente que lo informado es cierto, aunque luego no se confirme. Las denuncias **falsas y malintencionadas**, en cambio, pueden ser sancionadas.

## Cómo hacer un buen reporte

- Qué ocurrió, cuándo y dónde.
- Quiénes participaron o presenciaron.
- Evidencias disponibles (documentos, mensajes), **sin** obtenerlas de forma indebida.
- No investigar por su cuenta ni difundir el caso.

## Qué ocurre después

La organización evalúa el reporte, investiga si corresponde, adopta medidas y, cuando es posible, informa a quien reportó que el caso fue atendido. Las normas internacionales de referencia sobre sistemas de gestión de denuncias (por ejemplo, ISO 37002) promueven confianza, imparcialidad y protección.

## Hablar a tiempo

La mayoría de los fraudes y abusos se descubren gracias a **reportes de personas**. Hablar a tiempo protege a las víctimas, a los compañeros y a la organización.`,
          example:
            "Un auxiliar contable notó que se pagaban facturas de un proveedor que no figuraba en ninguna orden de compra. Reportó la situación por la línea ética. La investigación confirmó un fraude interno. El auxiliar fue protegido durante todo el proceso y la empresa reforzó sus controles de pago.",
          caseStudy:
            "Un operario observa que un supervisor retira materiales del depósito sin registrarlos y los carga en su vehículo particular. Teme represalias porque el supervisor tiene influencia en su evaluación. " +
            "¿Qué canales podría usar? ¿Qué información debería incluir? ¿Qué garantías debería ofrecerle la empresa?",
          activity:
            "Identifique los canales de denuncia disponibles en su empresa y anote cómo acceder a ellos. Si no existen, anote una propuesta para presentar a la dirección.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa reportar de buena fe?", options: ["Tener pruebas absolutas", "Creer razonablemente que lo informado es cierto", "Reportar solo con testigos", "Reportar anónimamente siempre"], correct: 1, explanation: "Está protegido aunque luego no se confirme." },
        { prompt: "La garantía de no represalias implica:", options: ["Que el denunciado no será investigado", "Que no se puede perjudicar a quien reporta de buena fe", "Que la denuncia es pública", "Que no hay investigación"], correct: 1, explanation: "Protege a quien habla." },
        { prompt: "Al reportar, lo recomendable es:", options: ["Investigar por su cuenta y difundir el caso", "Describir hechos, fechas y evidencias disponibles sin obtenerlas indebidamente", "Inventar datos para reforzar la denuncia", "Esperar a tener todo probado"], correct: 1, explanation: "La investigación corresponde a la organización." },
        { prompt: "Una denuncia falsa y malintencionada:", options: ["Está protegida", "Puede ser sancionada", "Es buena fe", "Es obligatoria"], correct: 1, explanation: "La protección es para la buena fe." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "\"Todos lo hacen\" es:", options: ["Una justificación válida", "Una racionalización frecuente antes de una mala decisión", "Un valor", "Una norma"], correct: 1, explanation: "Lo habitual no siempre es correcto." },
      { prompt: "Ante un dilema ético con dudas, conviene:", options: ["Decidir solo y rápido", "Consultar al jefe, cumplimiento o RRHH", "No hacer nada", "Preguntar en redes"], correct: 1, explanation: "Consultar es parte del método." },
      { prompt: "Un pago \"para agilizar un trámite\" a un funcionario público:", options: ["Siempre está permitido", "Muchas empresas lo prohíben y puede ser ilegal", "Es una buena práctica", "Es un regalo aceptable"], correct: 1, explanation: "Puede constituir soborno según la ley." },
      { prompt: "Los registros de calidad deben ser:", options: ["Completados aunque no se hagan los controles", "Exactos y veraces", "Opcionales", "Ajustados para cumplir indicadores"], correct: 1, explanation: "Son evidencia ante clientes y autoridades." },
      { prompt: "Si un familiar suyo participa en una licitación que usted evalúa:", options: ["Lo evalúa igual", "Lo declara y se abstiene de evaluar", "Lo favorece", "Lo descalifica sin decir nada"], correct: 1, explanation: "Es un conflicto de interés." },
      { prompt: "Rechazar un regalo con cortesía puede expresarse así:", options: ["\"No me alcanza\"", "\"Se lo agradezco, pero la política de la empresa no me permite aceptarlo\"", "\"Démelo después\"", "\"Mejor en efectivo\""], correct: 1, explanation: "Cuida la relación y cumple la política." },
      { prompt: "Las burlas reiteradas que humillan a una persona son:", options: ["Bromas aceptables", "Una forma de acoso laboral", "Retroalimentación", "Cultura del equipo"], correct: 1, explanation: "No deben tolerarse." },
      { prompt: "Un líder que recibe un reporte de acoso debe:", options: ["Minimizarlo", "Canalizarlo por los procedimientos y proteger a quien denuncia", "Comentarlo con el equipo", "Esperar a que se repita"], correct: 1, explanation: "Tiene responsabilidad especial." },
      { prompt: "La confidencialidad en los canales de denuncia significa:", options: ["Que todos conocerán la denuncia", "Que la identidad y la información se protegen", "Que no se investiga", "Que la denuncia se publica"], correct: 1, explanation: "Genera confianza para reportar." },
      { prompt: "¿Qué no debe hacer quien reporta?", options: ["Describir los hechos", "Investigar por su cuenta y difundir el caso", "Indicar testigos", "Usar el canal oficial"], correct: 1, explanation: "Puede perjudicar la investigación." },
      { prompt: "Usar información interna para comprar acciones de un proveedor es:", options: ["Una buena inversión", "Un conflicto de interés y uso indebido de información", "Permitido siempre", "Un beneficio laboral"], correct: 1, explanation: "Se usa información para beneficio propio." },
      { prompt: "La inclusión implica:", options: ["Tratar a todos exactamente igual sin considerar necesidades", "Valorar la diversidad y garantizar igualdad de oportunidades", "Evitar a quienes piensan distinto", "Solo cumplir la ley"], correct: 1, explanation: "Va más allá de prevenir la discriminación." },
    ],
  },
  resources: [
    { title: "Método de 7 pasos para dilemas éticos", description: "Con las pruebas de transparencia, familia y reciprocidad." },
    { title: "Formulario de declaración de conflicto de interés", description: "Modelo para adaptar por la empresa." },
    { title: "Modelo de política de regalos e invitaciones", description: "Criterios, montos de referencia y registro." },
    { title: "Guía de actuación ante acoso", description: "Qué hacer si lo sufre, lo observa o lidera." },
  ],
  references: [
    { title: "Convenio sobre la violencia y el acoso, 2019 (núm. 190)", publisher: "Organización Internacional del Trabajo (OIT)", year: 2019, url: "https://www.ilo.org/es/temas/violencia-y-acoso" },
    { title: "Líneas Directrices de la OCDE para Empresas Multinacionales sobre Conducta Empresarial Responsable", publisher: "Organización para la Cooperación y el Desarrollo Económicos (OCDE)", year: 2023 },
    { title: "Los Diez Principios del Pacto Mundial", publisher: "Pacto Mundial de las Naciones Unidas", url: "https://www.unglobalcompact.org/what-is-gc/mission/principles" },
    { title: "ISO 37002 — Sistemas de gestión de la denuncia de irregularidades: directrices (referencia general)", publisher: "International Organization for Standardization (ISO)", year: 2021 },
    { title: "ISO 37001 — Sistemas de gestión antisoborno (referencia general)", publisher: "International Organization for Standardization (ISO)" },
  ],
};

export default course;
