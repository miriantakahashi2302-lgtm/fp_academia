import type { Course } from "../types";

const course: Course = {
  code: "CA-001",
  academy: "CA",
  title: "Metodología 5S",
  description:
    "Curso práctico para implementar y sostener la metodología 5S en oficinas, plantas industriales y depósitos. " +
    "Recorre cada una de las cinco etapas con herramientas concretas, ejemplos de empresas latinoamericanas, " +
    "un modelo de auditoría y un tablero de indicadores para medir el avance.",
  audience: "Todos los funcionarios, supervisores de área, encargados de depósito, personal administrativo y de planta.",
  level: "basico",
  durationMinutes: 300,
  objectives: [
    "Explicar el propósito y los beneficios de cada una de las 5S.",
    "Aplicar la técnica de tarjeta roja para clasificar elementos necesarios e innecesarios.",
    "Diseñar la ubicación de materiales según frecuencia de uso y aplicar controles visuales.",
    "Convertir la limpieza en inspección e identificar fuentes de suciedad.",
    "Redactar estándares visuales y rutinas que sostengan las mejoras.",
    "Planificar una implementación 5S, realizar auditorías y calcular indicadores de cumplimiento.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Orden y organización del puesto de trabajo", "Trabajo en equipo", "Mejora continua", "Disciplina operativa"],
  passingScore: 70,
  version: "1.0.0",
  updatedAt: "2026-12-02",
  modules: [
    {
      title: "Fundamentos de la metodología 5S",
      summary:
        "Las 5S son cinco prácticas de origen japonés —clasificar, ordenar, limpiar, estandarizar y disciplina— que crean un lugar de trabajo " +
        "seguro, eficiente y visualmente controlado. Son la base de otras herramientas de mejora y requieren participación de todos, apoyo de la dirección " +
        "y medición periódica.",
      lessons: [
        {
          title: "¿Qué son las 5S y por qué importan?",
          minutes: 20,
          content: `## Origen y significado

La metodología 5S se desarrolló en la industria japonesa durante la segunda mitad del siglo XX y se difundió ampliamente como parte de los sistemas de producción orientados a la calidad. Su nombre proviene de cinco palabras japonesas que comienzan con **S**:

1. **Seiri** — Clasificar: separar lo necesario de lo innecesario y eliminar lo que no se usa.
2. **Seiton** — Ordenar: un lugar para cada cosa y cada cosa en su lugar.
3. **Seiso** — Limpiar: eliminar la suciedad e inspeccionar mientras se limpia.
4. **Seiketsu** — Estandarizar: fijar reglas visuales y rutinas para mantener las tres primeras S.
5. **Shitsuke** — Disciplina: convertir las prácticas en hábitos y mejorarlas continuamente.

## ¿Por qué una empresa aplica 5S?

Un puesto de trabajo desordenado genera pérdidas que rara vez aparecen en los informes financieros, pero que se pagan todos los días:

- **Tiempo de búsqueda:** herramientas, documentos o repuestos que no se encuentran.
- **Accidentes:** cajas en pasillos, cables sueltos, derrames no detectados.
- **Errores de calidad:** uso de materiales equivocados o vencidos.
- **Espacio desperdiciado:** estanterías ocupadas con objetos que nadie usa.
- **Compras duplicadas:** se compra lo que ya existe porque no se sabe dónde está.
- **Imagen ante clientes y auditores:** el orden comunica control.

## Lo que las 5S no son

- **No son una campaña de limpieza** de un fin de semana. Sin estandarización y disciplina, el desorden vuelve en pocas semanas.
- **No son tarea exclusiva del personal de limpieza.** Cada persona es responsable de su área.
- **No son un fin en sí mismo.** Son la base para trabajar con calidad, seguridad y productividad, y facilitan otras herramientas como Kaizen o Lean.`,
          example:
            "Una distribuidora de repuestos midió durante una semana el tiempo que sus vendedores de mostrador demoraban en encontrar piezas: en promedio 4 minutos por pedido. " +
            "Con 120 pedidos diarios, eso representaba 8 horas de trabajo perdidas por día, el equivalente a una persona a tiempo completo dedicada solamente a buscar.",
          activity:
            "Durante una jornada, anote cada vez que busca algo (un archivo, una herramienta, un insumo) y cuánto tiempo le lleva. Al final del día sume el total y compárelo con su jornada laboral.",
        },
        {
          title: "Roles, beneficios y factores de éxito",
          minutes: 20,
          content: `## Roles en un programa 5S

- **Dirección:** aprueba el programa, asigna tiempo y recursos, participa en recorridos y reconoce los avances.
- **Coordinador 5S:** planifica, capacita, organiza auditorías y consolida indicadores.
- **Líderes de área:** conducen la implementación en su sector y resuelven obstáculos.
- **Todos los funcionarios:** aplican las prácticas en su puesto, proponen mejoras y respetan los estándares.

## Beneficios esperados

| Dimensión | Beneficio típico |
|---|---|
| Seguridad | Menos tropiezos, golpes y derrames no detectados |
| Productividad | Menos tiempo de búsqueda y traslados |
| Calidad | Menos errores por confusión de materiales |
| Costos | Liberación de espacio, menos compras duplicadas |
| Clima laboral | Ambiente más agradable y sentido de pertenencia |

## Factores de éxito

1. **Compromiso visible de la dirección.** Si los jefes no respetan los estándares, nadie lo hará.
2. **Empezar por un área piloto** con alto impacto y un equipo motivado.
3. **Medir desde el inicio:** fotografía "antes", auditoría base y metas.
4. **Asignar tiempo dentro de la jornada** para actividades 5S.
5. **Comunicar resultados** con fotografías "antes y después" y puntajes.

## Errores frecuentes

- Comprar etiquetas y estanterías antes de clasificar.
- Hacer las 5S "para la auditoría" y abandonarlas después.
- Imponer cambios sin consultar a quienes usan el puesto.
- No eliminar las causas de la suciedad y limpiar siempre lo mismo.`,
          caseStudy:
            "Una empresa de servicios contables lanzó un \"Día 5S\" en todas sus oficinas sin preparación previa. Se descartaron carpetas que luego resultaron necesarias para una inspección tributaria y, " +
            "tres meses después, los escritorios estaban igual que antes. ¿Qué factores de éxito se omitieron? Proponga cómo debería haberse planificado.",
          activity:
            "Identifique en su empresa un área candidata a piloto. Justifique su elección con tres criterios: impacto, visibilidad y disposición del equipo.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es el orden correcto de las 5S?", options: ["Limpiar, ordenar, clasificar, disciplina, estandarizar", "Clasificar, ordenar, limpiar, estandarizar, disciplina", "Ordenar, clasificar, estandarizar, limpiar, disciplina", "Estandarizar, clasificar, ordenar, limpiar, disciplina"], correct: 1, explanation: "La secuencia es Seiri (clasificar), Seiton (ordenar), Seiso (limpiar), Seiketsu (estandarizar) y Shitsuke (disciplina). Cada etapa se apoya en la anterior." },
        { prompt: "¿Por qué una jornada de limpieza aislada no equivale a implementar 5S?", options: ["Porque las 5S solo se aplican en fábricas", "Porque sin estandarización y disciplina el desorden reaparece", "Porque la limpieza no forma parte de las 5S", "Porque requiere certificación externa"], correct: 1, explanation: "Las 5S buscan sostener las mejoras en el tiempo. Sin estándares y hábitos, las condiciones vuelven a deteriorarse." },
        { prompt: "¿Quién es responsable de aplicar las 5S en un puesto de trabajo?", options: ["Solo el personal de limpieza", "Solo el coordinador 5S", "Cada persona en su propia área, con apoyo de su líder", "Un auditor externo"], correct: 2, explanation: "Cada funcionario es responsable de su área; los líderes y el coordinador facilitan, capacitan y verifican." },
        { prompt: "¿Cuál es un error frecuente al iniciar un programa 5S?", options: ["Tomar fotografías del estado inicial", "Elegir un área piloto", "Comprar estanterías y etiquetas antes de clasificar", "Medir con una auditoría base"], correct: 2, explanation: "Primero se elimina lo innecesario. Comprar mobiliario antes de clasificar suele llevar a ordenar objetos que deberían descartarse." },
      ],
    },
    {
      title: "Seiri — Clasificar",
      summary:
        "Clasificar consiste en separar lo necesario de lo innecesario y decidir qué hacer con cada elemento. La técnica de tarjeta roja, un área de " +
        "cuarentena y criterios claros de frecuencia de uso permiten liberar espacio sin descartar elementos valiosos ni documentos con obligación de conservación.",
      lessons: [
        {
          title: "Criterios para distinguir lo necesario",
          minutes: 20,
          content: `## La pregunta central

Para cada elemento del área se pregunta: **¿es necesario para el trabajo que se realiza aquí, en la cantidad que hay y con la frecuencia con que se usa?**

## Criterio de frecuencia de uso

| Frecuencia de uso | Decisión habitual |
|---|---|
| Varias veces por hora o por día | Mantener al alcance del puesto |
| Semanal | Mantener en el área, en ubicación cercana |
| Mensual | Almacenar en el sector, en zona menos accesible |
| Ocasional (una vez al año o menos) | Archivo o depósito general |
| Nunca o se desconoce | Tarjeta roja: evaluar descarte, reubicación o venta |

## Categorías de elementos innecesarios

- **Obsoletos:** equipos fuera de uso, formularios de versiones anteriores, repuestos de máquinas que ya no existen.
- **Defectuosos:** herramientas rotas, sillas dañadas, productos no conformes sin disposición.
- **Excedentes:** cantidades superiores a las que el proceso necesita.
- **Personales o ajenos al proceso:** objetos que no corresponden al puesto.

## Precauciones antes de descartar

- **Documentos:** verificar los plazos legales y contractuales de conservación con el área responsable (administración, legal, calidad) antes de eliminar cualquier registro.
- **Información confidencial:** destruirla de forma segura (trituradora, borrado seguro), nunca en la basura común.
- **Residuos especiales:** químicos, baterías, aparatos electrónicos o aceites requieren disposición según la normativa ambiental local.
- **Activos fijos:** su baja requiere autorización y registro contable.`,
          example:
            "En el depósito de una industria plástica se encontraron 37 moldes de productos discontinuados hacía más de cinco años. Tras evaluarlos con producción y comercial, se vendieron 30 como chatarra y se liberaron 60 m² de estanterías.",
          activity:
            "Recorra su puesto de trabajo y haga una lista de 10 elementos. Clasifique cada uno según la tabla de frecuencia de uso e indique la decisión que tomaría.",
        },
        {
          title: "La técnica de tarjeta roja",
          minutes: 25,
          content: `## ¿Qué es?

La **tarjeta roja** es una etiqueta visible que se coloca sobre elementos cuya necesidad está en duda. Permite tomar decisiones de manera ordenada y participativa, en lugar de descartar impulsivamente.

## Datos mínimos de la tarjeta

- Número correlativo.
- Fecha de colocación.
- Descripción del elemento y cantidad.
- Categoría (obsoleto, defectuoso, excedente, desconocido).
- Área y responsable que la colocó.
- Acción propuesta (descartar, reubicar, vender, donar, reparar).
- Fecha límite de decisión.

## Procedimiento paso a paso

1. **Definir criterios** con el equipo: qué se considera innecesario y el plazo de cuarentena (por ejemplo, 30 días).
2. **Preparar un área de cuarentena** señalizada para elementos con tarjeta roja.
3. **Recorrer el área** y etiquetar los elementos dudosos. Fotografiar el estado inicial.
4. **Registrar** cada tarjeta en una planilla de control.
5. **Comunicar**: durante la cuarentena, cualquier sector puede reclamar un elemento justificando su uso.
6. **Decidir** al vencer el plazo, con autorización del responsable designado.
7. **Ejecutar** la disposición final y actualizar la planilla.

## Indicadores de la etapa

- Número de tarjetas colocadas y resueltas.
- Metros cuadrados o metros lineales de estantería liberados.
- Valor recuperado por venta de excedentes.`,
          caseStudy:
            "En una oficina administrativa se colocaron 85 tarjetas rojas. A los 30 días se habían resuelto 40 y las demás seguían en el área de cuarentena, que se convirtió en un nuevo depósito desordenado. " +
            "Identifique qué falló en el procedimiento y proponga tres medidas correctivas.",
          activity:
            "Diseñe una tarjeta roja para su empresa con los datos mínimos indicados y defina quién autoriza la disposición final de cada categoría.",
        },
      ],
      quiz: [
        { prompt: "Un elemento se usa aproximadamente una vez al mes. ¿Dónde conviene ubicarlo?", options: ["Sobre el escritorio", "En el sector, en una zona menos accesible", "Descartarlo inmediatamente", "En el área de cuarentena"], correct: 1, explanation: "Los elementos de uso mensual permanecen en el sector, pero no ocupan el espacio de acceso inmediato reservado a los de uso diario." },
        { prompt: "¿Para qué sirve el área de cuarentena?", options: ["Para almacenar definitivamente lo innecesario", "Para dar un plazo en que otros sectores puedan reclamar elementos antes de decidir su destino", "Para guardar productos terminados", "Para guardar objetos personales"], correct: 1, explanation: "La cuarentena evita descartes impulsivos y permite que alguien justifique el uso de un elemento antes de la decisión final." },
        { prompt: "Antes de descartar archivos antiguos, ¿qué debe verificarse?", options: ["Que ocupen mucho espacio", "Los plazos legales y contractuales de conservación con el área responsable", "Que tengan más de un año", "Nada, si están en papel"], correct: 1, explanation: "Muchos documentos tienen plazos obligatorios de conservación. Su eliminación sin verificar puede generar incumplimientos." },
        { prompt: "¿Cuál es un indicador adecuado para la etapa de clasificación?", options: ["Cantidad de horas extra", "Metros de estantería liberados", "Número de clientes nuevos", "Temperatura del depósito"], correct: 1, explanation: "El espacio liberado y las tarjetas resueltas reflejan directamente el resultado de clasificar." },
      ],
    },
    {
      title: "Seiton — Ordenar",
      summary:
        "Ordenar es asignar un lugar definido, identificado y lógico a cada elemento necesario, según su frecuencia de uso y la secuencia del trabajo. " +
        "Los controles visuales —demarcaciones, siluetas, etiquetas y códigos de color— permiten detectar de un vistazo lo que falta o está fuera de lugar.",
      lessons: [
        {
          title: "Principios para ubicar los elementos",
          minutes: 20,
          content: `## Un lugar para cada cosa y cada cosa en su lugar

Ordenar no es acomodar para que se vea prolijo: es **diseñar la ubicación** para que encontrar, usar y devolver cualquier elemento lleve el menor tiempo y esfuerzo posible.

## Principios de ubicación

1. **Frecuencia de uso:** lo que se usa más, más cerca del punto de uso.
2. **Secuencia del proceso:** ubicar los elementos en el orden en que se utilizan.
3. **Ergonomía:** lo pesado entre la altura de la cintura y del hombro; evitar estirarse o agacharse con carga.
4. **Seguridad:** productos químicos separados y señalizados; pasillos y salidas libres.
5. **FIFO (primero en entrar, primero en salir):** organizar insumos y productos con vencimiento para que se use primero lo más antiguo.
6. **Cantidades definidas:** establecer mínimos y máximos para evitar excedentes y faltantes.

## La regla de los 30 segundos

Una meta práctica habitual es que cualquier persona del área —no solo quien lo guardó— pueda encontrar un elemento en **30 segundos o menos**. Es una referencia útil para evaluar el orden, no una norma.

## Nomenclatura de ubicaciones

Usar un código simple y consistente, por ejemplo **Estante–Nivel–Posición** (E2-N3-P05). La codificación debe estar escrita en el lugar y en el listado o sistema de inventario.`,
          example:
            "En un taller de mantenimiento se pintaron siluetas de cada herramienta en un tablero junto a la línea. El supervisor detecta en segundos qué herramienta falta al final del turno y se redujeron las pérdidas de herramientas.",
          activity:
            "Dibuje un croquis de su puesto o estantería y proponga una nueva ubicación aplicando al menos tres de los principios vistos.",
        },
        {
          title: "Controles visuales",
          minutes: 20,
          content: `## Gestión visual

Un **control visual** permite saber, sin preguntar ni buscar, si una situación es normal o anormal.

## Herramientas habituales

- **Demarcación de pisos:** líneas que delimitan pasillos, áreas de trabajo, zonas de almacenamiento y de producto no conforme. Definir en el manual interno un código de colores y respetarlo en todas las áreas.
- **Siluetas o sombras:** contornos de herramientas en tableros o cajones.
- **Etiquetas e identificación:** en estantes, cajas, carpetas y archivos digitales.
- **Indicadores de nivel mínimo y máximo:** marcas en estanterías o recipientes.
- **Tarjetas kanban** o señales de reposición.
- **Tableros de gestión:** estado de las 5S, indicadores y responsables por área.

## Orden en entornos administrativos y digitales

Las 5S aplican también a la información:

- Estructura de carpetas compartidas con nombres estandarizados (por ejemplo, \`AAAA-MM-DD_Cliente_TipoDocumento_v01\`).
- Eliminación de duplicados y versiones obsoletas, respetando las políticas de conservación.
- Escritorio de computadora sin archivos sueltos.
- Bandeja de correo organizada con reglas y carpetas.

> El objetivo es el mismo: encontrar rápido, evitar errores y reducir el riesgo de usar información desactualizada.`,
          caseStudy:
            "En el depósito de una distribuidora de alimentos se demarcaron áreas con cinta amarilla, pero no se definió qué significaba cada color. A los dos meses había cajas en zonas de tránsito y productos vencidos mezclados con los vigentes. " +
            "Proponga un código de colores y una regla FIFO aplicable a ese depósito.",
          activity:
            "Proponga una estructura de carpetas para la información digital de su área con una convención de nombres de archivos.",
        },
      ],
      quiz: [
        { prompt: "¿Qué principio indica ubicar más cerca lo que se usa con mayor frecuencia?", options: ["FIFO", "Frecuencia de uso", "Demarcación", "Tarjeta roja"], correct: 1, explanation: "La frecuencia de uso determina la distancia al punto de trabajo." },
        { prompt: "¿Qué significa FIFO aplicado al almacenamiento?", options: ["Lo último que ingresa se usa primero", "Lo primero que ingresa se usa primero", "Se almacena por tamaño", "Se almacena por color"], correct: 1, explanation: "FIFO (first in, first out) asegura que se utilicen primero los productos más antiguos y reduce vencimientos." },
        { prompt: "¿Cuál es la función principal de un control visual?", options: ["Decorar el área", "Mostrar de inmediato si una situación es normal o anormal", "Reemplazar la capacitación", "Registrar asistencia"], correct: 1, explanation: "La gestión visual permite detectar anomalías sin buscar ni preguntar." },
        { prompt: "¿Las 5S se pueden aplicar a la información digital?", options: ["No, solo a objetos físicos", "Sí, por ejemplo con estructuras de carpetas y nombres estandarizados", "Solo en empresas tecnológicas", "Solo si hay un sistema ERP"], correct: 1, explanation: "Clasificar, ordenar y estandarizar archivos digitales reduce tiempos de búsqueda y errores por versiones desactualizadas." },
      ],
    },
    {
      title: "Seiso — Limpiar",
      summary:
        "Limpiar en el sentido de las 5S es también inspeccionar: al limpiar se detectan fugas, desgastes y anomalías. Se asignan responsables y frecuencias, " +
        "y se atacan las fuentes de suciedad para que la limpieza sea cada vez más simple.",
      lessons: [
        {
          title: "Limpiar es inspeccionar",
          minutes: 20,
          content: `## Más allá de la apariencia

En Seiso, la limpieza es una **actividad de inspección**. Al limpiar una máquina, un vehículo o un puesto de trabajo, el operador observa y detecta:

- Fugas de aceite, aire o agua.
- Tornillos flojos, piezas desgastadas o vibraciones anormales.
- Cables pelados o conexiones dañadas.
- Plagas o indicios de ellas.
- Daños en pisos y estructuras que pueden causar accidentes.

## Plan de limpieza

Para cada área se define:

| Elemento | Qué limpiar | Método y materiales | Frecuencia | Responsable | Tiempo estimado |
|---|---|---|---|---|---|

La limpieza diaria del propio puesto suele requerir pocos minutos al inicio o al final del turno. Las tareas más complejas se programan con frecuencia semanal o mensual.

## Seguridad durante la limpieza

- Usar los elementos de protección personal indicados.
- No limpiar equipos en movimiento ni energizados: aplicar los procedimientos de bloqueo definidos por la empresa.
- Utilizar productos de limpieza según su ficha técnica y no mezclarlos.`,
          example:
            "En una planta de envasado, los operadores comenzaron a limpiar sus máquinas cinco minutos antes del cierre de turno con una lista de verificación. En el primer mes detectaron dos rodamientos con ruido anormal que fueron reemplazados antes de que provocaran una parada.",
          activity:
            "Elabore el plan de limpieza de su puesto con la tabla propuesta e incluya al menos dos puntos de inspección.",
        },
        {
          title: "Eliminar las fuentes de suciedad",
          minutes: 15,
          content: `## Limpiar menos, ensuciando menos

Si siempre se limpia lo mismo, el problema no está resuelto. El siguiente nivel de Seiso es **identificar y eliminar las fuentes de suciedad**.

## Pasos

1. **Registrar** dónde aparece la suciedad, de qué tipo es y con qué frecuencia.
2. **Rastrear el origen:** goteo, polvo del proceso, embalajes, tránsito de personas o vehículos.
3. **Analizar la causa** con herramientas simples como los cinco porqués.
4. **Implementar contramedidas:** reparar fugas, instalar protecciones o colectores, cambiar el embalaje, modificar el recorrido.
5. **Verificar** si la frecuencia o el tiempo de limpieza disminuyeron.

## Lugares de difícil acceso

Si un lugar es difícil de limpiar, suele ser también difícil de inspeccionar. Proponer mejoras: tapas transparentes, accesos desmontables, mobiliario elevado del piso.`,
          caseStudy:
            "En un centro de distribución se barría el mismo pasillo tres veces por turno por restos de film plástico. Al analizar la causa se encontró que el corte del film se hacía en el pasillo por falta de una mesa de embalaje. " +
            "¿Qué contramedida propondría y cómo mediría su efecto?",
          activity:
            "Identifique una fuente de suciedad recurrente en su área y aplique los cinco porqués para encontrar su causa.",
        },
      ],
      quiz: [
        { prompt: "En las 5S, ¿por qué se dice que limpiar es inspeccionar?", options: ["Porque la limpieza la hace un inspector", "Porque al limpiar se detectan anomalías como fugas o desgastes", "Porque se debe limpiar antes de cada auditoría", "Porque reemplaza el mantenimiento"], correct: 1, explanation: "El contacto cercano con el equipo durante la limpieza permite detectar problemas antes de que causen fallas o accidentes." },
        { prompt: "¿Qué indica que hay que atacar la fuente de suciedad?", options: ["Que el área está limpia", "Que se limpia repetidamente el mismo lugar por la misma causa", "Que hay pocos productos de limpieza", "Que el personal es nuevo"], correct: 1, explanation: "La suciedad recurrente señala una causa que, si se elimina, reduce el esfuerzo de limpieza." },
        { prompt: "¿Qué precaución de seguridad corresponde al limpiar una máquina?", options: ["Limpiarla en funcionamiento para ahorrar tiempo", "Aplicar los procedimientos de bloqueo y no limpiar equipos energizados", "Mezclar productos para mayor eficacia", "No usar protección personal"], correct: 1, explanation: "Limpiar equipos en movimiento o energizados es una causa frecuente de accidentes graves." },
        { prompt: "¿Qué elementos debe incluir un plan de limpieza?", options: ["Solo el nombre del área", "Qué limpiar, método, frecuencia, responsable y tiempo", "Solo la lista de productos", "Solo el horario"], correct: 1, explanation: "Un plan completo define qué, cómo, cuándo y quién, lo que permite verificar su cumplimiento." },
      ],
    },
    {
      title: "Seiketsu y Shitsuke — Estandarizar y sostener",
      summary:
        "Estandarizar fija por escrito y de forma visual cómo deben mantenerse las condiciones logradas. La disciplina convierte esos estándares en hábitos " +
        "mediante el ejemplo de los líderes, la capacitación, las rutinas breves, las auditorías y el reconocimiento.",
      lessons: [
        {
          title: "Estandarizar: hacer fácil lo correcto",
          minutes: 20,
          content: `## ¿Qué se estandariza?

Las condiciones logradas con las tres primeras S: qué elementos deben estar en el área, dónde, en qué cantidad, cómo se limpian y con qué frecuencia.

## Herramientas de estandarización

- **Estándar visual del área:** fotografía del estado correcto, exhibida en el lugar, con los elementos identificados.
- **Lista de verificación 5S** del puesto, breve (no más de 10 puntos).
- **Procedimiento de una página (one point lesson):** explica una práctica concreta con imágenes y pocas palabras.
- **Asignación de responsabilidades** en un tablero por zona.
- **Código de colores** uniforme para toda la empresa.

## Características de un buen estándar

1. Es **visual** y se entiende sin leer un manual.
2. Lo elaboran **quienes trabajan en el área**, con apoyo del líder.
3. Es **verificable**: cualquiera puede comprobar si se cumple.
4. Se **revisa y mejora** cuando cambia el proceso o se encuentra una forma mejor.

## Prevención

El nivel más alto de estandarización busca **evitar** que el desorden ocurra: eliminar lugares donde se acumulan objetos, limitar el espacio de almacenamiento, diseñar formularios que solo permitan completar lo necesario.`,
          example:
            "Una cadena de farmacias creó un estándar fotográfico para la trastienda de todas sus sucursales. Los supervisores zonales verifican en cada visita comparando con la foto, y las sucursales nuevas se habilitan ya ordenadas desde el primer día.",
          activity:
            "Tome una fotografía de su puesto ordenado y conviértala en un estándar visual: señale con flechas o números los elementos y su ubicación.",
        },
        {
          title: "Disciplina: del cumplimiento al hábito",
          minutes: 20,
          content: `## La S más difícil

Shitsuke es lograr que las personas **mantengan los estándares sin necesidad de control** y que busquen mejorarlos. No se impone: se construye.

## Prácticas que generan disciplina

- **Ejemplo de los líderes:** los jefes respetan los estándares y participan en las rutinas.
- **Rutinas cortas y diarias:** cinco minutos de 5S al inicio o cierre de turno.
- **Capacitación de nuevos ingresos:** las 5S forman parte de la inducción.
- **Auditorías periódicas** con retroalimentación constructiva, no punitiva.
- **Reconocimiento:** destacar áreas con mejor puntaje o mayor mejora.
- **Participación:** buzón o tablero de propuestas de mejora.

## Señales de que la disciplina se debilita

- Los estándares visuales están desactualizados o deteriorados.
- Aparecen objetos sin identificación o fuera de su lugar.
- Las auditorías se postergan.
- Los puntajes bajan durante dos o más períodos consecutivos.

Ante estas señales, el líder debe actuar rápido: conversar con el equipo, identificar causas y renovar compromisos.`,
          caseStudy:
            "Una planta logró 90% de cumplimiento 5S en la primera auditoría. Seis meses después el puntaje bajó a 62%. En entrevistas, los operarios señalaron que los supervisores dejaron de participar y que las auditorías se hacían solo antes de visitas de clientes. " +
            "Elabore un plan de acción de tres meses para recuperar la disciplina.",
          activity:
            "Defina una rutina 5S diaria de cinco minutos para su equipo: qué se hace, quién la lidera y cómo se registra.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es una característica de un buen estándar 5S?", options: ["Es extenso y detallado", "Es visual y verificable por cualquier persona", "Lo elabora solo la gerencia", "No se modifica nunca"], correct: 1, explanation: "Un estándar visual y verificable facilita su cumplimiento y control por todo el equipo." },
        { prompt: "¿Qué práctica contribuye más a la disciplina?", options: ["Sancionar cada desvío", "El ejemplo de los líderes y las rutinas diarias breves", "Hacer auditorías solo antes de visitas de clientes", "Delegar todo al coordinador"], correct: 1, explanation: "La disciplina se construye con ejemplo, hábitos y reconocimiento, no solo con control." },
        { prompt: "¿Qué es una lección de un punto (one point lesson)?", options: ["Una auditoría de un solo punto", "Un documento breve y visual que explica una práctica concreta", "Una sanción", "Un indicador financiero"], correct: 1, explanation: "Es una herramienta de capacitación rápida, con imágenes y pocas palabras." },
        { prompt: "¿Cuál es una señal de que la disciplina se está debilitando?", options: ["Aumentan las propuestas de mejora", "Los puntajes de auditoría bajan durante varios períodos", "Los estándares se actualizan", "Los nuevos ingresos reciben capacitación 5S"], correct: 1, explanation: "Una tendencia descendente en las auditorías indica que los hábitos no se están sosteniendo." },
      ],
    },
    {
      title: "Implementación, auditorías e indicadores",
      summary:
        "Una implementación 5S exitosa se planifica por etapas, comienza por un área piloto y se mide con auditorías periódicas de puntaje estandarizado. " +
        "Los indicadores de cumplimiento y los casos administrativos, industriales y logísticos muestran cómo adaptar la metodología a cada realidad.",
      lessons: [
        {
          title: "Plan de implementación y auditorías 5S",
          minutes: 25,
          content: `## Etapas de implementación

1. **Preparación:** compromiso de la dirección, designación de coordinador, capacitación básica, selección del área piloto.
2. **Diagnóstico:** fotografías del estado inicial y auditoría base.
3. **Ejecución piloto:** aplicar Seiri, Seiton y Seiso con el equipo del área en jornadas programadas.
4. **Estandarización:** estándares visuales, listas de verificación y responsables.
5. **Evaluación:** auditoría posterior y comparación con la base.
6. **Extensión:** replicar en otras áreas con las lecciones aprendidas.
7. **Sostenimiento:** auditorías periódicas, reconocimiento y mejora de estándares.

## Auditoría 5S

Una auditoría 5S compara el estado real del área con criterios definidos. Recomendaciones:

- Usar una **lista de verificación con criterios por cada S** (por ejemplo, cuatro o cinco ítems por S).
- Calificar cada ítem con una escala definida, por ejemplo **0 a 4**:
  - 0 = no se aplica; 1 = aplicación mínima; 2 = parcial; 3 = mayormente cumplido; 4 = totalmente cumplido.
- Auditar con **frecuencia fija** (por ejemplo, mensual) y en **equipos rotativos**: personas de otra área aportan una mirada objetiva.
- Registrar **evidencias fotográficas** de hallazgos.
- Entregar **retroalimentación el mismo día** y acordar acciones con responsables y fechas.

## Ejemplo de ítems

- Seiri: "No hay elementos innecesarios en el área ni en los cajones."
- Seiton: "Cada elemento tiene una ubicación identificada y se encuentra en ella."
- Seiso: "Pisos, equipos y mobiliario están limpios; no hay fugas sin reportar."
- Seiketsu: "El estándar visual está exhibido, vigente y coincide con el estado real."
- Shitsuke: "La rutina 5S se cumplió según el registro del período."`,
          example:
            "Una empresa metalúrgica audita mensualmente 12 áreas con equipos rotativos de dos personas. Los resultados se publican en un tablero en el comedor y el área con mayor mejora recibe un reconocimiento simbólico.",
          activity:
            "Construya una lista de verificación de 15 ítems (tres por cada S) para un área de su empresa usando la escala de 0 a 4.",
        },
        {
          title: "Indicadores de cumplimiento y casos por tipo de organización",
          minutes: 25,
          content: `## Indicadores

- **Porcentaje de cumplimiento 5S** = (puntaje obtenido ÷ puntaje máximo posible) × 100.
  - Ejemplo: 15 ítems con escala 0–4 → máximo 60 puntos. Si el área obtiene 45, el cumplimiento es 45 ÷ 60 × 100 = **75%**.
- **Cumplimiento por S:** permite identificar cuál etapa es la más débil.
- **Acciones cerradas en plazo** = acciones cerradas a tiempo ÷ acciones vencidas en el período × 100.
- **Tendencia:** evolución del puntaje mes a mes.
- **Indicadores de resultado:** tiempo de búsqueda, espacio liberado, incidentes por tropiezos o golpes, errores de despacho.

Fijar **metas progresivas**, por ejemplo: 60% a los tres meses, 75% a los seis y 85% al año, y revisarlas con la dirección.

## Caso administrativo

Un estudio jurídico implementó 5S en su área de expedientes. Clasificó carpetas según plazos de conservación definidos por la dirección legal, digitalizó copias de consulta frecuente y estableció una nomenclatura de carpetas digitales. El tiempo promedio de búsqueda de un expediente bajó de 12 a 2 minutos.

## Caso industrial

Una planta de alimentos balanceados aplicó 5S en el área de mantenimiento: tableros con siluetas, carros de herramientas por tipo de intervención y demarcación de repuestos con mínimos y máximos. Las paradas por espera de herramientas o repuestos se redujeron de forma notable en el semestre siguiente.

## Caso logístico

Un centro de distribución demarcó zonas de recepción, almacenamiento, picking y despacho; implementó ubicaciones codificadas y FIFO con etiquetas de color por mes de ingreso. Disminuyeron los errores de picking y los productos vencidos en góndola.

> Los resultados de cada caso son ilustrativos: cada organización debe medir su propia línea base y sus avances.`,
          caseStudy:
            "Un área obtuvo en su auditoría: Seiri 14/16, Seiton 10/16, Seiso 12/16, Seiketsu 6/16 y Shitsuke 8/16. Calcule el porcentaje de cumplimiento total y por S, identifique las dos etapas más débiles y proponga dos acciones para cada una.",
          activity:
            "Defina tres indicadores para el programa 5S de su área, con fórmula, frecuencia de medición, responsable y meta.",
        },
      ],
      quiz: [
        { prompt: "Un área obtiene 48 puntos sobre un máximo de 60. ¿Cuál es su porcentaje de cumplimiento?", options: ["48%", "60%", "80%", "75%"], correct: 2, explanation: "48 ÷ 60 × 100 = 80%." },
        { prompt: "¿Por qué se recomiendan auditores rotativos de otras áreas?", options: ["Para reducir costos", "Para aportar una mirada más objetiva", "Para sancionar a otras áreas", "Porque el área no puede autoevaluarse nunca"], correct: 1, explanation: "Quien no trabaja a diario en el área detecta con más facilidad lo que el equipo ya naturalizó." },
        { prompt: "¿Qué etapa va inmediatamente después del diagnóstico inicial?", options: ["Extensión a toda la empresa", "Ejecución en el área piloto", "Reconocimiento", "Compra de mobiliario"], correct: 1, explanation: "Con la línea base registrada, se ejecuta el piloto para aprender antes de extender." },
        { prompt: "¿Para qué sirve medir el cumplimiento por cada S?", options: ["Para identificar la etapa más débil y enfocar acciones", "Para reemplazar el puntaje total", "Para premiar a individuos", "No tiene utilidad"], correct: 0, explanation: "El detalle por S permite priorizar acciones donde más se necesitan." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 10,
    questions: [
      { prompt: "¿Qué significa Seiri?", options: ["Ordenar", "Clasificar", "Limpiar", "Estandarizar"], correct: 1, explanation: "Seiri es clasificar: separar lo necesario de lo innecesario." },
      { prompt: "¿Qué significa Seiton?", options: ["Ordenar", "Disciplina", "Limpiar", "Clasificar"], correct: 0, explanation: "Seiton es ordenar: un lugar para cada cosa y cada cosa en su lugar." },
      { prompt: "¿Qué significa Seiso?", options: ["Estandarizar", "Limpiar", "Ordenar", "Disciplina"], correct: 1, explanation: "Seiso es limpiar, entendido también como inspeccionar." },
      { prompt: "¿Qué significa Seiketsu?", options: ["Estandarizar", "Clasificar", "Limpiar", "Ordenar"], correct: 0, explanation: "Seiketsu es estandarizar para mantener las tres primeras S." },
      { prompt: "¿Qué significa Shitsuke?", options: ["Limpiar", "Ordenar", "Disciplina", "Clasificar"], correct: 2, explanation: "Shitsuke es disciplina: convertir las prácticas en hábitos." },
      { prompt: "¿Qué herramienta se utiliza para identificar elementos cuya necesidad está en duda?", options: ["Diagrama de Pareto", "Tarjeta roja", "Kanban", "Siluetas"], correct: 1, explanation: "La tarjeta roja identifica elementos a evaluar durante la clasificación." },
      { prompt: "Un elemento que nunca se usa y cuyo responsable se desconoce debe:", options: ["Quedarse en el puesto", "Recibir tarjeta roja y pasar a cuarentena para decidir su destino", "Descartarse sin registro", "Guardarse en el escritorio del jefe"], correct: 1, explanation: "Se etiqueta y evalúa ordenadamente antes de su disposición final." },
      { prompt: "¿Cuál es el propósito de las siluetas en un tablero de herramientas?", options: ["Decorar", "Mostrar de inmediato qué herramienta falta", "Reemplazar el inventario", "Señalar herramientas defectuosas"], correct: 1, explanation: "Es un control visual que hace evidente la ausencia de una herramienta." },
      { prompt: "Si se limpia el mismo lugar varias veces por turno, lo recomendable es:", options: ["Aumentar la frecuencia de limpieza", "Identificar y eliminar la fuente de suciedad", "Cambiar el producto de limpieza", "Ignorarlo"], correct: 1, explanation: "Eliminar la causa reduce el esfuerzo de limpieza de forma permanente." },
      { prompt: "¿Qué caracteriza a un buen estándar 5S?", options: ["Es largo y técnico", "Es visual, verificable y elaborado con quienes trabajan en el área", "Lo define un consultor externo sin consultar", "Se mantiene sin cambios por años"], correct: 1, explanation: "La participación y la claridad visual facilitan su cumplimiento." },
      { prompt: "¿Qué práctica fortalece la disciplina 5S?", options: ["Auditar solo cuando hay visitas", "Rutinas diarias breves y ejemplo de los líderes", "Sanciones sin retroalimentación", "Eliminar el reconocimiento"], correct: 1, explanation: "Los hábitos se construyen con constancia, ejemplo y reconocimiento." },
      { prompt: "En una auditoría con 20 ítems calificados de 0 a 4, el área obtiene 60 puntos. Su cumplimiento es:", options: ["60%", "75%", "80%", "65%"], correct: 1, explanation: "Máximo: 20 × 4 = 80. Cumplimiento: 60 ÷ 80 × 100 = 75%." },
      { prompt: "¿Qué debe verificarse antes de eliminar documentos durante Seiri?", options: ["Su color", "Los plazos legales y contractuales de conservación", "Su tamaño", "Nada"], correct: 1, explanation: "Algunos documentos deben conservarse por obligación legal o contractual." },
      { prompt: "¿Por qué conviene comenzar con un área piloto?", options: ["Para aprender y demostrar resultados antes de extender", "Porque las 5S solo funcionan en un área", "Para evitar involucrar a la dirección", "Para no medir"], correct: 0, explanation: "El piloto permite ajustar el método y generar evidencia que motive a otras áreas." },
      { prompt: "¿Cuál de estas afirmaciones sobre las 5S en oficinas es correcta?", options: ["No aplican en oficinas", "Aplican a documentos físicos y digitales, escritorios y archivos", "Solo aplican al depósito de la oficina", "Solo las aplica el personal de limpieza"], correct: 1, explanation: "Las 5S se adaptan a cualquier entorno, incluidos los administrativos y digitales." },
    ],
  },
  resources: [
    { title: "Plantilla de tarjeta roja", description: "Formato imprimible con los campos mínimos para la etapa de clasificación." },
    { title: "Lista de verificación de auditoría 5S (15 ítems, escala 0–4)", description: "Modelo editable para auditorías mensuales con cálculo automático del porcentaje." },
    { title: "Plan de limpieza por área", description: "Tabla con qué limpiar, método, frecuencia, responsable y tiempo estimado." },
    { title: "Guía de código de colores para demarcación", description: "Plantilla para que la empresa defina y documente su propio código de colores." },
  ],
  references: [
    { title: "5 Pillars of the Visual Workplace: The Sourcebook for 5S Implementation", publisher: "Hiroyuki Hirano. Productivity Press", year: 1995 },
    { title: "The 5S's: Five Keys to a Total Quality Environment", publisher: "Takashi Osada. Asian Productivity Organization", year: 1991 },
    { title: "Gemba Kaizen: A Commonsense, Low-Cost Approach to Management", publisher: "Masaaki Imai. McGraw-Hill", year: 1997 },
  ],
};

export default course;
