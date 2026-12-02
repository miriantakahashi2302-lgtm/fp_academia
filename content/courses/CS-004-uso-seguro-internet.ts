import type { Course } from "../types";

const course: Course = {
  code: "CS-004",
  academy: "CS",
  title: "Uso seguro de Internet y herramientas digitales",
  description:
    "Curso práctico sobre hábitos digitales seguros: navegación, descargas, redes Wi-Fi, uso de dispositivos personales, trabajo remoto " +
    "y buenas prácticas con las herramientas colaborativas que se usan a diario en la empresa.",
  audience: "Todos los funcionarios que usan Internet, correo, aplicaciones en la nube o trabajan de forma remota o híbrida.",
  level: "basico",
  durationMinutes: 140,
  objectives: [
    "Navegar de forma segura reconociendo sitios fraudulentos y configuraciones riesgosas del navegador.",
    "Descargar e instalar software solo desde fuentes confiables y autorizadas.",
    "Usar redes Wi-Fi de forma segura dentro y fuera de la empresa.",
    "Aplicar reglas de seguridad al usar dispositivos personales para tareas laborales.",
    "Trabajar de forma remota protegiendo la información y los equipos.",
  ],
  prerequisites: ["Recomendado: CS-001 Ciberseguridad para todos los funcionarios."],
  competencies: ["Uso seguro de la tecnología", "Trabajo remoto seguro", "Higiene digital"],
  passingScore: 70,
  certificateValidityMonths: 12,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Navegación segura y descargas",
      summary:
        "La navegación segura combina un navegador actualizado, extensiones mínimas y aprobadas, atención a las direcciones y desconfianza ante ventanas " +
        "emergentes y ofertas engañosas. El software se descarga solo de fuentes oficiales o del catálogo aprobado por la empresa.",
      lessons: [
        {
          title: "Navegar sin caer en trampas",
          minutes: 20,
          content: `## El navegador, su principal herramienta

- **Manténgalo actualizado:** las actualizaciones corrigen vulnerabilidades que se explotan solo con visitar un sitio.
- **Extensiones mínimas:** cada extensión puede leer lo que usted ve. Use solo las aprobadas.
- **No guarde contraseñas laborales** en el navegador si la empresa indica usar un gestor de contraseñas.
- **Cierre sesión** en equipos compartidos y no marque "recordarme".

## Señales de sitios peligrosos

- Dirección con errores o dominios extraños (\`banco-seguro-login.xyz\`).
- Ventanas que avisan de un "virus detectado" y piden llamar a un número o instalar algo: **son falsas alertas**. Cierre la pestaña; si no puede, cierre el navegador.
- Mensajes que piden permitir **notificaciones** para "continuar": luego envían publicidad engañosa o enlaces maliciosos.
- Ofertas imposibles, sorteos y encuestas con premios.
- Resultados patrocinados en buscadores que imitan sitios oficiales: verifique la dirección antes de ingresar credenciales.

## Consejo práctico

Para sitios sensibles (banca, sistemas de la empresa), **guárdelos como favoritos** e ingrese siempre desde allí, en lugar de buscarlos o hacer clic en enlaces recibidos.`,
          example:
            "Un empleado buscó el portal de su banco en un buscador y entró al primer resultado, un anuncio que imitaba al sitio oficial. Notó que la dirección no coincidía con la que tenía en favoritos y no ingresó sus datos.",
          activity:
            "Revise su navegador de trabajo: verifique que esté actualizado, liste las extensiones instaladas y revise qué sitios tienen permiso para enviarle notificaciones.",
        },
        {
          title: "Descargas e instalación de software",
          minutes: 15,
          content: `## Reglas básicas

1. Descargue software **solo del sitio oficial del fabricante** o del **catálogo aprobado por la empresa**.
2. No instale programas sin autorización en equipos de la empresa, aunque tenga permisos para hacerlo.
3. Desconfíe de "versiones gratis" de programas pagos, activadores, generadores de claves y programas "crackeados": son una vía frecuente de malware.
4. Durante la instalación, **lea cada paso** y rechace programas adicionales no solicitados.
5. En el teléfono, use solo las **tiendas oficiales** y revise los permisos que pide cada aplicación.

## Archivos descargados

- Verifique la **extensión real** del archivo: un "factura.pdf.exe" es un ejecutable.
- No ejecute archivos que no esperaba.
- Los archivos comprimidos con contraseña enviados por desconocidos son una técnica para evadir el antivirus.

## Software no autorizado (TI en la sombra)

Usar aplicaciones o servicios no aprobados —aunque sea con buena intención— puede **sacar información de la empresa** fuera de sus controles y generar problemas de licencias. Si necesita una herramienta, **solicítela** al área de tecnología.`,
          caseStudy:
            "Un diseñador necesitaba editar un video urgente y descargó de un sitio no oficial una versión \"completa y gratuita\" de un programa de edición. Al día siguiente, su equipo mostraba publicidad constante y el antivirus registró alertas. " +
            "¿Qué riesgos generó para la empresa y qué debió hacer?",
          activity:
            "Averigüe cómo se solicita software nuevo en su empresa y cuál es el catálogo de aplicaciones aprobadas.",
        },
      ],
      quiz: [
        { prompt: "Aparece una ventana que dice \"Su equipo tiene un virus, llame a este número\". ¿Qué hace?", options: ["Llama al número", "Cierra la pestaña o el navegador y, si persiste, avisa a soporte", "Instala lo que indica", "Ingresa su contraseña"], correct: 1, explanation: "Es una falsa alerta para engañarlo." },
        { prompt: "¿Cuál es la forma más segura de ingresar al portal de su banco?", options: ["Buscarlo en un buscador y entrar al primer resultado", "Desde un favorito guardado con la dirección oficial", "Desde un enlace recibido por SMS", "Desde una publicidad"], correct: 1, explanation: "Evita sitios falsos y anuncios engañosos." },
        { prompt: "El archivo \"informe.pdf.exe\" es:", options: ["Un PDF", "Un programa ejecutable", "Una imagen", "Un documento de texto"], correct: 1, explanation: "La última extensión indica el tipo real del archivo." },
        { prompt: "Necesita una herramienta que la empresa no tiene. ¿Qué hace?", options: ["La instala por su cuenta", "La solicita al área de tecnología", "Usa una versión pirata", "Usa su cuenta personal con datos de la empresa"], correct: 1, explanation: "Evita riesgos de seguridad y licencias." },
      ],
    },
    {
      title: "Redes Wi-Fi y conexiones",
      summary:
        "Las redes Wi-Fi públicas o abiertas pueden ser falsas o estar vigiladas. Para trabajar fuera de la oficina, se recomienda usar la red del teléfono " +
        "o la VPN corporativa, desactivar la conexión automática y proteger la red del hogar con una configuración adecuada.",
      lessons: [
        {
          title: "Conectarse de forma segura",
          minutes: 20,
          content: `## Riesgos de las redes públicas

- **Redes falsas** con nombres creíbles ("Aeropuerto_WiFi_Gratis", "Hotel-Invitados").
- **Interceptación** del tráfico no cifrado.
- **Portales de acceso** que piden datos personales o credenciales.
- Dispositivos de otros usuarios en la misma red que intentan acceder al suyo.

## Buenas prácticas fuera de la oficina

1. Prefiera la **conexión de datos de su teléfono** (punto de acceso personal con contraseña) antes que una Wi-Fi pública.
2. Si usa una red pública, active la **VPN corporativa** antes de acceder a sistemas de la empresa, si su empresa la provee.
3. **Verifique el nombre exacto** de la red con el personal del lugar.
4. Desactive la **conexión automática** a redes conocidas y la opción de compartir archivos.
5. Evite operaciones sensibles (banca, sistemas críticos) en redes públicas.
6. **Olvide la red** al terminar.

## La red de su hogar

- Cambie la **contraseña de administración** del router que vino de fábrica.
- Use cifrado **WPA2 o WPA3** con una contraseña robusta.
- Mantenga el router **actualizado**.
- Cree una **red de invitados** para visitas y dispositivos inteligentes (televisores, cámaras, asistentes de voz).

## En la oficina

- Conecte los equipos laborales solo a la red corporativa indicada.
- No conecte routers, repetidores ni puntos de acceso propios a la red de la empresa.
- La red de invitados es para visitas, no para equipos de trabajo.`,
          example:
            "Una gerente de ventas que viaja con frecuencia configuró su teléfono como punto de acceso con contraseña y lo usa en aeropuertos y hoteles. Para conectarse a los sistemas de la empresa siempre activa la VPN corporativa.",
          caseStudy:
            "En un café aparecen dos redes: \"Cafe_Central\" y \"Cafe_Central_Free\", ambas abiertas. Un auditor necesita enviar un informe confidencial urgente. " +
            "¿Qué riesgos existen y qué alternativas seguras tiene?",
          activity:
            "Revise la configuración de su router doméstico: verifique el tipo de cifrado, si cambió la contraseña de administración y si existe una red de invitados.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es la alternativa más segura a una Wi-Fi pública?", options: ["Otra Wi-Fi pública", "La conexión de datos del propio teléfono con contraseña", "Una red sin nombre", "La red del vecino"], correct: 1, explanation: "Reduce el riesgo de redes falsas e interceptación." },
        { prompt: "¿Para qué sirve la VPN corporativa?", options: ["Para acelerar Internet", "Para cifrar la conexión con los sistemas de la empresa", "Para descargar películas", "Para evitar actualizaciones"], correct: 1, explanation: "Protege el tráfico en redes no confiables." },
        { prompt: "¿Qué conviene configurar en el router del hogar?", options: ["Dejar la contraseña de fábrica", "Cifrado WPA2/WPA3, contraseña robusta y red de invitados", "Red abierta para comodidad", "Desactivar las actualizaciones"], correct: 1, explanation: "Son medidas básicas de protección de la red doméstica." },
      ],
    },
    {
      title: "Dispositivos personales y trabajo remoto",
      summary:
        "Usar dispositivos personales para el trabajo exige cumplir las reglas de la empresa: protección del equipo, separación de información, aplicaciones aprobadas " +
        "y reporte de pérdidas. El trabajo remoto requiere además cuidar el entorno físico, las videollamadas y la información impresa.",
      lessons: [
        {
          title: "Dispositivos personales (BYOD)",
          minutes: 20,
          content: `## Qué significa BYOD

*Bring Your Own Device* ("traiga su propio dispositivo") es el uso de teléfonos, tabletas o computadoras personales para acceder a correo, chats o sistemas de la empresa.

## Requisitos mínimos habituales

- **Bloqueo** con PIN robusto, patrón complejo o biometría.
- **Sistema operativo y aplicaciones actualizados.**
- **Cifrado** del dispositivo activado (en la mayoría de los teléfonos actuales viene activado con el bloqueo).
- Aplicaciones **solo de tiendas oficiales**.
- Acceso a la información de la empresa **solo mediante aplicaciones aprobadas** (no descargar documentos a la galería o a almacenamiento personal).
- Aceptar, cuando la empresa lo requiera, una **herramienta de gestión** que permita borrar la información corporativa en caso de pérdida.

## Separación de lo personal y lo laboral

- No reenvíe información de la empresa a sus cuentas o chats personales.
- No use la galería o la nube personal para fotos de documentos de trabajo.
- Cuidado con familiares que usan el mismo dispositivo.

## Al dejar la empresa o cambiar de dispositivo

Elimine la información y las cuentas corporativas, siguiendo el procedimiento de la empresa.`,
          example:
            "Una supervisora perdió su teléfono personal en un taxi. Como tenía el correo corporativo configurado en la aplicación aprobada, el área de tecnología eliminó a distancia solo la información de la empresa, sin afectar sus fotos personales.",
          activity:
            "Revise su teléfono: ¿tiene bloqueo, está actualizado y guarda archivos de trabajo fuera de las aplicaciones aprobadas?",
        },
        {
          title: "Trabajo remoto seguro",
          minutes: 20,
          content: `## El entorno físico

- Ubíquese donde **otras personas no vean la pantalla** ni escuchen llamadas confidenciales.
- **Bloquee** el equipo al alejarse, también en casa.
- No deje documentos impresos a la vista; destrúyalos adecuadamente.
- Evite trabajar con información confidencial en espacios públicos.

## Videollamadas

- Use la plataforma **aprobada** por la empresa.
- Revise qué se ve detrás de usted o use fondos.
- Al **compartir pantalla**, comparta solo la ventana necesaria y cierre notificaciones.
- No publique enlaces de reuniones en lugares públicos; use salas de espera o contraseñas para reuniones sensibles.
- Avise y solicite autorización antes de **grabar**.

## Herramientas colaborativas

- Publique en el canal o grupo **correcto**; revise los miembros, especialmente si hay externos.
- Use permisos adecuados al compartir documentos.
- No use chats personales para coordinar temas confidenciales.

## Equipos de la empresa en casa

- Úselos solo para trabajo y solo usted.
- No instale juegos ni programas personales.
- Transpórtelos con cuidado y nunca los deje a la vista en un vehículo.`,
          caseStudy:
            "Durante una videollamada con un cliente, un analista compartió su pantalla completa. En ese momento apareció una notificación de chat con comentarios internos sobre el precio que la empresa estaba dispuesta a aceptar. " +
            "¿Qué prácticas habrían evitado la situación?",
          activity:
            "Prepare su espacio de trabajo remoto con una lista de verificación: privacidad visual y auditiva, bloqueo de pantalla, manejo de impresiones y configuración de videollamadas.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa BYOD?", options: ["Un antivirus", "Usar dispositivos personales para tareas laborales", "Una red Wi-Fi", "Un tipo de contraseña"], correct: 1, explanation: "Bring Your Own Device: traiga su propio dispositivo." },
        { prompt: "Al compartir pantalla en una videollamada, conviene:", options: ["Compartir la pantalla completa con todo abierto", "Compartir solo la ventana necesaria y silenciar notificaciones", "Mostrar el correo", "Compartir el escritorio con archivos visibles"], correct: 1, explanation: "Evita exponer información no deseada." },
        { prompt: "¿Dónde guardar fotos de documentos de trabajo tomadas con un teléfono personal?", options: ["En la galería personal", "En la aplicación o almacenamiento corporativo aprobado", "En una red social privada", "En el chat familiar"], correct: 1, explanation: "La información de la empresa debe quedar bajo sus controles." },
        { prompt: "¿Un equipo de la empresa puede usarlo un familiar en casa?", options: ["Sí, sin restricciones", "No, debe usarse solo para trabajo y por el funcionario", "Solo para juegos", "Solo los fines de semana"], correct: 1, explanation: "El uso compartido aumenta los riesgos de seguridad." },
      ],
    },
    {
      title: "Buenas prácticas digitales",
      summary:
        "La higiene digital consiste en hábitos simples y constantes: actualizar, respaldar, ordenar cuentas y accesos, cuidar la huella digital " +
        "en redes sociales y desconfiar por defecto de lo inesperado. Pequeñas acciones diarias evitan la mayoría de los incidentes.",
      lessons: [
        {
          title: "Hábitos que protegen",
          minutes: 20,
          content: `## Diez hábitos de higiene digital

1. **Actualice** sistemas y aplicaciones cuando se solicite.
2. **Bloquee** la sesión siempre que se aleje.
3. Use **contraseñas únicas** y un gestor aprobado, con **autenticación multifactor**.
4. Guarde la información en **ubicaciones corporativas con respaldo**.
5. **Verifique** antes de hacer clic, descargar o compartir.
6. **Revise permisos** de aplicaciones y extensiones periódicamente.
7. **Cierre cuentas** y elimine aplicaciones que ya no usa.
8. **Separe** lo personal de lo laboral.
9. **Cuide su huella digital:** lo que publica puede usarse para engañarlo a usted o a su empresa.
10. **Reporte** cualquier situación extraña.

## Redes sociales y la empresa

- Siga la **política de comunicación** de la empresa antes de publicar sobre ella.
- No publique fotos que muestren pantallas, documentos, credenciales de acceso, planos o áreas restringidas.
- Revise la **configuración de privacidad** de sus perfiles.
- Recuerde que sus opiniones pueden asociarse con la empresa si figura como su empleador.

## Correo electrónico

- Use el correo corporativo solo para fines laborales.
- No se suscriba a servicios personales con el correo de la empresa.
- Revise destinatarios antes de enviar.`,
          example:
            "En una empresa constructora, un empleado publicó una foto celebrando el inicio de una obra. En el fondo se veía una pizarra con contraseñas del sistema de control de accesos. El área de seguridad la detectó, pidió retirar la publicación y cambió las contraseñas.",
          activity:
            "Evalúese con los diez hábitos de higiene digital: marque los que ya cumple y elija dos para incorporar esta semana.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es un hábito de higiene digital?", options: ["Posponer actualizaciones indefinidamente", "Revisar periódicamente permisos de aplicaciones y extensiones", "Usar la misma contraseña en todo", "Compartir el equipo"], correct: 1, explanation: "Reduce accesos innecesarios a su información." },
        { prompt: "¿Qué evitar al publicar fotos del lugar de trabajo?", options: ["Mostrar pantallas, documentos o credenciales", "Sonreír", "Mostrar el logo público", "Publicar en horario laboral"], correct: 0, explanation: "Pueden revelar información útil para atacantes." },
        { prompt: "¿Para qué usar el correo corporativo?", options: ["Para suscribirse a servicios personales", "Solo para fines laborales", "Para compras personales", "Para redes sociales"], correct: 1, explanation: "Reduce el correo no deseado y los riesgos de phishing." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Por qué mantener actualizado el navegador?", options: ["Por estética", "Porque las actualizaciones corrigen vulnerabilidades", "Para tener más pestañas", "No es necesario"], correct: 1, explanation: "Algunas vulnerabilidades se explotan con solo visitar un sitio." },
      { prompt: "Un sitio pide permitir notificaciones para \"continuar\". Lo recomendable es:", options: ["Permitirlas", "Rechazarlas", "Permitirlas y luego olvidarlas", "Compartir el sitio"], correct: 1, explanation: "Suelen usarse para enviar publicidad engañosa o enlaces maliciosos." },
      { prompt: "¿Desde dónde instalar aplicaciones en el teléfono?", options: ["Desde enlaces recibidos por mensajería", "Desde las tiendas oficiales", "Desde cualquier sitio web", "Desde memorias USB"], correct: 1, explanation: "Reducen el riesgo de aplicaciones maliciosas." },
      { prompt: "¿Qué es la TI en la sombra?", options: ["Equipos apagados", "Uso de aplicaciones o servicios no aprobados por la empresa", "Trabajo nocturno", "Un antivirus"], correct: 1, explanation: "Puede sacar información fuera de los controles corporativos." },
      { prompt: "En un aeropuerto aparece la red \"WiFi_Gratis\". ¿Qué hace?", options: ["Se conecta y accede a los sistemas", "Usa los datos de su teléfono o la VPN corporativa", "Comparte archivos", "Ingresa su contraseña en el portal"], correct: 1, explanation: "Las redes abiertas pueden ser falsas o estar vigiladas." },
      { prompt: "¿Para qué sirve una red de invitados en el hogar?", options: ["Para separar visitas y dispositivos inteligentes de los equipos de trabajo", "Para navegar más rápido", "Para ver televisión", "No sirve"], correct: 0, explanation: "Limita el alcance si un dispositivo está comprometido." },
      { prompt: "¿Qué requisito mínimo tiene un teléfono personal usado para trabajar?", options: ["Fondo de pantalla corporativo", "Bloqueo, actualizaciones y aplicaciones aprobadas", "Batería nueva", "Funda de la empresa"], correct: 1, explanation: "Son las medidas básicas de protección." },
      { prompt: "Antes de grabar una videollamada, debe:", options: ["Grabar sin avisar", "Avisar y solicitar autorización", "Compartir la grabación públicamente", "Silenciar a todos"], correct: 1, explanation: "Grabar sin consentimiento puede vulnerar derechos y políticas." },
      { prompt: "¿Qué hacer con un equipo de la empresa en un vehículo?", options: ["Dejarlo visible en el asiento", "No dejarlo a la vista o, mejor, llevarlo consigo", "Prestarlo", "Dejarlo encendido"], correct: 1, explanation: "Reduce el riesgo de robo." },
      { prompt: "Al dejar la empresa, ¿qué hace con la información corporativa en su teléfono personal?", options: ["La conserva", "La elimina siguiendo el procedimiento de la empresa", "La comparte", "La sube a su nube personal"], correct: 1, explanation: "La información pertenece a la empresa." },
      { prompt: "¿Qué indica una extensión de navegador desconocida?", options: ["Nada", "Un riesgo: puede leer lo que usted ve y escribe", "Mayor velocidad", "Una actualización"], correct: 1, explanation: "Debe revisarse con el área de tecnología." },
      { prompt: "¿Cuál es la mejor forma de ingresar a sitios sensibles?", options: ["Buscarlos cada vez", "Desde favoritos guardados con la dirección oficial", "Desde enlaces de correo", "Desde publicidad"], correct: 1, explanation: "Evita sitios falsos." },
    ],
  },
  resources: [
    { title: "Lista de verificación de trabajo remoto seguro", description: "Entorno físico, equipo, red y videollamadas." },
    { title: "Guía de configuración del router doméstico", description: "Pasos generales para cifrado, contraseñas y red de invitados." },
    { title: "Modelo de política BYOD", description: "Requisitos mínimos para usar dispositivos personales en el trabajo." },
  ],
  references: [
    { title: "Telework Guidance and Resources", publisher: "Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)", url: "https://www.cisa.gov/topics/risk-management/telework" },
    { title: "NIST Special Publication 800-46 Rev. 2: Guide to Enterprise Telework, Remote Access, and Bring Your Own Device (BYOD) Security", publisher: "National Institute of Standards and Technology (NIST, EE. UU.)", year: 2016 },
    { title: "Oficina de Seguridad del Internauta (OSI) — guías para usuarios", publisher: "INCIBE (España)", url: "https://www.osi.es/es" },
  ],
};

export default course;
