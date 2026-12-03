import type { Course } from "../types";
import { REGULATORY_DISCLAIMER } from "../catalog";

const course: Course = {
  code: "BM-005",
  academy: "BM",
  title: "Trazabilidad de productos",
  description:
    "Curso práctico sobre trazabilidad en la cadena de alimentos: qué es un lote, cómo se identifican y registran materias primas, procesos y despachos, " +
    "cómo se reconstruye el recorrido de un producto un paso atrás y un paso adelante, y cómo se ejecuta un retiro de productos del mercado de forma rápida y ordenada.",
  audience: "Personal de recepción, depósito, producción, despacho, calidad, compras y atención de reclamos de empresas que elaboran, fraccionan o distribuyen alimentos.",
  level: "basico",
  durationMinutes: 160,
  objectives: [
    "Explicar qué es la trazabilidad y por qué es esencial para la inocuidad y la confianza del mercado.",
    "Asignar e interpretar códigos de lote y fechas en materias primas, productos en proceso y terminados.",
    "Registrar los datos necesarios para rastrear un producto un paso atrás y un paso adelante.",
    "Realizar un ejercicio de rastreo y calcular su tiempo y porcentaje de recuperación.",
    "Describir las etapas de un retiro de productos y el rol de cada área.",
  ],
  prerequisites: ["Recomendado: BM-001 Buenas Prácticas de Manufactura."],
  competencies: ["Registro y trazabilidad", "Control de inventarios", "Gestión de crisis"],
  passingScore: 80,
  certificateValidityMonths: 24,
  isRegulatory: true,
  disclaimer: REGULATORY_DISCLAIMER +
    " Los datos mínimos de trazabilidad, los plazos de conservación de registros y la obligación de notificar retiros a la autoridad sanitaria dependen de la normativa de cada país y del tipo de producto.",
  version: "1.0.0",
  updatedAt: "2026-12-03",
  modules: [
    {
      title: "Qué es la trazabilidad",
      summary:
        "La trazabilidad es la capacidad de seguir el recorrido de un alimento a través de las etapas de producción, procesamiento y distribución. Permite saber de dónde vino cada ingrediente " +
        "y a dónde fue cada producto, para actuar con rapidez y precisión ante un problema.",
      lessons: [
        {
          title: "Seguir el recorrido del alimento",
          minutes: 30,
          content: `## Definición

El Codex Alimentarius define la trazabilidad (o rastreabilidad) de los productos como la **capacidad de seguir el desplazamiento de un alimento a través de una o varias etapas especificadas de su producción, transformación y distribución**.

## Un paso atrás, un paso adelante

Cada empresa de la cadena debe poder identificar, como mínimo:
- **Un paso atrás**: de qué **proveedor** recibió cada materia prima, ingrediente o envase, con su lote y fecha.
- **Un paso adelante**: a qué **cliente** entregó cada producto, con su lote y fecha.

Además, internamente, debe poder relacionar **qué lotes de materias primas** se usaron en **qué lotes de producto terminado** (trazabilidad interna o de proceso).

## Para qué sirve

| Situación | Cómo ayuda la trazabilidad |
|---|---|
| Un proveedor informa un ingrediente contaminado | Identificar en qué productos se usó y dónde están |
| Reclamo de un consumidor | Investigar el lote: cómo se elaboró, controles, otros reclamos |
| Retiro de productos | Retirar **solo** los lotes afectados, rápido y con precisión |
| Auditorías y exigencias de clientes | Demostrar control del proceso |
| Mejora | Relacionar problemas con proveedores, turnos o equipos |

## Sin trazabilidad

Ante un problema, la empresa tendría que retirar **todo** lo producido durante un período largo, con enormes costos y daño a su reputación, o peor aún, no podría encontrar el producto peligroso a tiempo.

## Responsabilidad compartida

La trazabilidad se construye con el trabajo de **muchas áreas**: compras, recepción, depósito, producción, calidad, despacho y ventas. Un solo dato faltante rompe la cadena.`,
          example:
            "Un proveedor de especias informó que un lote de pimentón podía contener un contaminante. Gracias a sus registros, una fábrica de embutidos identificó en 40 minutos los tres lotes de producto que lo usaron y los cinco clientes que los recibieron. Retiró solo esos lotes, en lugar de toda la producción del mes.",
          activity:
            "Elija un producto de su empresa y anote qué información le permitiría saber de qué proveedores vinieron sus ingredientes y a qué clientes se despachó.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es la trazabilidad?", options: ["Un tipo de envase", "La capacidad de seguir el recorrido de un alimento por la cadena", "Un análisis de laboratorio", "Un descuento comercial"], correct: 1, explanation: "Definición basada en el Codex Alimentarius." },
        { prompt: "\"Un paso atrás\" significa identificar:", options: ["El cliente que recibió el producto", "El proveedor de cada materia prima, con lote y fecha", "El precio de compra", "El empleado del mes"], correct: 1, explanation: "Hacia el origen." },
        { prompt: "Una ventaja de una buena trazabilidad en un retiro es:", options: ["Retirar toda la producción del año", "Retirar solo los lotes afectados con rapidez", "Evitar avisar a la autoridad", "No registrar nada"], correct: 1, explanation: "Reduce costos y riesgos." },
      ],
    },
    {
      title: "Lotes e identificación",
      summary:
        "Un lote es un conjunto de unidades producidas en condiciones prácticamente iguales, identificado con un código único. Cada materia prima, producto en proceso y producto terminado " +
        "debe estar identificado con su lote y fechas, de forma legible y permanente, durante todo su recorrido.",
      lessons: [
        {
          title: "El código de lote",
          minutes: 30,
          content: `## ¿Qué es un lote?

Un **lote** es una cantidad de producto elaborada, envasada o recibida en **condiciones prácticamente idénticas** (mismas materias primas, misma línea, mismo período), que se identifica con un **código único**.

## ¿Cómo definir el tamaño del lote?

Es una decisión de la empresa, considerando:
- Turnos, días o tandas de producción.
- Cambios de lote de materias primas.
- Limpiezas y cambios de producto.

**Cuanto más pequeño el lote**, más preciso será un eventual retiro; pero requiere más registros. Un lote demasiado grande puede obligar a retirar mucho producto ante un problema.

## Estructura de un código de lote

No hay un formato único; debe ser **claro, único y documentado**. Por ejemplo:

\`L 26 337 2 03\`
- \`26\`: año.
- \`337\`: día del año (fecha juliana).
- \`2\`: línea de producción.
- \`03\`: turno o tanda.

## Qué se identifica

| Etapa | Identificación |
|---|---|
| Materias primas recibidas | Lote del proveedor + lote o código interno de recepción y fecha |
| Productos en proceso | Etiqueta con producto, lote, fecha y hora, cuando se almacenan |
| Producto terminado | Lote y fecha de vencimiento en el envase, según la normativa de rotulado |
| Pallets y cajas | Etiqueta con producto, lote, cantidad; códigos de barras si se usan |

## Reglas prácticas

- **Nunca mezclar lotes** distintos en un mismo recipiente sin registrarlo.
- Al **fraccionar** o **reenvasar**, conservar la relación con el lote de origen.
- Mantener **legibles** las etiquetas; reemplazar las dañadas.
- Si un producto **pierde su identificación**, se separa como no conforme hasta aclararla.
- **Reprocesos**: registrar qué lote se reprocesa y en qué lote nuevo se incorpora.`,
          example:
            "Una distribuidora de lácteos encontró pallets sin etiqueta en su depósito. Como no podía asegurar su lote ni su vencimiento, debió descartarlos. Desde entonces, el etiquetado del pallet es obligatorio al salir de producción y el depósito no recibe pallets sin etiqueta.",
          caseStudy:
            "En una fábrica de mermeladas, al final del día se juntan en un mismo tacho los restos de tres lotes distintos de pulpa de frutilla para usarlos al día siguiente, sin registrar nada. " +
            "¿Qué problema genera para la trazabilidad? Proponga cómo debería manejarse.",
          activity:
            "Interprete el código de lote de un producto de su empresa (o de un producto comprado) e identifique qué información contiene.",
        },
      ],
      quiz: [
        { prompt: "Un lote es:", options: ["Cualquier cantidad mezclada", "Un conjunto de unidades producidas en condiciones prácticamente iguales con un código único", "El nombre del producto", "Un tipo de pallet"], correct: 1, explanation: "Permite identificar y rastrear." },
        { prompt: "Un lote más pequeño:", options: ["Hace más preciso un eventual retiro", "No tiene ventajas", "Elimina los registros", "Aumenta los productos retirados"], correct: 0, explanation: "Se retira menos producto ante un problema." },
        { prompt: "Un producto que perdió su identificación de lote debe:", options: ["Usarse igual", "Separarse como no conforme hasta aclararla", "Mezclarse con otro lote", "Despacharse primero"], correct: 1, explanation: "Sin lote no hay trazabilidad." },
        { prompt: "En el código L 26 337 2 03 del ejemplo, \"337\" representa:", options: ["El precio", "El día del año", "El operario", "La cantidad"], correct: 1, explanation: "Es la fecha juliana." },
      ],
    },
    {
      title: "Registros de trazabilidad",
      summary:
        "La trazabilidad se apoya en registros conectados: recepción (proveedor y lote), consumo de materias primas por lote de producción, producción y envasado, almacenamiento, " +
        "despacho (cliente, lote y cantidad), reprocesos y devoluciones. Pueden ser en papel o en sistemas informáticos, pero deben ser completos y consultables rápidamente.",
      lessons: [
        {
          title: "Los eslabones de la cadena de datos",
          minutes: 35,
          content: `## Registros clave

| Registro | Datos mínimos sugeridos |
|---|---|
| **Recepción** | Fecha, proveedor, producto, lote del proveedor, cantidad, vencimiento, código interno asignado, controles realizados |
| **Consumo en producción** | Lote de producción, materias primas y envases usados con sus lotes y cantidades |
| **Producción y envasado** | Producto, lote, fecha, línea, turno, cantidad producida, controles del proceso (PCC) |
| **Almacenamiento** | Ubicación, movimientos internos |
| **Despacho** | Fecha, cliente, producto, lote, cantidad, vehículo o guía |
| **Reprocesos** | Lote reprocesado, cantidad, lote de destino |
| **Devoluciones y descartes** | Cliente, lote, cantidad, motivo, destino final |

## Balance de masas

Para cada lote, la cantidad de materia prima usada debe ser **coherente** con lo producido, el desperdicio y el stock remanente. Las diferencias importantes indican **registros incompletos** o errores.

## Papel o sistema informático

- **Papel**: posible en empresas pequeñas, pero lento de consultar; requiere orden y archivo.
- **Sistemas** (ERP, códigos de barras, lectores): agilizan el rastreo y reducen errores de transcripción.

En ambos casos: **registrar en el momento**, con datos completos y verificables (ver BM-001).

## Conservación de registros

Los registros se conservan, como mínimo, durante el tiempo que exige la normativa aplicable y, en general, **más allá de la vida útil** del producto. Deben estar **organizados** para encontrarlos rápido.

## Errores frecuentes

- Registrar el producto pero **no el lote**.
- Despachar sin registrar **qué lote** se envió a cada cliente.
- Usar materias primas "sueltas" sin identificar.
- Registros de reproceso inexistentes.
- Datos en planillas de distintas áreas que **no se pueden cruzar**.`,
          example:
            "Una industria de alimentos para mascotas implementó lectores de código de barras en recepción, producción y despacho. Un rastreo que antes demandaba un día revisando planillas en papel pasó a hacerse en menos de 30 minutos desde el sistema.",
          caseStudy:
            "En un ejercicio de rastreo, una empresa encuentra que produjo 2.000 kg de un producto con un lote de harina del que solo había recibido 1.200 kg según los registros de recepción. " +
            "¿Qué indica esta diferencia? ¿Qué registros revisaría y qué mejoras propondría?",
          activity:
            "Identifique en su área qué datos de trazabilidad registra y verifique si incluyen siempre el lote.",
        },
      ],
      quiz: [
        { prompt: "¿Qué dato es indispensable en el registro de despacho?", options: ["El color del camión", "Cliente, producto, lote y cantidad", "Solo la fecha", "El precio unitario únicamente"], correct: 1, explanation: "Permite el rastreo un paso adelante." },
        { prompt: "El balance de masas sirve para:", options: ["Calcular sueldos", "Detectar registros incompletos o errores comparando lo usado con lo producido", "Medir la temperatura", "Fijar precios"], correct: 1, explanation: "Las diferencias indican fallas en los registros." },
        { prompt: "Un error frecuente en trazabilidad es:", options: ["Registrar el lote", "Registrar el producto pero no el lote", "Usar códigos de barras", "Conservar los registros"], correct: 1, explanation: "Sin lote no hay rastreo." },
        { prompt: "Los registros de trazabilidad se conservan:", options: ["Una semana", "Al menos lo que exige la normativa y, en general, más allá de la vida útil del producto", "Hasta que se llena el archivo", "No se conservan"], correct: 1, explanation: "Deben estar disponibles ante un problema." },
      ],
    },
    {
      title: "Seguimiento y ejercicios de rastreo",
      summary:
        "Un ejercicio o simulacro de rastreo pone a prueba el sistema: a partir de un lote, se identifican hacia atrás sus materias primas y hacia adelante sus clientes, midiendo el tiempo " +
        "y el porcentaje de producto ubicado. Los resultados muestran las debilidades a corregir.",
      lessons: [
        {
          title: "Poner a prueba el sistema",
          minutes: 30,
          content: `## ¿Por qué hacer simulacros?

La trazabilidad solo se demuestra **funcionando**. Un simulacro periódico (por ejemplo, una o dos veces al año, o según exija el cliente o la certificación) permite detectar fallas **antes** de una crisis real.

## Cómo hacer un ejercicio de rastreo

1. **Elegir** un lote de producto terminado (o una materia prima) sin avisar previamente al equipo.
2. **Hacia atrás**: identificar todas las materias primas y envases usados, con sus lotes y proveedores.
3. **Hacia adelante**: identificar a qué clientes se despachó, cuánto y cuándo; cuánto queda en stock; cuánto se descartó o reprocesó.
4. **Balance**: comparar lo producido con lo ubicado.
5. **Medir el tiempo** total del ejercicio.
6. **Documentar** los resultados y las dificultades.

## Indicadores

- **Tiempo de rastreo**: cuánto se tardó en obtener la información completa. Muchas empresas y clientes se fijan metas de pocas horas.
- **Porcentaje de recuperación (ubicación)** = cantidad ubicada (despachada + stock + descartes registrados) ÷ cantidad producida × 100.

**Ejemplo:** se produjeron 5.000 unidades; se ubicaron 3.800 despachadas, 1.000 en stock y 150 descartadas = 4.950. Recuperación = 4.950 ÷ 5.000 × 100 = **99%**. Las 50 unidades no ubicadas deben investigarse.

## Después del ejercicio

- Analizar **qué demoró** o qué dato faltó.
- Definir **acciones correctivas** (ver CA-005): mejorar registros, capacitar, automatizar.
- Actualizar el **procedimiento** de trazabilidad.

## Seguimiento cotidiano

La trazabilidad también se usa día a día para **investigar reclamos**: con el lote del producto reclamado, revisar los registros de elaboración, controles, materias primas y otros reclamos del mismo lote.`,
          example:
            "En su primer simulacro, una planta de panificados tardó dos días y logró ubicar solo el 85% de un lote, porque las ventas al contado de su local no registraban lotes. Incorporó el registro y, en el simulacro siguiente, ubicó el 99,5% en tres horas.",
          caseStudy:
            "Un simulacro sobre un lote de 8.000 unidades arroja: 6.200 despachadas a 14 clientes, 1.300 en stock, 200 descartadas registradas. El ejercicio llevó 9 horas porque los registros de despacho estaban en planillas separadas por vendedor. " +
            "Calcule el porcentaje de recuperación, identifique las debilidades y proponga tres mejoras.",
          activity:
            "Con apoyo de su supervisor o de calidad, realice un ejercicio de rastreo de un lote pequeño y registre el tiempo y el porcentaje de recuperación.",
        },
      ],
      quiz: [
        { prompt: "¿Para qué sirve un simulacro de rastreo?", options: ["Para cumplir un trámite sin consecuencias", "Para detectar fallas en el sistema antes de una crisis real", "Para vender más", "Para capacitar en ventas"], correct: 1, explanation: "La trazabilidad se demuestra funcionando." },
        { prompt: "Se produjeron 2.000 unidades y se ubicaron 1.960. La recuperación es:", options: ["96%", "98%", "100%", "90%"], correct: 1, explanation: "1.960 ÷ 2.000 × 100 = 98%." },
        { prompt: "Después de un simulacro con dificultades, corresponde:", options: ["Archivar los resultados", "Analizar qué falló y definir acciones correctivas", "Repetirlo sin cambios", "Eliminar los registros"], correct: 1, explanation: "El objetivo es mejorar el sistema." },
        { prompt: "En la vida diaria, la trazabilidad ayuda a:", options: ["Investigar reclamos a partir del lote del producto", "Fijar precios", "Elegir proveedores por sorteo", "Nada"], correct: 0, explanation: "Permite revisar cómo se elaboró ese lote." },
      ],
    },
    {
      title: "Retiro de productos del mercado",
      summary:
        "Un retiro es la acción de quitar de la cadena de distribución, y si es necesario de los consumidores, productos que pueden afectar la salud o no cumplen requisitos. " +
        "Requiere un procedimiento escrito, un equipo con roles definidos, comunicación con clientes y autoridades, control del producto retirado y análisis posterior.",
      lessons: [
        {
          title: "Actuar rápido y con orden",
          minutes: 35,
          content: `## Tipos de retiro

- **Retiro del mercado (comercial)**: el producto se recupera de distribuidores, comercios y depósitos.
- **Retiro de consumidores (recall)**: además, se informa al público para que no consuma el producto y lo devuelva o descarte.

## Causas frecuentes

- Contaminación microbiológica.
- Cuerpos extraños.
- **Alérgenos no declarados** en la etiqueta (una de las causas más frecuentes en muchos países; ver BM-006).
- Errores de rotulado o de fecha.
- Contaminantes químicos o materias primas afectadas informadas por un proveedor.

## Procedimiento de retiro

1. **Activación**: ante una alerta, el equipo de crisis evalúa el riesgo y decide si corresponde retirar.
2. **Identificación** de los lotes afectados con la trazabilidad.
3. **Bloqueo** inmediato del stock propio de esos lotes.
4. **Notificación** a clientes con datos precisos (producto, lote, vencimiento, qué hacer), y a la **autoridad sanitaria** cuando la normativa lo exige.
5. **Comunicación** al público si se trata de un retiro de consumidores, con mensajes claros.
6. **Recuperación** del producto, con registro de cantidades por cliente.
7. **Destino** del producto recuperado: segregado, identificado y destruido o reprocesado según lo que se decida y autorice.
8. **Cierre**: balance de lo recuperado, informe y **análisis de causa** con acciones correctivas.

## Equipo de retiro

| Rol | Responsabilidad |
|---|---|
| Coordinador (dirección o calidad) | Decide, coordina y comunica a la autoridad |
| Calidad | Identifica lotes, evalúa el riesgo, analiza causas |
| Logística y depósito | Bloquea stock, recupera y segrega el producto |
| Comercial / ventas | Contacta a los clientes |
| Comunicación / legal | Mensajes al público y aspectos legales |

Mantener **actualizada** la lista de contactos de clientes, proveedores y autoridades, incluidos teléfonos fuera de horario.

## El rol de cada funcionario

- **Reportar** de inmediato cualquier información que sugiera un problema de inocuidad.
- **No despachar** lotes bloqueados.
- **Seguir** las instrucciones del equipo y **registrar** todo lo recuperado.
- **No comentar** el caso fuera de los canales definidos.`,
          example:
            "Un fabricante de galletas detectó que un lote se había envasado con el envoltorio de otro sabor, que no declaraba avellanas. Activó su procedimiento, notificó a la autoridad sanitaria y a sus clientes en pocas horas y publicó un aviso para consumidores. Gracias a la trazabilidad, el retiro se limitó a un solo lote.",
          caseStudy:
            "Un viernes a la tarde, un proveedor informa que un lote de leche en polvo que vendió a su empresa podría estar contaminado. La mayoría del personal ya se retiró y la lista de contactos de clientes está desactualizada. " +
            "Describa las acciones inmediatas, los roles involucrados y qué mejoras preventivas debería implementar la empresa.",
          activity:
            "Averigüe si su empresa tiene un procedimiento de retiro de productos y quién integra el equipo. Verifique si los contactos de emergencia están actualizados.",
        },
      ],
      quiz: [
        { prompt: "Un retiro de consumidores (recall) implica:", options: ["Solo recuperar stock propio", "Además, informar al público para que no consuma el producto", "Vender con descuento", "Cambiar la etiqueta sin avisar"], correct: 1, explanation: "Llega hasta el consumidor final." },
        { prompt: "Una causa frecuente de retiros es:", options: ["Alérgenos no declarados en la etiqueta", "Etiquetas demasiado claras", "Exceso de registros", "Buena trazabilidad"], correct: 0, explanation: "Es una de las causas más frecuentes." },
        { prompt: "Al activarse un retiro, el stock propio de los lotes afectados debe:", options: ["Despacharse rápido", "Bloquearse de inmediato", "Mezclarse con otros lotes", "Reetiquetarse"], correct: 1, explanation: "Evita que siga saliendo producto afectado." },
        { prompt: "Al cerrar un retiro corresponde:", options: ["Olvidar el tema", "Hacer el balance de lo recuperado, el informe y el análisis de causa", "Destruir los registros", "Culpar al proveedor sin investigar"], correct: 1, explanation: "Permite aprender y prevenir." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 12,
    questions: [
      { prompt: "La trazabilidad permite:", options: ["Seguir el recorrido de un alimento por la cadena", "Mejorar el sabor", "Reducir impuestos", "Eliminar controles"], correct: 0, explanation: "Hacia atrás y hacia adelante." },
      { prompt: "\"Un paso adelante\" significa identificar:", options: ["El proveedor", "El cliente que recibió cada lote", "El precio", "El turno"], correct: 1, explanation: "Hacia el destino." },
      { prompt: "La trazabilidad interna relaciona:", options: ["Clientes con precios", "Lotes de materias primas con lotes de producto terminado", "Empleados con sueldos", "Proveedores con publicidad"], correct: 1, explanation: "Es la trazabilidad de proceso." },
      { prompt: "Mezclar restos de varios lotes sin registrar:", options: ["Mejora la trazabilidad", "Rompe la trazabilidad", "Es obligatorio", "No importa"], correct: 1, explanation: "No se sabe qué lotes contiene." },
      { prompt: "Al reprocesar un producto, se debe registrar:", options: ["Nada", "El lote reprocesado, la cantidad y el lote de destino", "Solo la fecha", "Solo el operario"], correct: 1, explanation: "Mantiene la cadena de datos." },
      { prompt: "Los datos mínimos de recepción incluyen:", options: ["Proveedor, producto, lote del proveedor, cantidad y vencimiento", "Solo el nombre del chofer", "El clima", "Solo el precio"], correct: 0, explanation: "Permiten el rastreo hacia atrás." },
      { prompt: "Si se produjeron 10.000 unidades y se ubicaron 9.700, la recuperación es:", options: ["97%", "93%", "100%", "70%"], correct: 0, explanation: "9.700 ÷ 10.000 × 100 = 97%." },
      { prompt: "Un simulacro de rastreo conviene hacerlo:", options: ["Avisando con anticipación para preparar los datos", "Sin aviso previo, para probar el sistema real", "Nunca", "Solo después de un retiro"], correct: 1, explanation: "Refleja la capacidad real." },
      { prompt: "¿Qué área bloquea y recupera el producto en un retiro?", options: ["Logística y depósito", "Marketing", "Recursos humanos", "Contabilidad"], correct: 0, explanation: "Según los roles del equipo de retiro." },
      { prompt: "Durante un retiro, un funcionario debe:", options: ["Comentar el caso en redes", "Seguir las instrucciones, no despachar lotes bloqueados y registrar", "Despachar rápido", "Ignorarlo"], correct: 1, explanation: "La coordinación es clave." },
      { prompt: "Mantener actualizada la lista de contactos de clientes sirve para:", options: ["Enviar promociones", "Notificar rápidamente en caso de retiro", "Nada", "Calcular sueldos"], correct: 1, explanation: "El tiempo es crítico en un retiro." },
      { prompt: "Un lote más grande, ante un problema:", options: ["Obliga a retirar más producto", "Reduce el retiro", "No influye", "Elimina el problema"], correct: 0, explanation: "Por eso el tamaño de lote es una decisión importante." },
      { prompt: "Una diferencia importante en el balance de masas indica:", options: ["Registros incompletos o errores", "Excelente control", "Mayor productividad", "Nada"], correct: 0, explanation: "Debe investigarse." },
      { prompt: "En muchos países, notificar ciertos retiros a la autoridad sanitaria:", options: ["Está prohibido", "Es obligatorio según la normativa", "Es opcional siempre", "Lo decide el cliente"], correct: 1, explanation: "Depende de la normativa de cada país." },
    ],
  },
  resources: [
    { title: "Procedimiento modelo de trazabilidad", description: "Codificación de lotes, registros y responsabilidades." },
    { title: "Plantilla de simulacro de rastreo", description: "Lote, hacia atrás, hacia adelante, balance, tiempo y conclusiones." },
    { title: "Procedimiento modelo de retiro de productos", description: "Activación, roles, notificaciones, recuperación y cierre." },
    { title: "Lista de contactos de emergencia", description: "Clientes, proveedores y autoridad sanitaria, con teléfonos fuera de horario." },
  ],
  references: [
    { title: "Principios para la rastreabilidad/rastreo de productos como herramienta en el contexto de la inspección y certificación de alimentos (CXG 60-2006)", publisher: "Comisión del Codex Alimentarius — FAO/OMS", year: 2006 },
    { title: "ISO 22005 — Trazabilidad en la cadena de alimentos y piensos: principios generales y requisitos básicos (referencia general)", publisher: "International Organization for Standardization (ISO)" },
    { title: "GS1 Global Traceability Standard", publisher: "GS1", url: "https://www.gs1.org/standards/traceability" },
    { title: "Instituto Nacional de Alimentación y Nutrición (INAN) — normativa sanitaria de alimentos de Paraguay", publisher: "Ministerio de Salud Pública y Bienestar Social, Paraguay", url: "https://www.inan.gov.py/" },
  ],
};

export default course;
