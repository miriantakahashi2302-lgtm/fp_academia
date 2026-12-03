import type { Course } from "../types";
import { REGULATORY_DISCLAIMER } from "../catalog";

const course: Course = {
  code: "BM-002",
  academy: "BM",
  title: "Manipulación higiénica de alimentos",
  description:
    "Curso para manipuladores de alimentos de cocinas industriales, comedores, restaurantes, panaderías, supermercados y servicios de catering. " +
    "Enseña a prevenir enfermedades transmitidas por alimentos con lavado de manos correcto, higiene personal, separación de crudos y cocidos, temperaturas seguras y conservación adecuada.",
  audience: "Manipuladores de alimentos, cocineros, ayudantes de cocina, personal de comedores, reposición y atención en áreas de alimentos.",
  level: "basico",
  durationMinutes: 180,
  objectives: [
    "Explicar qué son las enfermedades transmitidas por alimentos y cómo se previenen.",
    "Aplicar correctamente el lavado de manos y las prácticas de higiene personal.",
    "Prevenir la contaminación cruzada en la recepción, preparación y servicio.",
    "Aplicar temperaturas y tiempos seguros en cocción, enfriamiento, recalentamiento y descongelación.",
    "Conservar y servir alimentos de forma segura.",
  ],
  prerequisites: ["Ninguno."],
  competencies: ["Higiene e inocuidad alimentaria", "Manipulación segura", "Disciplina operativa"],
  passingScore: 80,
  certificateValidityMonths: 12,
  isRegulatory: true,
  disclaimer: REGULATORY_DISCLAIMER +
    " En muchos países se exige un carné o habilitación sanitaria para manipuladores de alimentos, otorgado por la autoridad competente; este curso no lo reemplaza. Las temperaturas y tiempos mencionados son recomendaciones generales de la OMS; los valores exigibles son los de la normativa y los procedimientos de su establecimiento.",
  version: "1.0.0",
  updatedAt: "2026-12-03",
  modules: [
    {
      title: "Enfermedades transmitidas por alimentos y el rol del manipulador",
      summary:
        "Las enfermedades transmitidas por alimentos se producen al consumir alimentos o agua contaminados. Pueden ser leves o graves, especialmente en niños, embarazadas, adultos mayores " +
        "y personas con defensas bajas. El manipulador es clave para prevenirlas aplicando cinco claves simples de inocuidad.",
      lessons: [
        {
          title: "Cómo se enferma la gente por los alimentos",
          minutes: 30,
          content: `## Enfermedades transmitidas por alimentos (ETA)

Se producen al ingerir alimentos o agua que contienen **microorganismos** (bacterias, virus, parásitos), sus **toxinas** o **sustancias químicas** dañinas. Síntomas frecuentes: diarrea, vómitos, dolor abdominal, fiebre. Algunas pueden tener consecuencias graves.

## Grupos de mayor riesgo

- Niños pequeños.
- Mujeres embarazadas.
- Adultos mayores.
- Personas con enfermedades o defensas bajas.

En comedores de escuelas, hospitales o geriátricos, el cuidado debe ser **máximo**.

## Por qué se contaminan los alimentos

Las causas más frecuentes de brotes suelen relacionarse con:
- Manipuladores con **higiene deficiente** o enfermos.
- **Contaminación cruzada** entre crudos y cocidos.
- **Cocción insuficiente**.
- Alimentos mantenidos a **temperatura inadecuada** durante mucho tiempo.
- Materias primas o **agua** no seguras.

## Las cinco claves para la inocuidad de los alimentos (OMS)

1. **Mantenga la limpieza.**
2. **Separe alimentos crudos y cocinados.**
3. **Cocine completamente.**
4. **Mantenga los alimentos a temperaturas seguras.**
5. **Use agua y materias primas seguras.**

Este curso desarrolla cada una de ellas en la práctica diaria.

## El manipulador de alimentos

Es toda persona que, por su trabajo, está en contacto con alimentos, utensilios o superficies que tocan alimentos. Tiene una **responsabilidad directa** sobre la salud de quienes consumen lo que prepara o sirve.`,
          example:
            "En un comedor escolar, decenas de alumnos presentaron diarrea después del almuerzo. La investigación sanitaria vinculó el brote a un arroz cocido preparado la noche anterior y dejado a temperatura ambiente hasta el día siguiente. Al incorporar enfriamiento rápido y refrigeración, el comedor no volvió a tener casos.",
          activity:
            "Identifique en su lugar de trabajo qué grupos de riesgo consumen los alimentos que usted manipula y qué etapa del proceso le parece más riesgosa.",
        },
      ],
      quiz: [
        { prompt: "¿Qué es una ETA?", options: ["Un tipo de envase", "Una enfermedad causada por consumir alimentos o agua contaminados", "Una norma de etiquetado", "Un equipo de cocina"], correct: 1, explanation: "Enfermedad transmitida por alimentos." },
        { prompt: "¿Cuál de estos grupos tiene mayor riesgo frente a las ETA?", options: ["Adultos jóvenes sanos", "Niños pequeños, embarazadas y adultos mayores", "Deportistas", "Ninguno"], correct: 1, explanation: "Sus defensas son más vulnerables." },
        { prompt: "¿Cuál es una de las cinco claves de la OMS?", options: ["Cocine a medias para ahorrar gas", "Separe alimentos crudos y cocinados", "Guarde los alimentos cocidos a temperatura ambiente", "Use cualquier agua"], correct: 1, explanation: "Evita la contaminación cruzada." },
      ],
    },
    {
      title: "Lavado de manos e higiene personal",
      summary:
        "Las manos son el principal vehículo de contaminación. El lavado correcto en los momentos clave, la vestimenta limpia, el cabello cubierto, las uñas cortas, sin adornos " +
        "y la comunicación de síntomas de enfermedad protegen a los consumidores.",
      lessons: [
        {
          title: "Manos limpias salvan vidas",
          minutes: 35,
          content: `## Momentos clave para lavarse las manos

| Antes de… | Después de… |
|---|---|
| Comenzar a trabajar | Usar el baño |
| Manipular alimentos listos para consumir | Tocar alimentos crudos (carnes, pollo, huevos, verduras sin lavar) |
| Ponerse guantes | Tocar residuos o la basura |
| Volver a la tarea después de una pausa | Limpiar o usar productos químicos |
| | Toser, estornudar o sonarse la nariz |
| | Tocar el cabello, la cara, el teléfono o dinero |

## Técnica correcta

1. Mojar las manos con agua.
2. Aplicar jabón.
3. Frotar palmas, dorsos, entre los dedos, pulgares, yemas, uñas y muñecas, **al menos 20 segundos**.
4. Enjuagar bien.
5. Secar con toalla de papel descartable o secador.
6. Cerrar la canilla con la toalla, si no es de accionamiento automático o de pedal.

**El alcohol en gel no reemplaza** el lavado con agua y jabón cuando las manos están sucias o grasosas; puede usarse como complemento según el procedimiento.

## Higiene personal

- Baño diario y ropa de trabajo **limpia** cada jornada.
- **Cabello recogido y cubierto** completamente.
- **Uñas cortas**, limpias y sin esmalte.
- **Sin anillos, relojes, pulseras ni aros** durante el trabajo.
- No usar perfumes fuertes.
- Cubrir heridas con protección **impermeable** y, si es posible, de color visible; usar guante encima en manos.

## Guantes descartables

- **No reemplazan** el lavado de manos.
- Cambiarlos al cambiar de tarea, al romperse o ensuciarse, y después de tocar crudos.
- Un guante sucio contamina igual que una mano sucia.

## Salud

Informe al responsable si tiene **diarrea, vómitos, fiebre, ictericia** (color amarillento de piel u ojos), dolor de garganta con fiebre o heridas infectadas. No debe manipular alimentos hasta que el responsable lo autorice según el procedimiento.

## Hábitos prohibidos en el área

Comer, beber, fumar, mascar chicle, toser o estornudar sobre los alimentos, probar comida con los dedos o con el mismo cubierto sin lavarlo, usar el teléfono.`,
          example:
            "Una cadena de comidas rápidas colocó temporizadores de 20 segundos y afiches junto a los lavamanos, y el supervisor verifica el lavado al inicio de cada turno. Los análisis de superficies de las manos de los manipuladores mejoraron de forma notable en los controles siguientes.",
          caseStudy:
            "Una ayudante de cocina usa los mismos guantes durante toda la mañana: limpia pollo crudo, retira la basura y luego arma ensaladas. Dice que \"con guantes no hace falta lavarse las manos\". " +
            "Explique por qué esta práctica es peligrosa y cuál sería la secuencia correcta.",
          activity:
            "Durante un turno, anote cuántas veces se lavó las manos y en qué momentos. Compare con la tabla de momentos clave.",
        },
      ],
      quiz: [
        { prompt: "¿Cuánto tiempo, como mínimo, se recomienda frotar las manos con jabón?", options: ["3 segundos", "Al menos 20 segundos", "5 minutos", "No importa"], correct: 1, explanation: "Permite remover suciedad y microorganismos." },
        { prompt: "El alcohol en gel:", options: ["Reemplaza siempre el lavado", "No reemplaza el lavado con agua y jabón cuando las manos están sucias", "Es obligatorio en lugar del jabón", "No sirve nunca"], correct: 1, explanation: "Es un complemento." },
        { prompt: "Los guantes descartables deben cambiarse:", options: ["Una vez por día", "Al cambiar de tarea, al romperse o ensuciarse, y después de tocar crudos", "Nunca", "Solo si el cliente lo pide"], correct: 1, explanation: "Un guante sucio contamina." },
        { prompt: "Un manipulador con ictericia o diarrea debe:", options: ["Seguir trabajando con cuidado", "Informar y no manipular alimentos hasta ser autorizado", "Usar doble guante", "Trabajar solo en caja"], correct: 1, explanation: "Puede transmitir enfermedades." },
      ],
    },
    {
      title: "Contaminación cruzada",
      summary:
        "La contaminación cruzada ocurre cuando microorganismos u otros peligros pasan de un alimento crudo, una superficie, un utensilio o una persona a un alimento listo para consumir. " +
        "Se previene separando, usando utensilios diferenciados y limpiando y desinfectando entre tareas.",
      lessons: [
        {
          title: "Separar para proteger",
          minutes: 35,
          content: `## Cómo ocurre

| Vía | Ejemplo |
|---|---|
| Directa | Jugo de carne cruda que gotea sobre un postre en la heladera |
| Por utensilios | Usar la misma tabla y cuchillo para pollo crudo y para pan |
| Por superficies | Mesada sin desinfectar después de trabajar crudos |
| Por las manos | Tocar huevos crudos y luego armar sándwiches |
| Por paños | Usar el mismo trapo para todo durante el día |

## Separar en el almacenamiento

En la heladera o cámara, de **arriba hacia abajo**:
1. Alimentos **listos para consumir** y cocidos (arriba).
2. Verduras y frutas lavadas.
3. Pescados y carnes rojas crudos.
4. **Pollo y aves crudas** (abajo de todo).

Siempre en recipientes **tapados** e identificados. Nunca crudos encima de cocidos.

## Separar en la preparación

- **Tablas y cuchillos diferenciados**, por ejemplo con códigos de color según el procedimiento (crudos de carne, aves, pescado, verduras, cocidos, panificados).
- Si no hay áreas separadas, trabajar **primero** los alimentos listos para consumir y **después** los crudos, y limpiar y desinfectar entre una tarea y otra.
- **Lavar** frutas y verduras con agua potable y desinfectarlas según el procedimiento cuando se consumen crudas.
- **No lavar** el pollo crudo bajo el chorro de agua: salpica microorganismos a su alrededor.

## Paños y esponjas

Preferir **papel descartable**. Si se usan paños, que sean de uso exclusivo por tarea, cambiarlos con frecuencia y lavarlos y desinfectarlos según el procedimiento.

## En el servicio

- Usar **pinzas, cucharones o guantes** para servir; no tocar con las manos los alimentos listos.
- No volver a servir alimentos que estuvieron en la mesa del consumidor.
- Proteger las preparaciones expuestas con tapas o protectores.`,
          example:
            "En un restaurante se implementaron tablas de colores y se reorganizó la heladera según la regla de arriba hacia abajo. En la inspección sanitaria siguiente, el establecimiento no tuvo observaciones en contaminación cruzada, cuando antes había recibido dos.",
          caseStudy:
            "En una heladera de cocina se encuentra: pollo crudo descongelándose en un plato sin tapa en el estante superior, una torta de crema en el medio y verduras sin lavar abajo. " +
            "Identifique los riesgos y reorganice la heladera explicando el orden correcto.",
          activity:
            "Revise la heladera o cámara de su lugar de trabajo y verifique que el orden y las tapas respeten la regla de arriba hacia abajo.",
        },
      ],
      quiz: [
        { prompt: "¿Dónde se guarda el pollo crudo en la heladera?", options: ["Arriba de todo", "Abajo de todo, tapado", "Junto a los postres", "Fuera de la heladera"], correct: 1, explanation: "Evita que gotee sobre otros alimentos." },
        { prompt: "¿Por qué no se recomienda lavar el pollo crudo bajo el chorro?", options: ["Porque se pierde sabor", "Porque salpica microorganismos alrededor", "Porque gasta agua", "Porque cambia el color"], correct: 1, explanation: "Aumenta la contaminación cruzada." },
        { prompt: "Si no hay áreas separadas, conviene preparar primero:", options: ["Los crudos", "Los alimentos listos para consumir, y luego los crudos con limpieza entre tareas", "Cualquiera", "Todo junto"], correct: 1, explanation: "Reduce el riesgo de contaminar lo listo para consumir." },
        { prompt: "Para servir alimentos listos para consumir se deben usar:", options: ["Las manos limpias sin más", "Pinzas, cucharones o guantes", "Un trapo", "Cualquier utensilio sucio"], correct: 1, explanation: "Evita contacto directo." },
      ],
    },
    {
      title: "Temperaturas seguras",
      summary:
        "Los microorganismos se multiplican rápidamente a temperaturas intermedias. Cocinar completamente, mantener lo caliente bien caliente y lo frío bien frío, enfriar rápido, " +
        "recalentar a fondo y descongelar de forma segura son prácticas esenciales; el termómetro es la herramienta del manipulador.",
      lessons: [
        {
          title: "Frío, calor y el termómetro",
          minutes: 40,
          content: `## La zona de peligro

Entre aproximadamente **5 °C y 60 °C** muchas bacterias se multiplican rápidamente. La OMS recomienda en términos generales:

- **No dejar** alimentos cocinados a temperatura ambiente **más de 2 horas**.
- **Refrigerar** rápidamente los alimentos cocinados y perecederos (preferentemente **por debajo de 5 °C**).
- **Mantener calientes** las comidas (**por encima de 60 °C**) hasta servirlas.
- **No guardar** alimentos durante mucho tiempo, aunque estén en la heladera.
- **No descongelar** a temperatura ambiente.

Los valores exactos exigibles los establece la normativa y el procedimiento de su establecimiento.

## Cocción completa

- Cocinar completamente, en especial **carnes, aves, huevos y pescados**.
- La OMS menciona alcanzar **70 °C** en el centro del alimento como referencia general.
- Las **carnes picadas** y el **pollo** no deben quedar rosados en el centro; los jugos deben salir claros.
- Usar **termómetro de pinchar** limpio y desinfectado, midiendo en la parte más gruesa.

## Mantenimiento en caliente y en frío

- Baños María, mesas calientes y vitrinas refrigeradas **mantienen** la temperatura: **no** sirven para calentar o enfriar.
- Controlar y **registrar** la temperatura según el procedimiento.

## Enfriamiento

Un error frecuente es dejar enfriar las preparaciones a temperatura ambiente durante horas.
- Dividir en **porciones pequeñas** o recipientes poco profundos.
- Usar baño de agua con hielo o abatidor de temperatura si hay.
- Refrigerar lo antes posible.

## Recalentamiento

Recalentar **a fondo** hasta que esté bien caliente en todo el alimento (la OMS menciona 70 °C como referencia) y **una sola vez**. No mezclar comida recalentada con comida nueva.

## Descongelación segura

- En la **heladera**, con tiempo suficiente.
- En el **microondas**, si se cocina inmediatamente.
- Bajo **agua fría corriente**, en envase cerrado, si el procedimiento lo permite.
- **Nunca** a temperatura ambiente sobre la mesada.
- **No volver a congelar** un alimento descongelado sin cocinarlo antes.

## Calibración del termómetro

Verificarlo periódicamente según el procedimiento (por ejemplo, con agua con hielo). Un termómetro mal calibrado da una falsa seguridad.`,
          example:
            "Un servicio de catering enfriaba ollas de guiso enteras dentro de la cámara, que tardaban toda la noche en enfriarse. Al dividirlas en bandejas poco profundas y usar baño de hielo antes de refrigerar, las preparaciones alcanzaban la temperatura de refrigeración en un tiempo mucho menor.",
          caseStudy:
            "En una cocina, se descongela carne sobre la mesada desde la noche anterior; el arroz sobrante del almuerzo queda en la olla hasta el día siguiente; y la sopa se mantiene en el baño María a una temperatura tibia que nadie controla. " +
            "Identifique los tres errores y describa la práctica correcta para cada uno.",
          activity:
            "Si su lugar de trabajo tiene termómetro, mida la temperatura de una preparación caliente, una refrigerada y la de la heladera, y compárelas con el procedimiento.",
        },
      ],
      quiz: [
        { prompt: "¿Cuál es la llamada zona de peligro de temperatura?", options: ["Bajo cero", "Aproximadamente entre 5 °C y 60 °C", "Por encima de 100 °C", "Solo a 37 °C"], correct: 1, explanation: "Allí muchas bacterias se multiplican rápido." },
        { prompt: "¿Cómo se debe descongelar la carne?", options: ["Sobre la mesada toda la noche", "En la heladera con tiempo suficiente", "Al sol", "En agua caliente sin envase"], correct: 1, explanation: "La heladera mantiene la temperatura segura." },
        { prompt: "El baño María sirve para:", options: ["Recalentar alimentos fríos", "Mantener caliente lo que ya está caliente", "Enfriar", "Descongelar"], correct: 1, explanation: "No es un equipo de cocción." },
        { prompt: "Para enfriar rápidamente una preparación conviene:", options: ["Dejarla en la olla grande a temperatura ambiente", "Dividirla en recipientes poco profundos y refrigerarla pronto", "Taparla con un paño", "Esperar al día siguiente"], correct: 1, explanation: "Acelera el enfriamiento." },
      ],
    },
    {
      title: "Conservación y buenas prácticas en el servicio",
      summary:
        "La conservación segura incluye recepción controlada, almacenamiento identificado con fechas, rotación por vencimiento, uso de agua y materias primas seguras, y limpieza permanente. " +
        "En el servicio, se protegen los alimentos y se evita reutilizar lo que estuvo expuesto al consumidor.",
      lessons: [
        {
          title: "Guardar, rotar y servir con seguridad",
          minutes: 40,
          content: `## Materias primas y agua seguras

- Comprar a **proveedores habilitados** y confiables.
- Verificar **fechas de vencimiento**, envases íntegros y temperatura de los productos refrigerados al recibirlos.
- Rechazar latas abolladas o hinchadas, envases rotos, productos con olor, color o textura anormales.
- Usar **agua potable** para preparar alimentos, hacer hielo y lavar.

## Identificación y fechas

Toda preparación guardada debe estar **tapada** e **identificada**: nombre, **fecha de elaboración** y, si el procedimiento lo indica, fecha límite de uso. Si no se sabe cuándo se preparó, **no se usa**.

## Rotación

- **PEPS / FIFO**: primero en entrar, primero en salir.
- **FEFO**: primero en vencer, primero en salir.
- Ubicar lo más nuevo **detrás** y lo más antiguo **adelante**.
- Revisar vencimientos diariamente.

## Productos secos

En lugar fresco, seco y ventilado, **separados del piso** y de las paredes, en envases cerrados, lejos de productos químicos.

## Limpieza permanente

- "Limpiar mientras se trabaja": superficies y utensilios limpios entre tareas.
- Limpieza y desinfección al cierre según el plan (ver BM-003).
- Residuos en recipientes con tapa, retirados con frecuencia.

## En el servicio

- **Proteger** las preparaciones expuestas (vitrinas, tapas, protectores contra estornudos).
- Servir con **utensilios**, no con las manos.
- **No reutilizar** alimentos que estuvieron en la mesa del consumidor, aunque parezcan intactos.
- Mantener la vajilla y los cubiertos **limpios** y tomarlos por el mango.
- Informar sobre **alérgenos** cuando el consumidor lo pregunte (ver BM-006).

## Si sospecha un problema

Si un alimento tiene olor, aspecto o temperatura dudosos: **ante la duda, no lo use**, sepárelo e informe al responsable.`,
          example:
            "Un comedor empresarial empezó a etiquetar cada preparación con nombre y fecha, y a revisar la heladera cada mañana con una lista. En el primer mes descartó preparaciones sin identificar que antes se usaban \"por si acaso\", y desaparecieron los reclamos por malestar estomacal.",
          caseStudy:
            "Al terminar el servicio de un buffet, un cocinero propone guardar en la heladera las preparaciones que sobraron en las bandejas expuestas, mezclándolas con preparaciones nuevas para el día siguiente. " +
            "Analice los riesgos y describa qué debería hacerse con esos alimentos según las buenas prácticas.",
          activity:
            "Revise cinco preparaciones o productos almacenados en su lugar de trabajo y verifique que estén tapados, identificados con fecha y ubicados según la rotación.",
        },
      ],
      quiz: [
        { prompt: "Una preparación guardada sin identificación de fecha:", options: ["Se usa igual", "No se usa si no se sabe cuándo se preparó", "Se recalienta dos veces", "Se congela"], correct: 1, explanation: "Ante la duda, no se usa." },
        { prompt: "Una lata hinchada debe:", options: ["Usarse rápido", "Rechazarse o descartarse según el procedimiento", "Guardarse adelante", "Abrirse para revisar"], correct: 1, explanation: "Puede indicar contaminación peligrosa." },
        { prompt: "Los alimentos que estuvieron en la mesa del consumidor:", options: ["Se reutilizan si parecen intactos", "No se reutilizan", "Se mezclan con los nuevos", "Se congelan"], correct: 1, explanation: "Pueden estar contaminados." },
        { prompt: "El hielo para bebidas se prepara con:", options: ["Cualquier agua", "Agua potable", "Agua de lluvia", "Agua del grifo de la mesada sin control"], correct: 1, explanation: "El hielo también es un alimento." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 12,
    questions: [
      { prompt: "¿Cuál es una causa frecuente de brotes de ETA?", options: ["Alimentos bien cocidos", "Alimentos mantenidos a temperatura inadecuada", "Lavado de manos correcto", "Uso de agua potable"], correct: 1, explanation: "La temperatura inadecuada permite la multiplicación bacteriana." },
      { prompt: "Antes de armar sándwiches después de manipular huevos crudos, debe:", options: ["Seguir sin más", "Lavarse las manos", "Limpiarse en el delantal", "Ponerse un guante encima de la mano sucia"], correct: 1, explanation: "Evita la contaminación cruzada." },
      { prompt: "Las uñas del manipulador deben estar:", options: ["Largas y pintadas", "Cortas, limpias y sin esmalte", "Con uñas postizas", "No importa"], correct: 1, explanation: "Evita acumulación de suciedad y caída al alimento." },
      { prompt: "En la heladera, los alimentos listos para consumir van:", options: ["Abajo de todo", "En los estantes superiores", "Junto al pollo crudo", "En el piso"], correct: 1, explanation: "Arriba, para que nada gotee sobre ellos." },
      { prompt: "Usar tablas de colores diferenciadas sirve para:", options: ["Decorar", "Evitar la contaminación cruzada entre tipos de alimentos", "Ahorrar detergente", "Cortar más rápido"], correct: 1, explanation: "Cada tipo de alimento tiene su tabla." },
      { prompt: "Según la OMS, como referencia general, los alimentos cocinados deben alcanzar en su centro:", options: ["40 °C", "70 °C", "20 °C", "0 °C"], correct: 1, explanation: "Los valores exigibles los define la normativa local." },
      { prompt: "Las comidas calientes deben mantenerse, como referencia general:", options: ["Por encima de 60 °C", "A temperatura ambiente", "Entre 20 y 30 °C", "Tibias"], correct: 0, explanation: "Fuera de la zona de peligro." },
      { prompt: "Un alimento descongelado:", options: ["Puede volver a congelarse sin cocinar", "No debe volver a congelarse sin cocinarlo antes", "Se deja a temperatura ambiente", "Se guarda arriba de los cocidos sin tapar"], correct: 1, explanation: "El recongelado aumenta los riesgos." },
      { prompt: "El recalentamiento de una comida debe hacerse:", options: ["Varias veces", "A fondo y una sola vez", "A medias", "Mezclando con comida nueva"], correct: 1, explanation: "Reduce riesgos de multiplicación bacteriana." },
      { prompt: "¿Qué significa FEFO?", options: ["Primero en vencer, primero en salir", "Primero en entrar, último en salir", "Fecha de elaboración fija", "Un tipo de termómetro"], correct: 0, explanation: "Prioriza lo que vence antes." },
      { prompt: "Ante un alimento con olor o aspecto dudoso:", options: ["Probarlo", "No usarlo, separarlo e informar", "Servirlo con salsa", "Recalentarlo"], correct: 1, explanation: "Ante la duda, no se usa." },
      { prompt: "Los guantes descartables:", options: ["Reemplazan el lavado de manos", "No reemplazan el lavado de manos y se cambian al cambiar de tarea", "Se usan todo el día", "Se lavan y reutilizan"], correct: 1, explanation: "Un guante sucio contamina." },
      { prompt: "Un manipulador con fiebre y vómitos debe:", options: ["Seguir trabajando", "Informar y no manipular alimentos hasta ser autorizado", "Usar barbijo y seguir", "Trabajar en el depósito de alimentos"], correct: 1, explanation: "Puede contaminar los alimentos." },
      { prompt: "El termómetro de pinchar debe:", options: ["Usarse sin limpiar", "Estar limpio, desinfectado y verificado periódicamente", "Guardarse con los crudos", "No usarse"], correct: 1, explanation: "Evita contaminación y mediciones erróneas." },
    ],
  },
  resources: [
    { title: "Afiche de las cinco claves para la inocuidad de los alimentos", description: "Resumen para colocar en cocinas y comedores." },
    { title: "Guía de orden de la heladera", description: "De arriba hacia abajo, con ejemplos." },
    { title: "Planilla de control de temperaturas", description: "Cocción, mantenimiento, enfriamiento, recalentamiento y equipos." },
    { title: "Etiquetas de identificación de preparaciones", description: "Nombre, fecha de elaboración y fecha límite de uso." },
  ],
  references: [
    { title: "Cinco claves para la inocuidad de los alimentos", publisher: "Organización Mundial de la Salud (OMS)", year: 2006 },
    { title: "Principios Generales de Higiene de los Alimentos (CXC 1-1969, revisión vigente)", publisher: "Comisión del Codex Alimentarius — FAO/OMS", url: "https://www.fao.org/fao-who-codexalimentarius/es/" },
    { title: "Instituto Nacional de Alimentación y Nutrición (INAN) — normativa sanitaria de alimentos de Paraguay", publisher: "Ministerio de Salud Pública y Bienestar Social, Paraguay", url: "https://www.inan.gov.py/" },
  ],
};

export default course;
