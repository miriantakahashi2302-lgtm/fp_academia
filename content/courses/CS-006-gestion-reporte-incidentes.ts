import type { Course } from "../types";

const course: Course = {
  code: "CS-006",
  academy: "CS",
  title: "Gestión y reporte de incidentes de seguridad",
  description:
    "Curso que prepara a los funcionarios y a los responsables de área para identificar incidentes de seguridad de la información, comunicarlos " +
    "por los canales correctos, tomar las acciones iniciales adecuadas, preservar evidencias y cumplir sus responsabilidades durante la respuesta.",
  audience: "Todos los funcionarios; con contenidos específicos para supervisores, jefaturas y puntos de contacto de seguridad de cada área.",
  level: "intermedio",
  durationMinutes: 140,
  objectives: [
    "Distinguir un evento, un incidente y una vulnerabilidad de seguridad.",
    "Identificar las señales de los incidentes más comunes en el puesto de trabajo.",
    "Reportar incidentes por el canal oficial con la información necesaria.",
    "Aplicar las acciones iniciales correctas y evitar las que agravan el daño.",
    "Preservar evidencias digitales y físicas.",
    "Describir los roles y responsabilidades en el ciclo de respuesta a incidentes.",
  ],
  prerequisites: ["CS-001 Ciberseguridad para todos los funcionarios."],
  competencies: ["Detección de incidentes", "Comunicación de crisis", "Respuesta inicial a incidentes"],
  passingScore: 75,
  certificateValidityMonths: 12,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Identificación de incidentes",
      summary:
        "Un incidente de seguridad es un evento que compromete o puede comprometer la confidencialidad, integridad o disponibilidad de la información. " +
        "Reconocer sus señales tempranas —en el equipo, en las cuentas, en el correo o en el entorno físico— permite reaccionar antes de que el daño crezca.",
      lessons: [
        {
          title: "¿Qué es un incidente de seguridad?",
          minutes: 25,
          content: `## Conceptos básicos

- **Evento:** cualquier suceso observable en un sistema o proceso (un inicio de sesión, una alerta del antivirus).
- **Incidente:** un evento o serie de eventos que **compromete o amenaza** la confidencialidad, integridad o disponibilidad de la información o de los sistemas, o que viola políticas de seguridad.
- **Vulnerabilidad:** una debilidad que podría ser aprovechada (un equipo sin actualizar, una puerta sin cerrar).

No hace falta que usted determine si algo "es" un incidente: **si tiene dudas, repórtelo**. El equipo responsable lo evaluará.

## Tipos de incidentes frecuentes

| Tipo | Ejemplos |
|---|---|
| Ingeniería social | Phishing exitoso, entrega de credenciales, fraude por suplantación |
| Malware | Infección, ransomware, comportamiento extraño del equipo |
| Acceso no autorizado | Inicios de sesión desconocidos, cuentas compartidas, cambios no realizados por usted |
| Fuga de información | Envío erróneo, publicación indebida, pérdida de documentos |
| Pérdida o robo | Computadoras, teléfonos, memorias, documentos |
| Indisponibilidad | Sistemas caídos por ataques o fallas |
| Físicos | Accesos indebidos a áreas restringidas, personas no identificadas |
| Uso indebido | Uso de sistemas fuera de su finalidad, violación de políticas |

## Señales de alerta en su puesto

- El equipo se vuelve **muy lento** de repente, aparecen ventanas o programas desconocidos.
- Archivos con **extensiones extrañas** o que no se pueden abrir; notas de rescate.
- **Notificaciones de inicio de sesión** o de cambio de contraseña que usted no realizó.
- Contactos que reciben **mensajes que usted no envió**.
- **Correos en "Enviados"** que no escribió o reglas de reenvío desconocidas.
- El antivirus fue **desactivado** sin su intervención.
- Personas desconocidas en áreas restringidas o pidiendo acceso.`,
          example:
            "Un asistente notó que varios clientes le respondían correos que él nunca había enviado. Lo reportó de inmediato: su cuenta había sido comprometida y el atacante tenía una regla que reenviaba los correos con facturas. Se cortó el acceso en menos de una hora.",
          activity:
            "Revise en su correo si existen reglas de reenvío o filtros que usted no configuró, y revise la actividad reciente de inicios de sesión si su servicio lo permite.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es un incidente de seguridad?", options: ["Cualquier inicio de sesión", "Un evento que compromete o amenaza la confidencialidad, integridad o disponibilidad", "Una actualización del sistema", "Un correo publicitario"], correct: 1, explanation: "No todo evento es un incidente, pero ante la duda se reporta." },
        { prompt: "Si no está seguro de que algo sea un incidente, debe:", options: ["Esperar a estar seguro", "Reportarlo para que lo evalúe el equipo responsable", "Investigarlo por su cuenta", "Ignorarlo"], correct: 1, explanation: "La evaluación corresponde a los responsables; la demora agrava los daños." },
        { prompt: "¿Cuál es una señal de cuenta comprometida?", options: ["Recibir un boletín interno", "Contactos que reciben mensajes que usted no envió", "Que el correo tenga carpetas", "Recibir publicidad"], correct: 1, explanation: "Indica que otra persona está usando su cuenta." },
        { prompt: "Un equipo sin actualizar es un ejemplo de:", options: ["Incidente", "Vulnerabilidad", "Evento normal sin riesgo", "Fuga de información"], correct: 1, explanation: "Es una debilidad que podría aprovecharse." },
      ],
    },
    {
      title: "Canales de comunicación y reporte",
      summary:
        "Los incidentes se reportan de inmediato por el canal oficial, con información clara sobre qué ocurrió, cuándo, qué sistemas o datos se afectan y qué " +
        "acciones se tomaron. Si el canal habitual puede estar comprometido, se usa un canal alternativo.",
      lessons: [
        {
          title: "Reportar bien y a tiempo",
          minutes: 20,
          content: `## Canales habituales

Cada empresa define los suyos. Los más comunes son:

- **Mesa de ayuda o soporte** (sistema de tickets, teléfono interno).
- **Correo o formulario de seguridad.**
- **Botón de reporte de phishing** en el correo.
- **Supervisor directo** como canal complementario.
- **Teléfono de emergencia** para incidentes graves fuera del horario.

> Si sospecha que su correo o su equipo están comprometidos, **reporte por teléfono o en persona**, no desde el canal posiblemente afectado.

## Información que debe incluir el reporte

1. **Quién** reporta y cómo contactarlo.
2. **Qué** pasó: descripción breve y objetiva.
3. **Cuándo** se detectó y, si se sabe, cuándo comenzó.
4. **Dónde:** equipo, sistema, ubicación, cuentas involucradas.
5. **Qué información** podría estar afectada (datos de clientes, financieros, etc.).
6. **Qué hizo** usted hasta ahora.

## Qué no hacer al comunicar

- No difundir el incidente en grupos de chat ni redes sociales.
- No comunicarse con medios, clientes o autoridades por iniciativa propia: la comunicación externa la hacen los responsables designados.
- No especular ni culpar a personas.
- No minimizar ("seguro no es nada") ni demorar el reporte por vergüenza.

## Plazos

La rapidez es crítica. Además, según la normativa de cada país y los contratos, la empresa puede tener **plazos legales** para notificar ciertos incidentes a autoridades o personas afectadas. Un reporte tardío puede impedir cumplirlos.`,
          example:
            "Una cajera notó que un técnico \"de mantenimiento\" sin identificación quería conectar un dispositivo a la computadora de caja. No lo permitió, llamó a su supervisor y reportó a seguridad. Se confirmó que no había ningún mantenimiento programado.",
          caseStudy:
            "Un jefe de área detecta que su computadora muestra una nota pidiendo un rescate en criptomonedas. Su primera idea es enviar un correo a todo el personal avisando. " +
            "¿Es correcto? ¿Qué canal y qué información debería usar para reportar?",
          activity:
            "Complete la ficha de contactos de seguridad de su empresa: canal principal, canal alternativo y teléfono de emergencia.",
        },
      ],
      quiz: [
        { prompt: "Sospecha que su correo está comprometido. ¿Cómo reporta?", options: ["Por ese mismo correo", "Por teléfono o en persona", "Por redes sociales", "No reporta"], correct: 1, explanation: "El canal afectado puede estar bajo control del atacante." },
        { prompt: "¿Qué datos debe incluir un reporte?", options: ["Solo su nombre", "Qué, cuándo, dónde, información afectada y acciones realizadas", "Solo una captura de pantalla", "Su opinión sobre el culpable"], correct: 1, explanation: "Permite evaluar y priorizar la respuesta." },
        { prompt: "¿Quién comunica un incidente a clientes o medios?", options: ["Cualquier funcionario", "Los responsables designados por la empresa", "El primero que lo detecta", "Nadie nunca"], correct: 1, explanation: "La comunicación externa debe ser coordinada." },
        { prompt: "¿Por qué la demora en reportar puede tener consecuencias legales?", options: ["No tiene consecuencias", "Puede impedir cumplir plazos de notificación exigidos", "Porque la ley prohíbe reportar", "Porque se pierde la garantía del equipo"], correct: 1, explanation: "Algunas normativas y contratos fijan plazos de notificación." },
      ],
    },
    {
      title: "Acciones iniciales y preservación de evidencias",
      summary:
        "Las acciones iniciales buscan contener el daño sin destruir evidencias: desconectar de la red si el procedimiento lo indica, no apagar ni borrar, " +
        "no intentar \"arreglar\" por cuenta propia, anotar lo observado y seguir las instrucciones del equipo responsable.",
      lessons: [
        {
          title: "Qué hacer y qué no hacer",
          minutes: 25,
          content: `## Acciones iniciales recomendadas

| Situación | Acción inicial |
|---|---|
| Equipo con posible malware o ransomware | Desconectar de la red (cable y Wi-Fi) si el procedimiento lo indica; **no apagar**; reportar |
| Credenciales entregadas en un sitio falso | Reportar y cambiar la contraseña desde un equipo seguro según indicaciones |
| Pérdida o robo de dispositivo | Reportar de inmediato para bloqueo y borrado remoto |
| Envío erróneo de información | Reportar; no reenviar más; según indicaciones, pedir eliminación al receptor |
| Persona no autorizada en un área | Avisar a seguridad física; no confrontar si hay riesgo |

## Lo que NO debe hacer

- **Apagar o reiniciar** el equipo sin instrucciones (se pierde información en memoria útil para la investigación).
- **Borrar** correos, archivos, mensajes o registros.
- **Ejecutar herramientas** de limpieza o "antivirus milagrosos" descargados.
- **Pagar** rescates o negociar con atacantes.
- **Investigar** por su cuenta, acceder a otros sistemas o "probar" el enlace malicioso.
- **Reinstalar** el sistema.

## Preservación de evidencias

La evidencia permite entender qué ocurrió, reparar correctamente, cumplir obligaciones legales y, si corresponde, presentar denuncias.

- **Conserve** los mensajes originales (correo con encabezados, mensajes de chat, SMS).
- **Anote** de inmediato: hora, lo que vio, mensajes en pantalla, acciones realizadas. Una **foto de la pantalla con el teléfono** puede ser útil.
- **No manipule** el equipo más de lo indicado.
- **Entregue** dispositivos y documentos al responsable, registrando quién los recibe (cadena de custodia).
- En incidentes físicos, **no altere** el lugar.

## Cadena de custodia

Es el registro de **quién tuvo una evidencia, cuándo y qué hizo con ella**. Garantiza que no fue alterada y puede ser necesaria si el caso llega a instancias legales.`,
          example:
            "En una distribuidora, el antivirus alertó de un archivo malicioso. El empleado no apagó la computadora: desconectó el cable de red, sacó una foto de la alerta, anotó la hora y llamó a soporte. El análisis permitió identificar el correo de origen y bloquearlo para toda la empresa.",
          caseStudy:
            "Un analista ve que sus archivos tienen la extensión \".locked\" y hay una nota de rescate. Un compañero le sugiere reiniciar la computadora y restaurar una copia de seguridad que tiene en un disco externo personal. " +
            "Evalúe la sugerencia y describa la secuencia correcta de acciones.",
          activity:
            "Redacte, en una tarjeta, las cinco acciones que debe hacer y las cinco que debe evitar ante un incidente en su equipo, y colóquela cerca de su puesto.",
        },
      ],
      quiz: [
        { prompt: "Ante un posible ransomware, ¿qué conviene evitar?", options: ["Reportar", "Apagar el equipo sin instrucciones", "Anotar la hora", "Desconectar de la red según el procedimiento"], correct: 1, explanation: "Apagar puede destruir información útil para la investigación." },
        { prompt: "¿Qué es la cadena de custodia?", options: ["Una cadena física para el equipo", "El registro de quién tuvo una evidencia, cuándo y qué hizo con ella", "Un tipo de contraseña", "Una red de seguridad"], correct: 1, explanation: "Garantiza la integridad de la evidencia." },
        { prompt: "¿Por qué no borrar el correo malicioso tras reportarlo, salvo indicación?", options: ["Porque ocupa espacio", "Porque es evidencia útil para la investigación", "Porque es obligatorio guardarlo siempre", "Por costumbre"], correct: 1, explanation: "Sus encabezados permiten rastrear el origen y bloquear otros envíos." },
        { prompt: "¿Debe pagarse un rescate?", options: ["Sí, siempre", "No; la decisión y la respuesta corresponden a los responsables, y pagar no garantiza nada", "Sí, si es poco dinero", "Sí, si el atacante lo pide amablemente"], correct: 1, explanation: "Los funcionarios nunca negocian ni pagan; la empresa decide con asesoramiento." },
      ],
    },
    {
      title: "Responsabilidades y ciclo de respuesta",
      summary:
        "La respuesta a incidentes sigue un ciclo: preparación, detección y análisis, contención, erradicación y recuperación, y lecciones aprendidas. " +
        "Cada rol —funcionario, supervisor, equipo de respuesta, dirección— tiene responsabilidades claras que se ejercitan antes de que ocurra un incidente real.",
      lessons: [
        {
          title: "Quién hace qué",
          minutes: 25,
          content: `## El ciclo de respuesta

Los marcos de referencia internacionales describen fases similares:

1. **Preparación:** políticas, equipo de respuesta, contactos, herramientas, capacitación y simulacros.
2. **Detección y análisis:** recibir reportes y alertas, confirmar el incidente, evaluar su alcance y prioridad.
3. **Contención:** limitar el daño (aislar equipos, bloquear cuentas o remitentes).
4. **Erradicación y recuperación:** eliminar la causa, restaurar sistemas y datos, verificar el funcionamiento normal.
5. **Lecciones aprendidas:** analizar qué pasó y mejorar controles y procedimientos.

## Responsabilidades por rol

| Rol | Responsabilidades |
|---|---|
| Funcionario | Detectar, reportar de inmediato, tomar acciones iniciales, preservar evidencias, colaborar y mantener reserva |
| Supervisor o jefatura | Facilitar el reporte, apoyar la continuidad del área, no castigar reportes de buena fe, comunicar instrucciones |
| Equipo de respuesta (interno o externo) | Analizar, contener, erradicar, recuperar, documentar |
| Dirección | Decidir sobre impactos de negocio, recursos, comunicación externa y obligaciones legales |
| Legal y protección de datos | Evaluar obligaciones de notificación y aspectos contractuales |
| Comunicación | Mensajes internos y externos coordinados |

## Clasificación de la severidad

Es habitual clasificar los incidentes (por ejemplo, **bajo, medio, alto, crítico**) según:
- Cantidad de personas o sistemas afectados.
- Tipo de información comprometida.
- Impacto en la operación y en los clientes.
- Implicancias legales o reputacionales.

## Simulacros

Un plan que nunca se probó suele fallar el día que se necesita. Los **ejercicios de mesa** (discutir un escenario) y los simulacros ayudan a que cada persona sepa qué hacer.

## Cultura de reporte

Los funcionarios reportan más y antes cuando saben que **no serán castigados por un error cometido de buena fe**. Las sanciones se reservan para ocultamientos, negligencia grave o mala fe.`,
          example:
            "Una empresa de logística realiza cada seis meses un ejercicio de mesa: se plantea un escenario (por ejemplo, ransomware en el sistema de despacho) y cada área explica qué haría. En el último ejercicio descubrieron que nadie tenía el teléfono del proveedor de respaldo, y lo corrigieron.",
          caseStudy:
            "Después de un incidente de fuga de datos, la gerencia decide sancionar a la funcionaria que lo reportó porque había enviado el archivo por error. En los meses siguientes, los reportes de incidentes caen a cero. " +
            "Analice la situación y proponga cómo debería manejarse.",
          activity:
            "Identifique quiénes cumplen en su empresa los roles de la tabla de responsabilidades. Si algún rol no está definido, anótelo como una mejora a proponer.",
        },
      ],
      quiz: [
        { prompt: "¿Qué fase busca limitar el daño, por ejemplo aislando equipos?", options: ["Preparación", "Contención", "Lecciones aprendidas", "Detección"], correct: 1, explanation: "La contención evita que el incidente se propague." },
        { prompt: "¿Para qué sirve la fase de lecciones aprendidas?", options: ["Para buscar culpables", "Para mejorar controles y procedimientos", "Para cerrar el caso sin registro", "Para comprar equipos"], correct: 1, explanation: "Evita que el incidente se repita." },
        { prompt: "¿Qué favorece una cultura de reporte?", options: ["Sancionar todo error", "No castigar reportes de buena fe", "Ocultar incidentes", "Reportar solo lo grave"], correct: 1, explanation: "Las personas reportan antes si no temen represalias." },
        { prompt: "¿Qué es un ejercicio de mesa?", options: ["Una reunión social", "La discusión de un escenario de incidente para practicar la respuesta", "Un inventario de muebles", "Una auditoría contable"], correct: 1, explanation: "Permite detectar fallas del plan antes de un incidente real." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Cuál es un ejemplo de incidente de seguridad?", options: ["Instalar una actualización aprobada", "Pérdida de una computadora con información de clientes", "Cambiar el fondo de pantalla", "Recibir un boletín interno"], correct: 1, explanation: "Compromete la confidencialidad de la información." },
      { prompt: "Recibe una notificación de cambio de contraseña que no realizó. ¿Qué hace?", options: ["La ignora", "Reporta de inmediato por un canal seguro", "Espera unos días", "Responde el correo de notificación"], correct: 1, explanation: "Puede indicar que su cuenta fue tomada." },
      { prompt: "¿Qué acción inicial es adecuada ante un equipo infectado, si el procedimiento lo indica?", options: ["Reinstalar el sistema", "Desconectarlo de la red sin apagarlo", "Formatear el disco", "Prestarlo a soporte de un amigo"], correct: 1, explanation: "Contiene la propagación preservando evidencias." },
      { prompt: "¿Qué información es útil anotar al detectar un incidente?", options: ["Hora, lo observado y las acciones realizadas", "Solo su nombre", "El clima", "Nada"], correct: 0, explanation: "Ayuda a reconstruir lo ocurrido." },
      { prompt: "¿Por qué no investigar un incidente por su cuenta?", options: ["Porque está prohibido usar la computadora", "Porque puede alterar evidencias o agravar el daño", "Porque es aburrido", "No hay problema en hacerlo"], correct: 1, explanation: "La investigación corresponde al equipo responsable." },
      { prompt: "¿Qué fase incluye simulacros y capacitación?", options: ["Preparación", "Contención", "Erradicación", "Recuperación"], correct: 0, explanation: "Prepara a la organización antes de un incidente." },
      { prompt: "Un desconocido sin identificación quiere conectar un dispositivo a un equipo. ¿Qué hace?", options: ["Se lo permite", "No lo permite y avisa a su supervisor o a seguridad", "Le presta su usuario", "Lo deja solo con el equipo"], correct: 1, explanation: "Puede ser un intento de acceso físico malicioso." },
      { prompt: "¿Quién decide la comunicación externa de un incidente?", options: ["El funcionario que lo detectó", "La dirección con los responsables designados", "Los clientes", "El atacante"], correct: 1, explanation: "Debe ser coordinada y considerar obligaciones legales." },
      { prompt: "¿Qué criterio se usa para clasificar la severidad?", options: ["El color del equipo", "Impacto en operación, información comprometida y personas afectadas", "La hora del día", "El nombre del sistema"], correct: 1, explanation: "Permite priorizar la respuesta." },
      { prompt: "¿Qué no se debe hacer con un mensaje de rescate?", options: ["Fotografiarlo", "Negociar o pagar por iniciativa propia", "Reportarlo", "Anotar la hora"], correct: 1, explanation: "Las decisiones corresponden a la empresa con asesoramiento." },
      { prompt: "¿Qué rol tiene el supervisor ante un incidente?", options: ["Castigar al que reporta", "Facilitar el reporte, apoyar la continuidad y comunicar instrucciones", "Ocultar el incidente", "Investigar técnicamente"], correct: 1, explanation: "Es un facilitador clave de la respuesta." },
      { prompt: "Una vulnerabilidad es:", options: ["Un incidente ya ocurrido", "Una debilidad que podría ser aprovechada", "Un antivirus", "Un tipo de reporte"], correct: 1, explanation: "Corregirla previene incidentes." },
    ],
  },
  resources: [
    { title: "Formulario de reporte de incidentes", description: "Campos mínimos: quién, qué, cuándo, dónde, información afectada y acciones." },
    { title: "Tarjeta de acciones iniciales", description: "Qué hacer y qué evitar, para tener junto al puesto de trabajo." },
    { title: "Guía para un ejercicio de mesa", description: "Escenario, preguntas y registro de mejoras." },
    { title: "Registro de cadena de custodia", description: "Plantilla para documentar entrega de evidencias." },
  ],
  references: [
    { title: "NIST Special Publication 800-61: Computer Security Incident Handling Guide (y su revisión vigente)", publisher: "National Institute of Standards and Technology (NIST, EE. UU.)" },
    { title: "ISO/IEC 27035 — Gestión de incidentes de seguridad de la información (referencia general)", publisher: "International Organization for Standardization (ISO) / IEC" },
    { title: "Report a Cyber Issue / Incident Response resources", publisher: "Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)", url: "https://www.cisa.gov/report" },
  ],
};

export default course;
