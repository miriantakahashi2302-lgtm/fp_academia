import type { Course } from "../types";

const course: Course = {
  code: "HB-004",
  academy: "HB",
  title: "Comunicación interna eficiente",
  description:
    "Curso práctico para comunicarse mejor dentro de la organización: comprender el proceso de comunicación y sus barreras, escuchar activamente, elegir el canal adecuado, " +
    "conducir reuniones productivas, escribir mensajes claros y coordinar con otras áreas sin malentendidos.",
  audience: "Todos los funcionarios, jefaturas y equipos que coordinan trabajo con otras áreas.",
  level: "basico",
  durationMinutes: 170,
  objectives: [
    "Explicar el proceso de comunicación e identificar las barreras más frecuentes.",
    "Aplicar la escucha activa en conversaciones de trabajo.",
    "Elegir el canal interno adecuado según la urgencia, la complejidad y la confidencialidad.",
    "Preparar y conducir reuniones breves, con objetivo, agenda y acuerdos registrados.",
    "Redactar correos y mensajes claros, con la idea principal al inicio y acciones concretas.",
    "Mejorar la coordinación entre áreas mediante acuerdos de servicio y entregas claras.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Comunicación efectiva", "Escucha activa", "Comunicación escrita", "Coordinación entre áreas"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "El proceso de comunicación y la escucha activa",
      summary:
        "Comunicar no es solo emitir un mensaje: es lograr que el otro lo comprenda como se quiso decir. El proceso incluye emisor, mensaje, canal, receptor, contexto y retroalimentación, " +
        "y está expuesto a barreras. La escucha activa y la confirmación reducen los malentendidos.",
      lessons: [
        {
          title: "Comunicar es lograr que el otro entienda",
          minutes: 30,
          content: `## Elementos del proceso

| Elemento | Ejemplo |
|---|---|
| Emisor | Jefa de logística |
| Mensaje | "El despacho del cliente X se adelanta al martes" |
| Canal | Correo, reunión, chat, cartelera |
| Receptor | Equipo de depósito |
| Contexto | Semana de inventario, alta carga |
| Retroalimentación | "Entendido: preparamos el pedido el lunes por la tarde" |

Los modelos clásicos de comunicación (por ejemplo, el de Shannon y Weaver) destacan el **ruido**: todo lo que distorsiona el mensaje entre quien lo envía y quien lo recibe.

## Barreras frecuentes

- **Físicas:** ruido ambiental, mala conexión, distancia.
- **Semánticas:** siglas internas, tecnicismos, palabras ambiguas ("urgente", "pronto", "lo antes posible").
- **Emocionales:** enojo, temor, prejuicios hacia el emisor.
- **De información:** exceso de mensajes, información incompleta.
- **Organizacionales:** muchos niveles intermedios, áreas aisladas.

## Palabras ambiguas → precisas

| Ambiguo | Preciso |
|---|---|
| "Urgente" | "Antes de las 15 horas de hoy" |
| "Algunos pedidos" | "Los 12 pedidos de la zona norte" |
| "Revíselo" | "Verifique que las cantidades coincidan con la orden de compra 4521" |

## Escucha activa

Concepto desarrollado por Carl Rogers y Richard Farson, consiste en escuchar para **comprender**, no para responder:
1. Atención completa (sin pantallas).
2. No interrumpir.
3. Preguntas abiertas.
4. Parafrasear: "Entonces, lo que necesita es…".
5. Confirmar acuerdos.

## Cerrar el circuito

Toda comunicación importante termina con una **confirmación**: el receptor resume lo que entendió y lo que hará. Es la mejor protección contra los malentendidos.`,
          example:
            "Un jefe de producción pidió \"aumentar la producción de envases chicos\". El turno noche duplicó la producción y se agotó el material para otro producto. El jefe quería un aumento del 10%. Desde entonces, toda instrucción se cierra con la pregunta: \"¿Qué vas a hacer exactamente y cuándo?\".",
          activity:
            "Revise los últimos cinco mensajes de trabajo que envió e identifique palabras ambiguas. Reescríbalos con datos precisos (cantidades, fechas, responsables).",
        },
      ],
      quiz: [
        { prompt: "¿Qué es el ruido en la comunicación?", options: ["Solo el sonido fuerte", "Todo lo que distorsiona el mensaje entre emisor y receptor", "Un tipo de canal", "La retroalimentación"], correct: 1, explanation: "Puede ser físico, semántico, emocional u organizacional." },
        { prompt: "¿Cuál es una forma precisa de expresar urgencia?", options: ["\"Lo antes posible\"", "\"Antes de las 15 horas de hoy\"", "\"Urgente\"", "\"Pronto\""], correct: 1, explanation: "Una fecha y hora concretas evitan interpretaciones." },
        { prompt: "¿Qué cierra el circuito de comunicación?", options: ["Enviar el mensaje", "La confirmación del receptor sobre lo que entendió y hará", "El silencio", "Una copia a todos"], correct: 1, explanation: "Asegura que se entendió lo mismo." },
      ],
    },
    {
      title: "Canales internos",
      summary:
        "Cada canal tiene ventajas y límites. La elección depende de la urgencia, la complejidad, la necesidad de registro y la confidencialidad del tema. " +
        "Acordar reglas de uso de canales reduce la saturación de mensajes y las interrupciones.",
      lessons: [
        {
          title: "El canal correcto para cada mensaje",
          minutes: 30,
          content: `## Comparación de canales

| Canal | Ideal para | Evitar para |
|---|---|---|
| Conversación presencial o videollamada | Temas complejos, sensibles o con emociones | Información que debe quedar registrada (salvo con minuta) |
| Teléfono | Urgencias, aclaraciones rápidas | Datos que hay que conservar |
| Correo electrónico | Información formal, documentos, decisiones que deben constar | Urgencias o discusiones largas |
| Chat corporativo / grupos | Coordinación rápida, consultas breves | Temas confidenciales, críticas a personas, decisiones importantes |
| Reunión | Decidir en conjunto, alinear varias áreas | Informar lo que podría ir por escrito |
| Cartelera / intranet / boletín | Comunicados generales | Mensajes que requieren respuesta |
| Sistema de tickets | Pedidos a soporte u otras áreas con seguimiento | Conversaciones personales |

## Reglas prácticas

- **Urgente de verdad:** llamada o presencial, no correo.
- **Sensible** (desempeño, salud, conflictos): siempre en privado, preferentemente en persona.
- **Decisión importante:** confirmar por escrito después de conversarla.
- **Un tema, un hilo:** no mezclar asuntos en el mismo mensaje.

## Grupos de chat de trabajo

- Usar los **canales oficiales** de la empresa para temas laborales.
- Respetar el **horario**: evitar mensajes no urgentes fuera de la jornada, salvo acuerdos del equipo.
- Nombres de grupos claros y **miembros pertinentes**.
- No reenviar información interna a grupos personales.
- No discutir ni criticar a personas en grupos.

## Saturación de información

El exceso de mensajes hace que lo importante se pierda. Ayudan:
- Acordar **qué canal para qué**.
- Usar **listas de distribución** adecuadas, no "responder a todos" por defecto.
- Indicar en el asunto si requiere acción: "[ACCIÓN] Aprobar orden 4521 antes del jueves".`,
          example:
            "Un área comercial tenía más de 15 grupos de chat y los vendedores perdían pedidos importantes entre mensajes. Acordaron: pedidos solo por el sistema, urgencias por teléfono, y un único grupo para avisos. En un mes, los pedidos perdidos bajaron a cero.",
          caseStudy:
            "Un supervisor comunica por el grupo de chat del equipo, a las 22 horas, que un compañero \"vuelve a cometer los mismos errores en las facturas\" y que \"habrá sanciones\". " +
            "Identifique los problemas de canal, horario y contenido, y proponga cómo debería haberse comunicado.",
          activity:
            "Proponga a su equipo una tabla de uso de canales: qué tipo de mensaje va por cada canal, en qué horario y con qué tiempo de respuesta esperado.",
        },
      ],
      quiz: [
        { prompt: "Para un tema sensible como el desempeño de una persona, el canal adecuado es:", options: ["Grupo de chat del equipo", "Conversación privada, preferentemente en persona", "Cartelera", "Correo con copia a todos"], correct: 1, explanation: "Protege a la persona y permite diálogo." },
        { prompt: "Una urgencia real se comunica mejor por:", options: ["Correo electrónico", "Llamada o en persona", "Cartelera", "Boletín mensual"], correct: 1, explanation: "Asegura atención inmediata." },
        { prompt: "Después de acordar una decisión importante en una conversación, conviene:", options: ["No registrar nada", "Confirmarla por escrito", "Publicarla en redes", "Olvidarla"], correct: 1, explanation: "Deja constancia y evita malentendidos." },
        { prompt: "¿Qué ayuda a reducir la saturación de mensajes?", options: ["Responder a todos siempre", "Acordar qué canal usar para cada tipo de mensaje", "Crear más grupos", "Enviar más correos"], correct: 1, explanation: "Ordena la información." },
      ],
    },
    {
      title: "Reuniones efectivas",
      summary:
        "Una reunión efectiva tiene un objetivo claro, solo los participantes necesarios, agenda con tiempos, un responsable de conducirla y cierra con acuerdos " +
        "registrados (qué, quién, cuándo). Muchas reuniones pueden reemplazarse por un mensaje bien escrito.",
      lessons: [
        {
          title: "Menos reuniones, mejores reuniones",
          minutes: 30,
          content: `## ¿Hace falta la reunión?

Antes de convocar, pregunte: **¿se puede resolver con un mensaje o un documento compartido?** Si el objetivo es solo informar, probablemente sí.

Conviene reunirse para: **decidir** en conjunto, **resolver** problemas complejos, **alinear** a varias áreas, **construir** confianza o tratar temas sensibles.

## Antes

- **Objetivo** en una frase: "Decidir el proveedor de transporte para 2027".
- **Participantes**: solo quienes deciden, aportan información o ejecutan.
- **Agenda** con tiempos y material previo enviado con anticipación.
- **Duración** acotada (15, 30 o 45 minutos).

## Durante

- **Empezar a la hora**.
- Recordar objetivo y agenda.
- Un **conductor** que cuida el tiempo y da la palabra.
- **Una persona** registra acuerdos.
- Mantener el foco: temas fuera de agenda se anotan para otro momento.
- Celulares en silencio; cámaras encendidas en videollamadas cuando sea posible.

## Al cierre (últimos 5 minutos)

Repasar **acuerdos**:

| Acuerdo | Responsable | Fecha |
|---|---|---|
| Solicitar 3 cotizaciones | Compras – Ana | 10/12 |
| Definir criterios de evaluación | Logística – Juan | 12/12 |

## Después

- Enviar la **minuta** dentro de las 24 horas.
- Hacer **seguimiento** de los acuerdos en la siguiente reunión.

## Reuniones breves diarias o semanales

Formato de 10 a 15 minutos, de pie o en línea: resultados, problemas, prioridades del día. Útiles para equipos operativos (ver CA-002 Kaizen).

## Costo de una reunión

Una reunión de 1 hora con 8 personas consume **8 horas de trabajo**. Pensar en ese costo ayuda a decidir si vale la pena y quién debe estar.`,
          example:
            "Una empresa redujo su reunión semanal de gerentes de 2 horas a 45 minutos: enviaba los indicadores por escrito el día anterior, y la reunión se dedicaba solo a decidir sobre los desvíos. Los acuerdos quedaban en una tabla compartida y se revisaban al inicio de la siguiente.",
          caseStudy:
            "Un jefe convoca a 12 personas a una reunión de 90 minutos \"para ver cómo venimos\", sin agenda. La reunión se extiende, se discuten temas variados y nadie recuerda qué se decidió. " +
            "Rediseñe la reunión: objetivo, participantes, agenda con tiempos y formato de cierre.",
          activity:
            "Para la próxima reunión que convoque o en la que participe, prepare (o proponga) objetivo, agenda con tiempos y una tabla de acuerdos. Evalúe después si se cumplió el objetivo.",
        },
      ],
      quiz: [
        { prompt: "¿Cuándo probablemente NO hace falta una reunión?", options: ["Para decidir entre varias áreas", "Cuando el objetivo es solo informar", "Para un tema sensible", "Para resolver un problema complejo"], correct: 1, explanation: "Un mensaje claro puede reemplazarla." },
        { prompt: "¿Qué debe registrarse al cierre?", options: ["Quién llegó tarde", "Acuerdos con responsable y fecha", "Los chistes", "Nada"], correct: 1, explanation: "Asegura el seguimiento." },
        { prompt: "Una reunión de 1 hora con 6 personas consume:", options: ["1 hora de trabajo", "6 horas de trabajo", "30 minutos", "12 horas"], correct: 1, explanation: "Cada participante aporta su hora." },
        { prompt: "Los temas fuera de agenda deben:", options: ["Discutirse en el momento", "Anotarse para tratarse en otro momento", "Ignorarse siempre", "Reemplazar la agenda"], correct: 1, explanation: "Mantiene el foco." },
      ],
    },
    {
      title: "Comunicación escrita",
      summary:
        "Los mensajes escritos deben entenderse en una sola lectura: idea principal al inicio, estructura breve, datos precisos, acciones con responsable y plazo, " +
        "y un asunto que indique de qué se trata y si requiere acción.",
      lessons: [
        {
          title: "Escribir para ser entendido",
          minutes: 30,
          content: `## Primero lo importante

Muchas personas leen solo las primeras líneas. Ponga **al inicio** la conclusión, el pedido o la decisión, y después los detalles. Este enfoque se relaciona con el "principio de la pirámide" de Barbara Minto: comenzar por la idea principal y luego los argumentos que la sostienen.

## Estructura de un buen correo

1. **Asunto** informativo: "[DECISIÓN] Cambio de proveedor de embalaje desde enero".
2. **Primera línea**: qué necesita o qué comunica.
3. **Contexto** breve: por qué.
4. **Detalles** en viñetas.
5. **Acciones**: quién hace qué y cuándo.
6. **Cierre** y firma.

**Ejemplo:**
> Asunto: [ACCIÓN] Aprobar compra de repuestos — antes del jueves 12
>
> Necesito su aprobación para comprar los repuestos de la envasadora 2 antes del jueves 12.
>
> - Costo: ₲ 4.800.000 (presupuesto adjunto).
> - Sin el cambio, la máquina puede detenerse en la próxima semana de alta demanda.
> - El proveedor garantiza entrega en 48 horas.
>
> Si aprueba, emito la orden de compra el mismo día.

## Claridad

- Oraciones cortas; un tema por párrafo.
- Palabras simples; explicar siglas.
- Datos precisos: cantidades, fechas, montos, nombres.
- Viñetas para listas.
- Revisar ortografía, destinatarios y adjuntos antes de enviar.

## Tono

- Cordial y profesional.
- Evitar mayúsculas sostenidas (se leen como gritos).
- No escribir con enojo (ver HB-003).
- Cuidado con la ironía: por escrito se malinterpreta.

## Destinatarios

- **Para:** quien debe actuar.
- **CC:** quien debe estar informado.
- **CCO:** para envíos masivos externos (protege direcciones).
- Evitar "Responder a todos" si no todos lo necesitan.`,
          example:
            "Un área de compras recibía correos de pedidos con información incompleta y debía preguntar varias veces. Publicó una plantilla de pedido con asunto estándar, cantidades, fecha requerida y centro de costo. El tiempo de procesamiento bajó a la mitad.",
          caseStudy:
            "Reescriba este correo para que se entienda en una sola lectura: \"Hola, les escribo porque estuvimos viendo con el equipo varias cosas del tema de los pedidos que vienen pasando y la verdad es que hay algunos problemas, así que quería ver si podemos hacer algo, porque los clientes están reclamando y además el jueves hay inventario. Saludos\". " +
            "Puede suponer datos razonables.",
          activity:
            "Tome un correo importante que deba enviar esta semana y aplíquele la estructura de seis pasos antes de enviarlo.",
        },
      ],
      quiz: [
        { prompt: "¿Dónde conviene ubicar el pedido o la conclusión en un correo?", options: ["Al final", "Al inicio", "En el adjunto", "En la firma"], correct: 1, explanation: "Muchos leen solo las primeras líneas." },
        { prompt: "¿Cuál es un asunto informativo?", options: ["\"Consulta\"", "\"[ACCIÓN] Aprobar compra de repuestos antes del jueves 12\"", "\"Hola\"", "\"Varios\""], correct: 1, explanation: "Indica tema, acción y plazo." },
        { prompt: "Escribir en mayúsculas sostenidas:", options: ["Mejora la claridad", "Se percibe como gritar", "Es obligatorio en asuntos", "No tiene efecto"], correct: 1, explanation: "Conviene evitarlo." },
        { prompt: "¿Quién va en el campo \"Para\"?", options: ["Todos los conocidos", "Quien debe actuar", "Solo el jefe", "Nadie"], correct: 1, explanation: "CC es para quien solo debe estar informado." },
      ],
    },
    {
      title: "Comunicación entre áreas",
      summary:
        "Muchos problemas de las organizaciones aparecen en las entregas entre áreas. Se previenen conociendo a los clientes internos, acordando qué se entrega, cuándo y con qué calidad, " +
        "usando canales formales para pedidos y resolviendo desacuerdos con datos y foco en el cliente final.",
      lessons: [
        {
          title: "Romper los silos",
          minutes: 25,
          content: `## Silos

Se habla de **silos** cuando las áreas trabajan aisladas, cuidan sus propios objetivos y se comunican poco o mal con las demás. Consecuencias: demoras, retrabajos, culpas cruzadas y clientes insatisfechos.

## El cliente interno

Cada área es **proveedora** de otras y **cliente** de otras (ver CA-004). Preguntas útiles:
- ¿Quién recibe mi trabajo?
- ¿Qué necesita exactamente, en qué formato y cuándo?
- ¿Cómo sé si lo recibió bien?

## Acuerdos de servicio internos

Documento breve entre dos áreas que define:

| Elemento | Ejemplo (Ventas → Logística) |
|---|---|
| Qué se entrega | Pedido completo en el sistema con dirección validada |
| Cuándo | Antes de las 15:30 para despacho en el día |
| Calidad mínima | Sin campos vacíos; condiciones especiales indicadas |
| Canal | Sistema de pedidos (no chat) |
| Respuesta | Logística confirma fecha de entrega en 2 horas |
| Excepciones | Urgencias aprobadas por el jefe de ventas, por teléfono |

## Prácticas que ayudan

- **Conocer** el trabajo del otro área (visitas, rotaciones breves).
- **Reuniones de coordinación** breves y periódicas entre áreas que interactúan mucho.
- **Indicadores compartidos** que miran el resultado para el cliente final (por ejemplo, entregas a tiempo), no solo los de cada área.
- **Canales formales** para pedidos, con seguimiento.
- **Hablar con datos**, no con culpas: "El 18% de los pedidos llegó sin dirección validada" en lugar de "Ventas siempre manda todo mal".

## Cuando hay conflicto entre áreas

1. Describir el problema con hechos y datos.
2. Recordar el objetivo común: el cliente.
3. Buscar la causa en el proceso, no en las personas.
4. Acordar cambios concretos y revisarlos.
5. Si no hay acuerdo, escalar juntos, no por separado.`,
          example:
            "Ventas y Logística de una distribuidora discutían todas las semanas por pedidos tarde. Firmaron un acuerdo de servicio con horario de corte y formato de pedido, y crearon un indicador compartido de entregas a tiempo. En tres meses pasaron de 82% a 95% de entregas a tiempo y las discusiones se transformaron en una revisión semanal de 15 minutos.",
          caseStudy:
            "Mantenimiento se queja de que Producción reporta fallas \"por WhatsApp, a cualquier hora y sin datos\"; Producción se queja de que Mantenimiento \"nunca viene a tiempo\". " +
            "Proponga un acuerdo de servicio entre ambas áreas con los seis elementos de la tabla.",
          activity:
            "Identifique el área con la que más interactúa su equipo y redacte un borrador de acuerdo de servicio para proponerle.",
        },
      ],
      quiz: [
        { prompt: "¿Qué son los silos organizacionales?", options: ["Depósitos de granos", "Áreas que trabajan aisladas y se comunican poco con las demás", "Un tipo de reunión", "Un software"], correct: 1, explanation: "Generan demoras y culpas cruzadas." },
        { prompt: "Un acuerdo de servicio interno define:", options: ["Los sueldos", "Qué se entrega, cuándo, con qué calidad y por qué canal", "Las vacaciones", "El organigrama"], correct: 1, explanation: "Ordena las entregas entre áreas." },
        { prompt: "¿Cuál es una forma constructiva de plantear un problema entre áreas?", options: ["\"Ustedes siempre lo hacen mal\"", "\"El 18% de los pedidos llegó sin dirección validada; ¿cómo lo resolvemos?\"", "No decir nada", "Quejarse con terceros"], correct: 1, explanation: "Usa datos y busca soluciones." },
        { prompt: "Los indicadores compartidos ayudan porque:", options: ["Miden el resultado para el cliente final que ambas áreas comparten", "Reemplazan la comunicación", "Asignan culpas", "Eliminan los procesos"], correct: 0, explanation: "Alinean a las áreas en un objetivo común." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "La comunicación es exitosa cuando:", options: ["Se envía el mensaje", "El receptor comprende lo que se quiso decir", "Se usa el correo", "Se repite muchas veces"], correct: 1, explanation: "El objetivo es la comprensión." },
      { prompt: "Usar siglas internas con personas nuevas es una barrera:", options: ["Física", "Semántica", "Emocional", "Organizacional"], correct: 1, explanation: "Afecta la comprensión del significado." },
      { prompt: "Parafrasear sirve para:", options: ["Interrumpir", "Confirmar que se comprendió correctamente", "Cambiar de tema", "Ganar tiempo"], correct: 1, explanation: "Es parte de la escucha activa." },
      { prompt: "Una crítica al desempeño de alguien nunca debería hacerse en:", options: ["Una conversación privada", "Un grupo de chat del equipo", "Una reunión individual", "Una entrevista de seguimiento"], correct: 1, explanation: "Expone a la persona públicamente." },
      { prompt: "El campo CCO se usa para:", options: ["Quien debe actuar", "Envíos masivos que deben proteger las direcciones", "El jefe", "Adjuntos"], correct: 1, explanation: "Evita exponer correos de terceros." },
      { prompt: "Antes de convocar una reunión, conviene preguntarse:", options: ["Quién trae café", "Si se puede resolver con un mensaje o documento", "Cuántas personas invitar como mínimo", "Nada"], correct: 1, explanation: "Ahorra tiempo de todos." },
      { prompt: "Una minuta de reunión debe enviarse:", options: ["Un mes después", "Dentro de las 24 horas", "Nunca", "Solo si alguien la pide"], correct: 1, explanation: "Mientras los acuerdos están frescos." },
      { prompt: "En un correo, la información principal va:", options: ["Al final", "Al inicio", "En la firma", "En el asunto únicamente"], correct: 1, explanation: "Facilita la lectura." },
      { prompt: "\"Lo antes posible\" es un ejemplo de:", options: ["Mensaje preciso", "Palabra ambigua que conviene reemplazar por una fecha y hora", "Buena práctica", "Asunto ideal"], correct: 1, explanation: "Cada persona lo interpreta distinto." },
      { prompt: "Un acuerdo de servicio entre Ventas y Logística podría establecer:", options: ["Horario de corte para pedidos y formato requerido", "Los cumpleaños del equipo", "El menú del comedor", "Las vacaciones"], correct: 0, explanation: "Define las entregas entre áreas." },
      { prompt: "Ante un conflicto entre áreas, se recomienda:", options: ["Buscar culpables", "Usar datos, recordar el objetivo común y buscar causas en el proceso", "No hablar", "Escalar por separado"], correct: 1, explanation: "Orienta hacia soluciones." },
      { prompt: "¿Qué canal es adecuado para un pedido que necesita seguimiento a otra área?", options: ["Un comentario en el pasillo", "Un sistema de tickets o canal formal", "Una red social", "Un grupo personal de chat"], correct: 1, explanation: "Permite registro y seguimiento." },
    ],
  },
  resources: [
    { title: "Tabla de uso de canales internos", description: "Qué mensaje va por cada canal, horario y tiempo de respuesta." },
    { title: "Plantilla de agenda y minuta de reunión", description: "Objetivo, participantes, agenda con tiempos y tabla de acuerdos." },
    { title: "Plantilla de correo claro", description: "Asunto, idea principal, contexto, detalles, acciones y cierre." },
    { title: "Modelo de acuerdo de servicio entre áreas", description: "Seis elementos para acordar entregas internas." },
  ],
  references: [
    { title: "The Mathematical Theory of Communication", publisher: "Claude E. Shannon y Warren Weaver. University of Illinois Press", year: 1949 },
    { title: "Active Listening", publisher: "Carl R. Rogers y Richard E. Farson. Industrial Relations Center, University of Chicago", year: 1957 },
    { title: "The Pyramid Principle: Logic in Writing and Thinking", publisher: "Barbara Minto. Minto International", year: 1987 },
    { title: "Death by Meeting", publisher: "Patrick Lencioni. Jossey-Bass", year: 2004 },
  ],
};

export default course;
