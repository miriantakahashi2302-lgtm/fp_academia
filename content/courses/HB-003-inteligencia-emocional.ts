import type { Course } from "../types";

const course: Course = {
  code: "HB-003",
  academy: "HB",
  title: "Inteligencia emocional en el trabajo",
  description:
    "Curso práctico para reconocer y gestionar las propias emociones, comprender las de los demás y relacionarse mejor en el trabajo. " +
    "Aborda autoconocimiento, autorregulación, motivación, empatía, habilidades sociales y manejo saludable del estrés.",
  audience: "Todos los funcionarios, en especial quienes trabajan en equipo, atienden clientes o conducen personas.",
  level: "basico",
  durationMinutes: 180,
  objectives: [
    "Explicar qué es la inteligencia emocional y por qué influye en el desempeño y la convivencia laboral.",
    "Identificar las propias emociones, sus desencadenantes y su efecto en la conducta.",
    "Aplicar técnicas para regular reacciones impulsivas en situaciones de tensión.",
    "Sostener la motivación ante dificultades y frustraciones.",
    "Practicar la empatía y la escucha para comprender a compañeros y clientes.",
    "Utilizar habilidades sociales para colaborar, dar opiniones y resolver desacuerdos.",
    "Reconocer señales de estrés y aplicar estrategias de cuidado.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Autoconocimiento", "Autocontrol", "Empatía", "Relaciones interpersonales", "Manejo del estrés"],
  passingScore: 70,
  disclaimer:
    "Este curso tiene fines formativos y no reemplaza la atención de profesionales de la salud mental. Si usted atraviesa una situación de malestar persistente, " +
    "consulte con un profesional o con los servicios de apoyo disponibles en su empresa o comunidad.",
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Autoconocimiento",
      summary:
        "La inteligencia emocional es la capacidad de reconocer, comprender y gestionar las emociones propias y ajenas. Comienza por el autoconocimiento: " +
        "identificar qué sentimos, por qué y cómo influye en lo que hacemos y decimos.",
      lessons: [
        {
          title: "Reconocer lo que siento",
          minutes: 30,
          content: `## ¿Qué es la inteligencia emocional?

El concepto fue planteado en la investigación académica por **Peter Salovey y John Mayer** (1990) y popularizado por **Daniel Goleman** (1995). Se suele describir en cinco componentes:

| Componente | Pregunta clave |
|---|---|
| Autoconocimiento | ¿Qué estoy sintiendo y por qué? |
| Autorregulación | ¿Cómo manejo lo que siento? |
| Motivación | ¿Qué me impulsa a seguir? |
| Empatía | ¿Qué siente y necesita el otro? |
| Habilidades sociales | ¿Cómo me relaciono y colaboro? |

## Las emociones no son buenas ni malas

Todas cumplen una función: el **miedo** protege, el **enojo** señala un límite o una injusticia, la **tristeza** ayuda a procesar pérdidas, la **alegría** refuerza lo que valoramos. El problema no es sentir, sino **cómo actuamos** a partir de lo que sentimos.

## Ampliar el vocabulario emocional

Decir "estoy mal" es impreciso. Nombrar con más exactitud ayuda a gestionar:
- En lugar de "enojado": frustrado, molesto, irritado, indignado.
- En lugar de "mal": cansado, preocupado, desanimado, ansioso.

## Desencadenantes

Situaciones que suelen provocarnos reacciones intensas: críticas en público, interrupciones, sentir que no nos escuchan, plazos imposibles. **Conocerlos permite anticiparse.**

## Señales del cuerpo

Tensión en hombros, calor en la cara, respiración rápida, nudo en el estómago: el cuerpo avisa antes de que actuemos. Aprender a notarlo da unos segundos para elegir la respuesta.

## Práctica diaria: registro emocional

Al final del día, anote brevemente: **situación → emoción (con nombre preciso) → qué hice → qué resultado tuvo**.`,
          example:
            "Un analista notó, gracias a un registro emocional de dos semanas, que se irritaba especialmente cuando le pedían tareas urgentes al final del día. Habló con su jefa y acordaron un horario de corte para pedidos urgentes. Bajaron los roces y su trabajo mejoró.",
          activity:
            "Durante cinco días, complete el registro emocional (situación, emoción, conducta, resultado). Al final, identifique dos desencadenantes frecuentes.",
        },
      ],
      quiz: [
        { prompt: "¿Quién popularizó el concepto de inteligencia emocional en 1995?", options: ["Frederick Taylor", "Daniel Goleman", "W. Edwards Deming", "Peter Drucker"], correct: 1, explanation: "A partir de investigaciones de Salovey y Mayer." },
        { prompt: "Según el curso, las emociones:", options: ["Son buenas o malas", "Cumplen funciones; lo importante es cómo actuamos a partir de ellas", "Deben reprimirse en el trabajo", "No influyen en el desempeño"], correct: 1, explanation: "Todas tienen una función." },
        { prompt: "¿Para qué sirve ampliar el vocabulario emocional?", options: ["Para hablar más", "Para identificar con precisión lo que se siente y gestionarlo mejor", "Para impresionar", "No sirve"], correct: 1, explanation: "Nombrar con precisión facilita la gestión." },
      ],
    },
    {
      title: "Autorregulación",
      summary:
        "Autorregularse es manejar las propias emociones para responder de forma adecuada en lugar de reaccionar impulsivamente. Técnicas simples —pausa, respiración, " +
        "reformular pensamientos, posponer respuestas— permiten mantener la calma y el profesionalismo.",
      lessons: [
        {
          title: "Responder en lugar de reaccionar",
          minutes: 30,
          content: `## Reacción y respuesta

- **Reacción:** automática, impulsiva, guiada por la emoción del momento.
- **Respuesta:** elegida, considerando las consecuencias.

Entre el estímulo y la respuesta hay un pequeño espacio: la autorregulación consiste en **ampliar ese espacio**.

## Técnica PARAR

1. **P**ausa: deténgase antes de hablar o escribir.
2. **A**tención a la respiración: respire lento unas veces.
3. **R**econozca la emoción: "estoy muy molesto".
4. **A**nalice opciones: ¿qué quiero lograr? ¿qué consecuencias tendría cada respuesta?
5. **R**esponda de la forma que elija.

## Respiración para bajar la tensión

Inhale por la nariz contando hasta 4, sostenga 2, exhale lentamente contando hasta 6. Repita 4 o 5 veces. Una exhalación más larga que la inhalación ayuda a calmar el cuerpo.

## Reformular pensamientos

| Pensamiento automático | Reformulación |
|---|---|
| "Lo hace a propósito para molestarme." | "Puede que no se dé cuenta del efecto; voy a hablarlo." |
| "Siempre me toca lo peor." | "Esta semana tuve mucha carga; voy a plantearlo." |
| "Soy un inútil, me equivoqué." | "Cometí un error; ¿qué aprendo y cómo lo corrijo?" |

## Reglas prácticas en el trabajo

- **No responda correos o mensajes en caliente**: escriba un borrador y revíselo después.
- Si una conversación se vuelve tensa, proponga **retomarla más tarde**.
- Evite decisiones importantes cuando está muy enojado o angustiado.
- Separe **la persona del problema**.`,
          example:
            "Una supervisora recibió un correo de otra área culpando a su equipo por un error. Su primer impulso fue responder con copia a la gerencia. Escribió un borrador, lo guardó y lo releyó una hora después. Envió una respuesta breve con los datos y una propuesta de reunión. El problema se resolvió en 20 minutos de conversación.",
          caseStudy:
            "En una reunión, un compañero critica en tono sarcástico el informe que usted preparó, frente a todo el equipo. Siente calor en la cara y ganas de contestar duramente. " +
            "Aplique la técnica PARAR y describa una respuesta adecuada en el momento y qué haría después de la reunión.",
          activity:
            "Practique la respiración 4-2-6 dos veces al día durante una semana y aplique la técnica PARAR en al menos una situación tensa. Registre qué ocurrió.",
        },
      ],
      quiz: [
        { prompt: "¿Qué diferencia una respuesta de una reacción?", options: ["La velocidad", "La respuesta es elegida considerando consecuencias", "La reacción siempre es mejor", "No hay diferencia"], correct: 1, explanation: "La autorregulación permite elegir." },
        { prompt: "¿Qué hacer con un correo que lo enojó?", options: ["Responder de inmediato con copia a todos", "Escribir un borrador y revisarlo más tarde antes de enviar", "Ignorarlo para siempre", "Reenviarlo a sus amigos"], correct: 1, explanation: "Evita respuestas impulsivas." },
        { prompt: "\"Cometí un error; ¿qué aprendo?\" es un ejemplo de:", options: ["Pensamiento automático", "Reformulación de pensamiento", "Reacción impulsiva", "Negación"], correct: 1, explanation: "Cambia la interpretación por una más útil." },
        { prompt: "En la respiración propuesta, la exhalación es:", options: ["Más corta que la inhalación", "Más larga que la inhalación", "Igual", "Se omite"], correct: 1, explanation: "Una exhalación prolongada ayuda a calmar el cuerpo." },
      ],
    },
    {
      title: "Motivación",
      summary:
        "La motivación interna permite sostener el esfuerzo ante dificultades. Se fortalece conectando el trabajo con un propósito, fijando metas alcanzables, reconociendo " +
        "los propios avances y manejando la frustración con una mentalidad de aprendizaje.",
      lessons: [
        {
          title: "Sostener el impulso",
          minutes: 25,
          content: `## Motivación externa e interna

- **Externa:** premios, reconocimiento de otros, evitar sanciones.
- **Interna:** interés, sentido, satisfacción por hacer bien las cosas y por aprender.

La motivación interna suele ser más **duradera**. Ambas son legítimas y pueden convivir.

## Encontrar sentido

Pregúntese: **¿a quién ayuda mi trabajo?** El operario que controla la calidad protege a familias que consumen el producto; la administrativa que paga a tiempo sostiene a proveedores; el técnico que repara un equipo permite que otros trabajen.

## Metas que impulsan

- **Concretas** y alcanzables a corto plazo.
- Divididas en **pequeños pasos**.
- Con forma de **medir el avance**.
- Revisadas y celebradas al cumplirse.

## Mentalidad de aprendizaje

Frente a un error o un desafío:
- "Todavía no lo sé hacer" en lugar de "no sirvo para esto".
- Pedir ayuda y retroalimentación.
- Ver los obstáculos como parte del proceso.

## Manejo de la frustración

1. Reconozca la emoción sin juzgarse.
2. Tome distancia (una pausa, una caminata breve).
3. Separe lo que depende de usted de lo que no.
4. Defina el **próximo paso posible**, aunque sea pequeño.

## Optimismo realista

No es negar los problemas, sino confiar en que **se pueden enfrentar** con acciones concretas.`,
          example:
            "Un vendedor que llevaba semanas sin cerrar ventas dejó de medirse solo por las ventas cerradas y se fijó metas diarias de actividad: diez llamadas y dos visitas. Recuperó la sensación de avance y, en un mes, las ventas volvieron a subir.",
          activity:
            "Escriba en una frase el propósito de su trabajo (a quién ayuda y cómo) y defina una meta concreta para el próximo mes dividida en cuatro pasos semanales.",
        },
      ],
      quiz: [
        { prompt: "¿Qué tipo de motivación suele ser más duradera?", options: ["La externa", "La interna", "Ninguna", "La que depende solo de premios"], correct: 1, explanation: "Surge del sentido y la satisfacción propia." },
        { prompt: "\"Todavía no lo sé hacer\" refleja:", options: ["Mentalidad de aprendizaje", "Pesimismo", "Negación", "Desinterés"], correct: 0, explanation: "Abre la posibilidad de mejorar." },
        { prompt: "Ante la frustración, un paso útil es:", options: ["Abandonar", "Separar lo que depende de usted y definir el próximo paso posible", "Culpar a otros", "Ignorar la emoción"], correct: 1, explanation: "Recupera la sensación de control." },
      ],
    },
    {
      title: "Empatía",
      summary:
        "La empatía es la capacidad de comprender lo que otra persona siente y necesita. Se practica con atención genuina, escucha activa, preguntas abiertas y validación de emociones, " +
        "sin necesidad de estar de acuerdo con todo.",
      lessons: [
        {
          title: "Ponerse en el lugar del otro",
          minutes: 25,
          content: `## Qué es y qué no es

- **Es:** comprender la perspectiva y las emociones del otro, y demostrarlo.
- **No es:** estar de acuerdo en todo, ceder siempre ni hacerse cargo de los problemas ajenos.

## Prácticas de empatía

1. **Atención plena:** dejar el teléfono, mirar a la persona.
2. **Escucha activa:** no interrumpir, preguntar, parafrasear.
3. **Observar** lo no verbal: tono, gestos, silencios.
4. **Validar** la emoción: "Entiendo que te preocupe", "Tiene sentido que estés cansado después de esta semana".
5. **Preguntar** antes de aconsejar: "¿Quieres que te ayude a buscar una solución o prefieres solo contarlo?"

## Frases que bloquean la empatía

| Evitar | Por qué |
|---|---|
| "No es para tanto." | Minimiza lo que siente el otro |
| "A mí me pasó algo peor." | Desplaza la atención hacia uno |
| "Tendrías que haber…" | Juzga en lugar de comprender |
| "Cálmate." | Suele aumentar la tensión |

## Empatía en distintos contextos laborales

- **Con clientes:** reconocer su situación antes de explicar soluciones (ver HB-001).
- **Con compañeros:** considerar su carga de trabajo y su contexto antes de juzgar.
- **Como líder:** conocer a las personas del equipo, sus fortalezas y circunstancias.

## Diversidad

Las personas difieren en edad, cultura, experiencia, forma de comunicarse. La empatía implica **no suponer** que los demás piensan o sienten como uno.`,
          example:
            "Una encargada notó que un operario, habitualmente puntual, llegaba tarde y distraído. En lugar de llamarle la atención de inmediato, le preguntó en privado cómo estaba. Él contó que su madre estaba internada. Ajustaron temporalmente su turno y él recuperó su rendimiento habitual.",
          caseStudy:
            "Una compañera le cuenta, angustiada, que no llega a terminar su trabajo porque le asignaron tareas de otra persona que renunció. Usted responde: \"No es para tanto, a mí me pasó lo mismo el año pasado y sobreviví\". " +
            "Analice el efecto de esa respuesta y reescríbala con empatía.",
          activity:
            "En una conversación de esta semana, practique validar la emoción de la otra persona antes de dar su opinión. Anote cómo reaccionó.",
        },
      ],
      quiz: [
        { prompt: "La empatía implica:", options: ["Estar de acuerdo con todo", "Comprender la perspectiva y emociones del otro y demostrarlo", "Resolver los problemas de todos", "Dar consejos de inmediato"], correct: 1, explanation: "Comprender no es ceder siempre." },
        { prompt: "¿Qué frase bloquea la empatía?", options: ["\"Entiendo que te preocupe\"", "\"No es para tanto\"", "\"¿Cómo puedo ayudarte?\"", "\"Cuéntame qué pasó\""], correct: 1, explanation: "Minimiza lo que siente la otra persona." },
        { prompt: "Validar una emoción significa:", options: ["Decir que está equivocado", "Reconocer que lo que siente la persona tiene sentido", "Cambiar de tema", "Ignorarla"], correct: 1, explanation: "Hace que la persona se sienta comprendida." },
        { prompt: "Antes de aconsejar, conviene:", options: ["Dar la solución de inmediato", "Preguntar si la persona quiere ayuda o solo ser escuchada", "Contar su propia historia", "Juzgar"], correct: 1, explanation: "Respeta lo que la persona necesita." },
      ],
    },
    {
      title: "Habilidades sociales",
      summary:
        "Las habilidades sociales permiten relacionarse de forma efectiva: comunicarse con asertividad, colaborar, dar y recibir críticas, manejar desacuerdos y construir confianza. " +
        "La asertividad es el equilibrio entre la pasividad y la agresividad.",
      lessons: [
        {
          title: "Asertividad y colaboración",
          minutes: 30,
          content: `## Tres estilos de comunicación

| Estilo | Características | Efecto |
|---|---|---|
| Pasivo | No expresa opiniones ni necesidades; evita el conflicto | Acumula malestar, otros deciden por él |
| Agresivo | Impone, descalifica, levanta la voz | Daña relaciones, genera miedo o rechazo |
| **Asertivo** | Expresa con claridad y respeto lo que piensa y necesita | Resuelve, mantiene la relación |

## Fórmula para comunicar con asertividad

**Hecho + sentimiento o efecto + pedido concreto.**

"Cuando las órdenes llegan después de las 16 horas (hecho), no alcanzamos a despacharlas en el día y los clientes reclaman (efecto). ¿Podemos acordar que se carguen hasta las 15:30? (pedido)."

## Decir que no

"Me gustaría ayudarte, pero hoy tengo que terminar el cierre. Puedo verlo mañana a primera hora, ¿te sirve?" Un "no" con alternativa preserva la relación.

## Recibir críticas

1. Escuchar sin interrumpir.
2. Agradecer.
3. Preguntar para entender ("¿Puedes darme un ejemplo?").
4. Evaluar con calma qué hay de cierto.
5. Responder: acordar lo que corresponde o explicar su punto con respeto.

## Manejar desacuerdos

- Enfocarse en el **problema**, no en la persona.
- Buscar **intereses comunes**.
- Proponer **opciones**.
- Si no hay acuerdo, **escalar** con respeto al nivel que corresponda.

## Construir confianza

Cumplir lo que promete, reconocer errores, compartir información, dar crédito a otros y mantener la confidencialidad.`,
          example:
            "Un técnico siempre aceptaba tareas extra y terminaba trabajando fines de semana. Aprendió a responder con asertividad, ofreciendo alternativas y fechas realistas. Su jefe valoró la claridad y redistribuyó tareas en el equipo.",
          caseStudy:
            "Una compañera usa siempre su escritorio y sus materiales cuando usted no está, y a veces no los devuelve. Hasta ahora no dijo nada, pero está cada vez más molesto. " +
            "Redacte lo que le diría usando la fórmula asertiva (hecho, efecto, pedido) y anticipe cómo respondería si ella reacciona a la defensiva.",
          activity:
            "Identifique una situación pendiente en su trabajo que no se animó a plantear. Prepare un mensaje asertivo con la fórmula y elija el momento para comunicarlo.",
        },
      ],
      quiz: [
        { prompt: "La comunicación asertiva es:", options: ["Imponer la propia opinión", "Expresar con claridad y respeto lo que se piensa y necesita", "Callar para evitar conflictos", "Hablar fuerte"], correct: 1, explanation: "Equilibra firmeza y respeto." },
        { prompt: "La fórmula asertiva incluye:", options: ["Insulto, amenaza y orden", "Hecho, efecto y pedido concreto", "Queja y silencio", "Solo el pedido"], correct: 1, explanation: "Ordena el mensaje de forma clara." },
        { prompt: "Un \"no\" que preserva la relación:", options: ["Se dice gritando", "Incluye una alternativa", "No se explica", "Se evita siempre"], correct: 1, explanation: "Ofrece opciones al otro." },
        { prompt: "Ante una crítica, lo primero es:", options: ["Defenderse de inmediato", "Escuchar sin interrumpir", "Contraatacar", "Ignorarla"], correct: 1, explanation: "Permite comprender antes de responder." },
      ],
    },
    {
      title: "Manejo del estrés",
      summary:
        "El estrés es una respuesta natural ante demandas; en exceso y sostenido afecta la salud y el desempeño. Reconocer sus señales, cuidar hábitos básicos, organizar el trabajo, " +
        "pedir apoyo y desconectarse ayudan a prevenirlo. Las organizaciones también tienen responsabilidad en las condiciones de trabajo.",
      lessons: [
        {
          title: "Reconocer y cuidar",
          minutes: 30,
          content: `## Estrés positivo y negativo

Un nivel moderado de exigencia puede **activar** y ayudar a rendir. El problema aparece cuando la presión es **intensa y prolongada**, sin recuperación.

## Señales de alerta

| Área | Señales |
|---|---|
| Física | Cansancio persistente, dolores de cabeza o espalda, problemas de sueño |
| Emocional | Irritabilidad, ansiedad, desánimo, sensación de agobio |
| Conductual | Aislamiento, errores frecuentes, postergación, cambios en la alimentación |
| Mental | Dificultad para concentrarse, pensamientos repetitivos sobre el trabajo |

El **agotamiento laboral** (*burnout*) se asocia a estrés crónico en el trabajo que no fue bien gestionado; se caracteriza por agotamiento, distanciamiento o cinismo respecto al trabajo y sensación de menor eficacia.

## Estrategias personales

- **Hábitos base:** dormir lo suficiente, moverse, comer en horarios razonables, hidratarse.
- **Pausas breves** durante la jornada (estirarse, caminar, respirar).
- **Organizar el trabajo:** priorizar, dividir tareas, decir que no con alternativas (ver HB-006).
- **Desconectar** fuera del horario cuando sea posible.
- **Apoyo social:** conversar con personas de confianza.
- **Actividades que recargan:** deporte, hobbies, tiempo en familia.

## Pedir ayuda a tiempo

Hable con su jefe o con RRHH si la carga es excesiva. Si el malestar es persistente o intenso, **consulte con un profesional de la salud**. Pedir ayuda es una muestra de responsabilidad, no de debilidad.

## La organización también cuenta

Las condiciones de trabajo influyen en el estrés: carga, claridad de roles, autonomía, apoyo, trato respetuoso. Organismos internacionales como la Organización Mundial de la Salud han publicado orientaciones sobre salud mental en el trabajo dirigidas a empleadores. Los líderes pueden contribuir distribuyendo la carga, aclarando prioridades y estando atentos a las señales en su equipo.`,
          example:
            "En una oficina contable, durante el cierre anual, la jefa organizó turnos para que nadie trabajara más de dos fines de semana seguidos, aclaró prioridades cada lunes y habilitó pausas breves. El equipo terminó el cierre con menos errores que el año anterior y sin licencias por agotamiento.",
          caseStudy:
            "Un compañero lleva semanas quedándose hasta tarde, está irritable, olvida tareas y dice que \"no puede más\". Usted no es su jefe. " +
            "¿Qué podría hacer para apoyarlo de forma respetuosa? ¿A quién y cuándo convendría involucrar?",
          activity:
            "Revise las señales de alerta de la tabla y marque las que identifica en usted. Elija dos estrategias personales para aplicar durante el próximo mes.",
        },
      ],
      quiz: [
        { prompt: "¿Cuándo el estrés se vuelve un problema?", options: ["Siempre", "Cuando la presión es intensa y prolongada sin recuperación", "Nunca", "Solo los lunes"], correct: 1, explanation: "Un nivel moderado puede ser activador." },
        { prompt: "¿Cuál es una señal conductual de estrés?", options: ["Dormir bien", "Aislamiento y errores frecuentes", "Buen humor", "Mayor concentración"], correct: 1, explanation: "Cambios de conducta son señales de alerta." },
        { prompt: "Pedir ayuda ante la sobrecarga es:", options: ["Una debilidad", "Una muestra de responsabilidad", "Inadecuado", "Motivo de sanción"], correct: 1, explanation: "Permite actuar a tiempo." },
        { prompt: "¿Qué puede hacer un líder para reducir el estrés del equipo?", options: ["Aumentar la carga sin explicar", "Distribuir la carga y aclarar prioridades", "Ignorar señales", "Prohibir pausas"], correct: 1, explanation: "Las condiciones de trabajo influyen en el estrés." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Cuál NO es un componente de la inteligencia emocional?", options: ["Autoconocimiento", "Empatía", "Coeficiente de cálculo matemático", "Habilidades sociales"], correct: 2, explanation: "Los componentes son autoconocimiento, autorregulación, motivación, empatía y habilidades sociales." },
      { prompt: "El registro emocional ayuda a:", options: ["Identificar desencadenantes y patrones de conducta", "Aumentar la carga de trabajo", "Evitar a los compañeros", "Calificar a otros"], correct: 0, explanation: "Desarrolla el autoconocimiento." },
      { prompt: "La técnica PARAR comienza con:", options: ["Responder rápido", "Una pausa", "Reenviar el mensaje", "Buscar culpables"], correct: 1, explanation: "La pausa amplía el espacio para elegir la respuesta." },
      { prompt: "Una conversación se vuelve muy tensa. Una opción adecuada es:", options: ["Gritar más fuerte", "Proponer retomarla más tarde", "Insultar", "Retirarse sin decir nada para siempre"], correct: 1, explanation: "Permite que baje la intensidad emocional." },
      { prompt: "Conectar el trabajo con un propósito fortalece:", options: ["La motivación interna", "El enojo", "La pasividad", "El estrés"], correct: 0, explanation: "El sentido sostiene el esfuerzo." },
      { prompt: "¿Cuál es una respuesta empática?", options: ["\"No es para tanto\"", "\"Tiene sentido que estés preocupado; ¿cómo puedo ayudarte?\"", "\"A mí me pasó algo peor\"", "\"Cálmate\""], correct: 1, explanation: "Valida y ofrece apoyo." },
      { prompt: "El estilo de comunicación que impone y descalifica es:", options: ["Asertivo", "Pasivo", "Agresivo", "Empático"], correct: 2, explanation: "Daña las relaciones." },
      { prompt: "\"Cuando llegas tarde a la reunión, empezamos sin la información de ventas; ¿puedes llegar 5 minutos antes?\" aplica:", options: ["La fórmula asertiva", "Un estilo pasivo", "Una crítica personal", "Un estilo agresivo"], correct: 0, explanation: "Hecho, efecto y pedido." },
      { prompt: "¿Qué caracteriza al agotamiento laboral?", options: ["Más energía", "Agotamiento, distanciamiento del trabajo y menor sensación de eficacia", "Mejor concentración", "Mayor motivación"], correct: 1, explanation: "Se asocia a estrés crónico no gestionado." },
      { prompt: "Ante un malestar emocional persistente, lo recomendable es:", options: ["Esperar a que pase solo", "Consultar con un profesional de la salud", "Ocultarlo", "Trabajar más horas"], correct: 1, explanation: "Este curso no reemplaza la atención profesional." },
      { prompt: "Separar la persona del problema ayuda a:", options: ["Personalizar los conflictos", "Resolver desacuerdos sin dañar la relación", "Evitar hablar", "Culpar a otros"], correct: 1, explanation: "El foco está en la situación." },
      { prompt: "Las emociones en el trabajo:", options: ["Deben eliminarse", "Son naturales; lo importante es gestionarlas", "Solo las tienen los líderes", "No afectan el desempeño"], correct: 1, explanation: "Todas cumplen funciones." },
    ],
  },
  resources: [
    { title: "Registro emocional de 5 días", description: "Situación, emoción, conducta y resultado." },
    { title: "Tarjeta de la técnica PARAR y respiración 4-2-6", description: "Para tener a mano en situaciones tensas." },
    { title: "Guía de frases asertivas", description: "Para decir que no, pedir cambios y recibir críticas." },
    { title: "Lista de señales de estrés y plan de cuidado personal", description: "Autoevaluación y estrategias." },
  ],
  references: [
    { title: "Emotional Intelligence", publisher: "Peter Salovey y John D. Mayer. Imagination, Cognition and Personality, 9(3)", year: 1990 },
    { title: "Emotional Intelligence: Why It Can Matter More Than IQ", publisher: "Daniel Goleman. Bantam Books", year: 1995 },
    { title: "Working with Emotional Intelligence", publisher: "Daniel Goleman. Bantam Books", year: 1998 },
    { title: "WHO guidelines on mental health at work", publisher: "Organización Mundial de la Salud (OMS)", year: 2022, url: "https://www.who.int/publications/i/item/9789240053052" },
  ],
};

export default course;
