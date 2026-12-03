import type { Course } from "../types";
import { REGULATORY_DISCLAIMER } from "../catalog";

const course: Course = {
  code: "BM-001",
  academy: "BM",
  title: "Buenas Prácticas de Manufactura — BPM",
  description:
    "Curso de formación en Buenas Prácticas de Manufactura (BPM) para la elaboración de alimentos: principios generales de higiene, higiene del personal, " +
    "instalaciones y equipos, manipulación y control de la contaminación, almacenamiento, control de plagas y registros que demuestran el cumplimiento.",
  audience: "Operarios, supervisores, personal de depósito, mantenimiento, limpieza y calidad de empresas que elaboran, fraccionan, almacenan o distribuyen alimentos.",
  level: "basico",
  durationMinutes: 240,
  objectives: [
    "Explicar qué son las BPM, por qué son la base de la inocuidad alimentaria y qué responsabilidad tiene cada funcionario.",
    "Aplicar las prácticas de higiene personal y conducta en las áreas de elaboración.",
    "Reconocer los requisitos higiénicos de instalaciones, equipos y utensilios.",
    "Prevenir la contaminación física, química, biológica y cruzada durante la manipulación.",
    "Almacenar materias primas y productos de forma segura y colaborar con el control de plagas.",
    "Completar correctamente los registros que demuestran el cumplimiento de las BPM.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Higiene e inocuidad alimentaria", "Disciplina operativa", "Registro y trazabilidad"],
  passingScore: 80,
  certificateValidityMonths: 12,
  isRegulatory: true,
  disclaimer: REGULATORY_DISCLAIMER +
    " Los requisitos específicos (habilitaciones, frecuencias, límites y registros obligatorios) dependen de la autoridad sanitaria de cada país; en Paraguay, consulte la normativa del Instituto Nacional de Alimentación y Nutrición (INAN) y los reglamentos del Mercosur aplicables.",
  version: "1.0.0",
  updatedAt: "2026-12-03",
  modules: [
    {
      title: "Principios de las BPM",
      summary:
        "Las Buenas Prácticas de Manufactura son el conjunto de condiciones y prácticas de higiene necesarias para elaborar alimentos inocuos. Son la base de cualquier sistema de inocuidad, " +
        "incluido HACCP, y se apoyan en principios internacionales como los del Codex Alimentarius. Cada funcionario es responsable de aplicarlas en su tarea.",
      lessons: [
        {
          title: "Qué son las BPM y por qué importan",
          minutes: 30,
          content: `## Inocuidad alimentaria

Un alimento es **inocuo** cuando no causa daño a quien lo consume, si se prepara y consume según su uso previsto. La inocuidad no se ve: un alimento puede tener buen aspecto y estar contaminado.

## ¿Qué son las BPM?

Las **Buenas Prácticas de Manufactura** (también llamadas Buenas Prácticas de Elaboración o de Fabricación) son las **condiciones y prácticas higiénicas** que deben cumplirse en todas las etapas: recepción, elaboración, envasado, almacenamiento y distribución.

A nivel internacional, la referencia son los **Principios Generales de Higiene de los Alimentos** del **Codex Alimentarius** (FAO/OMS). Cada país establece sus propios reglamentos, que suelen basarse en esos principios.

## Las BPM como base

Las BPM son **programas prerrequisito**: la base sobre la cual se construyen sistemas más avanzados, como **HACCP** (ver BM-004). Sin BPM, ningún sistema de inocuidad funciona.

## Áreas que abarcan

| Área | Ejemplos |
|---|---|
| Personal | Higiene, salud, vestimenta, conducta, capacitación |
| Instalaciones | Diseño, pisos, paredes, ventilación, iluminación, agua |
| Equipos y utensilios | Materiales aptos, mantenimiento, limpieza |
| Procesos | Manipulación, control de temperaturas, separación de áreas |
| Almacenamiento y transporte | Condiciones, rotación, protección |
| Limpieza y desinfección | Procedimientos y registros (ver BM-003) |
| Control de plagas | Prevención y monitoreo |
| Documentación | Procedimientos, registros, trazabilidad (ver BM-005) |

## Consecuencias de no cumplir

- Enfermedades transmitidas por alimentos en los consumidores.
- Retiro de productos del mercado.
- Sanciones y clausuras por la autoridad sanitaria.
- Pérdida de clientes y de reputación.

## Responsabilidad de cada funcionario

La inocuidad **no depende solo de calidad**: depende de que **cada persona** cumpla las prácticas en cada turno, también cuando nadie la observa.`,
          example:
            "Una panificadora con buena calidad sensorial recibió reclamos por productos con moho antes de la fecha de vencimiento. La investigación mostró que el área de enfriamiento estaba junto a una puerta sin protección y que no se registraba la limpieza de las bandejas. Al aplicar BPM básicas (separación de áreas, limpieza registrada, control de humedad), los reclamos desaparecieron.",
          activity:
            "Recorra su área de trabajo con la tabla de áreas de las BPM e identifique un ejemplo de buena práctica y una oportunidad de mejora en cada una.",
        },
      ],
      quiz: [
        { prompt: "Un alimento es inocuo cuando:", options: ["Tiene buen aspecto", "No causa daño a quien lo consume según su uso previsto", "Es barato", "Tiene mucho sabor"], correct: 1, explanation: "La inocuidad no se percibe a simple vista." },
        { prompt: "¿Cuál es la referencia internacional de los principios de higiene de los alimentos?", options: ["El Codex Alimentarius (FAO/OMS)", "Un manual de ventas", "La norma ISO 9001 únicamente", "El reglamento interno de cada empresa"], correct: 0, explanation: "Los países suelen basar sus reglamentos en el Codex." },
        { prompt: "¿Por qué se dice que las BPM son programas prerrequisito?", options: ["Porque son opcionales", "Porque son la base sobre la que se construyen sistemas como HACCP", "Porque se aplican después de vender", "Porque solo las aplica calidad"], correct: 1, explanation: "Sin BPM, ningún sistema de inocuidad funciona." },
      ],
    },
    {
      title: "Higiene personal y conducta",
      summary:
        "Las personas pueden transmitir microorganismos a los alimentos. La higiene personal, el correcto lavado de manos, la vestimenta adecuada, el estado de salud informado " +
        "y una conducta responsable en las áreas de elaboración son la primera barrera de protección.",
      lessons: [
        {
          title: "La persona como barrera, no como fuente",
          minutes: 35,
          content: `## Por qué importa la higiene personal

Las manos, el cabello, la piel, la nariz y la boca pueden transportar **microorganismos**. Muchas enfermedades transmitidas por alimentos se asocian a una **higiene personal deficiente** de quienes los manipulan.

## Lavado de manos

**Cuándo:**
- Al ingresar al área de trabajo y al reingresar después de cualquier salida.
- Después de usar el baño.
- Después de tocar materias primas crudas, residuos, dinero, el teléfono, la cara o el cabello.
- Después de limpiar, toser, estornudar o sonarse la nariz.
- Antes de manipular alimentos listos para el consumo.

**Cómo (secuencia general):** mojar, aplicar jabón, frotar palmas, dorsos, entre los dedos, uñas y muñecas durante al menos 20 segundos, enjuagar, secar con toalla descartable o secador, y cerrar la canilla sin recontaminar las manos (si no es de accionamiento no manual, usar la toalla). El procedimiento de su empresa puede agregar desinfección.

## Vestimenta y presentación

- Ropa de trabajo **limpia**, de uso exclusivo en el área, de color claro preferentemente.
- **Cabello totalmente cubierto** (cofia o gorro); barba cubierta cuando corresponda.
- Calzado cerrado, limpio y exclusivo.
- **Uñas cortas, limpias y sin esmalte**; sin uñas postizas.
- **Sin adornos**: anillos, relojes, pulseras, aros, piercings visibles.
- Guantes, si se usan, **no reemplazan** el lavado de manos y se cambian con la misma frecuencia.

## Estado de salud

Informar al supervisor **antes de ingresar** si tiene:
- Diarrea, vómitos, fiebre o dolor de garganta con fiebre.
- Heridas o lesiones en la piel expuestas (deben cubrirse con protección impermeable y de color visible).
- Secreciones de oídos, ojos o nariz.

El supervisor decide si puede trabajar o debe ser reasignado. **Informar no es motivo de sanción**: es una obligación que protege a los consumidores.

## Conducta en las áreas de elaboración

No está permitido: comer, beber, mascar chicle, fumar o vapear, escupir, estornudar o toser sobre los alimentos, usar el teléfono personal, ingresar objetos personales. Estas actividades se realizan en las áreas designadas.

## Visitantes

Cumplen las mismas reglas: vestimenta, lavado de manos, declaración de salud y acompañamiento.`,
          example:
            "En una planta de lácteos, un operario con diarrea no lo informó por temor a perder el presentismo. Varios consumidores se enfermaron. La empresa revisó su política: hoy los funcionarios con síntomas informan sin perder beneficios y son reasignados a tareas sin contacto con alimentos.",
          caseStudy:
            "Un supervisor observa a una operaria que, después de atender una llamada en su teléfono, vuelve a la línea de rellenos sin lavarse las manos y con un anillo. " +
            "Identifique las faltas, explique los riesgos y describa cómo debería intervenir el supervisor.",
          activity:
            "Practique la técnica de lavado de manos completa cronometrando 20 segundos de frotado. Luego revise si su vestimenta y presentación cumplen todos los puntos de la lista.",
        },
      ],
      quiz: [
        { prompt: "¿Cuándo es obligatorio lavarse las manos?", options: ["Solo al inicio del turno", "Al ingresar, después del baño, de tocar crudos, residuos o el teléfono, entre otros momentos", "Solo si están visiblemente sucias", "Una vez por semana"], correct: 1, explanation: "Hay varios momentos críticos durante la jornada." },
        { prompt: "El uso de guantes:", options: ["Reemplaza el lavado de manos", "No reemplaza el lavado de manos y los guantes se cambian con la misma frecuencia", "Permite tocar el teléfono", "Elimina el riesgo"], correct: 1, explanation: "Los guantes también se contaminan." },
        { prompt: "Un operario con diarrea debe:", options: ["Trabajar con más cuidado", "Informar al supervisor antes de ingresar", "No decir nada", "Tomar un medicamento y seguir"], correct: 1, explanation: "Puede transmitir microorganismos a los alimentos." },
        { prompt: "¿Qué adornos se permiten en el área de elaboración?", options: ["Anillos y relojes", "Ninguno", "Solo aros", "Solo pulseras de tela"], correct: 1, explanation: "Acumulan suciedad y pueden caer al producto." },
      ],
    },
    {
      title: "Instalaciones y equipos",
      summary:
        "Las instalaciones y equipos deben diseñarse, mantenerse y limpiarse para evitar la contaminación: superficies lisas y lavables, flujo ordenado de materias primas a productos terminados, " +
        "agua apta, ventilación e iluminación adecuadas, y equipos de materiales aptos para contacto con alimentos.",
      lessons: [
        {
          title: "Un ambiente que protege el alimento",
          minutes: 35,
          content: `## Diseño y flujo

- **Flujo hacia adelante:** las materias primas avanzan hacia el producto terminado **sin retrocesos ni cruces** con áreas sucias o con residuos.
- **Separación** entre áreas de crudos y cocidos, zonas sucias y limpias, y áreas de residuos.
- Acceso controlado y **barreras sanitarias** (lavamanos, pediluvios o equivalentes según el procedimiento).

## Superficies

| Elemento | Características esperadas |
|---|---|
| Pisos | Impermeables, lavables, antideslizantes, con pendiente hacia desagües |
| Paredes | Lisas, lavables, de color claro, sin grietas |
| Techos | Que eviten acumulación de suciedad y condensación |
| Uniones piso-pared | Preferentemente redondeadas para facilitar la limpieza |
| Ventanas y aberturas | Con protección contra insectos (mallas) |
| Desagües | Con rejillas y sifones que impidan el ingreso de plagas y olores |

## Servicios

- **Agua potable** para todo lo que entra en contacto con alimentos y superficies, con controles periódicos según el procedimiento de la empresa.
- **Iluminación** suficiente, con luminarias protegidas para evitar roturas sobre el producto.
- **Ventilación** que evite condensación, calor excesivo y aire contaminado.
- **Instalaciones para el personal**: vestuarios y baños separados de las áreas de elaboración, lavamanos con jabón y secado higiénico.
- **Manejo de residuos**: recipientes identificados, con tapa, retirados con frecuencia.

## Equipos y utensilios

- Materiales **aptos para contacto con alimentos**, no tóxicos, resistentes a la corrosión, lisos y fáciles de limpiar.
- **Evitar madera** en superficies de contacto cuando la normativa o el procedimiento lo indiquen, por su dificultad de limpieza.
- Diseño que permita **desarmar y limpiar**.
- **Mantenimiento preventivo**: piezas flojas, desgastes y fugas pueden contaminar el producto.
- **Instrumentos de medición** (termómetros, balanzas) **calibrados o verificados**.

## Mantenimiento e higiene

Después de un trabajo de mantenimiento en el área: retirar herramientas y restos, limpiar y desinfectar, y **liberar el equipo** antes de volver a producir.`,
          example:
            "En un frigorífico, la condensación del techo goteaba sobre las medias reses. Mantenimiento mejoró la ventilación y aislación térmica, y calidad agregó la verificación de condensación a la lista de control diaria. Se eliminó un riesgo de contaminación que había generado observaciones en dos inspecciones.",
          caseStudy:
            "Después de reparar una mezcladora, el técnico deja la máquina armada con restos de grasa y una llave en el piso, y producción reinicia de inmediato por estar atrasada. " +
            "¿Qué riesgos existen? ¿Qué procedimiento debería seguirse antes de reiniciar?",
          activity:
            "Recorra su área y verifique el estado de pisos, paredes, mallas, luminarias, lavamanos y recipientes de residuos. Anote al menos tres desvíos para reportar.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa flujo hacia adelante?", options: ["Producir más rápido", "Que las materias primas avancen al producto terminado sin cruces con áreas sucias", "Que los residuos salgan por la entrada", "Mover equipos"], correct: 1, explanation: "Evita la contaminación cruzada." },
        { prompt: "Las luminarias sobre áreas de producción deben:", options: ["Estar protegidas para evitar roturas sobre el producto", "Ser de vidrio expuesto", "Estar apagadas", "No importa"], correct: 0, explanation: "Previene contaminación física." },
        { prompt: "Después de un mantenimiento en el área, antes de producir se debe:", options: ["Reiniciar de inmediato", "Retirar herramientas y restos, limpiar, desinfectar y liberar el equipo", "Avisar al cliente", "Nada"], correct: 1, explanation: "Evita contaminación física y química." },
        { prompt: "El agua que entra en contacto con alimentos debe ser:", options: ["De cualquier origen", "Potable", "De lluvia", "Reutilizada"], correct: 1, explanation: "Es un requisito básico de higiene." },
      ],
    },
    {
      title: "Manipulación y control de la contaminación",
      summary:
        "Los alimentos pueden contaminarse con peligros biológicos, químicos o físicos, y por contaminación cruzada. Separar crudos de cocidos, usar utensilios diferenciados, " +
        "controlar temperaturas, proteger los productos y manejar correctamente los químicos son prácticas esenciales.",
      lessons: [
        {
          title: "Tipos de contaminación y cómo evitarlos",
          minutes: 40,
          content: `## Tipos de peligros

| Peligro | Ejemplos | Prevención |
|---|---|---|
| **Biológico** | Bacterias, virus, parásitos, hongos | Higiene, control de temperaturas, cocción, separación |
| **Químico** | Restos de productos de limpieza, lubricantes no aptos, plaguicidas, alérgenos no declarados | Uso y almacenamiento correcto de químicos, enjuague, control de alérgenos (ver BM-006) |
| **Físico** | Vidrio, metal, plástico duro, madera, piedras, cabellos, joyas | Protección de luminarias, control de cuerpos extraños, vestimenta, mantenimiento |

## Contaminación cruzada

Es el paso de un peligro de un alimento, superficie, utensilio o persona a otro alimento. Formas frecuentes:
- Crudo que gotea sobre cocido.
- Usar la misma tabla o cuchillo para crudos y listos para consumir sin limpiar y desinfectar.
- Manos que pasan de una tarea sucia a una limpia.
- Alérgenos que pasan a productos que no los contienen.

**Prevención:**
- **Separar** crudos de cocidos en el almacenamiento y la elaboración.
- **Utensilios diferenciados**, por ejemplo con códigos de color según el procedimiento.
- **Limpieza y desinfección** entre usos.
- Secuencias de producción planificadas (por ejemplo, productos sin alérgenos primero).

## Control de temperaturas

Los microorganismos se multiplican rápidamente en un rango de temperaturas intermedias. La OMS, en sus *Cinco claves para la inocuidad de los alimentos*, recomienda en términos generales mantener los alimentos fríos por debajo de 5 °C y los calientes por encima de 60 °C, y no dejar alimentos cocinados a temperatura ambiente más de 2 horas. **Las temperaturas exactas de su proceso las define el procedimiento de su empresa y la normativa aplicable.**

## Protección del producto

- Mantener productos y materias primas **tapados** o protegidos.
- No apoyar envases en el piso.
- Usar envases y materiales de empaque aptos y almacenados en condiciones higiénicas.
- Controlar cuerpos extraños (tamices, imanes, detectores, según el proceso).

## Productos químicos

- Guardarlos **separados** de alimentos y envases, en lugar identificado.
- **Nunca** trasvasarlos a envases de alimentos o bebidas.
- Usar solo productos **aprobados** y en las diluciones indicadas.
- Contar con las fichas de datos de seguridad.`,
          example:
            "En una fábrica de embutidos, se detectaron fragmentos de plástico en el producto. El análisis encontró que una paleta plástica agrietada se usaba para mezclar. Se reemplazaron los utensilios dañados, se implementó una revisión diaria de utensilios y una lista de control de elementos frágiles.",
          caseStudy:
            "En una cocina industrial, un cocinero corta pollo crudo y luego, con la misma tabla enjuagada con agua, corta tomates para una ensalada. Un ayudante guarda un desengrasante en una botella de agua mineral sin etiqueta. " +
            "Identifique los peligros y la forma de contaminación, y proponga las prácticas correctas.",
          activity:
            "Identifique en su proceso un ejemplo de cada tipo de peligro (biológico, químico y físico) y la medida de control que se aplica.",
        },
      ],
      quiz: [
        { prompt: "Un fragmento de vidrio en un producto es un peligro:", options: ["Biológico", "Químico", "Físico", "Alergénico"], correct: 2, explanation: "Los objetos extraños son peligros físicos." },
        { prompt: "Cortar crudos y luego verduras con la misma tabla sin limpiar ni desinfectar provoca:", options: ["Contaminación cruzada", "Mejor sabor", "Ningún riesgo", "Peligro físico"], correct: 0, explanation: "Transfiere microorganismos del crudo a la verdura." },
        { prompt: "Los productos químicos de limpieza deben:", options: ["Guardarse junto a los alimentos", "Guardarse separados e identificados, nunca en envases de alimentos", "Trasvasarse a botellas de bebida", "Usarse sin diluir siempre"], correct: 1, explanation: "Evita la contaminación química y confusiones." },
        { prompt: "Según las recomendaciones generales de la OMS, los alimentos cocinados no deberían permanecer a temperatura ambiente más de:", options: ["2 horas", "12 horas", "1 día", "Sin límite"], correct: 0, explanation: "Las temperaturas y tiempos exactos los fija el procedimiento de la empresa." },
      ],
    },
    {
      title: "Almacenamiento y control de plagas",
      summary:
        "Un almacenamiento correcto protege la inocuidad: recepción controlada, condiciones de temperatura y humedad, separación del piso y las paredes, rotación por vencimiento " +
        "y segregación de productos no conformes. El control de plagas se basa en la prevención y el monitoreo, con la participación de todos.",
      lessons: [
        {
          title: "Recibir, guardar y proteger",
          minutes: 35,
          content: `## Recepción de materias primas

- Verificar **proveedor aprobado**, documentación, **fecha de vencimiento** y **lote**.
- Controlar la **integridad de envases** y la **temperatura** de productos refrigerados o congelados.
- Inspeccionar el **vehículo** de transporte (limpieza, temperatura, sin mezcla con productos incompatibles).
- **Rechazar** o segregar lo que no cumple, y registrar.

## Condiciones de almacenamiento

- Respetar la **temperatura** indicada para cada producto (ambiente, refrigerado, congelado) y registrarla.
- Productos **separados del piso** (tarimas o estanterías) y de las paredes, para permitir limpieza e inspección.
- **No sobrecargar** cámaras ni estanterías.
- **Separar**: crudos de cocidos, alimentos de químicos, productos con alérgenos según el procedimiento.
- Mantener los productos **identificados** (nombre, lote, vencimiento, fecha de ingreso o elaboración).

## Rotación

- **PEPS / FIFO**: primero en entrar, primero en salir.
- **FEFO**: primero en vencer, primero en salir, cuando los vencimientos no siguen el orden de ingreso.
- Revisar periódicamente vencimientos y retirar lo vencido.

## Productos no conformes

Productos vencidos, dañados, retenidos o devueltos se colocan en un **área señalizada de no conformes**, separados del resto, hasta que se decida su destino. **Nunca** se mezclan con producto apto.

## Control de plagas

**Prevención (lo más importante):**
- Mantener puertas cerradas, mallas en buen estado, sellar grietas.
- No dejar alimentos ni residuos expuestos.
- Orden y limpieza (ver CA-001 Metodología 5S).
- Retirar residuos con frecuencia.

**Monitoreo y control:**
- Lo realiza habitualmente una **empresa especializada habilitada**, con un plan de cebaderos y trampas identificados en un plano.
- Los funcionarios **reportan** signos de plagas: excrementos, roeduras, insectos, nidos.
- **No mover ni manipular** cebaderos ni trampas.
- Los plaguicidas **no se aplican** sobre alimentos ni superficies de contacto.`,
          example:
            "Un depósito de harinas tenía problemas recurrentes de gorgojos. Al aplicar rotación FEFO estricta, separar las bolsas de las paredes y sellar grietas, y con monitoreo mensual de la empresa de control de plagas, las infestaciones se redujeron a casos aislados detectados tempranamente.",
          caseStudy:
            "Al recibir un camión con productos refrigerados, el termómetro marca una temperatura muy superior a la indicada en la especificación, pero el chofer apura la descarga porque tiene otras entregas. " +
            "Describa qué debería hacer el responsable de recepción y qué registros deben quedar.",
          activity:
            "Revise un sector de almacenamiento: separación del piso y paredes, identificación de productos, rotación, área de no conformes y signos de plagas. Anote los hallazgos.",
        },
      ],
      quiz: [
        { prompt: "¿Qué significa FEFO?", options: ["Primero en entrar, primero en salir", "Primero en vencer, primero en salir", "Último en entrar, primero en salir", "Un tipo de plaga"], correct: 1, explanation: "Prioriza los productos con vencimiento más próximo." },
        { prompt: "Los productos vencidos o dañados deben:", options: ["Mezclarse con el resto para usarlos", "Colocarse en un área señalizada de no conformes", "Venderse con descuento", "Guardarse en la cámara principal"], correct: 1, explanation: "Se segregan hasta decidir su destino." },
        { prompt: "Si un funcionario ve excrementos de roedores, debe:", options: ["Limpiarlos y no decir nada", "Reportarlo según el procedimiento", "Mover las trampas", "Aplicar veneno sobre los alimentos"], correct: 1, explanation: "El reporte permite actuar a tiempo." },
        { prompt: "¿Por qué separar los productos de las paredes y del piso?", options: ["Por estética", "Para permitir limpieza, inspección y evitar plagas y humedad", "Para que entren más productos", "No es necesario"], correct: 1, explanation: "Facilita el control higiénico." },
      ],
    },
    {
      title: "Registros y verificación",
      summary:
        "Los registros demuestran que las BPM se cumplen: temperaturas, limpieza, recepción, capacitación, control de plagas, mantenimiento. Deben completarse en el momento, " +
        "con datos reales, de forma legible y firmados. La verificación y las auditorías internas confirman que las prácticas funcionan.",
      lessons: [
        {
          title: "Lo que no está registrado, no se puede demostrar",
          minutes: 25,
          content: `## Por qué registrar

Los registros son la **evidencia** de que las prácticas se cumplieron. Los solicitan los clientes, los auditores y la autoridad sanitaria, y permiten investigar reclamos y **rastrear lotes** (ver BM-005).

## Registros habituales de BPM

| Registro | Contenido típico |
|---|---|
| Recepción de materias primas | Proveedor, producto, lote, vencimiento, temperatura, aceptación o rechazo |
| Control de temperaturas | Cámaras, equipos, procesos; hora y responsable |
| Limpieza y desinfección | Área o equipo, fecha, responsable, verificación |
| Control de plagas | Visitas, hallazgos, acciones |
| Salud y capacitación del personal | Declaraciones, capacitaciones realizadas |
| Mantenimiento y calibración | Intervenciones, liberación del equipo |
| Producción | Lotes, cantidades, controles del proceso |
| No conformidades y acciones | Desvíos detectados y qué se hizo |

## Buenas prácticas de registro

- Completar **en el momento**, no al final del turno ni "de memoria".
- Datos **reales**: nunca completar controles que no se hicieron (ver HB-008).
- Escritura **legible**, con tinta indeleble si es en papel.
- **Firmar** o identificarse.
- Si hay un error: tachar con una línea que permita leer el dato original, escribir el correcto, firmar y fechar. **No usar corrector** ni borrar.
- Registrar los **desvíos** y la acción tomada: un registro "perfecto" todos los días puede despertar sospechas.

## Procedimientos operativos

Las tareas críticas se describen en **procedimientos** escritos (por ejemplo, los procedimientos operativos estandarizados de saneamiento). El funcionario debe conocer los de su puesto y cumplirlos.

## Verificación

- **Supervisión diaria** de que las prácticas y registros se cumplen.
- **Auditorías internas** periódicas (ver CA-007).
- **Análisis** de laboratorio según el plan de la empresa (superficies, agua, producto).
- **Acciones correctivas** cuando se detectan desvíos (ver CA-005).`,
          example:
            "Ante un reclamo de un supermercado por un producto en mal estado, una empresa pudo demostrar con sus registros que el lote salió a la temperatura correcta y que el problema ocurrió en el transporte del cliente. Sin esos registros, habría tenido que asumir el costo del retiro.",
          caseStudy:
            "Un auditor encuentra que la planilla de temperaturas de una cámara tiene todos los valores idénticos durante un mes, escritos con la misma tinta y la misma letra, aunque los controles debían hacerse en tres turnos distintos. " +
            "¿Qué sospecha el auditor? ¿Qué consecuencias puede tener y qué prácticas corrigen el problema?",
          activity:
            "Revise un registro que usted completa: ¿se llena en el momento, con datos reales, legible y firmado? ¿Se registran los desvíos? Proponga una mejora.",
        },
      ],
      quiz: [
        { prompt: "¿Cuándo debe completarse un registro?", options: ["Al final de la semana", "En el momento en que se realiza el control", "Solo antes de una auditoría", "Cuando haya tiempo"], correct: 1, explanation: "Así refleja datos reales." },
        { prompt: "Si se comete un error en un registro en papel:", options: ["Usar corrector", "Tachar con una línea legible, escribir el dato correcto, firmar y fechar", "Arrancar la hoja", "Dejarlo así"], correct: 1, explanation: "Mantiene la trazabilidad del cambio." },
        { prompt: "Completar controles que no se realizaron es:", options: ["Aceptable si todo estaba bien", "Una falsificación de registros y una falta grave", "Una mejora de eficiencia", "Obligatorio"], correct: 1, explanation: "Los registros deben ser veraces." },
        { prompt: "¿Para qué sirven los registros ante un reclamo?", options: ["No sirven", "Para investigar y demostrar lo que ocurrió con el lote", "Para ocultar información", "Para vender más"], correct: 1, explanation: "Son evidencia." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 12,
    questions: [
      { prompt: "Las BPM son:", options: ["Un sistema opcional de ventas", "Condiciones y prácticas higiénicas para elaborar alimentos inocuos", "Un tipo de envase", "Una certificación de calidad comercial"], correct: 1, explanation: "Son la base de la inocuidad." },
      { prompt: "¿Qué sistema se construye sobre las BPM?", options: ["HACCP", "Contabilidad", "Marketing", "Nómina"], correct: 0, explanation: "Las BPM son prerrequisitos de HACCP." },
      { prompt: "Después de tocar residuos, el manipulador debe:", options: ["Seguir trabajando", "Lavarse las manos", "Ponerse guantes sin lavarse", "Limpiarse en el delantal"], correct: 1, explanation: "Es un momento crítico de lavado." },
      { prompt: "¿Qué debe hacer un funcionario con una herida en la mano?", options: ["Ocultarla", "Informar y cubrirla con protección impermeable visible, según el procedimiento", "Trabajar sin protección", "Usar solo una curita de tela"], correct: 1, explanation: "Previene contaminación del producto." },
      { prompt: "El cabello en el área de elaboración debe estar:", options: ["Suelto", "Totalmente cubierto", "Atado sin cubrir", "Corto, sin cubrir"], correct: 1, explanation: "Evita contaminación física y biológica." },
      { prompt: "Las paredes de las áreas de elaboración deben ser:", options: ["Rugosas y oscuras", "Lisas, lavables y de color claro", "De madera sin tratar", "Con grietas para ventilar"], correct: 1, explanation: "Facilitan la limpieza." },
      { prompt: "Un lubricante no apto que cae sobre el producto es un peligro:", options: ["Físico", "Químico", "Biológico", "Ninguno"], correct: 1, explanation: "Es una sustancia química." },
      { prompt: "Para evitar contaminación cruzada entre crudos y listos para consumir:", options: ["Usar los mismos utensilios", "Separar y usar utensilios diferenciados o limpiarlos y desinfectarlos entre usos", "Trabajar más rápido", "Usar guantes y no lavarlos"], correct: 1, explanation: "La separación es clave." },
      { prompt: "Al recibir productos refrigerados fuera de la temperatura especificada:", options: ["Aceptarlos por apuro", "Segregarlos o rechazarlos según el procedimiento y registrar", "Guardarlos con el resto", "Cambiar la planilla"], correct: 1, explanation: "Protege la inocuidad." },
      { prompt: "La rotación PEPS/FIFO consiste en:", options: ["Usar primero lo último que llegó", "Usar primero lo que ingresó primero", "Elegir al azar", "No rotar"], correct: 1, explanation: "Reduce vencimientos." },
      { prompt: "¿Qué no debe hacer un funcionario con los cebaderos de control de plagas?", options: ["Reportar si están dañados", "Moverlos o manipularlos", "Observar signos de plagas", "Mantener el orden alrededor"], correct: 1, explanation: "Los gestiona el servicio especializado." },
      { prompt: "Un registro de temperaturas idéntico durante un mes en tres turnos sugiere:", options: ["Excelente control", "Posible falta de veracidad en los registros", "Un equipo perfecto", "Nada relevante"], correct: 1, explanation: "Los registros reales muestran variaciones." },
      { prompt: "¿Dónde deben guardarse los productos químicos de limpieza?", options: ["Junto a los ingredientes", "Separados de alimentos y envases, en lugar identificado", "En botellas de bebida", "En el vestuario"], correct: 1, explanation: "Evita contaminación y confusiones." },
      { prompt: "Comer o usar el teléfono personal en el área de elaboración:", options: ["Está permitido en pausas", "No está permitido; se hace en las áreas designadas", "Solo en el turno noche", "Depende del supervisor"], correct: 1, explanation: "Es una regla de conducta de BPM." },
      { prompt: "¿Quién es responsable de aplicar las BPM?", options: ["Solo el área de calidad", "Cada funcionario en su tarea", "Solo la autoridad sanitaria", "Solo el gerente"], correct: 1, explanation: "La inocuidad depende de todos." },
    ],
  },
  resources: [
    { title: "Lista de verificación diaria de BPM", description: "Higiene personal, instalaciones, equipos, almacenamiento y registros." },
    { title: "Afiche de lavado de manos", description: "Secuencia y momentos críticos, para colocar junto a los lavamanos." },
    { title: "Declaración de salud del personal y visitantes", description: "Modelo para adaptar por la empresa." },
    { title: "Planilla de recepción de materias primas", description: "Proveedor, lote, vencimiento, temperatura y decisión." },
  ],
  references: [
    { title: "Principios Generales de Higiene de los Alimentos (CXC 1-1969, revisión vigente)", publisher: "Comisión del Codex Alimentarius — FAO/OMS", url: "https://www.fao.org/fao-who-codexalimentarius/es/" },
    { title: "Cinco claves para la inocuidad de los alimentos", publisher: "Organización Mundial de la Salud (OMS)", year: 2006 },
    { title: "Instituto Nacional de Alimentación y Nutrición (INAN) — normativa sanitaria de alimentos de Paraguay", publisher: "Ministerio de Salud Pública y Bienestar Social, Paraguay", url: "https://www.inan.gov.py/" },
    { title: "Reglamento Técnico Mercosur sobre las condiciones higiénico-sanitarias y de Buenas Prácticas de Elaboración para establecimientos elaboradores/industrializadores de alimentos (Res. GMC N.º 80/96)", publisher: "Mercosur — Grupo Mercado Común", year: 1996 },
  ],
};

export default course;
