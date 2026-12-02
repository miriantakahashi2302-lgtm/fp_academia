import type { Course } from "../types";

const course: Course = {
  code: "CS-005",
  academy: "CS",
  title: "Prevención de fraudes digitales empresariales",
  description:
    "Curso orientado a las áreas que autorizan, ejecutan o registran pagos. Explica las modalidades de fraude financiero más frecuentes " +
    "—suplantación de proveedores, fraude del CEO, facturas falsas, compromiso de correo empresarial— y cómo diseñar y aplicar protocolos de verificación que las detengan.",
  audience: "Finanzas, tesorería, contabilidad, compras, cuentas por pagar, gerencias, asistentes de dirección y administración.",
  level: "intermedio",
  durationMinutes: 150,
  objectives: [
    "Describir las modalidades de fraude financiero digital que afectan a las empresas.",
    "Detectar señales de suplantación de proveedores, clientes y directivos.",
    "Aplicar la verificación por canal independiente ante cambios de datos bancarios e instrucciones de pago.",
    "Diseñar un protocolo de prevención con segregación de funciones y doble autorización.",
    "Actuar correctamente ante un pago fraudulento ya realizado.",
  ],
  prerequisites: ["CS-001 Ciberseguridad para todos los funcionarios.", "Recomendado: CS-002 Prevención de phishing e ingeniería social."],
  competencies: ["Control interno de pagos", "Verificación de instrucciones", "Respuesta ante fraudes"],
  passingScore: 75,
  certificateValidityMonths: 12,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Panorama de los fraudes financieros digitales",
      summary:
        "Los fraudes financieros digitales combinan ingeniería social con el compromiso o la imitación de cuentas de correo. Su objetivo es desviar pagos " +
        "legítimos o provocar pagos falsos. Son difíciles de revertir, por lo que la prevención y la reacción inmediata son decisivas.",
      lessons: [
        {
          title: "Modalidades más frecuentes",
          minutes: 25,
          content: `## Compromiso de correo empresarial (BEC)

El delincuente obtiene acceso a una cuenta de correo real (de la empresa, de un proveedor o de un cliente) o crea una muy parecida. Observa las conversaciones durante días o semanas y **interviene en el momento justo**, por ejemplo cuando hay una factura por pagar.

## Modalidades habituales

| Modalidad | Cómo funciona |
|---|---|
| Suplantación de proveedor | "Cambiamos de banco, pague la próxima factura a esta nueva cuenta" |
| Fraude del CEO o del director | Un falso directivo ordena una transferencia urgente y confidencial |
| Factura falsa o alterada | Se envía una factura con datos bancarios modificados o por un servicio inexistente |
| Suplantación de cliente | Un falso cliente pide devoluciones o cambios de destino de mercadería |
| Falso abogado o asesor | Pagos urgentes vinculados a supuestas operaciones legales o adquisiciones |
| Desvío de nómina | Un falso funcionario pide cambiar la cuenta donde cobra su salario |

## Por qué funcionan

- Usan **información real**: nombres, montos, números de factura, estilo de redacción.
- Llegan en momentos de **presión**: cierres de mes, viajes de directivos, feriados.
- Explotan la **cultura de obediencia** y el temor a demorar un pago importante.
- Una vez transferido, el dinero suele moverse rápidamente entre cuentas, lo que dificulta recuperarlo.

> Ningún control tecnológico reemplaza un procedimiento de verificación cumplido sin excepciones.`,
          example:
            "Una importadora pagaba mensualmente a un proveedor del exterior. El correo del proveedor fue comprometido y la empresa recibió, desde la dirección real, una factura correcta con una nota: \"por auditoría, use esta nueva cuenta\". " +
            "Como el procedimiento interno exigía verificar cambios bancarios por teléfono con el contacto registrado, el fraude se detectó antes de pagar.",
          activity:
            "Haga una lista de los momentos del año en que su área está bajo mayor presión (cierres, vacaciones, viajes). Son los momentos de mayor riesgo de fraude.",
        },
      ],
      quiz: [
        { prompt: "¿Qué caracteriza al compromiso de correo empresarial (BEC)?", options: ["Un virus que borra archivos", "El uso de cuentas de correo reales o imitadas para desviar pagos", "Un fallo de Internet", "Un error contable"], correct: 1, explanation: "El atacante interviene en conversaciones reales para desviar o provocar pagos." },
        { prompt: "Un correo desde la dirección real del proveedor informa un cambio de cuenta. ¿Es confiable?", options: ["Sí, la dirección es real", "No necesariamente: la cuenta pudo ser comprometida", "Sí, si incluye logo", "Sí, si el monto es bajo"], correct: 1, explanation: "Aunque el remitente sea real, el cambio debe verificarse por otro canal." },
        { prompt: "¿Cuándo aumenta el riesgo de fraude?", options: ["En momentos de presión como cierres o viajes de directivos", "Solo los lunes", "Nunca cambia", "Solo con montos pequeños"], correct: 0, explanation: "Los atacantes aprovechan la prisa y la ausencia de quienes podrían verificar." },
      ],
    },
    {
      title: "Señales de alerta en instrucciones de pago",
      summary:
        "Las instrucciones fraudulentas suelen presentar cambios de datos bancarios, urgencia, confidencialidad, canales inusuales, países o bancos " +
        "nuevos y presión para saltar controles. Detectarlas exige comparar cada pedido con el historial y el procedimiento establecido.",
      lessons: [
        {
          title: "Lista de verificación de señales",
          minutes: 25,
          content: `## Señales en el pedido

- **Cambio de cuenta bancaria**, de banco o de país del beneficiario.
- Cuenta a nombre de una persona o empresa **distinta** del proveedor.
- **Urgencia** inusual o amenaza de consecuencias ("perderemos el contrato").
- Pedido de **confidencialidad** o de no consultar con nadie.
- Instrucción de **saltar** el sistema de compras o el circuito de aprobación.
- Montos ligeramente distintos o pagos fraccionados para evitar límites de aprobación.
- El directivo "no puede atender llamadas" y solo se comunica por correo o mensaje.

## Señales en el canal

- Dominio parecido al real (una letra cambiada, otro sufijo).
- Respuesta a una dirección distinta del remitente (campo "Responder a").
- Cambio de idioma, de firma o de forma de redactar.
- Nuevos participantes en la conversación sin presentación.
- Documentos en formatos editables cuando habitualmente llegan en PDF, o PDF con datos que no coinciden con facturas anteriores.

## Comparar con el historial

Antes de procesar, compare con las **facturas y pagos anteriores** del mismo proveedor: banco, cuenta, titular, montos, periodicidad y persona de contacto. Cualquier diferencia exige verificación.

## Datos maestros de proveedores

La mayoría de los desvíos se producen al **modificar el registro del proveedor** en el sistema. Por eso:
- Los cambios en datos maestros deben hacerse por personas distintas de quienes pagan.
- Todo cambio debe quedar registrado con el respaldo de la verificación realizada.`,
          example:
            "Una analista de cuentas por pagar notó que una factura de un proveedor local indicaba un banco del extranjero. Al comparar con las 12 facturas anteriores, todas eran de un banco local. La verificación telefónica confirmó el intento de fraude.",
          caseStudy:
            "Un viernes a las 17:30, tesorería recibe un correo del gerente general (que está de viaje): \"Necesito que hoy se transfieran USD 38.000 a este estudio jurídico por una operación confidencial. No lo comente. Confirme por este medio cuando esté hecho\". " +
            "Identifique todas las señales de alerta y redacte la respuesta que debería dar tesorería.",
          activity:
            "Revise el registro de un proveedor de su empresa y anote qué datos deberían verificarse ante cualquier pedido de cambio.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál de estas es una señal de alerta en una instrucción de pago?", options: ["El pago coincide con la orden de compra", "La cuenta destino está a nombre de un tercero distinto del proveedor", "La factura llega en la fecha habitual", "El contacto es el de siempre por teléfono"], correct: 1, explanation: "El titular de la cuenta debe coincidir con el proveedor." },
        { prompt: "¿Qué revisar en el campo \"Responder a\" de un correo?", options: ["Que exista", "Que no dirija la respuesta a una dirección distinta del remitente", "El tamaño de letra", "Nada"], correct: 1, explanation: "Los atacantes desvían las respuestas a direcciones que controlan." },
        { prompt: "¿Por qué los cambios en datos maestros de proveedores deben hacerlos personas distintas de quienes pagan?", options: ["Por comodidad", "Para aplicar segregación de funciones y evitar que un solo error o fraude prospere", "Porque lo exige el banco", "No es necesario"], correct: 1, explanation: "La segregación de funciones obliga a que al menos dos personas intervengan." },
        { prompt: "Un pago dividido en varios montos menores puede indicar:", options: ["Eficiencia", "Un intento de evitar límites de aprobación", "Una promoción", "Un pago anticipado"], correct: 1, explanation: "Fraccionar pagos es una técnica para eludir controles." },
      ],
    },
    {
      title: "Verificación de instrucciones y protocolos de prevención",
      summary:
        "La defensa más eficaz es un protocolo escrito: verificación por canal independiente con contactos registrados de antemano, doble autorización, " +
        "segregación de funciones, límites por monto y registro de cada verificación. El protocolo se cumple sin excepciones, incluso ante pedidos de directivos.",
      lessons: [
        {
          title: "Verificar sin excepciones",
          minutes: 20,
          content: `## Verificación por canal independiente (devolución de llamada)

1. **No use** los datos de contacto que vienen en el pedido.
2. Llame al **contacto registrado previamente** en el sistema o en el contrato.
3. Pregunte de forma abierta: *"¿Ustedes solicitaron un cambio de cuenta?"* en lugar de *"¿Me confirma que cambiaron a la cuenta terminada en 123?"*.
4. **Registre** fecha, hora, persona contactada y resultado.
5. Si no logra confirmar, **no procese** el cambio ni el pago.

## Cuándo verificar obligatoriamente

- Alta de un nuevo beneficiario.
- Cambio de datos bancarios de proveedores, clientes o funcionarios.
- Pagos urgentes fuera del calendario.
- Instrucciones de directivos recibidas por correo o mensajería.
- Pagos al exterior o en monedas inusuales.

## Directivos: autorizar la verificación

La dirección debe **declarar por escrito** que ningún pedido suyo exime del procedimiento y que verificar nunca será considerado una falta de confianza. Esto protege al personal frente a la presión del "jefe apurado".`,
          example:
            "Una empresa de servicios estableció una regla: \"Ningún cambio bancario se aplica sin llamada de verificación registrada en el sistema\". Cuando un falso proveedor insistió por correo durante tres días, el sistema simplemente no permitió el cambio sin el registro de verificación.",
          activity:
            "Redacte el guion de una llamada de verificación para su área, con preguntas abiertas y los datos que deben registrarse.",
        },
        {
          title: "Diseño del protocolo de prevención",
          minutes: 20,
          content: `## Componentes de un protocolo eficaz

1. **Segregación de funciones:** quien registra proveedores no aprueba pagos; quien aprueba no ejecuta.
2. **Doble autorización** en la banca electrónica, con montos escalonados.
3. **Límites por monto** y aprobaciones adicionales para pagos al exterior o urgentes.
4. **Contactos de verificación registrados** al dar de alta a cada proveedor.
5. **Calendario de pagos**: los pagos fuera de calendario requieren justificación y verificación.
6. **Registro** de todas las verificaciones y aprobaciones.
7. **Protección de cuentas de correo**: autenticación multifactor obligatoria, alertas de reglas de reenvío sospechosas.
8. **Comunicación a proveedores**: informarles que la empresa nunca solicita cambios bancarios solo por correo.
9. **Capacitación periódica** y simulaciones.
10. **Revisión periódica** del cumplimiento por auditoría interna.

## Indicadores

- Porcentaje de cambios bancarios con verificación registrada (meta: 100%).
- Intentos de fraude detectados y reportados.
- Excepciones al protocolo (meta: 0) y su justificación.`,
          caseStudy:
            "En una empresa mediana, una sola persona de administración registra proveedores, carga pagos en la banca electrónica y los aprueba con un token propio. " +
            "Identifique los riesgos y proponga un rediseño del circuito con al menos cuatro controles, considerando que el área tiene solo tres personas.",
          activity:
            "Evalúe el circuito de pagos de su empresa con los diez componentes del protocolo e indique cuáles se cumplen, cuáles parcialmente y cuáles no.",
        },
      ],
      quiz: [
        { prompt: "En una llamada de verificación, ¿qué pregunta es mejor?", options: ["\"¿Me confirma la cuenta terminada en 123?\"", "\"¿Ustedes solicitaron algún cambio de cuenta?\"", "\"¿Está todo bien?\"", "\"¿Puedo pagar ya?\""], correct: 1, explanation: "Las preguntas abiertas evitan sugerir la respuesta que el estafador espera." },
        { prompt: "¿Qué número debe usarse para verificar un cambio bancario?", options: ["El que aparece en el correo del pedido", "El registrado previamente en el sistema o contrato", "El de la firma del correo", "Cualquiera encontrado en Internet"], correct: 1, explanation: "Los datos del pedido pueden estar controlados por el atacante." },
        { prompt: "¿Qué es la segregación de funciones?", options: ["Que una persona haga todo para mayor eficiencia", "Distribuir registro, aprobación y ejecución entre distintas personas", "Separar oficinas", "Tercerizar la contabilidad"], correct: 1, explanation: "Reduce la posibilidad de que un error o fraude pase sin ser detectado." },
        { prompt: "Un directivo exige saltar la verificación por urgencia. Según un buen protocolo:", options: ["Se paga sin verificar", "La verificación se mantiene; la dirección ya autorizó verificar siempre", "Se paga la mitad", "Se posterga sin avisar"], correct: 1, explanation: "El protocolo no admite excepciones, y la dirección debe respaldarlo por escrito." },
      ],
    },
    {
      title: "Respuesta ante un fraude consumado",
      summary:
        "Si se realizó un pago fraudulento, cada minuto cuenta: avisar de inmediato al banco para intentar detener la transferencia, informar a la dirección y a seguridad, " +
        "preservar evidencias, presentar la denuncia ante las autoridades competentes y revisar qué control falló.",
      lessons: [
        {
          title: "Las primeras horas",
          minutes: 20,
          content: `## Acciones inmediatas

1. **Contacte al banco** de la empresa por el canal de emergencias o a su ejecutivo de cuenta. Solicite intentar detener o recuperar la transferencia y que el banco contacte a la entidad receptora.
2. **Informe** a su jefe, a la gerencia financiera y al área de seguridad o tecnología.
3. **No borre nada:** conserve correos (con encabezados), mensajes, comprobantes, registros de llamadas.
4. **Proteja cuentas:** si se sospecha compromiso del correo, cambio de contraseñas, revisión de reglas de reenvío y de accesos, según indique el área técnica.
5. **Avise al proveedor o cliente suplantado** por un canal seguro: pueden estar afectados otros clientes.
6. **Denuncie** ante las autoridades competentes de su país (policía especializada en delitos informáticos o fiscalía) con las evidencias reunidas.

## Después del incidente

- Análisis de causa: ¿qué control falló o no existía?
- Acciones correctivas y actualización del protocolo.
- Comunicación interna, sin buscar culpables, para que el aprendizaje llegue a todos.
- Evaluación de obligaciones de notificación (por ejemplo, si se expusieron datos personales), con asesoramiento legal.

> Ocultar un pago fraudulento por vergüenza es el peor error posible: reduce casi a cero la posibilidad de recuperar el dinero.`,
          example:
            "Una distribuidora detectó a las dos horas que había pagado a una cuenta fraudulenta. Llamó de inmediato al banco, que contactó a la entidad receptora: se logró congelar parte de los fondos antes de que fueran retirados.",
          caseStudy:
            "Contabilidad descubre en la conciliación mensual que un pago de hace 20 días se hizo a una cuenta que no es del proveedor. Nadie lo había notado. " +
            "Describa las acciones a seguir ahora y qué controles habrían permitido detectarlo antes.",
          activity:
            "Obtenga y registre el contacto de emergencias de los bancos con los que opera su empresa, y verifique quién está autorizado a solicitar la detención de una transferencia.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es la primera acción tras detectar un pago fraudulento?", options: ["Esperar la conciliación del mes", "Contactar de inmediato al banco", "Borrar los correos", "Enviar un reclamo al estafador"], correct: 1, explanation: "La rapidez aumenta la posibilidad de detener los fondos." },
        { prompt: "¿Qué hacer con los correos del fraude?", options: ["Borrarlos", "Conservarlos como evidencia, con sus encabezados", "Reenviarlos a todos", "Imprimirlos y destruir el original"], correct: 1, explanation: "Las evidencias son necesarias para el banco, la denuncia y el análisis técnico." },
        { prompt: "¿Por qué avisar al proveedor suplantado?", options: ["No es necesario", "Porque su correo puede estar comprometido y afectar a otros clientes", "Para cobrarle el dinero", "Para cambiar de proveedor"], correct: 1, explanation: "El compromiso puede estar del lado del proveedor." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué control detiene con mayor eficacia la suplantación de proveedores?", options: ["Un antivirus", "La verificación por canal independiente con el contacto registrado", "Pagar más rápido", "Cambiar la contraseña cada semana"], correct: 1, explanation: "La llamada al contacto registrado detecta pedidos falsos aunque el correo parezca real." },
      { prompt: "El fraude del CEO se caracteriza por:", options: ["Un falso directivo que ordena un pago urgente y confidencial", "Una auditoría externa", "Un aumento salarial", "Un error del banco"], correct: 0, explanation: "Explota la autoridad, la urgencia y la confidencialidad." },
      { prompt: "Un funcionario pide por correo cambiar la cuenta donde cobra su salario. ¿Qué hace RRHH?", options: ["Lo cambia", "Lo verifica personalmente o por un canal registrado", "Responde al correo pidiendo el número", "Lo rechaza sin avisar"], correct: 1, explanation: "El desvío de nómina es una modalidad conocida." },
      { prompt: "¿Qué significa doble autorización?", options: ["Que el pago se hace dos veces", "Que se requieren dos personas para aprobar un pago", "Que el proveedor firma dos veces", "Que el banco envía dos correos"], correct: 1, explanation: "Reduce errores y fraudes al exigir la intervención de dos personas." },
      { prompt: "Una factura habitual llega ahora con un banco del extranjero. ¿Qué indica?", options: ["Una mejora del proveedor", "Una señal de alerta que exige verificación", "Un descuento", "Nada relevante"], correct: 1, explanation: "Los cambios de banco o país son señales clásicas de fraude." },
      { prompt: "¿Qué ventaja tienen los contactos de verificación registrados al dar de alta a un proveedor?", options: ["Ninguna", "Permiten verificar con datos que el atacante no controla", "Aceleran los pagos sin control", "Evitan facturas"], correct: 1, explanation: "Se obtienen antes de cualquier posible engaño." },
      { prompt: "¿Por qué no hay que ocultar un pago fraudulento?", options: ["Porque es obligatorio por contrato", "Porque la demora reduce la posibilidad de recuperar el dinero", "Porque el banco lo devuelve siempre", "Da igual ocultarlo"], correct: 1, explanation: "Las primeras horas son decisivas." },
      { prompt: "¿Qué protección del correo reduce el riesgo de compromiso de cuentas?", options: ["Autenticación multifactor", "Firmas más largas", "Fondos de colores", "Responder rápido"], correct: 0, explanation: "MFA impide el acceso aunque la contraseña se filtre." },
      { prompt: "¿Qué indicador refleja el cumplimiento del protocolo?", options: ["Cantidad de correos recibidos", "Porcentaje de cambios bancarios con verificación registrada", "Número de proveedores", "Horas extra"], correct: 1, explanation: "La meta es que el 100% de los cambios esté verificado." },
      { prompt: "En una pequeña área de tres personas, ¿cómo aplicar segregación de funciones?", options: ["No es posible", "Distribuyendo registro, aprobación y ejecución entre ellas y con aprobación de gerencia en montos altos", "Que una persona haga todo con supervisión anual", "Tercerizando el correo"], correct: 1, explanation: "Incluso equipos pequeños pueden repartir funciones críticas." },
      { prompt: "Al verificar, el contacto del proveedor no atiende. ¿Qué hace?", options: ["Procesa el cambio igual", "No procesa hasta lograr la confirmación", "Usa el número del correo", "Pide confirmación por WhatsApp al número del pedido"], correct: 1, explanation: "Sin verificación no se aplica el cambio." },
      { prompt: "Después de un fraude, ¿cuál es el enfoque correcto?", options: ["Buscar un culpable y cerrar el tema", "Analizar qué control falló y mejorar el protocolo", "No comunicarlo", "Cambiar de banco"], correct: 1, explanation: "El aprendizaje organizacional evita que se repita." },
    ],
  },
  resources: [
    { title: "Protocolo modelo de verificación de cambios bancarios", description: "Documento editable con pasos, responsables y registro." },
    { title: "Guion de llamada de verificación", description: "Preguntas abiertas y campos de registro." },
    { title: "Carta modelo a proveedores", description: "Comunica que la empresa nunca acepta cambios bancarios solo por correo." },
    { title: "Lista de contactos de emergencia bancaria", description: "Plantilla para completar por tesorería." },
  ],
  references: [
    { title: "Business Email Compromise — Public Service Announcements", publisher: "Internet Crime Complaint Center (IC3), FBI (EE. UU.)", url: "https://www.ic3.gov/" },
    { title: "Avoiding Social Engineering and Phishing Attacks", publisher: "Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)", url: "https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks" },
    { title: "Protege tu empresa — guías sobre fraude del CEO y suplantación", publisher: "Instituto Nacional de Ciberseguridad (INCIBE, España)", url: "https://www.incibe.es/empresas" },
  ],
};

export default course;
