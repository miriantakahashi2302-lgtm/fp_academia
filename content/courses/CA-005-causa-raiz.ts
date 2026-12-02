import type { Course } from "../types";

const course: Course = {
  code: "CA-005",
  academy: "CA",
  title: "Resolución de problemas y análisis de causa raíz",
  description:
    "Curso práctico para resolver problemas de forma definitiva: priorizar con el diagrama de Pareto, explorar causas con el diagrama de Ishikawa, profundizar " +
    "con los cinco porqués, verificar las causas con datos y definir acciones correctivas eficaces que eviten la repetición.",
  audience: "Supervisores, analistas, responsables de calidad, mantenimiento, operaciones y atención al cliente, y cualquier funcionario que participe en equipos de mejora.",
  level: "intermedio",
  durationMinutes: 180,
  objectives: [
    "Distinguir síntomas, causas directas y causas raíz.",
    "Aplicar los cinco porqués evitando sus errores frecuentes.",
    "Construir un diagrama de Ishikawa con las categorías adecuadas al proceso.",
    "Elaborar e interpretar un diagrama de Pareto para priorizar.",
    "Verificar las causas con datos antes de actuar.",
    "Definir correcciones, acciones correctivas y preventivas, y verificar su eficacia.",
  ],
  prerequisites: ["Recomendado: CA-003 Ciclo PDCA."],
  competencies: ["Resolución de problemas", "Pensamiento analítico", "Gestión basada en datos"],
  passingScore: 75,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Cinco porqués",
      summary:
        "Los cinco porqués consisten en preguntar sucesivamente por qué ocurre un problema hasta llegar a una causa sobre la que se pueda actuar para que no se repita. " +
        "Es simple pero exige hechos, no suposiciones, y suele revelar fallas de sistema más que errores individuales.",
      lessons: [
        {
          title: "Síntomas, causas y la técnica de los porqués",
          minutes: 25,
          content: `## Síntoma, causa directa y causa raíz

- **Síntoma**: lo que se observa (un reclamo, una máquina parada).
- **Causa directa**: lo que provocó inmediatamente el problema.
- **Causa raíz**: la causa fundamental que, si se elimina, **impide que el problema vuelva a ocurrir**.

Atacar síntomas genera "apagar incendios" permanentemente.

## La técnica

Popularizada en el Sistema de Producción Toyota, consiste en preguntar "¿por qué?" a partir del problema, apoyando cada respuesta en **hechos verificados**. El número cinco es orientativo: a veces bastan tres, a veces se necesitan más.

**Ejemplo: un pedido se entregó tarde al cliente.**

1. ¿Por qué? → El camión salió dos horas tarde.
2. ¿Por qué? → El pedido no estaba preparado a la hora de carga.
3. ¿Por qué? → Faltaba un producto y se esperó la reposición.
4. ¿Por qué? → El sistema mostraba stock que no existía físicamente.
5. ¿Por qué? → Las devoluciones de clientes se cargaban al sistema sin verificar su estado, y las dañadas figuraban como disponibles.

**Acción sobre la causa raíz**: inspección y clasificación de devoluciones antes de su carga al sistema.

## Errores frecuentes

| Error | Ejemplo | Cómo evitarlo |
|---|---|---|
| Responder con suposiciones | "Seguro el chofer se demoró" | Ir al lugar y verificar |
| Terminar en una persona | "Porque Juan se equivocó" | Preguntar por qué el sistema permitió el error |
| Saltar pasos | De "llegó tarde" a "falta personal" | Avanzar de a un eslabón |
| Una sola cadena | Ignorar otras causas posibles | Combinar con Ishikawa si hay varias ramas |
| Terminar en algo no accionable | "Porque llovió" | Preguntar por qué la lluvia afectó: falta de plan de contingencia |

## Cuándo usarla

Problemas de complejidad baja o media, con una cadena causal relativamente clara. Para problemas con muchas causas posibles, comience con Ishikawa y use los porqués en cada rama.`,
          example:
            "Un operario se cortó la mano al limpiar una máquina. El primer informe decía \"descuido del operario\". Aplicando los porqués: la protección se había retirado para limpiar; no existía un procedimiento de bloqueo para esa tarea; el instructivo de limpieza se escribió antes de que se instalara esa máquina. La acción fue actualizar instructivos y capacitar, no sancionar.",
          activity:
            "Aplique los cinco porqués a un problema reciente de su área. Verifique que cada respuesta esté respaldada por un hecho y que la última sea accionable.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es la causa raíz?", options: ["El síntoma visible", "La causa que, si se elimina, impide que el problema se repita", "La persona que se equivocó", "La primera causa que se ocurre"], correct: 1, explanation: "Actuar sobre ella evita la repetición." },
        { prompt: "¿Cuál es un error frecuente en los cinco porqués?", options: ["Usar hechos verificados", "Terminar el análisis en la culpa de una persona", "Avanzar de a un eslabón", "Llegar a una causa accionable"], correct: 1, explanation: "Hay que preguntar por qué el sistema permitió el error." },
        { prompt: "¿Siempre deben hacerse exactamente cinco preguntas?", options: ["Sí", "No, el número es orientativo", "Siempre diez", "Solo tres"], correct: 1, explanation: "Se pregunta hasta llegar a una causa raíz accionable." },
        { prompt: "\"Porque llovió\" como respuesta final es un problema porque:", options: ["Es falsa", "No es accionable; hay que preguntar por qué afectó", "Es muy precisa", "No tiene problema"], correct: 1, explanation: "La causa debe permitir una acción." },
      ],
    },
    {
      title: "Diagrama de Ishikawa",
      summary:
        "El diagrama de Ishikawa o de causa y efecto organiza las causas posibles de un problema en categorías, como métodos, máquinas, materiales, mano de obra, " +
        "medición y medio ambiente. Es una herramienta de equipo para explorar ampliamente antes de verificar con datos.",
      lessons: [
        {
          title: "Explorar causas en equipo",
          minutes: 30,
          content: `## Qué es

También llamado **diagrama de espina de pescado** o **de causa y efecto**, fue difundido por **Kaoru Ishikawa**. Representa el **efecto** (problema) en la "cabeza" y las **causas posibles** como espinas agrupadas por categorías.

## Categorías habituales (6M)

| Categoría | Preguntas guía |
|---|---|
| **Métodos** | ¿El procedimiento es claro, está actualizado, se cumple? |
| **Máquinas** (equipos, sistemas) | ¿Funcionan bien, tienen mantenimiento, están calibrados? |
| **Materiales** (insumos, información) | ¿Cumplen especificaciones, llegan completos y a tiempo? |
| **Mano de obra** (personas) | ¿Están capacitadas, tienen carga razonable, conocen el estándar? |
| **Medición** | ¿Se mide bien, los instrumentos son confiables, los datos son correctos? |
| **Medio ambiente** (entorno) | ¿Influyen temperatura, iluminación, ruido, espacio, horarios? |

En servicios y oficinas pueden adaptarse: políticas, procedimientos, personas, sistemas, información, entorno.

## Cómo construirlo

1. **Definir el efecto** de forma concreta y medible.
2. **Reunir al equipo** que conoce el proceso (4 a 8 personas de distintas funciones).
3. **Dibujar** la espina con las categorías.
4. **Generar causas** en cada categoría (lluvia de ideas, sin críticas).
5. **Profundizar** cada causa con "¿por qué ocurre?" (subcausas).
6. **Seleccionar** las causas más probables por consenso o votación.
7. **Verificar con datos** las causas seleccionadas.

## Ejemplo resumido

**Efecto**: 7% de pedidos con errores de cantidad.
- Métodos: no hay doble control en pedidos grandes.
- Máquinas: el lector de códigos falla con etiquetas dañadas.
- Materiales: productos similares con envases parecidos.
- Mano de obra: personal temporal sin capacitación en temporada alta.
- Medición: las cantidades se registran a mano.
- Medio ambiente: iluminación deficiente en el pasillo 4.

## Cuidado

El Ishikawa muestra **causas posibles**, no comprobadas. Su valor está en **abrir el análisis** y orientar la recolección de datos.`,
          example:
            "Un restaurante con muchas quejas por demoras en la cocina armó un Ishikawa con cocineros, mozos y el encargado. Surgieron 24 causas posibles. Al verificar con datos, tres explicaban la mayor parte de las demoras: comandas ilegibles, falta de preparación previa de ingredientes y una sola plancha para todos los platos.",
          caseStudy:
            "En una oficina de atención, el tiempo promedio para resolver una solicitud aumentó de 2 a 5 días en el último trimestre. " +
            "Construya un diagrama de Ishikawa con al menos dos causas posibles por categoría y seleccione las tres que verificaría primero, justificando por qué.",
          activity:
            "Con su equipo, elabore un diagrama de Ishikawa para un problema real del área y marque las causas que necesitan verificación con datos.",
        },
      ],
      quiz: [
        { prompt: "¿Qué se ubica en la \"cabeza\" del diagrama de Ishikawa?", options: ["La solución", "El efecto o problema", "El responsable", "El presupuesto"], correct: 1, explanation: "Las espinas representan las causas posibles." },
        { prompt: "¿Cuál de estas es una categoría de las 6M?", options: ["Marketing", "Medición", "Monedas", "Mercados"], correct: 1, explanation: "Métodos, máquinas, materiales, mano de obra, medición y medio ambiente." },
        { prompt: "Las causas en un Ishikawa son:", options: ["Causas comprobadas", "Causas posibles que deben verificarse", "Soluciones", "Indicadores"], correct: 1, explanation: "El diagrama abre el análisis; los datos confirman." },
        { prompt: "¿Quiénes conviene que participen en su construcción?", options: ["Solo el gerente", "Un equipo que conoce el proceso desde distintas funciones", "Un consultor externo solo", "Los clientes únicamente"], correct: 1, explanation: "Aporta distintas miradas." },
      ],
    },
    {
      title: "Diagrama de Pareto",
      summary:
        "El diagrama de Pareto ordena las causas o tipos de problemas de mayor a menor frecuencia o impacto y muestra el porcentaje acumulado. Ayuda a concentrar " +
        "el esfuerzo en los pocos factores que explican la mayor parte del problema.",
      lessons: [
        {
          title: "Priorizar lo vital",
          minutes: 25,
          content: `## El principio

**J. M. Juran** aplicó a la calidad la observación de Vilfredo Pareto: con frecuencia, **unas pocas causas explican la mayor parte** de los efectos (los "pocos vitales" frente a los "muchos triviales"). La proporción "80/20" es una **regla práctica**, no una ley exacta.

## Cómo construirlo

1. **Definir** qué se va a clasificar (tipos de reclamo, causas de rechazo) y el período.
2. **Recolectar datos** con una hoja de registro.
3. **Ordenar** las categorías de mayor a menor.
4. **Calcular** el porcentaje de cada una y el **acumulado**.
5. **Graficar** barras de mayor a menor y la línea del acumulado.
6. **Identificar** las categorías que suman aproximadamente 70 a 80%.

## Ejemplo: reclamos de un mes

| Tipo de reclamo | Cantidad | % | % acumulado |
|---|---|---|---|
| Entrega fuera de plazo | 64 | 40,0% | 40,0% |
| Producto equivocado | 38 | 23,8% | 63,8% |
| Producto dañado | 26 | 16,3% | 80,0% |
| Error en factura | 14 | 8,8% | 88,8% |
| Atención telefónica | 10 | 6,3% | 95,0% |
| Otros | 8 | 5,0% | 100% |
| **Total** | **160** | | |

Tres tipos explican el **80%** de los reclamos: allí se concentra el esfuerzo.

## Buenas prácticas

- Agrupe lo pequeño en "Otros" y ubíquelo al final.
- Considere también el **impacto económico**, no solo la frecuencia: un tipo menos frecuente puede ser el más costoso.
- Haga **Pareto de segundo nivel**: dentro de "Entrega fuera de plazo", ¿qué causas predominan?
- Compare Pareto **antes y después** de las acciones para verificar la mejora.`,
          example:
            "Un fabricante de muebles registró durante un mes los motivos de rechazo en control final. El Pareto mostró que \"rayas en la superficie\" y \"medidas fuera de tolerancia\" sumaban el 72% de los rechazos. Un Pareto de segundo nivel reveló que el 60% de las rayas ocurría en el traslado entre lijado y pintura.",
          caseStudy:
            "Un área de mantenimiento registró las causas de parada de una línea en un mes (en minutos): falta de material 420, falla eléctrica 95, cambio de formato 310, atasco de cinta 680, falta de operario 60, otros 85. " +
            "Construya la tabla de Pareto con porcentajes y acumulado, e indique en qué causas concentraría el esfuerzo.",
          activity:
            "Diseñe una hoja de registro para recolectar durante dos semanas los tipos de un problema frecuente de su área, con la que luego pueda construir un Pareto.",
        },
      ],
      quiz: [
        { prompt: "¿Qué muestra el diagrama de Pareto?", options: ["Las causas ordenadas de mayor a menor con el porcentaje acumulado", "La secuencia de un proceso", "Las causas posibles por categoría", "Un organigrama"], correct: 0, explanation: "Permite priorizar." },
        { prompt: "Si un tipo de reclamo tiene 30 casos de un total de 120, representa:", options: ["30%", "25%", "20%", "40%"], correct: 1, explanation: "30 ÷ 120 × 100 = 25%." },
        { prompt: "La proporción 80/20 es:", options: ["Una ley exacta", "Una regla práctica orientativa", "Un requisito legal", "Una norma ISO"], correct: 1, explanation: "Las proporciones reales varían." },
        { prompt: "¿Por qué considerar el impacto económico además de la frecuencia?", options: ["No es necesario", "Porque un problema menos frecuente puede ser el más costoso", "Para complicar el análisis", "Porque lo exige el banco"], correct: 1, explanation: "Prioriza por impacto real." },
      ],
    },
    {
      title: "Identificación y verificación de causas",
      summary:
        "Antes de actuar hay que confirmar que las causas seleccionadas realmente explican el problema. Se usan datos, observación directa, estratificación, " +
        "pruebas y comparaciones. Una causa verificada reduce el riesgo de invertir en acciones inútiles.",
      lessons: [
        {
          title: "Pasar de la sospecha a la evidencia",
          minutes: 25,
          content: `## Por qué verificar

El Ishikawa y los porqués generan **hipótesis**. Actuar sobre causas no verificadas lleva a gastar recursos sin resolver el problema y a perder credibilidad.

## Formas de verificar

| Método | Ejemplo |
|---|---|
| **Observación directa** en el gemba | Ver cómo se prepara realmente el pedido |
| **Estratificación** | Separar los datos por turno, máquina, proveedor, operario, día, producto |
| **Hoja de registro** | Contar ocurrencias por causa durante un período |
| **Comparación** | ¿El problema aparece donde la causa está presente y no donde está ausente? |
| **Prueba controlada** | Eliminar temporalmente la causa y ver si el problema baja |
| **Diagrama de dispersión** | Relación entre dos variables (temperatura y defectos) |

## Estratificación: un ejemplo

Errores de despacho por turno en un mes:
- Turno mañana: 12 errores en 2.000 pedidos (0,6%).
- Turno tarde: 15 errores en 2.100 pedidos (0,7%).
- Turno noche: 58 errores en 1.900 pedidos (3,1%).

La causa probablemente está **asociada al turno noche** (iluminación, personal, supervisión, cansancio). Ahora el análisis se enfoca allí.

## Preguntas de control

- ¿La causa estaba **presente** cuando ocurrió el problema?
- ¿El problema **disminuye** cuando la causa se elimina o controla?
- ¿Explica la **magnitud** del problema o solo una parte?
- ¿Hay **otra explicación** posible?

## Cuidado con la correlación

Que dos cosas ocurran juntas no prueba que una cause la otra. Busque el **mecanismo**: cómo, concretamente, la causa produce el efecto.`,
          example:
            "Un laboratorio sospechaba que los resultados fuera de rango se debían a un reactivo de un proveedor nuevo. Al estratificar, vio que los desvíos aparecían también con el proveedor anterior, pero solo en un equipo. La causa real era la calibración de ese equipo.",
          caseStudy:
            "En una fábrica de envases se sospecha que los defectos de sellado se deben a la humedad ambiente. Un supervisor propone instalar deshumidificadores (costo alto). " +
            "Diseñe cómo verificaría esta causa antes de invertir: qué datos recogería, cómo los estratificaría y qué resultado confirmaría o descartaría la hipótesis.",
          activity:
            "Para la causa más probable de su Ishikawa, defina un método de verificación y los datos que necesita.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es estratificar los datos?", options: ["Borrarlos", "Separarlos por factores como turno, máquina o proveedor", "Sumarlos", "Graficarlos en 3D"], correct: 1, explanation: "Revela dónde se concentra el problema." },
        { prompt: "Si los errores son 3,1% en un turno y 0,6% en los otros, la causa probablemente:", options: ["Está asociada a ese turno", "Es aleatoria", "No existe", "Es del cliente"], correct: 0, explanation: "La estratificación focaliza el análisis." },
        { prompt: "¿Qué indica que una causa es real?", options: ["Que el jefe lo crea", "Que el problema disminuye al eliminarla o controlarla", "Que es la primera idea", "Que es barata de corregir"], correct: 1, explanation: "Es una prueba de causalidad." },
        { prompt: "Que dos variables ocurran juntas:", options: ["Prueba causalidad", "No prueba por sí solo que una cause la otra", "Es irrelevante siempre", "Indica un error de medición"], correct: 1, explanation: "Hay que identificar el mecanismo." },
      ],
    },
    {
      title: "Acciones correctivas",
      summary:
        "Ante un problema se distinguen la corrección (resolver el caso), la acción correctiva (eliminar la causa para que no se repita) y la acción preventiva " +
        "(evitar problemas potenciales). Las acciones eficaces atacan la causa raíz, tienen responsable y plazo, y se verifican.",
      lessons: [
        {
          title: "Corregir, eliminar la causa y prevenir",
          minutes: 25,
          content: `## Tres tipos de respuesta

| Tipo | Objetivo | Ejemplo (pedido con producto equivocado) |
|---|---|---|
| **Corrección** | Resolver el problema inmediato | Enviar el producto correcto al cliente |
| **Acción correctiva** | Eliminar la causa para que no se repita | Separar y señalizar productos de envase similar; lectura de código obligatoria |
| **Acción preventiva** | Evitar un problema potencial | Revisar otros productos con riesgo de confusión antes de que fallen |

La corrección es necesaria, pero **no alcanza**: sin acción correctiva, el problema vuelve.

## Jerarquía de eficacia de las acciones

De más a menos eficaces:
1. **Eliminar** la causa (rediseñar el proceso o el producto).
2. **Prevenir el error** con dispositivos o diseños a prueba de errores (poka-yoke).
3. **Detectar** el error automáticamente antes de que llegue al cliente.
4. **Estandarizar** y señalizar (procedimientos, ayudas visuales).
5. **Capacitar** y concientizar.

"Capacitar nuevamente al personal" es necesario a veces, pero **rara vez suficiente** como única acción.

## Plan de acción

| Acción | Causa que ataca | Responsable | Fecha | Evidencia de cierre |
|---|---|---|---|---|

## Verificación de eficacia

Después de un plazo razonable, pregunte:
- ¿Se implementó la acción?
- ¿El problema **volvió a ocurrir**?
- ¿El indicador mejoró y se mantiene?

Si el problema se repite, la causa raíz no era la correcta o la acción fue insuficiente: **reabrir el análisis**.

## Informe de resolución (8 disciplinas, versión simplificada)

1. Equipo. 2. Descripción del problema. 3. Contención inmediata. 4. Causa raíz verificada. 5. Acciones correctivas. 6. Implementación y verificación. 7. Prevención de recurrencia (estándares, otras áreas). 8. Reconocimiento al equipo.`,
          example:
            "Una empresa de transporte tenía reclamos por facturas con montos erróneos. La primera respuesta fue capacitar al personal, sin resultado. El análisis mostró que el sistema permitía modificar tarifas manualmente. La acción correctiva fue bloquear esa edición y requerir aprobación para excepciones: los errores prácticamente desaparecieron.",
          caseStudy:
            "Un cliente recibió dos veces productos vencidos. La empresa reemplazó los productos y envió un correo a los depositeros recordando revisar fechas. Un mes después ocurrió de nuevo. " +
            "Clasifique lo que se hizo (corrección, acción correctiva, preventiva), explique por qué falló y proponga acciones según la jerarquía de eficacia.",
          activity:
            "Para el problema que analizó en este curso, elabore el plan de acción con al menos una acción de los tres primeros niveles de la jerarquía y defina cómo verificará su eficacia.",
        },
      ],
      quiz: [
        { prompt: "Reemplazar el producto defectuoso de un cliente es:", options: ["Una corrección", "Una acción correctiva", "Una acción preventiva", "Una auditoría"], correct: 0, explanation: "Resuelve el caso inmediato, no la causa." },
        { prompt: "¿Cuál es la acción más eficaz según la jerarquía?", options: ["Capacitar", "Eliminar la causa rediseñando el proceso", "Enviar un recordatorio", "Colocar un cartel"], correct: 1, explanation: "Elimina la posibilidad del problema." },
        { prompt: "Si el problema se repite después de la acción correctiva:", options: ["Se cierra igual", "Se reabre el análisis de causa", "Se sanciona al personal", "Se cambia el indicador"], correct: 1, explanation: "La causa o la acción no eran las correctas." },
        { prompt: "¿Qué distingue a una acción preventiva?", options: ["Actúa sobre un problema que ya ocurrió", "Evita un problema potencial antes de que ocurra", "Es siempre más barata", "No requiere responsable"], correct: 1, explanation: "Se anticipa a fallas posibles." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "Atacar solo los síntomas provoca:", options: ["Que el problema desaparezca", "Que el problema se repita", "Mejoras permanentes", "Menos trabajo"], correct: 1, explanation: "La causa raíz sigue presente." },
      { prompt: "Los cinco porqués deben basarse en:", options: ["Suposiciones", "Hechos verificados", "Opiniones del jefe", "Intuición"], correct: 1, explanation: "Cada respuesta necesita respaldo." },
      { prompt: "En un análisis de porqués, terminar en \"el operario se equivocó\" indica que:", options: ["El análisis está completo", "Falta preguntar por qué el sistema permitió el error", "Hay que sancionarlo", "No hay más causas"], correct: 1, explanation: "La causa raíz suele estar en el sistema." },
      { prompt: "¿Qué categoría del Ishikawa incluye la calibración de instrumentos?", options: ["Medición", "Materiales", "Mano de obra", "Medio ambiente"], correct: 0, explanation: "Se refiere a la confiabilidad de las mediciones." },
      { prompt: "Las causas del Ishikawa deben:", options: ["Implementarse todas de inmediato", "Verificarse con datos antes de actuar", "Descartarse", "Asignarse al gerente"], correct: 1, explanation: "Son hipótesis." },
      { prompt: "En un Pareto, las categorías se ordenan:", options: ["Alfabéticamente", "De mayor a menor frecuencia o impacto", "Al azar", "Por fecha"], correct: 1, explanation: "Destaca los pocos vitales." },
      { prompt: "De 200 defectos, 90 son de un tipo. ¿Qué porcentaje representa?", options: ["45%", "90%", "20%", "55%"], correct: 0, explanation: "90 ÷ 200 × 100 = 45%." },
      { prompt: "¿Qué técnica revela si un problema se concentra en un turno, máquina o proveedor?", options: ["Estratificación", "Lluvia de ideas", "Organigrama", "5W2H"], correct: 0, explanation: "Separa los datos por factores." },
      { prompt: "Una acción correctiva busca:", options: ["Resolver el caso puntual", "Eliminar la causa para que no se repita", "Ocultar el problema", "Sancionar"], correct: 1, explanation: "Ataca la causa raíz." },
      { prompt: "¿Por qué \"capacitar nuevamente\" rara vez basta como única acción?", options: ["Porque la capacitación es inútil", "Porque no elimina causas de sistema ni impide el error", "Porque es cara", "Porque está prohibida"], correct: 1, explanation: "Las acciones de diseño y a prueba de errores son más eficaces." },
      { prompt: "¿Cómo se verifica la eficacia de una acción correctiva?", options: ["Confirmando que se firmó el plan", "Comprobando que el problema no se repite y el indicador mejora", "Preguntando al responsable", "No se verifica"], correct: 1, explanation: "La eficacia se demuestra con resultados." },
      { prompt: "¿Qué paso del informe de 8 disciplinas protege al cliente mientras se investiga?", options: ["Contención inmediata", "Reconocimiento", "Formación del equipo", "Prevención de recurrencia"], correct: 0, explanation: "Evita que el problema siga afectando." },
    ],
  },
  resources: [
    { title: "Plantilla de cinco porqués", description: "Con columna de evidencia para cada respuesta." },
    { title: "Plantilla de diagrama de Ishikawa (6M)", description: "Editable, con espacio para subcausas y marcas de verificación." },
    { title: "Calculadora de Pareto", description: "Planilla que ordena, calcula porcentajes y grafica el acumulado." },
    { title: "Formulario de acción correctiva (8D simplificado)", description: "Desde la descripción del problema hasta la verificación de eficacia." },
  ],
  references: [
    { title: "Guide to Quality Control", publisher: "Kaoru Ishikawa. Asian Productivity Organization", year: 1976 },
    { title: "Toyota Production System: Beyond Large-Scale Production", publisher: "Taiichi Ohno. Productivity Press", year: 1988 },
    { title: "The Quality Toolbox (2.ª ed.)", publisher: "Nancy R. Tague. ASQ Quality Press", year: 2005 },
    { title: "Juran's Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)", publisher: "Joseph A. De Feo (ed.). McGraw-Hill", year: 2016 },
  ],
};

export default course;
