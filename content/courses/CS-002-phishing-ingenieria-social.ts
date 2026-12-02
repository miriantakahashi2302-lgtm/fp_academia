import type { Course } from "../types";

const course: Course = {
  code: "CS-002",
  academy: "CS",
  title: "Prevención de phishing e ingeniería social",
  description:
    "Curso práctico para reconocer y frenar los engaños más utilizados contra empresas: correos fraudulentos, suplantación de identidad, " +
    "enlaces maliciosos, fraudes por WhatsApp y técnicas de manipulación psicológica. Incluye un método de análisis de mensajes y el procedimiento de reporte.",
  audience: "Todos los funcionarios, con especial énfasis en áreas administrativas, finanzas, compras, ventas, atención al cliente y recepción.",
  level: "basico",
  durationMinutes: 150,
  objectives: [
    "Explicar cómo funciona la ingeniería social y qué emociones explota.",
    "Analizar un correo electrónico e identificar señales de phishing en el remitente, el contenido, los enlaces y los adjuntos.",
    "Reconocer fraudes por WhatsApp, SMS y llamadas telefónicas.",
    "Verificar solicitudes sensibles mediante un canal independiente.",
    "Reportar intentos de engaño de forma rápida y completa.",
  ],
  prerequisites: ["Recomendado: CS-001 Ciberseguridad para todos los funcionarios."],
  competencies: ["Detección de engaños digitales", "Verificación de solicitudes", "Reporte oportuno de incidentes"],
  passingScore: 70,
  certificateValidityMonths: 12,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Ingeniería social: el arte de manipular",
      summary:
        "La ingeniería social manipula a las personas para que entreguen información, dinero o accesos. Explota la autoridad, la urgencia, el miedo, " +
        "la curiosidad y la confianza. Reconocer el disparador emocional es el primer paso para detener el engaño.",
      lessons: [
        {
          title: "Cómo piensa un estafador",
          minutes: 20,
          content: `## ¿Qué es la ingeniería social?

Es el conjunto de técnicas para **manipular a una persona** de modo que realice una acción que la perjudica a ella o a su organización: revelar una contraseña, abrir un archivo, transferir dinero o dar acceso a un lugar.

## Las etapas de un ataque

1. **Investigación:** el atacante busca información pública. Sitio web de la empresa, redes sociales, perfiles profesionales, organigramas, nombres de proveedores, noticias.
2. **Contacto:** elige el canal y el pretexto (correo, llamada, WhatsApp, visita presencial).
3. **Manipulación:** crea una situación creíble y presiona para que la víctima actúe rápido.
4. **Explotación:** obtiene lo que buscaba y desaparece o profundiza el ataque.

## Disparadores psicológicos más usados

| Disparador | Ejemplo de frase |
|---|---|
| Autoridad | "Le escribo de parte del gerente general" |
| Urgencia | "Tiene que resolverse antes de las 12" |
| Miedo | "Su cuenta será suspendida" |
| Curiosidad | "Mire las fotos del evento de la empresa" |
| Codicia u oportunidad | "Ganó un premio, complete sus datos" |
| Ayuda o empatía | "Soy nuevo y no tengo acceso, ¿me pasa su usuario?" |
| Confidencialidad | "Esto es reservado, no lo comente con nadie" |

> Regla práctica: **cuanto más presión siente para actuar de inmediato, más motivos tiene para detenerse y verificar.**

## Información que usted publica

Cargo, nombre del jefe, viajes, cumpleaños o fotos del puesto de trabajo ayudan al atacante a construir un engaño creíble. Revise la privacidad de sus redes y evite publicar información interna de la empresa.`,
          example:
            "Un atacante consultó el perfil profesional de una analista de compras y descubrió el nombre de su jefe y de un proveedor frecuente. Con esos datos redactó un correo convincente que pedía actualizar la cuenta bancaria del proveedor. " +
            "La analista sospechó porque el pedido insistía en no llamar por teléfono, y lo reportó.",
          activity:
            "Busque su propio nombre y el de su empresa en Internet y en redes sociales. Anote qué información podría usar un estafador para hacerse pasar por usted o por un colega.",
        },
      ],
      quiz: [
        { prompt: "¿Qué busca principalmente la ingeniería social?", options: ["Reparar sistemas", "Manipular a una persona para que realice una acción perjudicial", "Mejorar la velocidad de Internet", "Crear contraseñas"], correct: 1, explanation: "La ingeniería social ataca a las personas, no a la tecnología, para obtener información, dinero o accesos." },
        { prompt: "\"Esto es reservado, no lo comente con nadie\" es un ejemplo de qué disparador?", options: ["Curiosidad", "Confidencialidad", "Codicia", "Empatía"], correct: 1, explanation: "Pedir secreto aísla a la víctima y evita que consulte con alguien que detecte el engaño." },
        { prompt: "¿Qué hace el atacante en la etapa de investigación?", options: ["Envía el virus", "Recopila información pública sobre la víctima y la empresa", "Cobra el rescate", "Borra evidencias"], correct: 1, explanation: "Con información pública construye pretextos creíbles y personalizados." },
        { prompt: "Ante un mensaje que exige actuar de inmediato, lo recomendable es:", options: ["Actuar rápido para no causar problemas", "Detenerse y verificar por otro canal", "Reenviarlo a todos", "Responder pidiendo más plazo por el mismo medio"], correct: 1, explanation: "La urgencia es una táctica de presión; verificar por un canal independiente rompe el engaño." },
      ],
    },
    {
      title: "Correos fraudulentos y suplantación de identidad",
      summary:
        "Un correo de phishing se analiza en cuatro partes: remitente, contenido, enlaces y adjuntos. La suplantación usa dominios parecidos, " +
        "nombres visibles falsos o cuentas legítimas comprometidas, por lo que ninguna señal aislada garantiza que un mensaje sea seguro.",
      lessons: [
        {
          title: "Método de análisis de un correo",
          minutes: 25,
          content: `## 1. Remitente

- El **nombre visible** se puede escribir libremente: "Banco Nacional" puede ocultar una dirección cualquiera. Revise la **dirección completa**.
- Compare el **dominio** (lo que sigue a la @) con el real: \`proveedor.com.py\` frente a \`proveedor-pagos.com\` o \`pr0veedor.com\`.
- Atención a cuentas gratuitas (por ejemplo, de servicios de correo públicos) que dicen representar a una empresa.
- Un correo puede venir de una **cuenta legítima comprometida**: si el pedido es inusual, sospeche aunque el remitente sea conocido.

## 2. Contenido

- Saludo genérico ("Estimado cliente") cuando el remitente debería conocerlo.
- Presión, amenazas o premios.
- Solicitudes de **contraseñas, códigos, datos de tarjeta o cambios bancarios**.
- Pedidos para saltarse procedimientos ("no use el sistema", "no llame").
- Errores de redacción o formato. Ojo: muchos fraudes actuales están **muy bien escritos**, a veces con ayuda de IA.

## 3. Enlaces

- **Antes de hacer clic, pase el puntero** sobre el enlace (en el teléfono, mantenga presionado) y lea la dirección real.
- Lea el dominio **de derecha a izquierda** a partir de la primera barra: en \`https://banco.com.seguridad-login.net/acceso\` el dominio real es \`seguridad-login.net\`, no el banco.
- Desconfíe de acortadores de enlaces y de códigos QR en correos no esperados.
- El candado (HTTPS) **no garantiza** que el sitio sea legítimo: solo indica que la conexión está cifrada.

## 4. Adjuntos

- Archivos inesperados, aunque parezcan facturas o comprobantes.
- Extensiones peligrosas: ejecutables, scripts, archivos comprimidos con contraseña, documentos que piden "habilitar contenido" o macros.
- Archivos HTML que abren un formulario de inicio de sesión.

## Variantes dirigidas

- **Spear phishing:** dirigido a una persona concreta con datos reales.
- **Whaling:** dirigido a gerentes y directores.
- **Suplantación de marcas:** bancos, servicios de paquetería, organismos tributarios, proveedores de software.`,
          example:
            "Un asistente contable recibió un correo de \"Facturación\" con un PDF adjunto. Al pasar el puntero sobre el botón \"Ver factura\" observó que la dirección llevaba a un dominio desconocido terminado en .top. No hizo clic y lo reportó: el área de tecnología bloqueó el dominio para toda la empresa.",
          caseStudy:
            "Analice este mensaje: remitente \"Soporte TI <soporte@empresa-it-helpdesk.com>\"; asunto \"URGENTE: su buzón superó el límite\"; texto: \"Valide su cuenta en las próximas 2 horas o perderá sus correos\"; botón \"Validar ahora\". " +
            "Aplique el método de cuatro partes e indique al menos cinco señales de alerta.",
          activity:
            "Practique con tres correos legítimos de su bandeja: pase el puntero sobre cada enlace y escriba el dominio real al que apunta.",
        },
      ],
      quiz: [
        { prompt: "En la dirección https://empresa.com.verificar-cuenta.net/login, ¿cuál es el dominio real?", options: ["empresa.com", "verificar-cuenta.net", "login", "https"], correct: 1, explanation: "El dominio real es lo que aparece inmediatamente antes de la primera barra, leído de derecha a izquierda." },
        { prompt: "¿El candado HTTPS garantiza que un sitio es legítimo?", options: ["Sí, siempre", "No, solo indica que la conexión está cifrada", "Solo en teléfonos", "Solo en sitios de bancos"], correct: 1, explanation: "Los sitios fraudulentos también pueden tener HTTPS." },
        { prompt: "Un proveedor conocido le pide por correo cambiar su cuenta bancaria. ¿Qué hace?", options: ["Lo cambia, el remitente es conocido", "Verifica por un canal independiente antes de cualquier cambio", "Responde el correo pidiendo confirmación", "Lo ignora sin avisar"], correct: 1, explanation: "Las cuentas legítimas pueden estar comprometidas; la verificación debe hacerse por un canal conocido, no respondiendo al mismo correo." },
        { prompt: "¿Qué es el spear phishing?", options: ["Un correo masivo genérico", "Un engaño dirigido a una persona concreta con datos reales", "Un antivirus", "Un filtro de correo"], correct: 1, explanation: "Usa información de la víctima para aumentar la credibilidad." },
      ],
    },
    {
      title: "Fraudes por WhatsApp, SMS y teléfono",
      summary:
        "Los delincuentes usan mensajería y llamadas porque generan inmediatez y confianza. Las modalidades más frecuentes son la suplantación de " +
        "jefes o familiares con número nuevo, el robo de cuentas mediante códigos de verificación, los SMS con enlaces y las falsas llamadas de soporte o del banco.",
      lessons: [
        {
          title: "Engaños por mensajería y llamadas",
          minutes: 25,
          content: `## Modalidades frecuentes

### "Cambié de número"
Un mensaje desde un número desconocido con la foto y el nombre de un jefe, colega o familiar: "Este es mi nuevo número, agéndalo". Luego llega un pedido de dinero, de una transferencia urgente o de datos.

### Robo de cuenta de WhatsApp
El delincuente intenta registrar **su número** en otro teléfono y le pide, con un pretexto (premio, encuesta, error de envío), el **código de verificación** que usted recibe por SMS. Si lo entrega, pierde el control de la cuenta y el atacante escribe a sus contactos haciéndose pasar por usted.

**Protección:** active la **verificación en dos pasos** de WhatsApp (PIN propio) y nunca comparta códigos.

### SMS fraudulentos (smishing)
Paquetes retenidos, multas, premios o bloqueos de tarjeta con un enlace. Los organismos y bancos no suelen pedir datos sensibles por SMS con enlaces.

### Llamadas (vishing)
- Falso soporte técnico que pide instalar un programa de acceso remoto.
- Falso banco que pide confirmar códigos o claves "para cancelar una compra".
- Falso proveedor o cliente que solicita datos internos.

Los delincuentes pueden **falsificar el número** que aparece en pantalla.

## Regla de oro: verificar por un canal independiente

1. **No use** el número, enlace o contacto que le proporciona el mensaje.
2. Llame al número **que ya tenía registrado** o al oficial publicado por la organización.
3. Ante pedidos de dinero o datos de un jefe o colega, **confirme por otro medio** (llamada a su número conocido, en persona).
4. Si es un engaño, **repórtelo** y avise al contacto suplantado.

## Recepción y atención al público

Quien atiende llamadas debe verificar la identidad antes de dar información de funcionarios, clientes u horarios. No confirme datos personales por teléfono a desconocidos.`,
          example:
            "Una encargada de tesorería recibió un WhatsApp con la foto del director financiero: \"Estoy sin batería, este es mi número provisorio, necesito que pagues hoy esta factura\". Llamó al número habitual del director, que estaba en una reunión y no sabía nada del pedido.",
          caseStudy:
            "Un vendedor recibe una llamada: \"Le hablamos del banco, detectamos una compra sospechosa. Le enviaremos un código por SMS para anularla, díganoslo\". El número que aparece coincide con el del banco. " +
            "¿Qué está ocurriendo realmente y cuál es la respuesta correcta?",
          activity:
            "Active la verificación en dos pasos en su WhatsApp (Ajustes → Cuenta → Verificación en dos pasos) y revise quién puede ver su foto de perfil.",
        },
      ],
      quiz: [
        { prompt: "Alguien le pide por WhatsApp el código de seis dígitos que le llegó por SMS. ¿Qué intenta?", options: ["Enviarle un premio", "Tomar el control de su cuenta", "Actualizar la aplicación", "Verificar su identidad para el banco"], correct: 1, explanation: "Ese código permite registrar su cuenta en otro teléfono." },
        { prompt: "¿El número que aparece en una llamada garantiza quién llama?", options: ["Sí", "No, puede ser falsificado", "Solo si es un número fijo", "Solo si es del extranjero"], correct: 1, explanation: "La suplantación del identificador de llamada es una técnica conocida." },
        { prompt: "Un jefe le escribe desde un número nuevo pidiendo una transferencia. ¿Qué hace?", options: ["Transfiere", "Confirma llamando a su número conocido o en persona", "Responde al mismo número pidiendo confirmación", "Pide la transferencia a un compañero"], correct: 1, explanation: "Verificar por un canal independiente rompe la suplantación." },
        { prompt: "¿Qué protección conviene activar en WhatsApp?", options: ["Fondo de pantalla oscuro", "Verificación en dos pasos", "Descarga automática de archivos", "Ubicación en tiempo real"], correct: 1, explanation: "El PIN de verificación en dos pasos impide registrar su cuenta solo con el código SMS." },
      ],
    },
    {
      title: "Cómo responder y reportar",
      summary:
        "Ante un mensaje sospechoso: no interactuar, verificar, reportar por el canal oficial y eliminar según el procedimiento. Si ya hizo clic, " +
        "entregó datos o abrió un adjunto, lo importante es reportarlo de inmediato y cambiar contraseñas siguiendo las indicaciones del área responsable.",
      lessons: [
        {
          title: "Protocolo de respuesta",
          minutes: 20,
          content: `## Si recibe un mensaje sospechoso

1. **No haga clic**, no descargue, no responda y no llame a los números del mensaje.
2. **Verifique** por un canal independiente si existe alguna duda razonable.
3. **Reporte** por el canal oficial de su empresa (botón de reporte de phishing, correo de seguridad o mesa de ayuda).
4. **Elimine** el mensaje solo después de reportarlo, si así lo indica el procedimiento.
5. **No lo reenvíe** a compañeros "para que vean".

## Si ya interactuó

| Situación | Qué hacer de inmediato |
|---|---|
| Hizo clic en un enlace | Cierre la página y reporte |
| Ingresó usuario y contraseña | Reporte y cambie la contraseña desde el sitio oficial; revise que MFA esté activo |
| Abrió un adjunto o instaló algo | Reporte y siga las indicaciones (puede pedirse desconectar el equipo de la red) |
| Entregó un código de verificación | Reporte; intente recuperar la cuenta por los canales oficiales |
| Realizó un pago | Avise **de inmediato** a su jefe, a tesorería y al banco: las primeras horas son clave para intentar detener la transferencia |

## Qué información incluir en el reporte

- Medio (correo, WhatsApp, llamada, SMS) y fecha y hora.
- Remitente o número.
- Qué se solicitaba.
- Qué acciones realizó usted, si alguna.
- Si es correo, el mensaje adjunto como archivo o usando el botón de reporte, para conservar los encabezados técnicos.

## Por qué reportar importa

Un solo reporte permite bloquear el remitente o el sitio para toda la organización y alertar a otras personas que recibieron el mismo mensaje. **Reportar no es exagerar:** es la forma más eficaz de proteger a sus compañeros.`,
          example:
            "En una cooperativa, una cajera reportó un SMS sospechoso de \"actualización de datos\". En diez minutos el área de seguridad confirmó que 60 funcionarios lo habían recibido, bloqueó el enlace y envió una alerta general. Nadie entregó sus datos.",
          caseStudy:
            "Un supervisor de logística abrió un archivo \"Orden de compra.zip\" y ahora su computadora está lenta y muestra ventanas extrañas. Tiene una reunión en cinco minutos. " +
            "Ordene las acciones que debería realizar y explique por qué no conviene esperar a después de la reunión.",
          activity:
            "Identifique el canal oficial de reporte de su empresa y, si existe, ubique el botón de reporte de phishing en su correo.",
        },
      ],
      quiz: [
        { prompt: "¿Por qué no conviene reenviar un correo sospechoso a sus compañeros?", options: ["Porque ocupa espacio", "Porque aumenta la posibilidad de que alguien caiga en el engaño", "Porque está prohibido por ley", "No hay problema en hacerlo"], correct: 1, explanation: "Se debe reportar por el canal oficial, no difundir el mensaje." },
        { prompt: "Ingresó su contraseña en un sitio falso. ¿Qué hace?", options: ["Esperar a ver si pasa algo", "Reportar y cambiar la contraseña desde el sitio oficial", "Cambiarla en el mismo sitio falso", "Borrar el historial"], correct: 1, explanation: "Reportar permite revisar accesos; el cambio debe hacerse desde el sitio legítimo." },
        { prompt: "Si realizó un pago a un estafador, ¿cuándo debe avisar?", options: ["Al final del mes", "De inmediato, a su jefe, tesorería y al banco", "Solo si la empresa lo nota", "Nunca"], correct: 1, explanation: "La rapidez aumenta la posibilidad de detener o recuperar la transferencia." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué disparador usa \"su cuenta será suspendida hoy\"?", options: ["Curiosidad", "Miedo y urgencia", "Empatía", "Codicia"], correct: 1, explanation: "Combina amenaza y plazo corto para evitar que la víctima piense." },
      { prompt: "¿Cuál es la mejor forma de verificar una solicitud sospechosa?", options: ["Responder el mismo mensaje", "Usar un canal independiente y conocido", "Llamar al número del mensaje", "Preguntar en un grupo de WhatsApp"], correct: 1, explanation: "Los datos de contacto del mensaje pueden estar controlados por el atacante." },
      { prompt: "El nombre visible de un correo dice \"Banco Nacional\". ¿Es suficiente para confiar?", options: ["Sí", "No, hay que revisar la dirección completa y el contexto", "Sí, si tiene logo", "Sí, si llega en horario laboral"], correct: 1, explanation: "El nombre visible puede escribirse libremente." },
      { prompt: "¿Qué debe hacer antes de hacer clic en un enlace?", options: ["Nada", "Revisar la dirección real pasando el puntero o manteniendo presionado", "Desactivar el antivirus", "Reenviarlo"], correct: 1, explanation: "Ver la dirección real permite detectar dominios falsos." },
      { prompt: "Un documento recibido le pide \"habilitar contenido\". ¿Qué indica?", options: ["Que es seguro", "Una señal de posible archivo malicioso", "Que es una factura", "Que el equipo está actualizado"], correct: 1, explanation: "Habilitar macros es una vía frecuente de infección." },
      { prompt: "¿Qué es el vishing?", options: ["Engaño por llamada telefónica", "Engaño por SMS", "Engaño por correo", "Un antivirus"], correct: 0, explanation: "Vishing es phishing por voz." },
      { prompt: "Un falso técnico le pide instalar un programa para \"reparar\" su equipo. ¿Qué hace?", options: ["Lo instala", "No lo instala y reporta; contacta a soporte por el canal oficial", "Le da su contraseña en lugar de instalar", "Apaga el equipo sin avisar"], correct: 1, explanation: "Los programas de acceso remoto dan control total al atacante." },
      { prompt: "¿Por qué un correo de un remitente conocido puede ser fraudulento?", options: ["No puede serlo", "Porque su cuenta puede haber sido comprometida", "Porque los correos conocidos siempre son spam", "Porque el servidor falla"], correct: 1, explanation: "Por eso los pedidos inusuales se verifican aunque el remitente sea real." },
      { prompt: "¿Qué información conviene incluir al reportar un intento de fraude?", options: ["Solo su opinión", "Medio, fecha, remitente, lo solicitado y las acciones que realizó", "Nada, basta con borrarlo", "Solo el asunto"], correct: 1, explanation: "Estos datos permiten evaluar y contener el incidente." },
      { prompt: "¿Qué protege la verificación en dos pasos de WhatsApp?", options: ["El fondo de pantalla", "El registro de su cuenta en otro teléfono", "La batería", "Las fotos del teléfono"], correct: 1, explanation: "Exige un PIN propio además del código SMS." },
      { prompt: "Un mensaje pide no comentar con nadie una transferencia \"confidencial\". Esto es:", options: ["Un procedimiento normal", "Una señal de alerta de ingeniería social", "Una política de calidad", "Una práctica de seguridad recomendada"], correct: 1, explanation: "Aislar a la víctima impide que alguien detecte el engaño." },
      { prompt: "¿Qué indica que muchos fraudes actuales estén bien redactados?", options: ["Que la ortografía no sirve como única señal de alerta", "Que son legítimos", "Que vienen de bancos", "Que no hay que reportarlos"], correct: 0, explanation: "Hay que analizar remitente, enlaces, adjuntos y pedido, no solo la redacción." },
    ],
  },
  resources: [
    { title: "Tarjeta de bolsillo: 4 pasos para analizar un correo", description: "Remitente, contenido, enlaces y adjuntos en una página imprimible." },
    { title: "Guía de verificación por canal independiente", description: "Plantilla para registrar contactos oficiales de proveedores, bancos y jefaturas." },
    { title: "Simulación de phishing (guía para el administrador)", description: "Recomendaciones éticas para campañas internas de concienciación con aviso a la dirección." },
  ],
  references: [
    { title: "Avoiding Social Engineering and Phishing Attacks", publisher: "Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)", url: "https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks" },
    { title: "Phishing Activity Trends Reports", publisher: "Anti-Phishing Working Group (APWG)", url: "https://apwg.org/trendsreports/" },
    { title: "Protege tu empresa — guías y recursos de ciberseguridad", publisher: "Instituto Nacional de Ciberseguridad (INCIBE, España)", url: "https://www.incibe.es/empresas" },
  ],
};

export default course;
