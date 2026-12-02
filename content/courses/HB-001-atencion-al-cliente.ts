import type { Course } from "../types";

const course: Course = {
  code: "HB-001",
  academy: "HB",
  title: "Atención al cliente (ATC) de excelencia",
  description:
    "Curso práctico para brindar una atención al cliente cordial, eficaz y coherente en todos los canales: presencial, telefónico, correo, WhatsApp y redes. " +
    "Incluye técnicas de comunicación, manejo de clientes molestos y reclamos, y prácticas para medir y mejorar la experiencia del cliente.",
  audience: "Personal de atención al público, cajas, recepción, ventas, centros de llamadas, soporte, cobranzas y cualquier funcionario en contacto con clientes.",
  level: "basico",
  durationMinutes: 180,
  objectives: [
    "Explicar qué es la experiencia del cliente y la importancia de cada momento de contacto.",
    "Aplicar técnicas de comunicación verbal, no verbal y escrita en la atención.",
    "Atender con un protocolo claro en los canales presencial, telefónico y digital.",
    "Manejar clientes molestos y gestionar reclamos de forma profesional.",
    "Contribuir a medir y mejorar la calidad del servicio y la fidelidad de los clientes.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Orientación al cliente", "Comunicación efectiva", "Manejo de situaciones difíciles", "Resolución de problemas"],
  passingScore: 70,
  certificateValidityMonths: 24,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "El cliente y su experiencia",
      summary:
        "La experiencia del cliente es la suma de todas sus interacciones con la empresa. Cada contacto es un \"momento de la verdad\" que fortalece o debilita la relación. " +
        "Un cliente bien atendido vuelve y recomienda; uno mal atendido se va y lo cuenta.",
      lessons: [
        {
          title: "Momentos de la verdad",
          minutes: 25,
          content: `## ¿Quién es el cliente?

- **Cliente externo:** quien compra, usa o podría usar nuestros productos y servicios.
- **Cliente interno:** el compañero o área que depende de nuestro trabajo. Una mala atención interna termina afectando al cliente externo.

## Experiencia del cliente

Es la **percepción global** que el cliente se forma a partir de todos sus contactos: publicidad, llamada, visita al local, entrega, factura, servicio posventa, reclamo.

## Momentos de la verdad

Jan Carlzon, ex presidente de la aerolínea SAS, popularizó la idea de los **momentos de la verdad**: cada instante en que el cliente entra en contacto con la empresa y se forma una opinión. Ejemplos:
- El saludo al entrar al local.
- El tiempo de espera en la línea telefónica.
- La respuesta a un mensaje de WhatsApp.
- La forma en que se le explica una demora.

**Un solo momento negativo puede borrar varios positivos.**

## Lo que el cliente espera (en casi todos los rubros)

1. **Que lo atiendan con respeto y amabilidad.**
2. **Que le resuelvan** su necesidad, o le digan con claridad cómo y cuándo.
3. **Rapidez** razonable.
4. **Que se cumpla lo prometido.**
5. **No tener que repetir** su caso a varias personas.

## Por qué importa

- Retener un cliente suele costar mucho menos que conseguir uno nuevo.
- Los clientes satisfechos **recomiendan**; los insatisfechos lo **comentan** a muchas más personas, hoy también en redes sociales.
- Muchos clientes insatisfechos **no reclaman**: simplemente dejan de comprar.`,
          example:
            "Una farmacia de barrio compite con cadenas grandes gracias a su atención: los empleados recuerdan el nombre de los clientes frecuentes, avisan por WhatsApp cuando llega un medicamento encargado y explican con paciencia las indicaciones. Su clientela se mantiene fiel aunque los precios no siempre sean los más bajos.",
          activity:
            "Dibuje el recorrido de un cliente de su empresa desde el primer contacto hasta el servicio posventa e identifique tres momentos de la verdad. Indique qué podría salir mal en cada uno.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es un momento de la verdad?", options: ["La firma de un contrato", "Cada instante en que el cliente entra en contacto con la empresa y se forma una opinión", "El cierre del mes", "Una auditoría"], correct: 1, explanation: "Cada contacto suma o resta en la percepción del cliente." },
        { prompt: "¿Quién es un cliente interno?", options: ["Un cliente que entra al local", "El compañero o área que depende de nuestro trabajo", "El dueño de la empresa", "Un proveedor externo"], correct: 1, explanation: "La calidad interna impacta en la atención externa." },
        { prompt: "¿Qué hacen muchos clientes insatisfechos?", options: ["Siempre reclaman", "Dejan de comprar sin reclamar", "Felicitan a la empresa", "Compran más"], correct: 1, explanation: "Por eso cada reclamo es una oportunidad valiosa." },
      ],
    },
    {
      title: "Comunicación con el cliente",
      summary:
        "La atención de calidad se apoya en la escucha activa, un lenguaje claro y positivo, una comunicación no verbal coherente y la empatía. " +
        "Lo que se dice importa, y la forma en que se dice importa tanto o más.",
      lessons: [
        {
          title: "Escuchar, comprender y responder",
          minutes: 30,
          content: `## Escucha activa

1. **Prestar atención completa:** dejar otras tareas, mirar a la persona.
2. **No interrumpir.**
3. **Preguntar** para comprender: "¿Me podría contar qué ocurrió?", "¿Desde cuándo?".
4. **Parafrasear:** "Si entiendo bien, el pedido llegó incompleto y necesita el producto para el jueves".
5. **Confirmar** el siguiente paso.

## Lenguaje positivo

| Evite | Prefiera |
|---|---|
| "No se puede." | "Lo que sí podemos hacer es…" |
| "No es mi área." | "Le comunico con la persona que lo resuelve" o "Me encargo de derivarlo" |
| "Usted se equivocó." | "Revisemos juntos los datos." |
| "Es la política de la empresa." | "Esto se hace así por… y la alternativa es…" |
| "Espere." | "¿Me permite un momento para verificarlo?" |

## Comunicación no verbal

- Contacto visual y sonrisa genuina.
- Postura abierta, sin brazos cruzados.
- Tono de voz cordial y volumen adecuado.
- Presentación personal acorde a la imagen de la empresa.
- En el teléfono, **la sonrisa se escucha**: el tono transmite actitud.

## Empatía

Es ponerse en el lugar del cliente y **reconocer su situación**, aunque no se pueda darle todo lo que pide: "Entiendo que es muy molesto esperar un repuesto cuando necesita el vehículo para trabajar".

Empatía **no es** darle siempre la razón ni prometer lo imposible.

## Claridad

- Use palabras sencillas; evite siglas internas.
- Confirme datos importantes (fechas, montos, direcciones).
- Diga **qué** va a pasar, **quién** lo hará y **cuándo**.`,
          example:
            "Un cliente llama molesto porque su conexión de internet no funciona. El agente escucha sin interrumpir, resume el problema, reconoce la molestia, explica que hay un corte en la zona con reparación estimada para las 18 horas y se compromete a enviar un mensaje cuando se normalice. El cliente cierra la llamada tranquilo, aunque el problema sigue.",
          caseStudy:
            "Una cliente pregunta en caja por una promoción que terminó ayer. El cajero responde: \"Eso ya no existe, es la política\". La cliente se va molesta. " +
            "Reescriba la respuesta aplicando lenguaje positivo y empatía, y proponga una alternativa razonable.",
          activity:
            "Escriba cinco frases que se usan habitualmente en su área y que convendría reemplazar por lenguaje positivo. Proponga la versión mejorada de cada una.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es parafrasear?", options: ["Repetir textualmente", "Resumir con sus palabras lo que dijo el cliente para confirmar que entendió", "Cambiar de tema", "Interrumpir"], correct: 1, explanation: "Demuestra comprensión y evita malentendidos." },
        { prompt: "¿Cuál es un ejemplo de lenguaje positivo?", options: ["\"No se puede\"", "\"Lo que sí podemos hacer es…\"", "\"No es mi área\"", "\"Usted se equivocó\""], correct: 1, explanation: "Orienta hacia soluciones." },
        { prompt: "La empatía significa:", options: ["Darle siempre la razón al cliente", "Reconocer la situación del cliente y su sentir", "Prometer lo que pida", "Evitar al cliente"], correct: 1, explanation: "Se puede ser empático sin prometer lo imposible." },
        { prompt: "En la atención telefónica, ¿qué transmite la actitud?", options: ["El color del uniforme", "El tono de voz", "El tamaño del escritorio", "Nada"], correct: 1, explanation: "\"La sonrisa se escucha\"." },
      ],
    },
    {
      title: "Atención presencial, telefónica y digital",
      summary:
        "Cada canal tiene su protocolo, pero todos comparten los mismos principios: saludo, identificación de la necesidad, solución o derivación clara, confirmación y cierre. " +
        "En los canales digitales se suman la rapidez de respuesta, la redacción cuidada y la protección de datos.",
      lessons: [
        {
          title: "Protocolos por canal",
          minutes: 30,
          content: `## Protocolo base de atención (5 pasos)

1. **Saludo** cordial y presentación.
2. **Identificación** de la necesidad con preguntas y escucha.
3. **Solución** o derivación responsable (sin "pasar la pelota").
4. **Confirmación** de lo acordado: qué, quién y cuándo.
5. **Cierre** amable: "¿Hay algo más en lo que pueda ayudarle?"

## Presencial

- Saludar apenas el cliente llega, aunque esté atendiendo a otro: "En un momento lo atiendo".
- Respetar el orden de llegada.
- Mantener el puesto ordenado y el teléfono personal guardado.
- Acompañar o indicar con claridad si debe ir a otro sector.

## Telefónica

- Atender rápido (idealmente antes del tercer timbre).
- Saludo estándar: empresa, nombre, ofrecimiento de ayuda.
- Pedir permiso antes de poner en espera e informar el tiempo aproximado.
- Si se transfiere, explicar el caso a quien recibe para que el cliente no repita.
- Tomar nota de los datos y confirmar los números.

## Correo electrónico

- Asunto claro, saludo, respuesta concreta, próximos pasos y firma completa.
- Responder dentro del plazo definido por la empresa.
- Revisar ortografía y destinatarios antes de enviar.

## WhatsApp, chat y redes sociales

- Responder con **rapidez**; si no es posible resolver de inmediato, confirmar recepción y plazo.
- Tono cordial y profesional, sin exceso de emojis ni abreviaturas.
- Usar mensajes breves y ordenados.
- **No solicitar datos sensibles** (contraseñas, números completos de tarjeta) por estos canales.
- En redes sociales, ante un reclamo público: responder con cortesía y **pasar a un canal privado** para los datos.
- Usar solo las cuentas oficiales de la empresa.

## Consistencia

El cliente espera la **misma calidad y la misma información** por cualquier canal. Registre las interacciones en el sistema para que cualquier compañero pueda continuar el caso.`,
          example:
            "Una empresa de seguros definió que todo mensaje de WhatsApp recibido en horario laboral debe tener respuesta en menos de 15 minutos, aunque sea para informar que se está revisando el caso. Las quejas por \"nadie me responde\" prácticamente desaparecieron.",
          caseStudy:
            "Un cliente escribe por la red social de la empresa, en un comentario público: \"Tres días esperando y nadie me resuelve, pésimo servicio\". El community manager quiere borrar el comentario. " +
            "¿Qué debería hacer? Redacte la respuesta pública y describa los pasos siguientes.",
          activity:
            "Redacte el saludo telefónico estándar y una plantilla de respuesta por WhatsApp para su área, aplicando el protocolo de cinco pasos.",
        },
      ],
      quiz: [
        { prompt: "¿Qué paso del protocolo evita malentendidos sobre lo acordado?", options: ["Saludo", "Confirmación", "Cierre", "Despedida"], correct: 1, explanation: "Se confirma qué, quién y cuándo." },
        { prompt: "Al transferir una llamada, conviene:", options: ["Transferir sin explicar", "Explicar el caso a quien recibe para que el cliente no repita", "Cortar si no sabe", "Dejar en espera indefinida"], correct: 1, explanation: "Evita que el cliente cuente todo de nuevo." },
        { prompt: "Ante un reclamo público en redes sociales:", options: ["Borrarlo", "Responder con cortesía y continuar por un canal privado", "Discutir públicamente", "Ignorarlo"], correct: 1, explanation: "Muestra compromiso y protege los datos del cliente." },
        { prompt: "¿Qué no se debe pedir por WhatsApp?", options: ["El nombre", "Datos sensibles como contraseñas o números completos de tarjeta", "El número de pedido", "El horario de contacto"], correct: 1, explanation: "Protege al cliente y a la empresa." },
      ],
    },
    {
      title: "Clientes difíciles y reclamos",
      summary:
        "Un cliente molesto necesita primero ser escuchado. Con calma, empatía y un método claro —escuchar, reconocer, disculparse cuando corresponde, resolver, " +
        "confirmar y registrar— la mayoría de los reclamos se convierten en oportunidades para recuperar la confianza.",
      lessons: [
        {
          title: "Método para atender reclamos",
          minutes: 30,
          content: `## Comprender el enojo

Detrás del enojo suele haber una **necesidad no atendida**, una expectativa incumplida o la sensación de no ser escuchado. El cliente está enojado con la situación, **no con usted** personalmente.

## Método ESCUCHAR

| Paso | Qué hacer |
|---|---|
| **Escuchar** | Dejar que se exprese sin interrumpir ni justificarse |
| **Reconocer** | "Entiendo su molestia; tiene razón en que esto no debió ocurrir" |
| **Disculparse** | Cuando corresponde, en nombre de la empresa, sin culpar a otros |
| **Preguntar** | Datos necesarios para resolver |
| **Resolver** | Ofrecer la solución posible o alternativas concretas |
| **Confirmar** | Qué se hará, quién y cuándo; verificar que el cliente está de acuerdo |
| **Registrar** | Dejar el caso documentado para seguimiento y análisis |

## Qué evitar

- Discutir, alzar la voz o ponerse a la defensiva.
- Culpar a otra área o a un compañero frente al cliente.
- Prometer lo que no puede cumplir.
- Frases como "cálmese" (suelen aumentar el enojo).

## Límites

La empresa no debe tolerar **insultos, amenazas ni agresiones**. Ante estas situaciones:
- Mantener la calma y advertir con respeto: "Quiero ayudarle, pero necesito que hablemos sin insultos".
- Si continúa, **pedir apoyo** al supervisor o a seguridad según el procedimiento.
- Registrar lo ocurrido.

## Después del reclamo

- Hacer **seguimiento** hasta que el caso se resuelva.
- Informar al cliente si hay demoras.
- Aportar la información para que la empresa **analice causas** y evite que se repita (ver CA-005).

> Un reclamo bien resuelto puede generar más lealtad que una compra sin problemas.`,
          example:
            "Un cliente llega a la ferretería furioso porque la pintura comprada no era del color indicado. La vendedora escucha, reconoce el error de mezcla, se disculpa, prepara de nuevo la pintura sin costo y le regala el envío. El cliente vuelve la semana siguiente y comenta lo bien que fue atendido.",
          caseStudy:
            "Un cliente telefónico grita porque le cobraron dos veces la cuota. El agente responde: \"Señor, cálmese, eso lo hace el área de cobranzas, no yo\". " +
            "Identifique los errores y reescriba la interacción aplicando el método ESCUCHAR.",
          activity:
            "Recuerde un reclamo real que haya atendido o presenciado. Analícelo con el método ESCUCHAR: qué pasos se cumplieron y cuáles faltaron.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es el primer paso ante un cliente molesto?", options: ["Explicar la política", "Escuchar sin interrumpir", "Derivarlo de inmediato", "Pedirle que se calme"], correct: 1, explanation: "El cliente necesita primero ser escuchado." },
        { prompt: "¿Qué frase conviene evitar con un cliente enojado?", options: ["\"Entiendo su molestia\"", "\"Cálmese\"", "\"Vamos a resolverlo\"", "\"Gracias por avisarnos\""], correct: 1, explanation: "Suele aumentar el enojo." },
        { prompt: "Ante insultos o amenazas, el funcionario debe:", options: ["Responder de la misma forma", "Mantener la calma, poner un límite respetuoso y pedir apoyo si continúa", "Cortar sin decir nada", "Tolerar todo"], correct: 1, explanation: "Se protege al funcionario y se mantiene el profesionalismo." },
        { prompt: "¿Por qué registrar cada reclamo?", options: ["Para sancionar al cliente", "Para dar seguimiento y analizar causas que eviten su repetición", "Por costumbre", "No es necesario"], correct: 1, explanation: "Los reclamos son información para mejorar." },
      ],
    },
    {
      title: "Calidad de servicio y fidelización",
      summary:
        "La calidad del servicio se mide con indicadores como tiempo de respuesta, resolución en el primer contacto, satisfacción y recomendación. Los estándares de servicio, " +
        "la retroalimentación y los pequeños detalles construyen clientes fieles.",
      lessons: [
        {
          title: "Medir y mejorar la atención",
          minutes: 25,
          content: `## Indicadores frecuentes

| Indicador | Qué mide |
|---|---|
| Tiempo de espera / de primera respuesta | Rapidez |
| Resolución en el primer contacto | Eficacia |
| Satisfacción del cliente (por ejemplo, encuesta de 1 a 5 al finalizar) | Percepción del servicio |
| Índice de recomendación (escala de 0 a 10: "¿Recomendaría…?") | Lealtad |
| Reclamos por cada 1.000 atenciones | Problemas |
| Clientes recurrentes | Fidelidad |

## Índice de recomendación (cálculo habitual)

Se pregunta: "Del 0 al 10, ¿qué tan probable es que nos recomiende?"
- **Promotores:** 9–10. **Pasivos:** 7–8. **Detractores:** 0–6.
- **Índice = % promotores − % detractores.**

Ejemplo: 200 respuestas; 120 promotores (60%), 50 pasivos, 30 detractores (15%). Índice = 60 − 15 = **45**.

## Estándares de servicio

Compromisos concretos y medibles, por ejemplo:
- Saludar a todo cliente dentro de los 10 segundos de su llegada.
- Responder mensajes en menos de 15 minutos en horario laboral.
- Resolver o dar respuesta a reclamos en un máximo de 48 horas.

## Fidelización

- **Recordar** al cliente y sus preferencias (respetando la privacidad).
- **Cumplir siempre** lo prometido; si algo cambia, avisar antes.
- **Agradecer** la preferencia.
- **Pequeños detalles** que sorprenden positivamente.
- **Pedir opinión** y mostrar que se actuó a partir de ella.

## Su aporte

Cada funcionario influye en estos resultados. Comparta con su equipo lo que los clientes piden o critican con frecuencia: es información valiosa para mejorar procesos (ver CA-002 Kaizen).`,
          example:
            "Un taller mecánico empezó a enviar un mensaje a cada cliente dos días después del servicio preguntando cómo funciona el vehículo. Detectaron problemas antes de que se convirtieran en reclamos y su índice de recomendación mejoró notablemente en seis meses.",
          caseStudy:
            "Un local de comidas obtuvo en un mes: 400 encuestas de recomendación, 180 promotores, 140 pasivos y 80 detractores. Los comentarios de detractores mencionan demoras en la entrega. " +
            "Calcule el índice de recomendación y proponga dos estándares de servicio y un indicador para mejorar.",
          activity:
            "Proponga tres estándares de servicio medibles para su área y el indicador con el que verificaría cada uno.",
        },
      ],
      quiz: [
        { prompt: "En el índice de recomendación, ¿quiénes son promotores?", options: ["Quienes responden 0 a 6", "Quienes responden 7 u 8", "Quienes responden 9 o 10", "Todos"], correct: 2, explanation: "Los más dispuestos a recomendar." },
        { prompt: "Con 50% de promotores y 20% de detractores, el índice es:", options: ["70", "30", "50", "20"], correct: 1, explanation: "50 − 20 = 30." },
        { prompt: "¿Qué mide la resolución en el primer contacto?", options: ["La rapidez del saludo", "La eficacia para resolver sin que el cliente vuelva a contactar", "La cantidad de llamadas", "El tiempo de almuerzo"], correct: 1, explanation: "Es un indicador clave de eficacia." },
        { prompt: "¿Cuál es un estándar de servicio bien definido?", options: ["\"Atender bien\"", "\"Responder mensajes en menos de 15 minutos en horario laboral\"", "\"Ser amables\"", "\"Hacer lo posible\""], correct: 1, explanation: "Es concreto y medible." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "La experiencia del cliente es:", options: ["Solo el precio", "La percepción global formada en todos sus contactos con la empresa", "La publicidad", "El producto únicamente"], correct: 1, explanation: "Incluye cada interacción." },
      { prompt: "Un momento negativo en la atención:", options: ["No tiene efecto", "Puede borrar varias experiencias positivas", "Siempre se olvida", "Mejora la relación"], correct: 1, explanation: "Por eso cada contacto importa." },
      { prompt: "¿Qué evita que el cliente repita su caso varias veces?", options: ["Transferir sin explicar", "Registrar las interacciones y explicar el caso al derivar", "Cortar la llamada", "Pedir que vuelva mañana"], correct: 1, explanation: "La continuidad mejora la experiencia." },
      { prompt: "\"No es mi área\" debería reemplazarse por:", options: ["\"Llame a otro número\"", "\"Me encargo de derivarlo con quien lo resuelve\"", "\"No sé\"", "\"Vuelva otro día\""], correct: 1, explanation: "Asume la responsabilidad de la derivación." },
      { prompt: "¿Qué significa escuchar activamente?", options: ["Pensar la respuesta mientras el cliente habla", "Prestar atención, no interrumpir, preguntar y parafrasear", "Escribir mensajes mientras escucha", "Interrumpir para ahorrar tiempo"], correct: 1, explanation: "Asegura comprender la necesidad real." },
      { prompt: "Antes de poner una llamada en espera, conviene:", options: ["Hacerlo sin avisar", "Pedir permiso e indicar el tiempo aproximado", "Cortar", "Transferir a cualquier interno"], correct: 1, explanation: "Respeta el tiempo del cliente." },
      { prompt: "Por WhatsApp, si no puede resolver de inmediato:", options: ["No responde hasta tener la solución", "Confirma la recepción e informa un plazo", "Envía muchos emojis", "Pide la contraseña del cliente"], correct: 1, explanation: "El cliente necesita saber que fue atendido." },
      { prompt: "En el método ESCUCHAR, después de reconocer y disculparse corresponde:", options: ["Preguntar y resolver", "Discutir", "Cerrar el caso", "Derivar sin explicación"], correct: 0, explanation: "Se recopilan los datos y se ofrece solución." },
      { prompt: "Culpar a otra área frente al cliente:", options: ["Es recomendable", "Daña la imagen de toda la empresa", "Resuelve el problema", "Es obligatorio"], correct: 1, explanation: "Para el cliente, la empresa es una sola." },
      { prompt: "Con 300 respuestas, 150 promotores y 60 detractores, el índice de recomendación es:", options: ["30", "50", "20", "70"], correct: 0, explanation: "50% − 20% = 30." },
      { prompt: "¿Qué práctica fideliza clientes?", options: ["Cumplir siempre lo prometido y avisar antes si algo cambia", "Prometer más de lo posible", "Ignorar opiniones", "Responder solo reclamos públicos"], correct: 0, explanation: "La confianza se construye cumpliendo." },
      { prompt: "Un reclamo bien resuelto puede:", options: ["Generar más lealtad que una compra sin problemas", "Perder siempre al cliente", "No tener efecto", "Aumentar los costos sin beneficio"], correct: 0, explanation: "Demuestra compromiso de la empresa." },
    ],
  },
  resources: [
    { title: "Guion de atención telefónica", description: "Saludo, preguntas, espera, transferencia y cierre." },
    { title: "Plantillas de respuesta por WhatsApp y correo", description: "Recepción, demora, solución y cierre." },
    { title: "Tarjeta del método ESCUCHAR", description: "Siete pasos para atender reclamos, para tener a mano." },
    { title: "Tablero de indicadores de atención", description: "Tiempo de respuesta, resolución en primer contacto, satisfacción y recomendación." },
  ],
  references: [
    { title: "Moments of Truth", publisher: "Jan Carlzon. Ballinger Publishing", year: 1987 },
    { title: "The One Number You Need to Grow", publisher: "Frederick F. Reichheld. Harvard Business Review", year: 2003 },
    { title: "SERVQUAL: A Multiple-Item Scale for Measuring Consumer Perceptions of Service Quality", publisher: "A. Parasuraman, V. A. Zeithaml y L. L. Berry. Journal of Retailing, 64(1)", year: 1988 },
    { title: "ISO 10002 — Satisfacción del cliente: directrices para el tratamiento de las quejas (referencia general)", publisher: "International Organization for Standardization (ISO)" },
  ],
};

export default course;
