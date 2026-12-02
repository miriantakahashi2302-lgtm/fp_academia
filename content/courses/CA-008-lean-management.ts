import type { Course } from "../types";

const course: Course = {
  code: "CA-008",
  academy: "CA",
  title: "Lean Management y eliminación de desperdicios",
  description:
    "Curso práctico sobre la gestión Lean: entregar más valor al cliente con menos recursos. Explica los cinco principios Lean, cómo mapear el flujo de valor, " +
    "identificar y eliminar los desperdicios —sobreproducción, esperas, movimientos innecesarios, retrabajos y otros— y aplicar herramientas en planta, depósito y oficina.",
  audience: "Funcionarios de operaciones, logística, administración y servicios, supervisores, líderes de mejora y responsables de procesos.",
  level: "intermedio",
  durationMinutes: 200,
  objectives: [
    "Explicar los cinco principios del pensamiento Lean y el concepto de valor para el cliente.",
    "Distinguir actividades que agregan valor, necesarias sin valor y desperdicio.",
    "Identificar los ocho desperdicios en procesos industriales, logísticos y administrativos.",
    "Elaborar un mapa simple del flujo de valor y calcular el tiempo de ciclo y la proporción de valor agregado.",
    "Aplicar herramientas Lean básicas: flujo continuo, sistema pull, trabajo estandarizado, reducción de tiempos de cambio y gestión visual.",
    "Planificar una mejora Lean y medir su resultado.",
  ],
  prerequisites: ["Recomendado: CA-001 Metodología 5S y CA-002 Mejora continua y metodología Kaizen."],
  competencies: ["Pensamiento Lean", "Mejora de procesos", "Eliminación de desperdicios", "Orientación al cliente"],
  passingScore: 75,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Valor y principios Lean",
      summary:
        "Lean es una forma de gestionar que busca entregar al cliente exactamente el valor que necesita, en el momento oportuno y con el mínimo de recursos. " +
        "Se basa en cinco principios: definir el valor, identificar el flujo de valor, hacer que fluya, producir según la demanda y buscar la perfección.",
      lessons: [
        {
          title: "Qué es Lean",
          minutes: 30,
          content: `## Origen

Lean se inspira en el **Sistema de Producción Toyota**, desarrollado en Japón durante la segunda mitad del siglo XX bajo la conducción de Taiichi Ohno, entre otros. El término *lean* ("esbelto") se difundió a partir del estudio sobre la industria automotriz *The Machine That Changed the World* (1990) y del libro *Lean Thinking* de James Womack y Daniel Jones (1996).

Hoy se aplica en fábricas, hospitales, bancos, oficinas públicas, comercio y logística.

## Valor

**Valor** es lo que el cliente está dispuesto a pagar porque satisface su necesidad. Se define **desde el punto de vista del cliente**, no del proceso interno.

## Tipos de actividades

| Tipo | Definición | Ejemplo |
|---|---|---|
| **Agrega valor** | Transforma el producto o servicio de una forma que el cliente valora | Ensamblar, cocinar, reparar, entregar |
| **Necesaria sin valor** | No agrega valor para el cliente, pero hoy es necesaria (por ley, seguridad o limitaciones actuales) | Registros obligatorios, ciertas inspecciones |
| **Desperdicio** | Consume recursos sin agregar valor | Esperar, buscar, corregir, trasladar de más |

En muchos procesos, las actividades que agregan valor son una **pequeña fracción** del tiempo total.

## Los cinco principios Lean

1. **Valor:** definirlo desde el cliente.
2. **Flujo de valor:** identificar todos los pasos, desde el pedido hasta la entrega.
3. **Flujo:** hacer que el trabajo avance sin interrupciones ni esperas.
4. **Pull (tirar):** producir o hacer solo lo que el cliente o el proceso siguiente necesita, cuando lo necesita.
5. **Perfección:** mejorar continuamente (ver CA-002 Kaizen).

## Respeto por las personas

Lean no es "trabajar más rápido" ni "reducir personal": es **eliminar lo que dificulta el trabajo** y aprovechar el conocimiento de quienes lo hacen.`,
          example:
            "Un hospital analizó el recorrido de un paciente para hacerse una radiografía: de 2 horas en total, solo 10 minutos correspondían a la atención y el estudio. El resto eran esperas y traslados. Reorganizando turnos y circuitos, el tiempo total bajó a 45 minutos sin agregar personal.",
          activity:
            "Elija un proceso de su área y liste sus pasos. Clasifique cada uno como agrega valor, necesario sin valor o desperdicio.",
        },
      ],
      quiz: [
        { prompt: "En Lean, el valor se define desde el punto de vista de:", options: ["El gerente", "El cliente", "El proveedor", "El auditor"], correct: 1, explanation: "Es lo que el cliente está dispuesto a pagar." },
        { prompt: "¿Qué principio implica producir solo lo que el proceso siguiente necesita?", options: ["Valor", "Pull", "Perfección", "Flujo de valor"], correct: 1, explanation: "El sistema pull evita la sobreproducción." },
        { prompt: "Un registro exigido por la ley que el cliente no valora es una actividad:", options: ["Que agrega valor", "Necesaria sin valor", "De desperdicio puro que debe eliminarse ya", "Opcional"], correct: 1, explanation: "Se mantiene, pero se busca simplificarla." },
        { prompt: "Lean se inspira principalmente en:", options: ["El Sistema de Producción Toyota", "La contabilidad de costos", "La publicidad", "La banca"], correct: 0, explanation: "Desarrollado en Japón en la segunda mitad del siglo XX." },
      ],
    },
    {
      title: "Flujo de valor",
      summary:
        "El mapa del flujo de valor representa todos los pasos, esperas e información necesarios para entregar un producto o servicio. Permite ver dónde se acumula el tiempo, " +
        "calcular la proporción de valor agregado y diseñar un estado futuro con mejor flujo.",
      lessons: [
        {
          title: "Mapear para ver",
          minutes: 35,
          content: `## Mapa del flujo de valor

Herramienta difundida por Mike Rother y John Shook en *Learning to See* (1999). Representa en una hoja:
- Los **procesos** desde el pedido del cliente hasta la entrega.
- Los **inventarios** o colas entre procesos.
- El **flujo de información** (pedidos, programas).
- Una **línea de tiempos**: tiempo de proceso y tiempo de espera.

## Pasos para un mapa simple

1. Elegir un **producto o servicio** y su cliente.
2. **Caminar el proceso** en el lugar real (gemba), de la entrega hacia atrás.
3. Para cada paso, registrar: **tiempo de proceso**, **tiempo de espera** antes del paso, cantidad en espera, personas, porcentaje de errores.
4. Dibujar la secuencia y la línea de tiempos.
5. Calcular indicadores.

## Indicadores clave

- **Tiempo total de entrega (lead time):** desde el pedido hasta la entrega.
- **Tiempo de valor agregado:** suma de los tiempos de los pasos que agregan valor.
- **Proporción de valor agregado** = tiempo de valor agregado ÷ tiempo total × 100.

**Ejemplo (aprobación de un crédito):**

| Paso | Tiempo de proceso | Espera previa |
|---|---|---|
| Recepción de solicitud | 10 min | — |
| Verificación de documentos | 20 min | 1 día |
| Análisis de riesgo | 30 min | 2 días |
| Aprobación | 10 min | 1 día |
| Notificación al cliente | 5 min | 0,5 día |

Tiempo de proceso: 75 minutos. Tiempo total: 4,5 días (aproximadamente 36 horas laborales de 8 h) + 75 min.
**Proporción de valor agregado ≈ 75 ÷ (36 × 60 + 75) ≈ 3,4%.** Casi todo el tiempo es espera.

## Estado futuro

Con el mapa actual, el equipo diseña un **estado futuro**: menos esperas, menos traspasos, pasos combinados, controles en la fuente. Luego define un plan para llegar a él.`,
          example:
            "Una empresa de seguros mapeó la emisión de pólizas: 9 traspasos entre áreas y 6 días de espera para 40 minutos de trabajo. El estado futuro unificó la verificación y la emisión en un mismo equipo y eliminó dos aprobaciones redundantes. El tiempo total bajó a 1 día.",
          caseStudy:
            "Un taller de reparación de equipos registra estos datos: recepción 15 min (espera 0), diagnóstico 40 min (espera 1 día), aprobación del presupuesto por el cliente (espera 2 días), reparación 90 min (espera 1 día por repuestos), prueba 20 min (espera 0,5 día), entrega 10 min. " +
            "Calcule el tiempo de proceso, el tiempo total aproximado en horas laborales (8 h por día) y la proporción de valor agregado. Proponga dos cambios para el estado futuro.",
          activity:
            "Haga un mapa simple de un proceso de su área con los tiempos de proceso y de espera de cada paso, y calcule la proporción de valor agregado.",
        },
      ],
      quiz: [
        { prompt: "¿Qué muestra el mapa del flujo de valor?", options: ["Solo el organigrama", "Los pasos, esperas e información desde el pedido hasta la entrega", "Los sueldos", "Las ventas por vendedor"], correct: 1, explanation: "Permite ver dónde se pierde el tiempo." },
        { prompt: "La proporción de valor agregado se calcula como:", options: ["Tiempo de espera ÷ tiempo total", "Tiempo de valor agregado ÷ tiempo total × 100", "Cantidad de pasos × 100", "Personas ÷ pasos"], correct: 1, explanation: "Suele ser un porcentaje bajo." },
        { prompt: "Al mapear, conviene:", options: ["Hacerlo desde la oficina con suposiciones", "Caminar el proceso en el lugar real", "Copiar el procedimiento escrito", "Preguntar solo al gerente"], correct: 1, explanation: "El proceso real suele diferir del escrito." },
        { prompt: "En muchos procesos, la mayor parte del tiempo total corresponde a:", options: ["Actividades que agregan valor", "Esperas", "Capacitación", "Descansos"], correct: 1, explanation: "Por eso reducir esperas tiene gran impacto." },
      ],
    },
    {
      title: "Los ocho desperdicios",
      summary:
        "Lean identifica ocho desperdicios: sobreproducción, esperas, transporte, sobreprocesamiento, inventario, movimientos innecesarios, defectos y retrabajos, " +
        "y talento no aprovechado. La sobreproducción se considera la más grave porque genera muchos de los demás.",
      lessons: [
        {
          title: "Reconocer y eliminar desperdicios",
          minutes: 35,
          content: `## Los ocho desperdicios

Taiichi Ohno describió siete desperdicios; más tarde se agregó el **talento no aprovechado**.

| Desperdicio | Industria / depósito | Oficina / servicios | Contramedidas típicas |
|---|---|---|---|
| **Sobreproducción** | Producir antes o más de lo pedido | Informes que nadie lee, copias "por las dudas" | Producir según demanda (pull), revisar necesidades |
| **Esperas** | Máquina parada esperando material | Aprobaciones que demoran, clientes en cola | Balancear cargas, reducir aprobaciones, flujo continuo |
| **Transporte** | Traslados innecesarios de materiales | Documentos que pasan por muchas manos | Acercar procesos, digitalizar, reducir traspasos |
| **Sobreprocesamiento** | Tolerancias más estrictas que las necesarias | Firmas duplicadas, cargar el mismo dato dos veces | Simplificar según lo que el cliente valora |
| **Inventario** | Stock excesivo, productos en proceso acumulados | Bandejas de pendientes, correos sin procesar | Lotes pequeños, límites de trabajo en curso |
| **Movimientos innecesarios** | Caminar a buscar herramientas, agacharse | Buscar archivos, ir a la impresora lejana | 5S, ergonomía, ubicar según uso |
| **Defectos y retrabajos** | Piezas no conformes, reprocesos | Datos mal cargados, facturas corregidas | Controles en la fuente, poka-yoke, estándares |
| **Talento no aprovechado** | Operarios sin participación en mejoras | Ideas del personal que nadie escucha | Sistemas de sugerencias, equipos de mejora |

## Por qué la sobreproducción es la más grave

Producir de más **oculta problemas** y genera otros desperdicios: inventario, transporte, espacio, manipulación, riesgo de obsolescencia y defectos que se detectan tarde.

## Esperas: el desperdicio más visible para el cliente

El cliente percibe las esperas directamente. Reducirlas mejora la satisfacción incluso sin cambiar el producto.

## Retrabajos

Cada error que se corrige consume el tiempo del trabajo original más el de la corrección, y a veces llega al cliente. **Hacer bien a la primera** es el objetivo (ver CA-005).

## Caminata de desperdicios

Recorrer el área con la tabla y anotar ejemplos concretos de cada desperdicio, con su frecuencia o magnitud estimada, ayuda a priorizar.`,
          example:
            "En una planta de alimentos se producían lotes grandes para \"aprovechar\" la preparación de la máquina. El depósito estaba lleno, se vencían productos y había que trasladar pallets varias veces. Al producir lotes más chicos según los pedidos semanales, el inventario bajó a la mitad y casi desaparecieron los vencimientos.",
          caseStudy:
            "En el área de cuentas por pagar: las facturas llegan por correo, se imprimen, pasan por tres firmas, se escanean, se cargan a mano en el sistema (con errores frecuentes) y esperan en una bandeja hasta el día de pago. " +
            "Identifique al menos cinco desperdicios distintos en este proceso y proponga una contramedida para cada uno.",
          activity:
            "Haga una caminata de desperdicios de 30 minutos en su área e identifique al menos un ejemplo concreto de cinco de los ocho desperdicios.",
        },
      ],
      quiz: [
        { prompt: "¿Qué desperdicio se considera el más grave porque genera otros?", options: ["Movimientos", "Sobreproducción", "Talento no aprovechado", "Transporte"], correct: 1, explanation: "Genera inventario, traslados y oculta problemas." },
        { prompt: "Cargar el mismo dato dos veces en distintos sistemas es:", options: ["Sobreprocesamiento", "Inventario", "Transporte", "Valor agregado"], correct: 0, explanation: "Trabajo que el cliente no valora." },
        { prompt: "Caminar varias veces a buscar herramientas es un desperdicio de:", options: ["Esperas", "Movimientos innecesarios", "Sobreproducción", "Defectos"], correct: 1, explanation: "Se reduce con 5S y orden según uso." },
        { prompt: "Una contramedida típica para los defectos es:", options: ["Producir más", "Controles en la fuente y dispositivos a prueba de errores", "Más inspección final únicamente", "Más inventario"], correct: 1, explanation: "Evita que los errores ocurran o avancen." },
      ],
    },
    {
      title: "Herramientas Lean",
      summary:
        "Las herramientas Lean más usadas son el flujo continuo, el sistema pull con kanban, el trabajo estandarizado, la reducción de tiempos de cambio (SMED), " +
        "la gestión visual y el control de calidad en la fuente. Se aplican de forma gradual y adaptada a cada proceso.",
      lessons: [
        {
          title: "Caja de herramientas",
          minutes: 35,
          content: `## Flujo continuo y lotes pequeños

Hacer que el trabajo pase de un paso a otro **sin acumularse**. Reducir el tamaño de los lotes acorta el tiempo total y hace visibles los problemas.

**Ejemplo:** procesar las solicitudes de a una en lugar de juntarlas para revisarlas todas el viernes.

## Sistema pull y kanban

En lugar de "empujar" producción según un pronóstico, cada proceso **repone lo que el siguiente consumió**. El **kanban** (tarjeta o señal) indica qué y cuánto reponer.

**Ejemplo:** dos cajas de tornillos en la línea; cuando se vacía una, su tarjeta se envía al depósito para reponerla.

En oficinas, un **tablero kanban** (por hacer, en curso, terminado) con **límite de tareas en curso** ayuda a terminar antes de empezar más.

## Trabajo estandarizado

La mejor forma conocida y segura de hacer una tarea, documentada de manera visual: secuencia, tiempos y puntos clave de calidad y seguridad. Es la base para mejorar (no hay mejora sin estándar).

## SMED: reducción del tiempo de cambio

Método desarrollado por Shigeo Shingo para reducir el tiempo de cambio de formato de una máquina:
1. Separar las tareas que se pueden hacer **con la máquina funcionando** (externas) de las que requieren detenerla (internas).
2. Convertir tareas internas en externas (preparar herramientas y materiales antes).
3. Simplificar las tareas internas (fijaciones rápidas, medidas prefijadas).

El mismo principio aplica a la apertura de un local o la preparación de un quirófano.

## Gestión visual

Hacer visible el estado del proceso: tableros de producción por hora, demarcaciones, señales andon (luces o avisos de problema), indicadores en el área (ver CA-001).

## Calidad en la fuente (jidoka)

Detener el proceso ante una anomalía para que el defecto no avance, y dispositivos a prueba de errores (poka-yoke).

## Balanceo de la carga (heijunka)

Nivelar el volumen y la mezcla de trabajo para evitar picos y valles que generan esperas y sobrecargas.`,
          example:
            "En una línea de envasado, el cambio de formato tomaba 70 minutos. Aplicando SMED, el equipo preparó herramientas y piezas antes de detener la máquina, marcó las posiciones de ajuste y usó fijaciones rápidas. El cambio bajó a 25 minutos, lo que permitió producir lotes más pequeños según los pedidos.",
          caseStudy:
            "Un área de compras procesa las solicitudes internas \"cuando junta varias\", lo que hace que algunas esperen hasta 10 días. Hay 45 solicitudes abiertas a la vez y cada comprador trabaja en muchas simultáneamente. " +
            "Proponga cómo aplicar flujo continuo, un tablero kanban con límite de trabajo en curso y trabajo estandarizado en esta área.",
          activity:
            "Elija una herramienta de este módulo que sea aplicable en su área y describa cómo la implementaría en una prueba piloto de dos semanas.",
        },
      ],
      quiz: [
        { prompt: "¿Qué busca el sistema pull?", options: ["Producir según pronóstico al máximo", "Reponer solo lo que el proceso siguiente consumió", "Acumular inventario", "Eliminar la planificación"], correct: 1, explanation: "Evita la sobreproducción." },
        { prompt: "En SMED, el primer paso es:", options: ["Comprar una máquina nueva", "Separar tareas que se pueden hacer con la máquina funcionando de las que requieren detenerla", "Aumentar los lotes", "Eliminar el cambio"], correct: 1, explanation: "Luego se convierten internas en externas." },
        { prompt: "El trabajo estandarizado es:", options: ["Una forma de controlar a las personas", "La mejor forma conocida y segura de hacer una tarea, documentada", "Una regla imposible de cambiar", "Un tipo de inventario"], correct: 1, explanation: "Es la base para mejorar." },
        { prompt: "Limitar las tareas en curso en un tablero kanban ayuda a:", options: ["Empezar más tareas", "Terminar más rápido y reducir esperas", "Ocultar problemas", "Trabajar menos"], correct: 1, explanation: "Mejora el flujo." },
      ],
    },
    {
      title: "Implementación Lean y medición",
      summary:
        "Una implementación Lean comienza por un proceso piloto, con el equipo que lo realiza, apoyo de la dirección e indicadores claros. Se mide el antes y el después " +
        "—tiempo total, calidad, inventario, productividad— y se estandariza y difunde lo que funciona.",
      lessons: [
        {
          title: "De la teoría a los resultados",
          minutes: 30,
          content: `## Pasos para empezar

1. **Elegir un proceso piloto** importante para el cliente y con problemas visibles.
2. **Formar el equipo** con quienes realizan el trabajo, un facilitador y el apoyo de la dirección.
3. **Mapear el estado actual** (módulo 2) y medir la línea base.
4. **Identificar desperdicios** (módulo 3) y priorizar.
5. **Diseñar el estado futuro** y un plan de acciones.
6. **Probar** las mejoras a pequeña escala (PDCA, ver CA-003).
7. **Estandarizar** lo que funcionó y **difundir**.

## Indicadores Lean

| Indicador | Qué muestra |
|---|---|
| Tiempo total de entrega (lead time) | Rapidez para el cliente |
| Proporción de valor agregado | Eficiencia del flujo |
| Trabajo en proceso o inventario | Acumulaciones |
| Calidad a la primera | % de unidades o trámites sin retrabajo |
| Productividad | Unidades o trámites por hora-persona |
| Entregas a tiempo | Cumplimiento con el cliente |
| Espacio liberado | Resultado de reducir inventarios y ordenar |

## Ejemplo de medición

Proceso de emisión de órdenes de compra:
- Antes: lead time 8 días; 12% con errores; 60 órdenes en proceso.
- Después: lead time 2 días; 3% con errores; 15 órdenes en proceso.

## Errores frecuentes

- Usar Lean como excusa para **recortar personal**: destruye la confianza y la participación.
- Copiar herramientas sin entender el **propósito**.
- Hacer un "evento" y no **sostener** los cambios.
- No involucrar a quienes hacen el trabajo.
- Medir solo eficiencia y olvidar al **cliente** y la **calidad**.

## Lean en oficinas y servicios

Los procesos administrativos suelen tener **más desperdicio que los productivos**, porque es menos visible: información que espera, aprobaciones, reprocesos de datos. Mapear y aplicar flujo, estandarización y gestión visual da resultados rápidos.

## Cultura Lean

Lean funciona cuando se vuelve una **forma de trabajar**: ir al gemba, preguntar "¿esto agrega valor al cliente?", resolver problemas en la causa y mejorar todos los días.`,
          example:
            "Una municipalidad aplicó Lean al trámite de habilitación de comercios. Unificó requisitos en un solo formulario, eliminó una inspección duplicada y creó un tablero visible del estado de cada trámite. El plazo promedio bajó de 45 a 12 días, sin incorporar personal.",
          caseStudy:
            "La dirección de una empresa quiere \"implementar Lean en toda la compañía en un mes\" con un consultor que aplicará las herramientas en todas las áreas a la vez, y anuncia que espera \"reducir costos de personal\". " +
            "Identifique los riesgos de este enfoque y proponga un plan de implementación más adecuado.",
          activity:
            "Para el proceso que mapeó en el módulo 2, defina tres indicadores Lean con su línea base y una meta, y planifique una prueba piloto de mejora.",
        },
      ],
      quiz: [
        { prompt: "¿Por dónde conviene comenzar una implementación Lean?", options: ["Toda la empresa a la vez", "Un proceso piloto importante con su equipo", "Comprando software", "Reduciendo personal"], correct: 1, explanation: "Permite aprender y demostrar resultados." },
        { prompt: "¿Qué mide la calidad a la primera?", options: ["El % de unidades o trámites sin retrabajo", "La cantidad de inspectores", "El espacio del depósito", "Las ventas"], correct: 0, explanation: "Refleja cuánto se hace bien sin corregir." },
        { prompt: "Usar Lean como excusa para recortar personal:", options: ["Mejora la participación", "Destruye la confianza y la participación", "Es su objetivo principal", "No tiene efectos"], correct: 1, explanation: "Lean se apoya en las personas." },
        { prompt: "Los procesos administrativos suelen tener:", options: ["Ningún desperdicio", "Mucho desperdicio poco visible", "Solo valor agregado", "Siempre menos problemas que la producción"], correct: 1, explanation: "Esperas y reprocesos de información." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Cuál es el objetivo central de Lean?", options: ["Trabajar más horas", "Entregar el valor que el cliente necesita con el mínimo de recursos", "Reducir personal", "Aumentar inventarios"], correct: 1, explanation: "Se centra en el valor y la eliminación de desperdicios." },
      { prompt: "¿Cuál NO es uno de los cinco principios Lean?", options: ["Valor", "Flujo", "Pull", "Producción masiva por pronóstico"], correct: 3, explanation: "Lean produce según la demanda." },
      { prompt: "Un proceso con 60 minutos de valor agregado y 2.400 minutos de tiempo total tiene una proporción de valor agregado de:", options: ["2,5%", "25%", "40%", "60%"], correct: 0, explanation: "60 ÷ 2.400 × 100 = 2,5%." },
      { prompt: "Las esperas entre aprobaciones son un desperdicio de:", options: ["Esperas", "Movimientos", "Sobreproducción", "Talento"], correct: 0, explanation: "El trabajo queda detenido." },
      { prompt: "Imprimir informes \"por las dudas\" que nadie lee es:", options: ["Sobreproducción", "Valor agregado", "Inventario necesario", "Calidad"], correct: 0, explanation: "Se produce más de lo que se necesita." },
      { prompt: "Las ideas del personal que nadie escucha corresponden a:", options: ["Talento no aprovechado", "Transporte", "Defectos", "Esperas"], correct: 0, explanation: "Es el octavo desperdicio." },
      { prompt: "Un kanban es:", options: ["Un tipo de máquina", "Una señal que indica qué y cuánto reponer", "Un informe financiero", "Una auditoría"], correct: 1, explanation: "Herramienta del sistema pull." },
      { prompt: "Preparar herramientas antes de detener la máquina para un cambio de formato aplica:", options: ["SMED", "Pareto", "5W2H", "SIPOC"], correct: 0, explanation: "Convierte tareas internas en externas." },
      { prompt: "Detener el proceso ante una anomalía para que el defecto no avance es:", options: ["Jidoka (calidad en la fuente)", "Sobreproducción", "Heijunka", "Kanban"], correct: 0, explanation: "Evita pasar defectos al paso siguiente." },
      { prompt: "Reducir el tamaño de los lotes generalmente:", options: ["Aumenta el tiempo total", "Acorta el tiempo total y hace visibles los problemas", "Aumenta el inventario", "No tiene efecto"], correct: 1, explanation: "Mejora el flujo." },
      { prompt: "Un error frecuente al implementar Lean es:", options: ["Involucrar a quienes hacen el trabajo", "Copiar herramientas sin entender su propósito", "Medir la línea base", "Empezar con un piloto"], correct: 1, explanation: "Las herramientas sin propósito no se sostienen." },
      { prompt: "El mapa del flujo de valor conviene construirlo:", options: ["Desde suposiciones en la oficina", "Caminando el proceso real en el gemba", "Copiando el manual", "Sin medir tiempos"], correct: 1, explanation: "Refleja la realidad del proceso." },
    ],
  },
  resources: [
    { title: "Plantilla de mapa del flujo de valor simplificado", description: "Pasos, tiempos de proceso y espera, y cálculo de la proporción de valor agregado." },
    { title: "Hoja de caminata de los ocho desperdicios", description: "Con ejemplos para industria, depósito y oficina." },
    { title: "Guía SMED en tres pasos", description: "Formato para registrar y reducir tiempos de cambio." },
    { title: "Tablero kanban con límite de trabajo en curso", description: "Modelo para equipos administrativos." },
    { title: "Tablero de indicadores Lean", description: "Lead time, calidad a la primera, inventario y productividad." },
  ],
  references: [
    { title: "Lean Thinking: Banish Waste and Create Wealth in Your Corporation", publisher: "James P. Womack y Daniel T. Jones. Simon & Schuster", year: 1996 },
    { title: "The Machine That Changed the World", publisher: "James P. Womack, Daniel T. Jones y Daniel Roos. Rawson Associates", year: 1990 },
    { title: "Toyota Production System: Beyond Large-Scale Production", publisher: "Taiichi Ohno. Productivity Press", year: 1988 },
    { title: "Learning to See: Value Stream Mapping to Add Value and Eliminate Muda", publisher: "Mike Rother y John Shook. Lean Enterprise Institute", year: 1999 },
    { title: "A Revolution in Manufacturing: The SMED System", publisher: "Shigeo Shingo. Productivity Press", year: 1985 },
  ],
};

export default course;
