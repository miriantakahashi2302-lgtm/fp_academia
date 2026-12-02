import type { Course } from "../types";

const course: Course = {
  code: "CA-004",
  academy: "CA",
  title: "Introducción a la gestión de calidad",
  description:
    "Curso introductorio que explica qué es la calidad en productos y servicios, cómo se relaciona con la satisfacción del cliente, por qué gestionar " +
    "por procesos, cómo medir con indicadores y cómo cada funcionario contribuye a la mejora continua de su organización.",
  audience: "Todos los funcionarios, especialmente quienes se incorporan a empresas con sistemas de gestión de calidad o en proceso de implementarlos.",
  level: "basico",
  durationMinutes: 180,
  objectives: [
    "Explicar qué es la calidad desde la perspectiva del cliente y de la organización.",
    "Distinguir las dimensiones de la calidad en productos y en servicios.",
    "Describir cómo se mide y gestiona la satisfacción del cliente.",
    "Representar un proceso con sus entradas, actividades, salidas, responsables y clientes.",
    "Construir y leer indicadores de calidad básicos.",
    "Reconocer su papel en la mejora continua y el costo de la mala calidad.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Orientación al cliente", "Pensamiento por procesos", "Gestión basada en datos", "Mejora continua"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Calidad de productos y servicios",
      summary:
        "La calidad es el grado en que un producto o servicio cumple los requisitos y expectativas del cliente. Tiene varias dimensiones, y en los servicios " +
        "se suma la experiencia de la persona. La mala calidad tiene costos visibles y ocultos que suelen ser mucho mayores que prevenirla.",
      lessons: [
        {
          title: "¿Qué es calidad?",
          minutes: 25,
          content: `## Definiciones útiles

- **Adecuación al uso** (J. M. Juran): el producto sirve para lo que el cliente lo necesita.
- **Cumplimiento de requisitos**: el producto cumple las especificaciones acordadas.
- **Satisfacción del cliente**: el cliente percibe que recibió lo que esperaba o más.

Las tres miradas se complementan: un producto puede cumplir la especificación y aun así no satisfacer al cliente si la especificación estaba mal definida.

## Dimensiones de la calidad de un producto

David Garvin propuso ocho dimensiones que siguen siendo útiles:

| Dimensión | Ejemplo con una heladera |
|---|---|
| Desempeño | Enfría bien |
| Características | Dispensador de agua |
| Confiabilidad | No falla en los primeros años |
| Conformidad | Cumple las especificaciones del fabricante |
| Durabilidad | Vida útil larga |
| Servicio | Reparación rápida y amable |
| Estética | Diseño atractivo |
| Calidad percibida | Reputación de la marca |

## Calidad en los servicios

Los servicios se producen y consumen al mismo tiempo, y la persona participa. Dimensiones frecuentemente estudiadas:
- **Confiabilidad**: hacer lo prometido, bien y a la primera.
- **Capacidad de respuesta**: rapidez y disposición.
- **Seguridad**: conocimiento y cortesía que inspiran confianza.
- **Empatía**: atención personalizada.
- **Elementos tangibles**: instalaciones, apariencia, materiales.

## Costo de la calidad

| Categoría | Ejemplos |
|---|---|
| Prevención | Capacitación, diseño de procesos, mantenimiento preventivo |
| Evaluación | Inspecciones, ensayos, auditorías |
| Fallas internas | Retrabajos, desperdicios, reprocesos |
| Fallas externas | Reclamos, devoluciones, garantías, pérdida de clientes |

Invertir en **prevención** suele reducir mucho más los costos de fallas. Las fallas externas son las más caras: además del costo directo, dañan la reputación.`,
          example:
            "Una panificadora registraba un 3% de productos devueltos por los supermercados. Al calcular el costo total (producto, flete de retorno, descuentos y horas administrativas), equivalía a tres veces el costo de un programa de control de temperatura de hornos que evitaba la mayor parte del problema.",
          activity:
            "Elija un producto o servicio de su empresa y analícelo con las dimensiones de calidad correspondientes. Identifique cuál es la más importante para sus clientes.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa calidad como \"adecuación al uso\"?", options: ["Que el producto sea caro", "Que sirva para lo que el cliente lo necesita", "Que sea nuevo", "Que tenga muchas funciones"], correct: 1, explanation: "Definición asociada a J. M. Juran." },
        { prompt: "¿Qué categoría de costo de calidad suele ser la más cara?", options: ["Prevención", "Evaluación", "Fallas externas", "Capacitación"], correct: 2, explanation: "Incluye reclamos, devoluciones y pérdida de clientes." },
        { prompt: "\"Hacer lo prometido, bien y a la primera\" corresponde a:", options: ["Empatía", "Confiabilidad", "Elementos tangibles", "Estética"], correct: 1, explanation: "Es una dimensión clave en servicios." },
        { prompt: "La capacitación del personal es un costo de:", options: ["Prevención", "Falla interna", "Falla externa", "Evaluación"], correct: 0, explanation: "Previene errores." },
      ],
    },
    {
      title: "Satisfacción del cliente",
      summary:
        "La satisfacción resulta de comparar lo que el cliente esperaba con lo que percibió. Se gestiona entendiendo sus necesidades, midiendo su percepción, " +
        "tratando bien los reclamos y considerando también a los clientes internos dentro de la organización.",
      lessons: [
        {
          title: "Entender y medir al cliente",
          minutes: 25,
          content: `## Expectativas y percepción

**Satisfacción = percepción − expectativa.** Si lo que el cliente percibe supera lo que esperaba, está satisfecho; si queda por debajo, insatisfecho. Por eso importa tanto **no prometer lo que no se puede cumplir**.

## Clientes externos e internos

- **Cliente externo**: quien compra o usa el producto o servicio.
- **Cliente interno**: el área o persona que recibe su trabajo dentro de la empresa. Por ejemplo, ventas es cliente de logística; producción es cliente de compras.

Tratar bien al cliente interno es la forma de servir bien al externo.

## Formas de escuchar al cliente

| Método | Qué aporta |
|---|---|
| Encuestas de satisfacción | Medición periódica y comparable |
| Índice de recomendación (por ejemplo, "¿recomendaría…?" en escala de 0 a 10) | Lealtad |
| Reclamos y sugerencias | Problemas concretos |
| Entrevistas y visitas | Comprensión profunda |
| Datos de comportamiento | Recompra, cancelaciones, devoluciones |
| Personal de contacto | Lo que escuchan todos los días |

## Gestión de reclamos

Un reclamo es una **oportunidad**: muchos clientes insatisfechos no reclaman, simplemente se van.

1. **Escuchar** sin interrumpir y agradecer.
2. **Registrar** con datos completos.
3. **Resolver** el caso del cliente lo antes posible.
4. **Analizar la causa** y tomar acciones para que no se repita.
5. **Responder** e informar al cliente.
6. **Analizar tendencias** periódicamente.

## Medir bien

- Preguntas claras y pocas.
- Muestras representativas.
- Acciones visibles a partir de los resultados: medir y no actuar desgasta la relación.`,
          example:
            "Una empresa de internet descubrió, al analizar sus reclamos, que el 40% se refería a la misma situación: técnicos que no avisaban si llegaban tarde. Implementó un mensaje automático con el horario estimado y los reclamos por ese motivo bajaron a la mitad en dos meses.",
          caseStudy:
            "Un supermercado mide la satisfacción con una encuesta anual muy extensa. El resultado general es \"bueno\", pero la cantidad de clientes frecuentes viene bajando. " +
            "¿Qué limitaciones tiene su forma de medir? Proponga un sistema mejor para escuchar al cliente.",
          activity:
            "Identifique quiénes son los clientes internos y externos de su trabajo y anote qué espera cada uno de usted.",
        },
      ],
      quiz: [
        { prompt: "¿Cuándo un cliente queda insatisfecho?", options: ["Cuando la percepción supera la expectativa", "Cuando la percepción queda por debajo de la expectativa", "Siempre que paga", "Nunca"], correct: 1, explanation: "La satisfacción depende de la comparación." },
        { prompt: "¿Qué es un cliente interno?", options: ["Un cliente que entra al local", "El área o persona de la empresa que recibe su trabajo", "Un proveedor", "Un accionista"], correct: 1, explanation: "Ejemplo: producción es cliente de compras." },
        { prompt: "¿Por qué un reclamo es una oportunidad?", options: ["Porque genera ingresos", "Porque muchos insatisfechos no reclaman y se van", "Porque obliga a despedir", "No lo es"], correct: 1, explanation: "Permite corregir y retener al cliente." },
        { prompt: "¿Qué desgasta la relación con los clientes encuestados?", options: ["Agradecer", "Medir y no actuar", "Encuestas breves", "Responder reclamos"], correct: 1, explanation: "Esperan ver cambios." },
      ],
    },
    {
      title: "Enfoque basado en procesos",
      summary:
        "Un proceso es un conjunto de actividades que transforma entradas en salidas para un cliente. Gestionar por procesos implica conocerlos, representarlos, " +
        "asignar dueños, medirlos y entender cómo se conectan, en lugar de mirar solo los departamentos aislados.",
      lessons: [
        {
          title: "Ver la organización como procesos",
          minutes: 30,
          content: `## ¿Qué es un proceso?

Conjunto de actividades relacionadas que **transforman entradas en salidas** que tienen valor para un cliente.

## Elementos de un proceso (SIPOC)

| Elemento | Pregunta | Ejemplo: facturación |
|---|---|---|
| **S**uppliers (proveedores) | ¿Quién entrega las entradas? | Ventas, sistema de pedidos |
| **I**nputs (entradas) | ¿Qué se recibe? | Pedido aprobado, datos del cliente |
| **P**rocess (proceso) | ¿Qué actividades se realizan? | Verificar, emitir, enviar factura |
| **O**utputs (salidas) | ¿Qué se entrega? | Factura correcta enviada |
| **C**ustomers (clientes) | ¿Quién la recibe? | Cliente, cobranzas |

## Tipos de procesos

- **Estratégicos**: orientan la organización (planificación, revisión por la dirección).
- **Operativos o clave**: crean el producto o servicio para el cliente (ventas, producción, entrega).
- **De apoyo**: dan soporte (compras, RRHH, mantenimiento, tecnología).

El conjunto se representa en un **mapa de procesos**.

## Diagrama de flujo

Representa las actividades en secuencia con símbolos simples: inicio/fin, actividad, decisión, documento. Ayuda a:
- Entender el proceso real.
- Detectar pasos innecesarios, esperas y retrabajos.
- Capacitar a nuevos funcionarios.

## Dueño del proceso

Persona responsable de que el proceso funcione de punta a punta, se mida y mejore, aunque atraviese varios departamentos.

## Por qué gestionar por procesos

Los problemas más costosos suelen estar **entre departamentos**: en las entregas de un área a otra, donde nadie es responsable del resultado completo. Mirar procesos completos permite resolverlos.`,
          example:
            "En una empresa de seguros, cada área medía su propia eficiencia y todas cumplían sus metas, pero el cliente esperaba 25 días por una indemnización. Al mapear el proceso completo, se vio que 20 de esos días eran esperas entre áreas. Se nombró un dueño del proceso y el plazo bajó a 9 días.",
          caseStudy:
            "En una empresa de mantenimiento, los técnicos se quejan de que los repuestos llegan tarde y compras dice que los pedidos llegan incompletos. Cada área culpa a la otra. " +
            "Construya el SIPOC del proceso \"provisión de repuestos para órdenes de trabajo\" e identifique dónde podrían originarse los problemas.",
          activity:
            "Elabore el SIPOC y un diagrama de flujo simple de un proceso en el que usted participa.",
        },
      ],
      quiz: [
        { prompt: "¿Qué representa la \"C\" en SIPOC?", options: ["Costos", "Clientes", "Calidad", "Controles"], correct: 1, explanation: "Customers: quienes reciben las salidas." },
        { prompt: "Compras y RRHH son típicamente procesos:", options: ["Estratégicos", "Operativos", "De apoyo", "Externos"], correct: 2, explanation: "Dan soporte a los procesos clave." },
        { prompt: "¿Qué hace el dueño del proceso?", options: ["Controla solo su departamento", "Es responsable del proceso de punta a punta", "Audita a otras empresas", "Factura"], correct: 1, explanation: "Asegura el resultado completo." },
        { prompt: "¿Dónde suelen estar los problemas más costosos?", options: ["Dentro de una sola tarea", "En las entregas entre departamentos", "En la cafetería", "En la publicidad"], correct: 1, explanation: "Nadie es responsable del resultado completo." },
      ],
    },
    {
      title: "Indicadores",
      summary:
        "Los indicadores permiten saber si los procesos cumplen sus objetivos. Un buen indicador tiene definición, fórmula, fuente, frecuencia, meta y responsable, " +
        "y se analiza en su tendencia para tomar decisiones.",
      lessons: [
        {
          title: "Medir para gestionar",
          minutes: 25,
          content: `## ¿Qué es un indicador?

Una medida que muestra el **desempeño** de un proceso o resultado respecto de un objetivo.

## Tipos

| Tipo | Ejemplos |
|---|---|
| Calidad | % de productos conformes, errores por cada 100 pedidos, reclamos |
| Tiempo | Tiempo de entrega, tiempo de respuesta, cumplimiento de plazos |
| Costo | Costo de retrabajo, merma |
| Satisfacción | Índice de satisfacción, recomendación |
| Proceso (anticipados) | % de mantenimientos preventivos realizados, capacitación completada |

Los indicadores **de resultado** muestran lo que ya ocurrió; los **anticipados** (de proceso) permiten actuar antes.

## Ficha del indicador

| Campo | Ejemplo |
|---|---|
| Nombre | Entregas a tiempo |
| Objetivo | Cumplir los plazos comprometidos con clientes |
| Fórmula | Pedidos entregados en plazo ÷ pedidos entregados × 100 |
| Fuente | Sistema de despacho |
| Frecuencia | Semanal |
| Meta | ≥ 95% |
| Responsable | Jefe de logística |

## Cálculo de ejemplo

En una semana se entregaron 480 pedidos, de los cuales 446 llegaron en plazo.
**Entregas a tiempo = 446 ÷ 480 × 100 = 92,9%**, por debajo de la meta del 95%.

## Buenas prácticas

- **Pocos y relevantes**: mejor 5 indicadores que se usan que 40 que nadie mira.
- **Visibles**: tableros en el área.
- **Tendencia** antes que dato aislado.
- **Analizar y actuar**: cada desvío relevante dispara un análisis de causas.
- **Evitar efectos perversos**: un indicador mal diseñado puede incentivar conductas no deseadas (por ejemplo, cerrar reclamos sin resolverlos para cumplir el tiempo de respuesta).`,
          example:
            "Un centro de servicios técnicos medía solo el \"tiempo de cierre de órdenes\". Los técnicos cerraban rápido, pero las visitas repetidas aumentaban. Agregaron el indicador \"reparaciones resueltas en la primera visita\" y equilibraron velocidad con calidad.",
          caseStudy:
            "Un área de atención tiene 32 indicadores en una planilla que se actualiza mensualmente y nadie analiza. " +
            "Seleccione cinco indicadores esenciales para un área de atención al cliente, elabore la ficha de uno de ellos y proponga cómo y cuándo se revisarían.",
          activity:
            "Diseñe la ficha completa de un indicador para el proceso que mapeó en el módulo anterior.",
        },
      ],
      quiz: [
        { prompt: "Si 285 de 300 pedidos se entregaron a tiempo, el indicador es:", options: ["90%", "95%", "85%", "98%"], correct: 1, explanation: "285 ÷ 300 × 100 = 95%." },
        { prompt: "¿Qué ventaja tienen los indicadores anticipados?", options: ["Permiten actuar antes de que ocurra el resultado", "Son más bonitos", "No requieren datos", "Reemplazan a todos los demás"], correct: 0, explanation: "Miden factores que influyen en el resultado." },
        { prompt: "¿Cuál es un efecto perverso de un indicador?", options: ["Mejorar la calidad", "Incentivar conductas no deseadas para cumplir la meta", "Aumentar la satisfacción", "Reducir costos"], correct: 1, explanation: "Por eso se diseñan con cuidado y se combinan." },
        { prompt: "¿Qué campo NO forma parte de la ficha de indicador?", options: ["Fórmula", "Responsable", "Color favorito del jefe", "Meta"], correct: 2, explanation: "La ficha define fórmula, fuente, frecuencia, meta y responsable." },
      ],
    },
    {
      title: "Mejora continua y el papel de cada funcionario",
      summary:
        "La calidad se construye todos los días con el trabajo de cada persona: cumplir los estándares, detectar y reportar problemas, proponer mejoras y participar " +
        "en su implementación. Los sistemas de gestión de calidad ordenan este esfuerzo, pero dependen de las personas.",
      lessons: [
        {
          title: "Calidad es tarea de todos",
          minutes: 25,
          content: `## Principios de gestión de calidad ampliamente aceptados

1. **Enfoque al cliente.**
2. **Liderazgo**: la dirección establece propósito y crea condiciones.
3. **Compromiso de las personas.**
4. **Enfoque a procesos.**
5. **Mejora continua.**
6. **Decisiones basadas en evidencia.**
7. **Gestión de las relaciones** con proveedores y otras partes interesadas.

Estos principios son la base de los sistemas de gestión de calidad normalizados (ver CA-006 Introducción a ISO 9001).

## El aporte de cada funcionario

- **Conocer** a sus clientes (internos y externos) y sus requisitos.
- **Cumplir** los procedimientos y estándares vigentes.
- **Hacer bien a la primera**: es más barato que corregir.
- **Detectar y reportar** problemas, no ocultarlos.
- **No pasar defectos** al siguiente paso del proceso.
- **Proponer mejoras** y participar en su implementación.
- **Registrar** correctamente: los registros son evidencia.

## Herramientas que conectan con otros cursos

| Herramienta | Curso |
|---|---|
| Orden y estándares visuales | CA-001 Metodología 5S |
| Mejora participativa | CA-002 Kaizen |
| Método de mejora | CA-003 Ciclo PDCA |
| Análisis de causas | CA-005 Causa raíz |
| Auditorías y no conformidades | CA-007 |
| Eliminación de desperdicios | CA-008 Lean |

## Cultura de calidad

Una cultura de calidad se reconoce cuando las personas **detienen el trabajo** ante un defecto, **hablan** de los errores para aprender, **usan datos** para decidir y **mejoran** sin que se lo pidan.`,
          example:
            "En una imprenta, los operarios tienen autorización para detener la máquina si detectan un defecto de color, sin pedir permiso. Al principio hubo más paradas, pero en seis meses las reimpresiones por reclamos de clientes bajaron de forma importante.",
          caseStudy:
            "Un operario detecta que una pieza viene con una pequeña falla del proceso anterior. Su supervisor le dice: \"Déjala pasar, estamos atrasados; control final lo va a detectar\". " +
            "Analice la situación desde los principios de calidad y explique qué debería ocurrir.",
          activity:
            "Escriba tres compromisos concretos de calidad para su puesto de trabajo, vinculados a sus clientes internos o externos.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa \"no pasar defectos al siguiente paso\"?", options: ["Ocultar los defectos", "Detectar y tratar el defecto donde se origina", "Pasarlos para que otro los resuelva", "Ignorar el control"], correct: 1, explanation: "Evita que el problema crezca y llegue al cliente." },
        { prompt: "¿Cuál es un principio de gestión de calidad?", options: ["Decisiones basadas en evidencia", "Decisiones por intuición exclusivamente", "Ocultar errores", "Trabajar sin procesos"], correct: 0, explanation: "Es uno de los siete principios." },
        { prompt: "¿Por qué es importante hacer bien a la primera?", options: ["Porque corregir es más caro", "Porque no hay controles", "Por estética", "No importa"], correct: 0, explanation: "Evita costos de fallas." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "La calidad desde la perspectiva del cliente se relaciona con:", options: ["El precio más alto", "El cumplimiento de sus requisitos y expectativas", "La cantidad de empleados", "El tamaño de la empresa"], correct: 1, explanation: "Es la base de la gestión de calidad." },
      { prompt: "Un retrabajo en planta es un costo de:", options: ["Prevención", "Falla interna", "Falla externa", "Evaluación"], correct: 1, explanation: "Se detecta antes de llegar al cliente." },
      { prompt: "Una devolución de un cliente es un costo de:", options: ["Falla externa", "Prevención", "Evaluación", "Falla interna"], correct: 0, explanation: "Ocurre después de la entrega." },
      { prompt: "Prometer plazos que no se pueden cumplir:", options: ["Aumenta la satisfacción", "Eleva la expectativa y genera insatisfacción", "No afecta", "Es una buena práctica comercial"], correct: 1, explanation: "La satisfacción compara expectativa y percepción." },
      { prompt: "Producción es cliente interno de:", options: ["Sus propios clientes externos", "Compras, que le provee materiales", "La competencia", "Nadie"], correct: 1, explanation: "Recibe el trabajo de compras." },
      { prompt: "¿Qué herramienta resume proveedores, entradas, proceso, salidas y clientes?", options: ["Pareto", "SIPOC", "Histograma", "5S"], correct: 1, explanation: "Da una visión de alto nivel del proceso." },
      { prompt: "Los procesos que crean el producto o servicio para el cliente son:", options: ["De apoyo", "Operativos o clave", "Estratégicos", "Administrativos siempre"], correct: 1, explanation: "Generan valor directo para el cliente." },
      { prompt: "Si 47 de 50 encuestados están satisfechos, el porcentaje de satisfacción es:", options: ["90%", "94%", "97%", "47%"], correct: 1, explanation: "47 ÷ 50 × 100 = 94%." },
      { prompt: "¿Qué es preferible en un tablero de indicadores?", options: ["Muchos indicadores que nadie analiza", "Pocos indicadores relevantes, visibles y analizados", "Ningún indicador", "Solo indicadores financieros"], correct: 1, explanation: "Facilita decidir y actuar." },
      { prompt: "Un indicador que solo mide rapidez de cierre puede provocar:", options: ["Cierres sin resolver el problema", "Más calidad siempre", "Menos reclamos siempre", "Nada"], correct: 0, explanation: "Es un efecto perverso; se equilibra con indicadores de calidad." },
      { prompt: "¿Qué rol tiene el liderazgo en la calidad?", options: ["Ninguno", "Establecer propósito y crear condiciones para que las personas participen", "Solo firmar documentos", "Delegar todo a calidad"], correct: 1, explanation: "Es uno de los principios de gestión de calidad." },
      { prompt: "Ante un defecto heredado del paso anterior, lo correcto es:", options: ["Dejarlo pasar por apuro", "Detenerlo y reportarlo según el procedimiento", "Repararlo en secreto", "Ocultarlo"], correct: 1, explanation: "No se pasan defectos al siguiente paso." },
    ],
  },
  resources: [
    { title: "Plantilla SIPOC", description: "Formato para describir procesos a alto nivel." },
    { title: "Ficha de indicador", description: "Nombre, objetivo, fórmula, fuente, frecuencia, meta y responsable." },
    { title: "Registro de reclamos", description: "Campos mínimos para registrar, resolver y analizar reclamos." },
    { title: "Calculadora de costo de la mala calidad", description: "Planilla por categorías: prevención, evaluación, fallas internas y externas." },
  ],
  references: [
    { title: "Juran's Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)", publisher: "Joseph A. De Feo (ed.). McGraw-Hill", year: 2016 },
    { title: "Competing on the Eight Dimensions of Quality", publisher: "David A. Garvin. Harvard Business Review", year: 1987 },
    { title: "SERVQUAL: A Multiple-Item Scale for Measuring Consumer Perceptions of Service Quality", publisher: "A. Parasuraman, V. A. Zeithaml y L. L. Berry. Journal of Retailing, 64(1)", year: 1988 },
    { title: "ISO 9000 — Sistemas de gestión de la calidad: fundamentos y vocabulario (referencia general)", publisher: "International Organization for Standardization (ISO)" },
  ],
};

export default course;
