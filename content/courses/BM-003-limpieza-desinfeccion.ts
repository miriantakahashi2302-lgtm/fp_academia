import type { Course } from "../types";
import { REGULATORY_DISCLAIMER } from "../catalog";

const course: Course = {
  code: "BM-003",
  academy: "BM",
  title: "Limpieza y desinfección",
  description:
    "Curso práctico sobre limpieza y desinfección en establecimientos de alimentos: diferencia entre limpiar y desinfectar, etapas de un procedimiento eficaz, " +
    "uso seguro de productos químicos, frecuencias y responsabilidades, registros y verificación de que la higiene realmente funciona.",
  audience: "Personal de limpieza, operarios, manipuladores, supervisores y responsables de calidad de plantas, cocinas, depósitos y comercios de alimentos.",
  level: "basico",
  durationMinutes: 170,
  objectives: [
    "Distinguir limpieza, desinfección y sanitización, y explicar por qué se necesitan ambas etapas.",
    "Aplicar las etapas de un procedimiento de limpieza y desinfección en superficies y equipos.",
    "Usar productos químicos de forma eficaz y segura, respetando diluciones, tiempos y protección personal.",
    "Cumplir el plan de limpieza: qué, cómo, cuándo y quién.",
    "Completar registros y participar en la verificación de la eficacia de la limpieza.",
  ],
  prerequisites: ["Recomendado: BM-001 Buenas Prácticas de Manufactura."],
  competencies: ["Higiene e inocuidad alimentaria", "Uso seguro de productos químicos", "Disciplina operativa"],
  passingScore: 80,
  certificateValidityMonths: 12,
  isRegulatory: true,
  disclaimer: REGULATORY_DISCLAIMER +
    " Las concentraciones, tiempos de contacto y productos autorizados dependen de la ficha técnica de cada producto, de la normativa sanitaria aplicable y del procedimiento aprobado por su empresa; este curso no los reemplaza.",
  version: "1.0.0",
  updatedAt: "2026-12-03",
  modules: [
    {
      title: "Limpiar no es lo mismo que desinfectar",
      summary:
        "Limpiar es eliminar la suciedad visible (restos de alimentos, grasa, polvo); desinfectar es reducir los microorganismos a niveles seguros. La desinfección solo es eficaz " +
        "sobre superficies previamente limpias. Ambas etapas son necesarias y se aplican según un procedimiento.",
      lessons: [
        {
          title: "Conceptos básicos",
          minutes: 30,
          content: `## Definiciones

| Concepto | Qué logra | Ejemplo |
|---|---|---|
| **Limpieza** | Elimina la suciedad visible: restos de alimentos, grasa, polvo, incrustaciones | Lavar una mesada con agua y detergente |
| **Desinfección** | Reduce los microorganismos a un nivel que no comprometa la inocuidad | Aplicar un desinfectante autorizado durante el tiempo indicado |
| **Sanitización / higienización** | Término usado para el proceso combinado de limpiar y desinfectar | Limpieza y desinfección completa de una línea |

## Por qué primero limpiar

La suciedad **protege** a los microorganismos y **neutraliza** muchos desinfectantes. Desinfectar una superficie sucia es **gastar producto sin lograr el efecto**.

## Qué se limpia y desinfecta

- **Superficies de contacto con alimentos**: mesadas, tablas, utensilios, equipos, cintas, recipientes. Requieren limpieza **y** desinfección.
- **Superficies sin contacto**: pisos, paredes, techos, desagües, exteriores de equipos. Requieren limpieza y, según el plan, desinfección.
- **Ambientes y servicios**: baños, vestuarios, comedores, áreas de residuos.

## Los cuatro factores de la limpieza

La eficacia depende de la combinación de:
1. **Acción química**: el detergente adecuado al tipo de suciedad.
2. **Acción mecánica**: frotar, cepillar, presión.
3. **Temperatura** del agua, según el producto y el tipo de suciedad.
4. **Tiempo** de contacto.

Si se reduce uno, hay que compensar con otro. Por ejemplo, sin frotar, hará falta más tiempo o más producto.

## Tipos de suciedad

- **Grasas**: requieren detergentes alcalinos (desengrasantes).
- **Sarro e incrustaciones minerales**: requieren productos ácidos, según el procedimiento.
- **Proteínas y azúcares**: detergentes adecuados y agua a la temperatura indicada.`,
          example:
            "En una planta de lácteos se aplicaba desinfectante directamente sobre los tanques al terminar el turno, sin limpieza previa. Los análisis de superficies daban resultados elevados. Al incorporar el enjuague, la limpieza con detergente alcalino y luego la desinfección, los resultados quedaron dentro de los límites del plan.",
          activity:
            "Identifique en su área tres superficies de contacto con alimentos y tres sin contacto, y anote qué tipo de suciedad predomina en cada una.",
        },
      ],
      quiz: [
        { prompt: "¿Qué logra la limpieza?", options: ["Eliminar todos los microorganismos", "Eliminar la suciedad visible", "Esterilizar", "Perfumar"], correct: 1, explanation: "La desinfección es la etapa que reduce los microorganismos." },
        { prompt: "¿Por qué hay que limpiar antes de desinfectar?", options: ["Por costumbre", "Porque la suciedad protege a los microorganismos y neutraliza desinfectantes", "Para gastar menos agua", "No hace falta"], correct: 1, explanation: "La desinfección sobre superficie sucia no es eficaz." },
        { prompt: "¿Cuáles son los cuatro factores de la limpieza?", options: ["Color, olor, sabor y textura", "Acción química, acción mecánica, temperatura y tiempo", "Agua, jabón, trapo y balde", "Personal, turno, jefe y registro"], correct: 1, explanation: "Se compensan entre sí." },
      ],
    },
    {
      title: "Procedimiento de limpieza y desinfección",
      summary:
        "Un procedimiento eficaz sigue etapas ordenadas: preparación, retiro de restos, prelavado, limpieza con detergente, enjuague, desinfección, enjuague final si corresponde, secado " +
        "y verificación. Los procedimientos operativos estandarizados de saneamiento (POES) describen cómo hacerlo en cada área.",
      lessons: [
        {
          title: "Paso a paso",
          minutes: 40,
          content: `## Etapas generales

1. **Preparación**: proteger o retirar productos y envases; desconectar y desarmar equipos según el procedimiento de seguridad.
2. **Retiro de restos**: eliminar residuos gruesos en seco (raspar, barrer, recoger).
3. **Prelavado**: enjuagar con agua para quitar la suciedad suelta.
4. **Limpieza**: aplicar el detergente indicado, con acción mecánica (cepillo, esponja) y el tiempo de contacto definido.
5. **Enjuague**: eliminar el detergente y la suciedad desprendida con agua potable.
6. **Desinfección**: aplicar el desinfectante autorizado en la **concentración** y el **tiempo de contacto** indicados.
7. **Enjuague final**: solo si la ficha técnica del producto o el procedimiento lo exige.
8. **Secado**: al aire o con material descartable; evitar paños que recontaminen.
9. **Armado y verificación**: inspección visual y, según el plan, controles adicionales.

## Orden de trabajo

- **De arriba hacia abajo**: techos y estructuras antes que mesadas, mesadas antes que pisos.
- **De lo limpio a lo sucio**: no arrastrar suciedad hacia áreas ya limpias.
- **Desagües al final**, con utensilios exclusivos.

## Procedimientos operativos estandarizados de saneamiento (POES)

Documentos que describen, para cada área o equipo:
- Qué se limpia y desinfecta.
- Productos, diluciones y tiempos.
- Utensilios y elementos de protección.
- Paso a paso, incluido el desarmado.
- Frecuencia y responsable.
- Cómo se verifica y registra.

Muchas normativas sanitarias exigen que estos procedimientos estén **escritos**, **disponibles** en el lugar de trabajo y que su cumplimiento se **registre**.

## Utensilios de limpieza

- **Diferenciados por zona** (por ejemplo, por color): no usar el mismo cepillo para pisos y mesadas, ni para baños y áreas de elaboración.
- Mantenerlos **limpios**, secos y en buen estado; reemplazar los desgastados (pueden desprender cerdas).
- Guardarlos en un lugar **destinado**, fuera de las áreas de elaboración.

## Limpiar mientras se trabaja

Además de la limpieza programada, retirar derrames y restos de inmediato evita acumulaciones, accidentes y contaminación.`,
          example:
            "Una fábrica de pastas redactó POES con fotografías para cada máquina, mostrando las piezas a desarmar y el orden de limpieza. El tiempo de limpieza se redujo porque los operarios dejaron de improvisar, y los resultados de los controles de superficies se volvieron más estables.",
          caseStudy:
            "Al finalizar el turno, un operario rocía desinfectante sobre la mesada con restos de masa, la seca de inmediato con el mismo trapo que usó para el piso y guarda el cepillo de los desagües junto a los utensilios de cocina. " +
            "Identifique todos los errores y describa el procedimiento correcto.",
          activity:
            "Elija un equipo o superficie de su área y escriba su procedimiento de limpieza y desinfección paso a paso con los elementos de un POES.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es el orden correcto de las primeras etapas?", options: ["Desinfectar, limpiar, enjuagar", "Retirar restos, prelavar, limpiar con detergente, enjuagar y desinfectar", "Secar, desinfectar, limpiar", "Solo desinfectar"], correct: 1, explanation: "La desinfección va después de la limpieza y el enjuague." },
        { prompt: "La limpieza de un área se realiza:", options: ["De abajo hacia arriba", "De arriba hacia abajo y de lo limpio a lo sucio", "Al azar", "Solo el piso"], correct: 1, explanation: "Evita volver a ensuciar lo limpio." },
        { prompt: "¿Qué describe un POES?", options: ["El menú del día", "Qué, cómo, con qué, cuándo y quién limpia y desinfecta cada área o equipo", "Los precios", "La nómina"], correct: 1, explanation: "Estandariza el saneamiento." },
        { prompt: "Los utensilios de limpieza de los baños:", options: ["Pueden usarse en la cocina", "Deben ser exclusivos y diferenciados", "Se lavan junto con la vajilla", "Se guardan en el área de elaboración"], correct: 1, explanation: "Evita la contaminación cruzada." },
      ],
    },
    {
      title: "Productos químicos: eficacia y seguridad",
      summary:
        "Detergentes y desinfectantes son eficaces solo si se usan los productos autorizados, en la dilución y el tiempo de contacto indicados. Su uso seguro requiere conocer las fichas técnicas " +
        "y de seguridad, usar protección personal, no mezclarlos y almacenarlos separados de los alimentos.",
      lessons: [
        {
          title: "Usar bien los productos",
          minutes: 35,
          content: `## Tipos de productos

| Tipo | Uso típico |
|---|---|
| Detergentes neutros | Suciedad liviana, superficies delicadas |
| Detergentes alcalinos / desengrasantes | Grasas, aceites, proteínas |
| Productos ácidos | Sarro, incrustaciones minerales |
| Desinfectantes | Reducción de microorganismos (por ejemplo, compuestos clorados, amonios cuaternarios, ácido peracético, alcoholes, según autorización) |

Use **solo productos autorizados** para la industria alimentaria y aprobados por su empresa.

## Fichas del producto

- **Ficha técnica**: para qué sirve, dilución, temperatura, tiempo de contacto, si requiere enjuague.
- **Ficha de datos de seguridad**: riesgos, protección personal, primeros auxilios, qué hacer ante derrames.

Deben estar **disponibles** en el lugar de trabajo.

## Dilución correcta

- **Más producto no es mejor**: puede dejar residuos químicos en los alimentos, dañar superficies y es un riesgo para la salud.
- **Menos producto** no logra el efecto.
- Medir con **dosificadores** o recipientes graduados, nunca "a ojo".
- Preparar las soluciones **cuando se van a usar**, si el producto pierde eficacia con el tiempo.

## Tiempo de contacto

El desinfectante necesita **actuar** el tiempo indicado. Secar o enjuagar antes de tiempo reduce su eficacia.

## Seguridad

- **Nunca mezclar** productos: algunas combinaciones (por ejemplo, ciertos productos clorados con ácidos o con amoníaco) liberan gases tóxicos.
- Usar **elementos de protección personal**: guantes, protección ocular, delantal, según la ficha.
- Ventilar el área.
- **No trasvasar** a envases de alimentos o bebidas; mantener los envases **etiquetados**.
- **Almacenar** en un lugar exclusivo, separado de alimentos, envases y materiales de empaque.

## Ante un accidente

Seguir las indicaciones de la ficha de datos de seguridad, lavar con abundante agua si hubo contacto con piel u ojos, avisar al supervisor y buscar atención médica cuando corresponda.`,
          example:
            "En una cocina de hotel, un empleado mezcló dos productos para \"limpiar mejor\" un desagüe y se generó un gas irritante que obligó a evacuar el área. Desde entonces, la empresa capacita en las fichas de seguridad, usa dosificadores automáticos y almacena los productos con etiquetas de advertencia visibles.",
          caseStudy:
            "Un operario prepara el desinfectante \"bien cargado\" porque cree que así funciona mejor, lo guarda en una botella de agua mineral sin etiqueta y lo usa durante toda la semana. " +
            "Identifique los riesgos para la inocuidad y para la salud del personal, y describa la práctica correcta.",
          activity:
            "Ubique las fichas técnicas y de seguridad de dos productos que use en su trabajo e identifique en cada una la dilución, el tiempo de contacto y la protección personal requerida.",
        },
      ],
      quiz: [
        { prompt: "Usar más desinfectante del indicado:", options: ["Siempre mejora el resultado", "Puede dejar residuos químicos, dañar superficies y ser un riesgo para la salud", "No tiene efectos", "Es obligatorio"], correct: 1, explanation: "La dilución correcta es la indicada en la ficha técnica." },
        { prompt: "¿Qué ocurre si se seca el desinfectante antes del tiempo de contacto?", options: ["Funciona mejor", "Se reduce su eficacia", "Se vuelve tóxico", "Nada"], correct: 1, explanation: "Necesita actuar el tiempo indicado." },
        { prompt: "¿Por qué no se deben mezclar productos de limpieza?", options: ["Porque se gasta más", "Porque algunas combinaciones liberan gases tóxicos", "Porque cambian de color", "Porque está de moda"], correct: 1, explanation: "Es un riesgo grave para la salud." },
        { prompt: "¿Dónde se encuentran los riesgos y la protección personal de un producto?", options: ["En la etiqueta del precio", "En la ficha de datos de seguridad", "En la factura", "En el menú"], correct: 1, explanation: "Debe estar disponible en el lugar de trabajo." },
      ],
    },
    {
      title: "Plan de limpieza: frecuencias y responsabilidades",
      summary:
        "El plan de limpieza organiza qué se limpia y desinfecta, con qué método, con qué frecuencia y quién es responsable. Las frecuencias dependen del riesgo y del uso: algunas tareas " +
        "son continuas, otras diarias, semanales o mensuales. Cada responsable cumple y registra su parte.",
      lessons: [
        {
          title: "Organizar la higiene",
          minutes: 30,
          content: `## Contenido del plan de limpieza

| Elemento | Qué limpiar | Método / POES | Producto y dilución | Frecuencia | Responsable | Verificación |
|---|---|---|---|---|---|---|
| Mesadas de preparación | Superficie y bordes | POES-03 | Detergente + desinfectante según ficha | Entre tareas y al cierre | Manipulador del sector | Supervisor, diaria |
| Cámara de frío | Estantes, paredes, piso | POES-07 | Según ficha | Semanal | Equipo de depósito | Calidad, semanal |
| Campanas y filtros | Filtros de grasa | POES-10 | Desengrasante | Según uso | Mantenimiento | Calidad, mensual |

## Criterios para definir frecuencias

- **Contacto con alimentos**: mayor frecuencia (entre tareas, al cambio de producto, al cierre).
- **Riesgo del producto**: alimentos listos para consumir o de alto riesgo requieren más control.
- **Uso y suciedad**: lo que se ensucia más, se limpia más seguido.
- **Cambios de producto**: especialmente para el control de alérgenos (ver BM-006).
- **Resultados de verificación**: si los controles fallan, se aumenta la frecuencia o se mejora el método.

## Tipos de frecuencia

- **Continua**: limpiar mientras se trabaja.
- **Entre tareas o lotes**.
- **Diaria**: al cierre de cada jornada o turno.
- **Periódica**: semanal, mensual o según el plan (por ejemplo, limpiezas profundas de techos, cámaras, campanas).

## Responsabilidades

- **Dirección**: asigna recursos y aprueba el plan.
- **Calidad**: elabora el plan y los POES, capacita y verifica.
- **Supervisores**: aseguran que se cumpla y se registre.
- **Funcionarios**: ejecutan las tareas según el procedimiento y registran.
- **Empresas tercerizadas** (si las hay): cumplen el plan y son supervisadas por la empresa.

## Limpieza tercerizada

Si un tercero realiza tareas de limpieza, la empresa sigue siendo **responsable** de la inocuidad: debe aprobar sus productos, capacitarlo en los POES y verificar su trabajo.`,
          example:
            "Un supermercado definió un plan de limpieza para su sector de fiambrería con frecuencias entre tareas para las cortadoras y diaria para las vitrinas. Al cruzar el plan con los registros, detectó que la limpieza profunda de la cortadora no se hacía los domingos por falta de personal, y ajustó los turnos.",
          caseStudy:
            "En un pequeño restaurante nadie sabe quién debe limpiar la campana de la cocina, y se limpia \"cuando alguien tiene tiempo\". Hay acumulación de grasa y riesgo de incendio. " +
            "Elabore la línea del plan de limpieza para la campana y sus filtros con todos los elementos de la tabla.",
          activity:
            "Revise el plan de limpieza de su área (o elabore uno) e identifique si cada tarea tiene método, frecuencia, responsable y verificación definidos.",
        },
      ],
      quiz: [
        { prompt: "¿Qué superficies requieren mayor frecuencia de limpieza y desinfección?", options: ["Las que no tocan alimentos", "Las de contacto con alimentos, especialmente de productos listos para consumir", "Las oficinas", "Ninguna"], correct: 1, explanation: "Tienen mayor riesgo de contaminar el producto." },
        { prompt: "Si los controles de limpieza fallan reiteradamente, conviene:", options: ["Ignorarlos", "Aumentar la frecuencia o mejorar el método", "Eliminar los controles", "Cambiar el registro"], correct: 1, explanation: "La verificación retroalimenta el plan." },
        { prompt: "Si la limpieza está tercerizada, la responsabilidad por la inocuidad:", options: ["Pasa totalmente al tercero", "Sigue siendo de la empresa, que debe capacitar y verificar", "Desaparece", "Es del cliente"], correct: 1, explanation: "La empresa responde por sus productos." },
        { prompt: "¿Qué es la limpieza continua?", options: ["Limpiar una vez al mes", "Limpiar mientras se trabaja, retirando derrames y restos de inmediato", "Una limpieza profunda anual", "Un tipo de producto"], correct: 1, explanation: "Evita acumulaciones." },
      ],
    },
    {
      title: "Registros y verificación",
      summary:
        "Los registros demuestran que la limpieza se realizó según el plan. La verificación confirma que fue eficaz, mediante inspección visual antes de iniciar la producción y, según el plan, " +
        "controles rápidos o análisis de laboratorio. Los desvíos se corrigen y se registran.",
      lessons: [
        {
          title: "¿Quedó realmente limpio?",
          minutes: 35,
          content: `## Registros de limpieza

Cada registro debe incluir, como mínimo:
- Área o equipo.
- Fecha y hora.
- Tarea realizada (según el POES).
- Producto utilizado y, si el procedimiento lo pide, la concentración verificada.
- Responsable que lo realizó.
- Verificación (quién y resultado).
- Desvíos y acciones correctivas.

Se completan **en el momento**, con datos reales, legibles y firmados (ver BM-001).

## Verificación previa al inicio de la producción

Antes de comenzar, un responsable verifica que:
- No haya **restos visibles** de suciedad, grasa ni producto.
- No queden **restos de productos químicos** ni utensilios de limpieza en el área.
- Los equipos estén **correctamente armados**.
- No haya **condensación** ni agua estancada sobre superficies de contacto.

Si algo no cumple, **no se inicia** la producción hasta corregirlo.

## Métodos de verificación

| Método | Qué indica |
|---|---|
| Inspección visual | Suciedad visible; primera barrera, siempre necesaria |
| Tiras o kits de concentración | Si la dilución del desinfectante es la correcta |
| Pruebas rápidas de superficie (por ejemplo, de materia orgánica) | Restos que no se ven, con resultado en minutos |
| Hisopados con análisis de laboratorio | Presencia de microorganismos indicadores o patógenos |
| Pruebas de alérgenos en superficie | Restos de alérgenos tras el cambio de producto |

Los métodos y su frecuencia los define el **plan de verificación** de la empresa.

## Acciones ante un desvío

1. **Corregir**: repetir la limpieza y desinfección.
2. **Verificar** nuevamente antes de usar el equipo.
3. **Evaluar** el producto elaborado en condiciones dudosas, según el procedimiento.
4. **Analizar la causa** si se repite (ver CA-005): método, producto, tiempo, capacitación.
5. **Registrar** todo.

## Mejora continua

Los resultados de la verificación se analizan periódicamente para ajustar el plan, los productos, las frecuencias o la capacitación.`,
          example:
            "Una planta de jugos incorporó pruebas rápidas de superficie en las llenadoras antes de cada arranque. En las primeras semanas, varias pruebas fallaron en las boquillas, una zona difícil de ver. Se cambió el procedimiento para desarmarlas en cada limpieza y los resultados se normalizaron.",
          caseStudy:
            "El supervisor del turno mañana encuentra la rebanadora con restos de fiambre del día anterior, aunque el registro de limpieza del turno noche indica \"limpieza completa\". La producción debe empezar en diez minutos. " +
            "Describa las acciones inmediatas y cómo abordaría la diferencia entre el registro y la realidad.",
          activity:
            "Realice una inspección visual previa al inicio en su área con los cuatro puntos de verificación y registre el resultado.",
        },
      ],
      quiz: [
        { prompt: "Si en la verificación previa se encuentran restos de suciedad:", options: ["Se inicia igual", "No se inicia la producción hasta limpiar y verificar nuevamente", "Se registra como conforme", "Se ignora"], correct: 1, explanation: "Protege la inocuidad del producto." },
        { prompt: "¿Qué indica una tira de concentración?", options: ["La temperatura", "Si la dilución del desinfectante es correcta", "La fecha de vencimiento", "El color del alimento"], correct: 1, explanation: "Verifica la preparación de la solución." },
        { prompt: "La inspección visual:", options: ["Es suficiente siempre", "Es la primera barrera, siempre necesaria, y puede complementarse con otros métodos", "No sirve", "Reemplaza los registros"], correct: 1, explanation: "Hay restos que no se ven." },
        { prompt: "Si un desvío de limpieza se repite, conviene:", options: ["Repetir la limpieza sin más", "Analizar la causa: método, producto, tiempo o capacitación", "Cambiar el registro", "Ignorarlo"], correct: 1, explanation: "Se busca la causa raíz." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 12,
    questions: [
      { prompt: "La desinfección es eficaz sobre superficies:", options: ["Sucias", "Previamente limpias", "Mojadas con grasa", "Con restos de alimentos"], correct: 1, explanation: "La suciedad neutraliza los desinfectantes." },
      { prompt: "Para eliminar grasas se usan habitualmente:", options: ["Productos alcalinos o desengrasantes", "Solo agua fría", "Perfumes", "Productos para vidrios"], correct: 0, explanation: "Según el tipo de suciedad." },
      { prompt: "Si se reduce la acción mecánica (no se frota):", options: ["La limpieza no cambia", "Hay que compensar con más tiempo, temperatura o producto", "Mejora la limpieza", "No importa"], correct: 1, explanation: "Los cuatro factores se compensan." },
      { prompt: "El enjuague después de la desinfección:", options: ["Siempre está prohibido", "Se realiza solo si la ficha técnica o el procedimiento lo exige", "Siempre es obligatorio", "Se hace con agua sucia"], correct: 1, explanation: "Depende del producto." },
      { prompt: "Los desagües se limpian:", options: ["Primero, con los utensilios de mesadas", "Al final, con utensilios exclusivos", "Nunca", "Con los paños de vajilla"], correct: 1, explanation: "Evita la contaminación cruzada." },
      { prompt: "¿Dónde se guardan los productos de limpieza?", options: ["Junto a los ingredientes", "En un lugar exclusivo, separado de alimentos y envases", "En botellas de agua", "En las mesadas"], correct: 1, explanation: "Evita contaminación química." },
      { prompt: "Preparar el desinfectante \"a ojo\":", options: ["Es una buena práctica", "Puede dejar residuos o ser ineficaz; se deben usar dosificadores", "Es más rápido y seguro", "Es obligatorio"], correct: 1, explanation: "La dilución debe ser exacta." },
      { prompt: "Un POES debe estar:", options: ["Escrito, disponible en el lugar de trabajo y su cumplimiento registrado", "Solo en la memoria del jefe", "Guardado bajo llave", "Solo en inglés"], correct: 0, explanation: "Es la base del saneamiento estandarizado." },
      { prompt: "La frecuencia de limpieza depende de:", options: ["El humor del supervisor", "El contacto con alimentos, el riesgo, el uso y los resultados de verificación", "Solo del día de la semana", "Nada"], correct: 1, explanation: "Se define con criterios de riesgo." },
      { prompt: "Si la limpieza está tercerizada:", options: ["La empresa no tiene responsabilidad", "La empresa debe aprobar productos, capacitar y verificar", "No se registra", "No se verifica"], correct: 1, explanation: "La responsabilidad es de la empresa." },
      { prompt: "Antes de iniciar la producción se verifica:", options: ["Solo el color de las paredes", "Ausencia de suciedad, de restos químicos y de utensilios de limpieza, y equipos armados", "La temperatura del comedor", "Nada"], correct: 1, explanation: "Es la verificación previa." },
      { prompt: "Un hisopado analizado en laboratorio sirve para:", options: ["Medir la temperatura", "Detectar microorganismos en superficies", "Diluir productos", "Perfumar"], correct: 1, explanation: "Es un método de verificación microbiológica." },
      { prompt: "Un registro de limpieza dice \"completa\" pero el equipo tiene restos. Primero se debe:", options: ["Producir igual", "Limpiar, desinfectar y verificar antes de usar, y luego analizar la diferencia", "Borrar el registro", "Culpar sin investigar"], correct: 1, explanation: "Primero se protege el producto." },
      { prompt: "Mezclar productos de limpieza:", options: ["Mejora el resultado", "Puede liberar gases tóxicos", "Ahorra dinero", "Es recomendable"], correct: 1, explanation: "Nunca se mezclan." },
    ],
  },
  resources: [
    { title: "Plantilla de POES", description: "Área o equipo, productos, diluciones, tiempos, pasos, frecuencia, responsable y verificación." },
    { title: "Plan de limpieza modelo", description: "Tabla con qué, cómo, cuándo, quién y verificación." },
    { title: "Registro de limpieza y verificación previa", description: "Con espacio para desvíos y acciones correctivas." },
    { title: "Afiche de seguridad con productos químicos", description: "No mezclar, dilución, protección personal y primeros auxilios." },
  ],
  references: [
    { title: "Principios Generales de Higiene de los Alimentos (CXC 1-1969, revisión vigente)", publisher: "Comisión del Codex Alimentarius — FAO/OMS", url: "https://www.fao.org/fao-who-codexalimentarius/es/" },
    { title: "Cinco claves para la inocuidad de los alimentos", publisher: "Organización Mundial de la Salud (OMS)", year: 2006 },
    { title: "Instituto Nacional de Alimentación y Nutrición (INAN) — normativa sanitaria de alimentos de Paraguay", publisher: "Ministerio de Salud Pública y Bienestar Social, Paraguay", url: "https://www.inan.gov.py/" },
    { title: "Reglamento Técnico Mercosur sobre las condiciones higiénico-sanitarias y de Buenas Prácticas de Elaboración (Res. GMC N.º 80/96)", publisher: "Mercosur — Grupo Mercado Común", year: 1996 },
  ],
};

export default course;
