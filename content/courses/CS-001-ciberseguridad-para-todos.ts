import type { Course } from "../types";

const course: Course = {
  code: "CS-001",
  academy: "CS",
  title: "Ciberseguridad para todos los funcionarios",
  description:
    "Curso de concienciación que brinda a todo el personal los conocimientos y hábitos esenciales para proteger la información " +
    "y los sistemas de la empresa: amenazas más frecuentes, contraseñas seguras, autenticación multifactor, protección de dispositivos " +
    "y responsabilidades individuales.",
  audience: "Todos los funcionarios que utilizan computadoras, teléfonos, correo electrónico o sistemas de la empresa.",
  level: "basico",
  durationMinutes: 180,
  objectives: [
    "Explicar los conceptos de confidencialidad, integridad y disponibilidad de la información.",
    "Reconocer las amenazas informáticas más frecuentes en el entorno laboral.",
    "Crear y administrar contraseñas robustas y utilizar un gestor de contraseñas.",
    "Activar y utilizar la autenticación multifactor de forma segura.",
    "Aplicar medidas básicas de protección en computadoras y teléfonos.",
    "Identificar sus responsabilidades y cómo reportar situaciones sospechosas.",
  ],
  prerequisites: ["Uso básico de computadora, correo electrónico y teléfono inteligente."],
  competencies: ["Uso seguro de la tecnología", "Protección de la información", "Reporte oportuno de incidentes"],
  passingScore: 70,
  certificateValidityMonths: 12,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Conceptos fundamentales de ciberseguridad",
      summary:
        "La ciberseguridad protege la confidencialidad, integridad y disponibilidad de la información. La mayoría de los incidentes aprovecha " +
        "errores humanos, por lo que cada funcionario es una parte esencial de la defensa de la empresa.",
      lessons: [
        {
          title: "¿Qué protegemos y por qué?",
          minutes: 20,
          content: `## La información es un activo

Las bases de clientes, los precios, los contratos, las planillas de sueldos, los diseños de productos y las credenciales de acceso tienen valor para la empresa… y para los delincuentes.

## Los tres pilares

- **Confidencialidad:** solo acceden a la información las personas autorizadas. *Ejemplo de falla:* una planilla de sueldos enviada por error a un grupo de WhatsApp.
- **Integridad:** la información es exacta y no fue alterada sin autorización. *Ejemplo de falla:* un delincuente modifica el número de cuenta de un proveedor en una factura.
- **Disponibilidad:** la información y los sistemas funcionan cuando se necesitan. *Ejemplo de falla:* un programa malicioso cifra los archivos y el sistema de facturación queda detenido.

## El factor humano

Los atacantes saben que suele ser más fácil engañar a una persona que vulnerar un sistema bien configurado. Por eso usan correos falsos, llamadas, mensajes y sitios web fraudulentos. **La tecnología protege, pero las decisiones de cada persona son determinantes.**

## Ciberseguridad es responsabilidad de todos

- El área de tecnología configura y mantiene las defensas.
- La dirección define políticas y asigna recursos.
- **Cada funcionario** protege sus credenciales, sus dispositivos y la información que maneja, y reporta lo sospechoso.`,
          example:
            "Una empresa comercial recibió un correo que aparentaba ser de su proveedor habitual informando un cambio de cuenta bancaria. El pago se realizó sin verificar por teléfono y el dinero se transfirió a una cuenta de terceros. " +
            "Se afectó la integridad de la información (datos bancarios falsos) y la empresa sufrió una pérdida económica.",
          activity:
            "Haga una lista de cinco tipos de información que usted maneja en su trabajo. Para cada uno indique qué pasaría si se divulga, se altera o deja de estar disponible.",
        },
      ],
      quiz: [
        { prompt: "¿Qué pilar se afecta cuando una persona no autorizada lee información reservada?", options: ["Disponibilidad", "Integridad", "Confidencialidad", "Trazabilidad"], correct: 2, explanation: "La confidencialidad asegura que solo accedan personas autorizadas." },
        { prompt: "Un atacante cambia el número de cuenta en una factura. ¿Qué pilar se afecta?", options: ["Integridad", "Disponibilidad", "Confidencialidad", "Ninguno"], correct: 0, explanation: "La información fue alterada sin autorización: se afecta su integridad." },
        { prompt: "¿Por qué los atacantes suelen dirigirse a las personas?", options: ["Porque es más fácil engañar a una persona que vulnerar un sistema bien configurado", "Porque las personas no usan computadoras", "Porque la ley lo permite", "Porque los sistemas no tienen información"], correct: 0, explanation: "La ingeniería social explota la confianza, la urgencia o la distracción de las personas." },
        { prompt: "¿Quién es responsable de la ciberseguridad en la empresa?", options: ["Solo el área de tecnología", "Solo la gerencia", "Todos, cada uno según su función", "El proveedor de Internet"], correct: 2, explanation: "Tecnología, dirección y cada funcionario cumplen roles complementarios." },
      ],
    },
    {
      title: "Amenazas informáticas frecuentes",
      summary:
        "Las amenazas más comunes en el trabajo son el phishing, el software malicioso (incluido el ransomware), el robo de credenciales, " +
        "los fraudes por suplantación y la fuga de información. Reconocer sus señales permite detenerlas antes de que causen daño.",
      lessons: [
        {
          title: "Conociendo a las amenazas",
          minutes: 25,
          content: `## Phishing y sus variantes

Mensajes que suplantan a una entidad confiable (banco, proveedor, jefe, área de tecnología) para que la víctima haga clic en un enlace, abra un adjunto o entregue datos.

- **Phishing** por correo electrónico.
- **Smishing** por SMS.
- **Vishing** por llamada telefónica.
- Mensajes por **WhatsApp** y redes sociales.

## Software malicioso (malware)

Programas diseñados para dañar, espiar o tomar control de un equipo. Llegan por adjuntos, descargas de sitios no oficiales, memorias USB o enlaces.

- **Ransomware:** cifra los archivos y exige un pago para liberarlos. Puede detener la operación de toda la empresa.
- **Troyanos y spyware:** se ocultan para robar contraseñas o información.

## Robo y reutilización de credenciales

Cuando una contraseña se filtra en un sitio (por ejemplo, una tienda en línea), los delincuentes la prueban automáticamente en correos y sistemas corporativos. Si se reutiliza la misma contraseña, el acceso es inmediato.

## Fraude por suplantación

Un mensaje urgente que aparenta venir de un gerente o proveedor solicita una transferencia, un cambio de datos bancarios o la compra de tarjetas de regalo.

## Fuga de información

Envío de información a destinatarios equivocados, uso de servicios personales no autorizados para trabajar o pérdida de dispositivos sin protección.

## Señales de alerta comunes

- **Urgencia o amenaza:** "su cuenta será bloqueada hoy".
- **Solicitudes inusuales:** contraseñas, códigos, pagos fuera del procedimiento.
- **Remitentes o enlaces que no coinciden** con la organización que dicen representar.
- **Errores de redacción** o formatos extraños (aunque los fraudes actuales pueden estar muy bien escritos).
- **Ofertas demasiado buenas** para ser verdad.`,
          caseStudy:
            "Un viernes a última hora, una asistente administrativa recibe un WhatsApp con la foto del gerente general: \"Estoy en una reunión, necesito que hagas urgente una transferencia a este proveedor, después te explico. No me llames\". " +
            "Identifique al menos cuatro señales de alerta y describa qué debería hacer la asistente.",
          activity:
            "Revise su bandeja de correo no deseado y, sin hacer clic en nada, identifique un mensaje sospechoso. Anote qué señales de alerta presenta.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es el ransomware?", options: ["Un antivirus gratuito", "Un programa que cifra archivos y exige un pago", "Una red Wi-Fi pública", "Un tipo de contraseña"], correct: 1, explanation: "El ransomware impide el acceso a la información hasta que se paga un rescate, sin garantía de recuperación." },
        { prompt: "¿Qué nombre recibe el engaño por SMS?", options: ["Vishing", "Smishing", "Spoofing", "Pharming"], correct: 1, explanation: "Smishing combina SMS y phishing." },
        { prompt: "¿Por qué es peligroso reutilizar la misma contraseña?", options: ["Porque se olvida más fácil", "Porque si se filtra en un sitio, pueden usarla en otros", "Porque es más lenta", "No es peligroso"], correct: 1, explanation: "Los atacantes prueban contraseñas filtradas en otros servicios de forma automatizada." },
        { prompt: "¿Cuál es una señal de alerta típica de un mensaje fraudulento?", options: ["Que provenga de un dominio conocido y esperado", "Que genere urgencia y pida saltar procedimientos", "Que esté en español", "Que tenga firma"], correct: 1, explanation: "La urgencia y la solicitud de evitar controles son tácticas habituales de manipulación." },
      ],
    },
    {
      title: "Contraseñas seguras y autenticación multifactor",
      summary:
        "Una contraseña robusta es larga, única para cada servicio y se guarda en un gestor de contraseñas. La autenticación multifactor agrega una " +
        "segunda barrera que impide el acceso aunque la contraseña se filtre; nunca se deben compartir los códigos.",
      lessons: [
        {
          title: "Contraseñas robustas y gestores de contraseñas",
          minutes: 20,
          content: `## ¿Qué hace fuerte a una contraseña?

- **Longitud:** es el factor más importante. Se recomienda usar frases de contraseña largas, por ejemplo de **15 caracteres o más**, salvo que la política de su empresa indique otra cosa.
- **Unicidad:** una contraseña distinta para cada servicio, especialmente para el correo corporativo.
- **Impredecibilidad:** no usar datos personales (nombres, fechas, número de documento), ni secuencias (123456, qwerty), ni el nombre de la empresa.

## Frases de contraseña

Combinar varias palabras sin relación evidente forma una contraseña larga y fácil de recordar, por ejemplo: *cactus-lámpara-río-violeta-27*. **No use este ejemplo:** cree una propia.

## Gestores de contraseñas

Un gestor de contraseñas almacena cifradas todas sus claves y solo requiere recordar una contraseña maestra. Ventajas:

- Permite usar contraseñas largas y distintas en cada servicio.
- Completa automáticamente solo en el sitio legítimo, lo que ayuda a detectar sitios falsos.
- Use el gestor **aprobado por su empresa** para las credenciales laborales.

## Prácticas que debe evitar

- Escribir contraseñas en papeles pegados al monitor.
- Compartirlas con compañeros, aunque sea "por un momento".
- Enviarlas por correo o chat.
- Guardarlas en archivos de texto sin protección.

## ¿Cuándo cambiarla?

Cámbiela **de inmediato** si sospecha que fue expuesta, si la ingresó en un sitio sospechoso o si el servicio informa una filtración.`,
          example:
            "En una empresa de transporte, un empleado utilizaba la misma contraseña para su correo corporativo y para una aplicación de compras. Cuando esa aplicación sufrió una filtración, los atacantes ingresaron a su correo y enviaron facturas falsas a clientes.",
          activity:
            "Revise si usa la misma contraseña en más de un servicio. Elabore un plan para cambiar las repetidas, comenzando por el correo y la banca.",
        },
        {
          title: "Autenticación multifactor (MFA)",
          minutes: 20,
          content: `## ¿Qué es?

La autenticación multifactor exige **dos o más factores** de distinto tipo para ingresar:

1. **Algo que sabe:** contraseña o PIN.
2. **Algo que tiene:** teléfono con aplicación autenticadora, llave de seguridad física.
3. **Algo que es:** huella digital o reconocimiento facial.

Aunque un atacante obtenga su contraseña, sin el segundo factor no podrá ingresar.

## Métodos más habituales (de mayor a menor protección, en términos generales)

- **Llaves de seguridad físicas y passkeys:** resistentes al phishing.
- **Aplicaciones autenticadoras** con códigos temporales o notificaciones con número de verificación.
- **Códigos por SMS:** mejor que no tener MFA, pero más vulnerables (por ejemplo, ante duplicación de la línea).

## Reglas de oro

- **Nunca comparta un código de verificación.** Ningún banco, proveedor ni área de tecnología legítima se lo pedirá.
- **No apruebe notificaciones que no solicitó.** Si recibe solicitudes de acceso repetidas que usted no inició, rechácelas y repórtelas: alguien tiene su contraseña.
- **Guarde los códigos de recuperación** en un lugar seguro.
- **Informe** si pierde o cambia el teléfono asociado.`,
          caseStudy:
            "Un vendedor recibe a medianoche diez notificaciones seguidas para aprobar un inicio de sesión en su correo. Cansado, aprueba una para que dejen de llegar. " +
            "Explique qué estaba ocurriendo, qué consecuencias puede tener y cuál era la respuesta correcta.",
          activity:
            "Verifique si su correo corporativo y su banca personal tienen MFA activado. Si no lo tienen, actívelo siguiendo las instrucciones oficiales del servicio o de su área de tecnología.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es el factor más importante para la fortaleza de una contraseña?", options: ["Que incluya el nombre de la empresa", "La longitud", "Que se cambie todos los días", "Que sea corta y fácil"], correct: 1, explanation: "Las contraseñas largas, como las frases de contraseña, son mucho más difíciles de descubrir." },
        { prompt: "¿Qué ventaja ofrece un gestor de contraseñas?", options: ["Permite usar la misma contraseña en todo", "Permite usar contraseñas largas y únicas sin memorizarlas", "Elimina la necesidad de MFA", "Comparte contraseñas automáticamente con compañeros"], correct: 1, explanation: "El gestor almacena cifradas contraseñas distintas para cada servicio." },
        { prompt: "Una persona que dice ser del área de tecnología le pide el código que recibió por SMS. ¿Qué hace?", options: ["Se lo da si es amable", "No lo comparte y reporta la situación", "Se lo da si llama desde un número local", "Le envía la contraseña en su lugar"], correct: 1, explanation: "Los códigos de verificación nunca se comparten: quien los pide intenta tomar su cuenta." },
        { prompt: "Recibe solicitudes de aprobación de acceso que usted no inició. ¿Qué indica?", options: ["Un error del sistema sin importancia", "Que alguien probablemente tiene su contraseña", "Que debe aprobarlas", "Que su teléfono está nuevo"], correct: 1, explanation: "Debe rechazarlas, cambiar la contraseña y reportar el incidente." },
      ],
    },
    {
      title: "Protección de dispositivos",
      summary:
        "Computadoras y teléfonos deben mantenerse actualizados, bloqueados cuando no se usan, protegidos con antivirus o herramientas aprobadas, " +
        "y con aplicaciones solo de fuentes oficiales. Ante pérdida o robo, se reporta de inmediato.",
      lessons: [
        {
          title: "Computadoras y teléfonos seguros",
          minutes: 25,
          content: `## Actualizaciones

Las actualizaciones corrigen vulnerabilidades que los atacantes ya conocen. **Instálelas cuando el sistema lo solicite** o según el procedimiento de su área de tecnología; no las posponga indefinidamente.

## Bloqueo de pantalla

- Bloquee la computadora cada vez que se levante del puesto (en Windows: **tecla Windows + L**; en macOS: **Control + Comando + Q**).
- Configure el bloqueo automático tras pocos minutos de inactividad.
- En el teléfono, use PIN, patrón complejo o biometría.

## Software y aplicaciones

- Instale programas **solo desde fuentes oficiales** o aprobadas por la empresa.
- No desactive el antivirus ni las herramientas de seguridad.
- Desconfíe de "activadores", programas "crackeados" o extensiones desconocidas del navegador: son una vía frecuente de malware.

## Memorias USB y dispositivos externos

- No conecte memorias encontradas o de origen desconocido.
- Use los medios de almacenamiento autorizados y, de ser posible, cifrados.

## Pérdida o robo

Informe **de inmediato** a su supervisor y al área de tecnología. Cuanto antes se bloqueen el equipo y las cuentas, menor será el daño.

## Copias de seguridad

Guarde la información laboral en las ubicaciones definidas por la empresa (servidores o nubes corporativas), que cuentan con copias de seguridad. La información guardada solo en el escritorio del equipo puede perderse.`,
          example:
            "Un técnico de campo perdió su teléfono con acceso al sistema de órdenes de trabajo. Como lo reportó en menos de una hora, el área de tecnología cerró la sesión y bloqueó el acceso a distancia, sin consecuencias para la empresa.",
          activity:
            "Verifique en su computadora y teléfono: actualizaciones pendientes, bloqueo automático configurado y aplicaciones instaladas que ya no utiliza.",
        },
      ],
      quiz: [
        { prompt: "¿Por qué es importante instalar actualizaciones?", options: ["Para cambiar el fondo de pantalla", "Porque corrigen vulnerabilidades conocidas", "Porque aceleran Internet", "No es importante"], correct: 1, explanation: "Los atacantes aprovechan vulnerabilidades conocidas en equipos no actualizados." },
        { prompt: "¿Qué debe hacer al levantarse de su puesto?", options: ["Apagar el monitor", "Bloquear la sesión", "Dejar la sesión abierta si vuelve pronto", "Cerrar el navegador"], correct: 1, explanation: "Bloquear la sesión impide que otra persona use su cuenta en su ausencia." },
        { prompt: "Encuentra una memoria USB en el estacionamiento. ¿Qué hace?", options: ["La conecta para identificar al dueño", "No la conecta y la entrega al área de tecnología o seguridad", "La formatea en su computadora", "La usa para sus archivos"], correct: 1, explanation: "Las memorias abandonadas pueden contener malware diseñado para infectar al conectarlas." },
        { prompt: "Pierde su teléfono con correo corporativo. ¿Cuándo lo reporta?", options: ["Al final de la semana", "De inmediato", "Solo si aparece", "No es necesario si tenía PIN"], correct: 1, explanation: "Reportar de inmediato permite bloquear accesos antes de que se aprovechen." },
      ],
    },
    {
      title: "Responsabilidad del funcionario y reporte",
      summary:
        "Cada funcionario cumple las políticas de seguridad de la empresa, protege la información que maneja y reporta de inmediato cualquier " +
        "situación sospechosa, sin intentar investigar por su cuenta y sin temor a represalias por errores reportados de buena fe.",
      lessons: [
        {
          title: "Mis responsabilidades y cómo reportar",
          minutes: 20,
          content: `## Responsabilidades básicas

- Conocer y cumplir las **políticas de seguridad** y de uso aceptable de la empresa.
- Usar los recursos tecnológicos para fines laborales y de forma autorizada.
- Proteger credenciales, dispositivos e información.
- Acceder solo a la información necesaria para su trabajo.
- **Reportar** incidentes y situaciones sospechosas.

## ¿Qué reportar?

- Correos, mensajes o llamadas sospechosas.
- Haber hecho clic en un enlace o abierto un adjunto dudoso.
- Haber ingresado su contraseña en un sitio sospechoso.
- Comportamiento extraño del equipo (lentitud repentina, ventanas inesperadas, archivos con extensiones extrañas).
- Pérdida o robo de dispositivos.
- Información enviada a un destinatario equivocado.

## ¿Cómo reportar?

1. **Use el canal oficial** definido por su empresa (correo de seguridad, mesa de ayuda, botón de reporte, teléfono).
2. Describa **qué pasó, cuándo y qué hizo**.
3. **No reenvíe** el mensaje sospechoso a compañeros ni intente investigarlo por su cuenta.
4. Si el equipo parece infectado, **desconéctelo de la red** (cable o Wi-Fi) si así lo indica el procedimiento, pero no lo apague sin instrucciones.

## Una cultura sin culpas

Equivocarse le puede pasar a cualquiera. **Lo grave es ocultarlo.** Un reporte rápido permite contener el daño. Las empresas con buena cultura de seguridad agradecen y valoran los reportes hechos de buena fe.`,
          caseStudy:
            "Un analista de compras se da cuenta de que ingresó su usuario y contraseña en una página que imitaba al correo corporativo. Siente vergüenza y decide cambiar la contraseña sin avisar a nadie. " +
            "¿Es suficiente? ¿Qué riesgos persisten y qué debería hacer?",
          activity:
            "Averigüe cuál es el canal oficial de reporte de incidentes de seguridad en su empresa y guárdelo en sus contactos.",
        },
      ],
      quiz: [
        { prompt: "Hizo clic en un enlace sospechoso. ¿Qué es lo más adecuado?", options: ["No decir nada", "Reportarlo de inmediato por el canal oficial", "Reenviarlo a compañeros para que opinen", "Borrar el correo y olvidarlo"], correct: 1, explanation: "El reporte inmediato permite al área responsable evaluar y contener posibles daños." },
        { prompt: "¿Qué información conviene incluir al reportar?", options: ["Solo su nombre", "Qué pasó, cuándo y qué acciones realizó", "Su opinión sobre el atacante", "Nada, solo llamar"], correct: 1, explanation: "Estos datos permiten evaluar el alcance y responder rápido." },
        { prompt: "¿Por qué una cultura sin culpas favorece la seguridad?", options: ["Porque elimina las políticas", "Porque las personas reportan rápido sus errores y se contiene el daño", "Porque no hace falta capacitar", "Porque evita usar antivirus"], correct: 1, explanation: "El temor a represalias provoca ocultamiento, lo que agrava los incidentes." },
        { prompt: "¿Qué debe evitar al recibir un mensaje sospechoso?", options: ["Reportarlo", "Reenviarlo a compañeros", "Consultar el canal oficial", "Verificar con el remitente por otro medio"], correct: 1, explanation: "Reenviar el mensaje aumenta el riesgo de que alguien caiga en el engaño." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "La disponibilidad de la información significa que:", options: ["Solo la ven personas autorizadas", "Es exacta y completa", "Está accesible cuando se necesita", "Está cifrada"], correct: 2, explanation: "Disponibilidad es poder acceder a la información y los sistemas cuando se requieren." },
      { prompt: "¿Cuál es la mejor práctica para contraseñas?", options: ["Una contraseña corta para todo", "Contraseñas largas y únicas guardadas en un gestor aprobado", "Anotarlas en el monitor", "Usar la fecha de nacimiento"], correct: 1, explanation: "Longitud, unicidad y un gestor de contraseñas son la combinación recomendada." },
      { prompt: "¿Qué protege la autenticación multifactor?", options: ["Evita que el equipo se infecte", "Impide el acceso aunque la contraseña se filtre", "Acelera el inicio de sesión", "Reemplaza el antivirus"], correct: 1, explanation: "El segundo factor bloquea el acceso de quien solo conoce la contraseña." },
      { prompt: "¿Cuál de estos métodos de MFA es el más resistente al phishing?", options: ["Código por SMS", "Llave de seguridad física o passkey", "Pregunta secreta", "Correo de confirmación"], correct: 1, explanation: "Las llaves físicas y passkeys verifican el sitio legítimo y resisten el phishing." },
      { prompt: "Un mensaje de su 'gerente' pide una transferencia urgente y que no lo llame. ¿Qué hace?", options: ["Transfiere para no demorar", "Verifica por un canal conocido y sigue el procedimiento de pagos", "Responde pidiendo más datos por el mismo chat", "Lo ignora sin reportar"], correct: 1, explanation: "La verificación por un canal independiente es clave ante solicitudes inusuales de dinero." },
      { prompt: "¿Qué es el phishing?", options: ["Un antivirus", "Un engaño que suplanta a una entidad confiable para obtener datos o acciones", "Una red privada", "Una copia de seguridad"], correct: 1, explanation: "El phishing busca que la víctima entregue datos, haga clic o ejecute acciones." },
      { prompt: "¿Dónde debe guardar la información laboral?", options: ["Solo en el escritorio de su computadora", "En las ubicaciones corporativas definidas, que tienen copias de seguridad", "En su correo personal", "En una memoria USB personal"], correct: 1, explanation: "Las ubicaciones corporativas aplican controles y respaldos." },
      { prompt: "Su computadora muestra archivos con extensiones extrañas y un mensaje de rescate. ¿Qué hace primero?", options: ["Paga el rescate", "Sigue el procedimiento: desconecta de la red si así se indica y reporta de inmediato", "Apaga y se va a su casa sin avisar", "Intenta descifrar los archivos por su cuenta"], correct: 1, explanation: "La contención rápida y el reporte inmediato limitan la propagación." },
      { prompt: "¿Qué hacer con un programa 'crackeado' que un amigo le recomienda?", options: ["Instalarlo si es gratis", "No instalarlo: puede contener malware y violar licencias", "Instalarlo solo en la computadora laboral", "Desactivar el antivirus para instalarlo"], correct: 1, explanation: "Los programas piratas son una vía frecuente de infección." },
      { prompt: "¿Cuándo debe cambiar inmediatamente una contraseña?", options: ["Nunca", "Cuando sospecha que fue expuesta", "Solo cuando la olvida", "Cada vez que inicia sesión"], correct: 1, explanation: "Ante sospecha de exposición, el cambio inmediato reduce el riesgo." },
      { prompt: "¿Qué hacer si recibe notificaciones de acceso que no solicitó?", options: ["Aprobarlas", "Rechazarlas, cambiar la contraseña y reportar", "Ignorarlas", "Desinstalar la aplicación"], correct: 1, explanation: "Indican que alguien intenta acceder con su contraseña." },
      { prompt: "Envió por error una planilla con datos de clientes a un destinatario externo. ¿Qué hace?", options: ["Nada, ya no se puede deshacer", "Reportarlo de inmediato por el canal oficial", "Esperar a ver si el destinatario responde", "Borrar el correo enviado"], correct: 1, explanation: "Un reporte rápido permite tomar medidas para limitar el impacto." },
    ],
  },
  resources: [
    { title: "Guía rápida: cómo crear una frase de contraseña", description: "Infografía de una página para exhibir en áreas comunes." },
    { title: "Lista de verificación de seguridad del puesto de trabajo", description: "Diez controles que cada funcionario puede revisar en cinco minutos." },
    { title: "Ficha del canal de reporte de incidentes", description: "Plantilla para que la empresa complete sus contactos oficiales." },
  ],
  references: [
    { title: "NIST Special Publication 800-63B: Digital Identity Guidelines — Authentication and Authenticator Management", publisher: "National Institute of Standards and Technology (EE. UU.)" },
    { title: "Secure Our World — recursos de concienciación", publisher: "Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)", url: "https://www.cisa.gov/secure-our-world" },
    { title: "Protege tu empresa — guías y recursos de ciberseguridad", publisher: "Instituto Nacional de Ciberseguridad (INCIBE, España)", url: "https://www.incibe.es/empresas" },
  ],
};

export default course;
