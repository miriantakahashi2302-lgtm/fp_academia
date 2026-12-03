import type { Course } from "../types";
import { REGULATORY_DISCLAIMER } from "../catalog";

const course: Course = {
  code: "BM-004",
  academy: "BM",
  title: "Introducción a HACCP",
  description:
    "Curso introductorio al sistema HACCP (Análisis de Peligros y Puntos Críticos de Control): qué peligros controla, sus pasos preliminares y siete principios según el Codex Alimentarius, " +
    "cómo se identifican los puntos críticos de control, cómo se monitorean y qué hacer cuando algo se desvía. Enfocado en el papel de los funcionarios dentro de un plan HACCP.",
  audience: "Operarios, supervisores, personal de calidad y producción de empresas de alimentos que aplican o implementarán un plan HACCP.",
  level: "intermedio",
  durationMinutes: 200,
  objectives: [
    "Explicar qué es HACCP, su relación con las BPM y por qué es un sistema preventivo.",
    "Identificar peligros biológicos, químicos (incluidos alérgenos) y físicos en un proceso.",
    "Describir los pasos preliminares y los siete principios del sistema según el Codex Alimentarius.",
    "Reconocer qué es un punto crítico de control, un límite crítico y cómo se monitorea.",
    "Aplicar las acciones correctivas ante un desvío y completar los registros del plan.",
    "Comprender la verificación y la documentación del sistema.",
  ],
  prerequisites: ["BM-001 Buenas Prácticas de Manufactura.", "Recomendado: BM-003 Limpieza y desinfección."],
  competencies: ["Inocuidad alimentaria", "Análisis de peligros", "Control de procesos", "Registro y trazabilidad"],
  passingScore: 80,
  certificateValidityMonths: 24,
  isRegulatory: true,
  disclaimer: REGULATORY_DISCLAIMER +
    " Este curso es introductorio: no habilita para diseñar ni validar un plan HACCP, tarea que corresponde a un equipo con formación específica. Los ejemplos de límites críticos son ilustrativos; los válidos para cada proceso se establecen y validan en el plan de cada empresa.",
  version: "1.0.0",
  updatedAt: "2026-12-03",
  modules: [
    {
      title: "Qué es HACCP y qué peligros controla",
      summary:
        "HACCP es un sistema preventivo que identifica, evalúa y controla los peligros significativos para la inocuidad de los alimentos. Se apoya en las BPM como prerrequisito y se enfoca " +
        "en los peligros biológicos, químicos —incluidos los alérgenos— y físicos que podrían causar daño al consumidor.",
      lessons: [
        {
          title: "Un sistema preventivo",
          minutes: 35,
          content: `## Qué es HACCP

**HACCP** son las siglas en inglés de *Hazard Analysis and Critical Control Point*: **Análisis de Peligros y Puntos Críticos de Control**. Es un sistema **preventivo**: en lugar de esperar a analizar el producto terminado, controla las etapas del proceso donde se pueden prevenir, eliminar o reducir los peligros.

El sistema se originó en la década de 1960 en el desarrollo de alimentos para programas espaciales en Estados Unidos y hoy es la referencia internacional. El **Codex Alimentarius** (FAO/OMS) describe sus principios y aplicación en los *Principios Generales de Higiene de los Alimentos*.

## HACCP y BPM

| BPM (programas prerrequisito) | HACCP |
|---|---|
| Condiciones generales de higiene en todo el establecimiento | Control específico de peligros significativos en etapas concretas |
| Higiene personal, instalaciones, limpieza, plagas, etc. | Puntos críticos de control con límites, monitoreo y acciones correctivas |

**Sin BPM, HACCP no funciona.** HACCP no reemplaza las BPM: se construye sobre ellas.

## Peligro y riesgo

- **Peligro**: agente biológico, químico o físico presente en el alimento que puede causar un efecto adverso para la salud.
- **Riesgo**: combinación de la **probabilidad** de que ocurra y la **gravedad** de sus consecuencias.

## Tipos de peligros

| Tipo | Ejemplos |
|---|---|
| **Biológicos** | Bacterias como *Salmonella*, *Listeria monocytogenes*, *E. coli* patógena, *Clostridium botulinum*; virus; parásitos |
| **Químicos** | Residuos de plaguicidas o de productos de limpieza, aditivos en exceso, toxinas naturales, **alérgenos** no declarados |
| **Físicos** | Vidrio, metal, plástico duro, piedras, huesos, madera |

## Beneficios

- Protege al consumidor.
- Enfoca los recursos en lo que más importa.
- Facilita el cumplimiento normativo y las exigencias de clientes.
- Es la base de muchos esquemas de certificación de inocuidad.`,
          example:
            "Una empresa de conservas analizaba solo el producto terminado y, ante un resultado fuera de especificación, ya había producido y despachado varios lotes. Con HACCP pasó a controlar el tiempo y la temperatura del tratamiento térmico en cada lote, detectando cualquier desvío en el momento y evitando que el producto saliera.",
          activity:
            "Elija un producto de su empresa e identifique al menos un peligro biológico, uno químico y uno físico que podría presentar.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa HACCP?", options: ["Higiene, Agua, Calidad, Control y Producción", "Análisis de Peligros y Puntos Críticos de Control", "Habilitación de Alimentos Certificados", "Un tipo de bacteria"], correct: 1, explanation: "Es un sistema preventivo de inocuidad." },
        { prompt: "La relación entre BPM y HACCP es:", options: ["HACCP reemplaza a las BPM", "Las BPM son prerrequisito; HACCP se construye sobre ellas", "No tienen relación", "Las BPM se aplican después de HACCP"], correct: 1, explanation: "Sin BPM, HACCP no funciona." },
        { prompt: "Un alérgeno no declarado en la etiqueta es un peligro:", options: ["Físico", "Químico", "Biológico", "No es un peligro"], correct: 1, explanation: "El Codex lo incluye entre los peligros químicos." },
        { prompt: "El riesgo combina:", options: ["Precio y cantidad", "Probabilidad y gravedad", "Color y olor", "Tiempo y lugar"], correct: 1, explanation: "Permite priorizar los peligros." },
      ],
    },
    {
      title: "Pasos preliminares y análisis de peligros",
      summary:
        "Antes de aplicar los siete principios, el Codex describe pasos preliminares: formar el equipo, describir el producto y su uso, elaborar y confirmar el diagrama de flujo. " +
        "El primer principio es el análisis de peligros: identificar qué peligros pueden aparecer en cada etapa, evaluar cuáles son significativos y definir sus medidas de control.",
      lessons: [
        {
          title: "Conocer el producto y el proceso",
          minutes: 40,
          content: `## Los doce pasos de aplicación

El Codex describe la aplicación de HACCP en una secuencia lógica: **cinco pasos preliminares** seguidos de los **siete principios**.

| Paso | Contenido |
|---|---|
| 1 | Formar el **equipo HACCP** (con conocimientos de producción, calidad, mantenimiento, etc.) |
| 2 | **Describir el producto**: composición, características, envase, vida útil, condiciones de almacenamiento y distribución |
| 3 | Identificar el **uso previsto** y los **consumidores** (por ejemplo, si lo consumen niños o se consume sin cocinar) |
| 4 | Elaborar el **diagrama de flujo** del proceso |
| 5 | **Confirmar el diagrama en el lugar**, durante la operación |
| 6 | Principio 1: **análisis de peligros** y medidas de control |
| 7 | Principio 2: determinar los **puntos críticos de control (PCC)** |
| 8 | Principio 3: establecer **límites críticos** validados |
| 9 | Principio 4: establecer un sistema de **monitoreo** |
| 10 | Principio 5: establecer **acciones correctivas** |
| 11 | Principio 6: **validar** el plan y establecer procedimientos de **verificación** |
| 12 | Principio 7: establecer la **documentación y los registros** |

## El diagrama de flujo

Representa **todas las etapas**: recepción, almacenamiento, preparación, procesamiento, envasado, almacenamiento final, distribución, incluidos reprocesos y desechos. **Confirmarlo en el lugar** es esencial: muchas veces el proceso real difiere del escrito.

## Principio 1: análisis de peligros

Para **cada etapa** del diagrama:
1. **Enumerar** los peligros que pueden introducirse, aumentar o controlarse.
2. **Evaluar** su significancia: probabilidad y gravedad.
3. Definir las **medidas de control** para los peligros significativos.

**Ejemplo (pollo cocido y envasado):**

| Etapa | Peligro | ¿Significativo? | Medida de control |
|---|---|---|---|
| Recepción de pollo crudo | Biológico: *Salmonella* | Sí | Proveedor aprobado, temperatura de recepción (BPM); se elimina en la cocción |
| Cocción | Biológico: supervivencia de patógenos | Sí | Tiempo y temperatura de cocción |
| Enfriamiento | Biológico: multiplicación de bacterias esporuladas | Sí | Tiempo y temperatura de enfriamiento |
| Envasado | Físico: fragmentos de metal | Sí | Detector de metales |

## Su aporte como funcionario

Quien trabaja en la línea conoce los **pasos reales**, los atajos y los problemas que no figuran en los papeles. Su información es valiosa para el equipo HACCP.`,
          example:
            "Al confirmar en planta el diagrama de flujo de una salsa, el equipo HACCP descubrió que, en los días de alta demanda, el producto se enfriaba en ollas a temperatura ambiente antes de refrigerarse, una etapa que no figuraba en el diagrama. Se incorporó al análisis y se definió una medida de control.",
          caseStudy:
            "Una panadería quiere implementar HACCP para sus sándwiches de miga con jamón y queso, que se venden refrigerados. " +
            "Describa el producto (paso 2), su uso previsto y consumidores (paso 3), elabore un diagrama de flujo simple y proponga dos peligros significativos con su medida de control.",
          activity:
            "Dibuje el diagrama de flujo de un proceso que conozca y verifique en el lugar si refleja lo que realmente se hace.",
        },
      ],
      quiz: [
        { prompt: "¿Cuántos principios tiene HACCP según el Codex?", options: ["Tres", "Cinco", "Siete", "Doce"], correct: 2, explanation: "Se aplican después de cinco pasos preliminares." },
        { prompt: "¿Por qué se confirma el diagrama de flujo en el lugar?", options: ["Por formalidad", "Porque el proceso real puede diferir del escrito", "Para dibujarlo mejor", "No es necesario"], correct: 1, explanation: "Un diagrama incorrecto lleva a un análisis incompleto." },
        { prompt: "El primer principio de HACCP es:", options: ["Registrar", "Realizar el análisis de peligros", "Verificar", "Fijar límites críticos"], correct: 1, explanation: "Identifica y evalúa los peligros." },
        { prompt: "Describir el uso previsto y los consumidores sirve para:", options: ["Fijar el precio", "Evaluar la gravedad de los peligros según quién consume el producto y cómo", "Diseñar la etiqueta comercial", "Nada"], correct: 1, explanation: "No es igual un producto para lactantes que uno que se cocina." },
      ],
    },
    {
      title: "Puntos críticos de control y límites críticos",
      summary:
        "Un punto crítico de control (PCC) es una etapa en la que se aplica una medida de control esencial para prevenir, eliminar o reducir un peligro significativo a un nivel aceptable. " +
        "Cada PCC tiene límites críticos medibles y validados que separan lo aceptable de lo inaceptable.",
      lessons: [
        {
          title: "Dónde se controla y con qué límite",
          minutes: 40,
          content: `## Principio 2: puntos críticos de control (PCC)

Un **PCC** es una etapa donde:
- Se aplica una **medida de control esencial** para un peligro significativo, y
- **No hay una etapa posterior** que lo elimine o reduzca a un nivel aceptable.

**No todo es PCC.** Muchas medidas se gestionan con las BPM. Tener demasiados PCC dispersa la atención; tener muy pocos deja peligros sin control.

## Herramientas para identificar PCC

Los equipos suelen usar un **árbol de decisiones**, con preguntas como:
1. ¿Existen medidas de control para el peligro en esta etapa?
2. ¿Esta etapa está diseñada para eliminar o reducir el peligro a un nivel aceptable?
3. ¿Puede la contaminación aparecer o aumentar hasta niveles inaceptables?
4. ¿Una etapa posterior eliminará o reducirá el peligro a un nivel aceptable?

## Ejemplos frecuentes de PCC

| Proceso | PCC típico | Peligro |
|---|---|---|
| Productos cocidos | Cocción | Supervivencia de patógenos |
| Productos cocidos y enfriados | Enfriamiento | Multiplicación de bacterias |
| Leche y jugos | Pasteurización | Patógenos |
| Conservas | Tratamiento térmico | *Clostridium botulinum* |
| Productos envasados | Detección de metales | Fragmentos metálicos |
| Productos con alérgenos | Control de etiquetado o de cambio de producto (según el análisis) | Alérgenos no declarados |

## Principio 3: límites críticos

Un **límite crítico** es el criterio **medible** que separa lo aceptable de lo inaceptable en un PCC. Ejemplos de tipos de límites:
- Temperatura y tiempo mínimos de cocción.
- Temperatura máxima y tiempo de enfriamiento.
- pH o actividad de agua.
- Sensibilidad del detector de metales (tamaño mínimo de detección).

Los límites deben estar **validados**: hay evidencia científica o técnica de que, si se cumplen, controlan el peligro. **Los valores concretos los establece el plan HACCP de cada empresa.**

## Límite crítico y límite operativo

Muchas empresas fijan además un **límite operativo**, más exigente, para corregir el proceso **antes** de llegar al límite crítico.`,
          example:
            "En una planta de hamburguesas cocidas, la cocción es un PCC. El plan establece un límite crítico de temperatura interna mínima validado y un límite operativo algo más alto. Cuando el monitoreo muestra valores cercanos al límite operativo, el operario ajusta el horno antes de que el producto quede fuera del límite crítico.",
          caseStudy:
            "En una fábrica de galletitas, el equipo propone declarar como PCC el lavado de manos, la limpieza de pisos, el control de plagas, el horneado y el detector de metales. " +
            "Analice cuáles corresponden a BPM y cuáles podrían ser PCC, justificando con la definición.",
          activity:
            "Para un PCC de su proceso (o de un ejemplo de la tabla), identifique el peligro que controla y qué tipo de límite crítico se mide.",
        },
      ],
      quiz: [
        { prompt: "Un PCC es una etapa donde:", options: ["Se hace cualquier control", "Se aplica una medida esencial para un peligro significativo sin etapa posterior que lo controle", "Se limpia el piso", "Se factura"], correct: 1, explanation: "Es esencial para la inocuidad." },
        { prompt: "El lavado de manos del personal se gestiona habitualmente como:", options: ["PCC", "Parte de las BPM", "Límite crítico", "Acción correctiva"], correct: 1, explanation: "Es un programa prerrequisito." },
        { prompt: "Un límite crítico debe ser:", options: ["Una opinión", "Medible y validado", "Opcional", "Igual para todas las empresas"], correct: 1, explanation: "Separa lo aceptable de lo inaceptable." },
        { prompt: "¿Para qué sirve un límite operativo?", options: ["Para reemplazar el límite crítico", "Para corregir el proceso antes de llegar al límite crítico", "Para relajar los controles", "No sirve"], correct: 1, explanation: "Da margen de reacción." },
      ],
    },
    {
      title: "Monitoreo y acciones correctivas",
      summary:
        "El monitoreo es la medición u observación planificada de cada PCC para saber si está bajo control. Cuando un límite crítico no se cumple, se aplican acciones correctivas predefinidas: " +
        "recuperar el control, identificar y evaluar el producto afectado, decidir su destino y registrar todo.",
      lessons: [
        {
          title: "Medir, reaccionar y registrar",
          minutes: 40,
          content: `## Principio 4: monitoreo

Para cada PCC, el plan define:

| Pregunta | Ejemplo (cocción) |
|---|---|
| **Qué** se mide | Temperatura interna del producto |
| **Cómo** | Termómetro de pinchar calibrado, en la pieza más gruesa |
| **Cuándo / frecuencia** | Cada lote, o cada 30 minutos en producción continua |
| **Quién** | Operario de cocción capacitado |
| **Dónde se registra** | Planilla de monitoreo del PCC |

El monitoreo debe ser lo bastante **frecuente** para detectar un desvío a tiempo, y quien lo realiza debe estar **capacitado** y tener **autoridad** para actuar.

## Principio 5: acciones correctivas

Cuando el monitoreo muestra que **no se cumple** un límite crítico:

1. **Recuperar el control** del proceso (ajustar la temperatura, reparar el equipo, detener la línea).
2. **Identificar** el producto elaborado desde el último control conforme.
3. **Retener** ese producto y **evaluar** su destino: reprocesar, destinar a otro uso o descartar, según el plan.
4. **Determinar la causa** para evitar que se repita (ver CA-005).
5. **Registrar**: desvío, producto afectado, acciones y responsable.

Las acciones correctivas deben estar **escritas de antemano** en el plan: en el momento del desvío no hay tiempo para improvisar.

## Lo que nunca debe hacerse

- Despachar producto de un lote con desvío sin evaluación.
- Completar el registro con un valor "dentro del límite" que no se midió.
- Omitir el registro del desvío "porque ya se corrigió".

## El detector de metales como ejemplo

- **Monitoreo**: verificar al inicio, periódicamente y al final del turno que el detector rechaza las **piezas patrón** de prueba.
- **Desvío**: si una pieza patrón no es rechazada, se detiene la línea, se repara o ajusta el equipo y se **vuelve a pasar** todo el producto elaborado desde la última verificación correcta.`,
          example:
            "En una planta de jugos, el registro de pasteurización mostró una caída de temperatura durante 10 minutos por un problema de vapor. El operario detuvo el envasado, el producto de ese período fue identificado y retenido, y el plan indicó reprocesarlo. Se cambió una válvula y se registró todo. El lote no salió al mercado.",
          caseStudy:
            "Durante la verificación horaria del detector de metales, la pieza patrón de acero inoxidable no fue rechazada. El supervisor sugiere \"seguir y revisar al final del turno porque estamos atrasados\". " +
            "Describa paso a paso las acciones correctivas que corresponden y qué debe quedar registrado.",
          activity:
            "Para un PCC de su proceso (o de un ejemplo), complete la tabla de monitoreo (qué, cómo, cuándo, quién, dónde se registra) y escriba las acciones correctivas ante un desvío.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es el monitoreo de un PCC?", options: ["Una auditoría anual", "La medición u observación planificada para saber si el PCC está bajo control", "La limpieza del área", "Un análisis de mercado"], correct: 1, explanation: "Permite detectar desvíos a tiempo." },
        { prompt: "Ante un desvío del límite crítico, primero se debe:", options: ["Despachar el producto", "Recuperar el control del proceso e identificar el producto afectado", "Borrar el registro", "Esperar al final del turno"], correct: 1, explanation: "Se actúa de inmediato." },
        { prompt: "Las acciones correctivas deben estar:", options: ["Improvisadas en el momento", "Escritas de antemano en el plan", "Solo en la memoria del supervisor", "Prohibidas"], correct: 1, explanation: "Permiten reaccionar con rapidez y criterio." },
        { prompt: "Si la pieza patrón no es rechazada por el detector de metales:", options: ["Se sigue produciendo", "Se detiene la línea, se corrige el equipo y se vuelve a pasar el producto desde la última verificación correcta", "Se cambia la pieza patrón por una más grande", "Se ignora"], correct: 1, explanation: "Todo ese producto puede contener metal no detectado." },
      ],
    },
    {
      title: "Verificación, documentación y el papel de cada funcionario",
      summary:
        "La verificación confirma que el plan HACCP funciona: revisión de registros, calibración, análisis, auditorías y revisión del plan ante cambios. La documentación y los registros " +
        "son la evidencia del sistema. Cada funcionario contribuye cumpliendo las BPM, monitoreando correctamente y reportando desvíos.",
      lessons: [
        {
          title: "Demostrar que el sistema funciona",
          minutes: 45,
          content: `## Principio 6: validación y verificación

- **Validación**: obtener evidencia de que las medidas de control y los límites críticos, si se aplican correctamente, **son capaces** de controlar el peligro (por ejemplo, estudios científicos, ensayos, datos de proveedores de equipos).
- **Verificación**: confirmar que el plan **se está aplicando** y **funciona** en la práctica.

Actividades de verificación habituales:
- **Revisión de registros** de monitoreo y acciones correctivas por una persona distinta de quien monitorea.
- **Calibración** de instrumentos (termómetros, balanzas, pH-metros).
- **Análisis** de producto, superficies o ambiente según el plan.
- **Auditorías** internas y externas (ver CA-007).
- **Revisión del plan** ante cambios de producto, proceso, proveedores, equipos o normativa, y ante reclamos o nuevos peligros.

## Principio 7: documentación y registros

**Documentación** del plan:
- Equipo HACCP, descripción del producto, uso previsto.
- Diagrama de flujo confirmado.
- Análisis de peligros.
- Determinación de PCC, límites críticos y su validación.
- Procedimientos de monitoreo, acciones correctivas y verificación.

**Registros** de la operación:
- Monitoreo de cada PCC.
- Desvíos y acciones correctivas.
- Verificación y calibración.
- Modificaciones del plan.

Los registros deben ser **veraces, completos y legibles**, completados en el momento y firmados (ver BM-001).

## El papel de cada funcionario

| Rol | Contribución |
|---|---|
| Operario | Cumplir las BPM, monitorear su PCC según el procedimiento, registrar con datos reales, aplicar acciones correctivas y reportar |
| Supervisor | Asegurar el cumplimiento, revisar registros, apoyar en desvíos, no presionar para "seguir igual" |
| Mantenimiento | Mantener y calibrar equipos críticos |
| Calidad / equipo HACCP | Mantener el plan, validar, verificar, capacitar |
| Dirección | Comprometer recursos y dar prioridad a la inocuidad |

## Cultura de inocuidad

Las versiones recientes de los principios del Codex destacan la importancia de una **cultura de inocuidad alimentaria**: que todas las personas, desde la dirección, prioricen la inocuidad, se sientan responsables y puedan **reportar problemas sin temor**.`,
          example:
            "Durante la revisión semanal de registros, la responsable de calidad de una planta de quesos notó que las temperaturas de pasteurización registradas eran idénticas durante varios días. Al investigar, encontró que el registrador automático estaba desconectado y el operario copiaba el valor del día anterior. Se reparó el equipo, se capacitó al personal y se reforzó la cultura de registrar con veracidad y reportar fallas.",
          caseStudy:
            "Una empresa cambió el proveedor de su materia prima principal y agregó un nuevo producto con maní a su línea, pero no revisó su plan HACCP porque \"el proceso es el mismo\". " +
            "Explique por qué debe revisarse el plan, qué aspectos deberían analizarse y quiénes deberían participar.",
          activity:
            "Identifique en su puesto qué registros del sistema de inocuidad completa, quién los verifica y qué haría si detecta que un instrumento no funciona correctamente.",
        },
      ],
      quiz: [
        { prompt: "¿Qué diferencia hay entre validación y verificación?", options: ["Son lo mismo", "Validar es demostrar que las medidas pueden controlar el peligro; verificar es confirmar que el plan se aplica y funciona", "Validar es registrar", "Verificar es diseñar el plan"], correct: 1, explanation: "Son actividades complementarias." },
        { prompt: "¿Cuándo debe revisarse el plan HACCP?", options: ["Nunca", "Ante cambios de producto, proceso, proveedores, equipos, normativa o reclamos", "Solo cada diez años", "Solo si lo pide un cliente"], correct: 1, explanation: "Los cambios pueden introducir nuevos peligros." },
        { prompt: "¿Quién debería revisar los registros de monitoreo?", options: ["Nadie", "Una persona distinta de quien realizó el monitoreo", "Solo el mismo operario", "El cliente"], correct: 1, explanation: "Aporta objetividad." },
        { prompt: "La cultura de inocuidad implica:", options: ["Ocultar problemas", "Que todos prioricen la inocuidad y puedan reportar problemas sin temor", "Delegar todo en calidad", "Reducir registros"], correct: 1, explanation: "Es destacada en los principios del Codex." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 12,
    questions: [
      { prompt: "HACCP es un sistema:", options: ["Correctivo basado en analizar el producto final", "Preventivo que controla peligros en etapas del proceso", "De facturación", "De marketing"], correct: 1, explanation: "Se anticipa a los problemas." },
      { prompt: "La organización internacional que describe los principios de HACCP es:", options: ["El Codex Alimentarius (FAO/OMS)", "La FIFA", "La OPEP", "El Banco Mundial"], correct: 0, explanation: "En los Principios Generales de Higiene de los Alimentos." },
      { prompt: "Un fragmento de hueso en un producto es un peligro:", options: ["Biológico", "Químico", "Físico", "Alergénico"], correct: 2, explanation: "Es un objeto extraño." },
      { prompt: "¿Cuál es un paso preliminar del Codex?", options: ["Fijar límites críticos", "Elaborar y confirmar el diagrama de flujo", "Acciones correctivas", "Verificación"], correct: 1, explanation: "Forma parte de los cinco pasos preliminares." },
      { prompt: "El análisis de peligros evalúa:", options: ["El precio de cada etapa", "Los peligros posibles en cada etapa, su significancia y sus medidas de control", "Solo el producto terminado", "La satisfacción del cliente"], correct: 1, explanation: "Es el principio 1." },
      { prompt: "La cocción de un producto cárnico listo para consumir es frecuentemente:", options: ["Una BPM", "Un PCC", "Un registro", "Un paso preliminar"], correct: 1, explanation: "Controla la supervivencia de patógenos." },
      { prompt: "Un límite crítico de un PCC:", options: ["Es una recomendación opcional", "Es un criterio medible y validado que separa lo aceptable de lo inaceptable", "Es el precio máximo", "Se define a ojo"], correct: 1, explanation: "Es el principio 3." },
      { prompt: "El monitoreo debe definir:", options: ["Qué, cómo, cuándo, quién y dónde se registra", "Solo el color del formulario", "Solo el horario de almuerzo", "Nada"], correct: 0, explanation: "Es el principio 4." },
      { prompt: "Ante un desvío, el producto elaborado desde el último control conforme debe:", options: ["Despacharse", "Identificarse, retenerse y evaluarse", "Mezclarse con producto conforme", "Ignorarse"], correct: 1, explanation: "Es parte de las acciones correctivas." },
      { prompt: "Registrar un valor que no se midió es:", options: ["Aceptable si el proceso es estable", "Una falta grave que invalida el sistema", "Una mejora de eficiencia", "Obligatorio"], correct: 1, explanation: "Los registros deben ser veraces." },
      { prompt: "La calibración de termómetros es una actividad de:", options: ["Verificación", "Marketing", "Producción", "Ventas"], correct: 0, explanation: "Asegura mediciones confiables." },
      { prompt: "Agregar un nuevo producto con maní a la línea requiere:", options: ["Nada", "Revisar el plan HACCP por el nuevo peligro alergénico", "Solo cambiar el precio", "Eliminar las BPM"], correct: 1, explanation: "Los cambios exigen revisar el plan." },
      { prompt: "Las BPM respecto de HACCP son:", options: ["Innecesarias", "Programas prerrequisito sobre los que se construye el sistema", "Un reemplazo de los PCC", "Un registro"], correct: 1, explanation: "Sin BPM, HACCP no funciona." },
      { prompt: "Tener demasiados PCC en un plan:", options: ["Siempre es mejor", "Dispersa la atención; muchas medidas se gestionan con BPM", "Es obligatorio", "Elimina riesgos"], correct: 1, explanation: "Los PCC deben ser los esenciales." },
    ],
  },
  resources: [
    { title: "Tabla de los 12 pasos de aplicación de HACCP", description: "Pasos preliminares y siete principios, para consulta rápida." },
    { title: "Plantilla de análisis de peligros", description: "Etapa, peligro, significancia, justificación y medida de control." },
    { title: "Plantilla de plan HACCP por PCC", description: "Peligro, límite crítico, monitoreo, acciones correctivas, verificación y registros." },
    { title: "Registro de monitoreo y acciones correctivas", description: "Modelo para un PCC de cocción o detección de metales." },
  ],
  references: [
    { title: "Principios Generales de Higiene de los Alimentos (CXC 1-1969), revisión 2020, incluido el sistema HACCP", publisher: "Comisión del Codex Alimentarius — FAO/OMS", year: 2020, url: "https://www.fao.org/fao-who-codexalimentarius/es/" },
    { title: "Sistemas de calidad e inocuidad de los alimentos: manual de capacitación sobre higiene de los alimentos y sobre el sistema HACCP", publisher: "Organización de las Naciones Unidas para la Alimentación y la Agricultura (FAO)", year: 2002 },
    { title: "Hazard Analysis and Critical Control Point Principles and Application Guidelines", publisher: "National Advisory Committee on Microbiological Criteria for Foods (NACMCF). Journal of Food Protection, 61(9)", year: 1998 },
    { title: "Instituto Nacional de Alimentación y Nutrición (INAN) — normativa sanitaria de alimentos de Paraguay", publisher: "Ministerio de Salud Pública y Bienestar Social, Paraguay", url: "https://www.inan.gov.py/" },
  ],
};

export default course;
