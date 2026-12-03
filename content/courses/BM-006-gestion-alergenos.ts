import type { Course } from "../types";
import { REGULATORY_DISCLAIMER } from "../catalog";

const course: Course = {
  code: "BM-006",
  academy: "BM",
  title: "Gestión de alérgenos alimentarios",
  description:
    "Curso sobre la gestión de alérgenos en la elaboración y el servicio de alimentos: qué son las alergias alimentarias, cuáles son los alérgenos principales, cómo identificarlos en materias primas y recetas, " +
    "cómo prevenir la contaminación cruzada, cómo declararlos en el rotulado y la atención al público, y cómo actuar ante un incidente.",
  audience: "Personal de producción, compras, depósito, calidad, rotulado, cocina, atención al público y ventas de empresas que elaboran, fraccionan, sirven o comercializan alimentos.",
  level: "intermedio",
  durationMinutes: 170,
  objectives: [
    "Explicar qué es una alergia alimentaria, en qué se diferencia de una intolerancia y por qué puede ser grave.",
    "Reconocer los alérgenos alimentarios principales y dónde pueden estar \"ocultos\".",
    "Identificar los alérgenos de materias primas y productos mediante fichas técnicas y una matriz de alérgenos.",
    "Aplicar medidas para prevenir la contaminación cruzada con alérgenos en almacenamiento, producción y servicio.",
    "Verificar que el rotulado y la información al consumidor declaren correctamente los alérgenos.",
    "Actuar correctamente ante un error de rotulado, un reclamo o una reacción alérgica.",
  ],
  prerequisites: ["BM-001 Buenas Prácticas de Manufactura.", "Recomendado: BM-003 Limpieza y desinfección y BM-005 Trazabilidad."],
  competencies: ["Inocuidad alimentaria", "Control de alérgenos", "Rotulado", "Atención responsable al consumidor"],
  passingScore: 80,
  certificateValidityMonths: 24,
  isRegulatory: true,
  disclaimer: REGULATORY_DISCLAIMER +
    " La lista oficial de alérgenos de declaración obligatoria, la forma de declararlos y el uso de advertencias precautorias (por ejemplo, \"puede contener\") dependen de la normativa de rotulado de cada país o región. " +
    "El temario original de este curso estaba incompleto; los módulos fueron propuestos por el equipo editorial y deben validarse con un especialista.",
  version: "1.0.0",
  updatedAt: "2026-12-03",
  modules: [
    {
      title: "Alergias alimentarias y alérgenos principales",
      summary:
        "Una alergia alimentaria es una reacción del sistema inmunitario frente a una proteína de un alimento, que puede ser grave incluso con cantidades muy pequeñas. A diferencia de las intolerancias, " +
        "puede provocar anafilaxia. Un grupo de alimentos concentra la mayoría de las reacciones y suele ser de declaración obligatoria.",
      lessons: [
        {
          title: "Por qué una traza puede ser peligrosa",
          minutes: 35,
          content: `## Alergia, intolerancia y enfermedad celíaca

| Condición | Qué ocurre | Ejemplo |
|---|---|---|
| **Alergia alimentaria** | El sistema inmunitario reacciona contra una proteína del alimento. Puede ser grave y rápida, incluso con **cantidades muy pequeñas** | Alergia al maní, a la leche, al huevo |
| **Intolerancia** | Dificultad para digerir un componente; generalmente no involucra al sistema inmunitario y no pone en riesgo la vida | Intolerancia a la lactosa |
| **Enfermedad celíaca** | Enfermedad autoinmune desencadenada por el gluten; requiere dieta estricta de por vida | Consumo de trigo, avena, cebada o centeno con gluten |

## Síntomas de una reacción alérgica

- Picazón, ronchas, hinchazón de labios, lengua o cara.
- Vómitos, dolor abdominal, diarrea.
- Dificultad para respirar, tos, ronquera.
- Mareo, caída de la presión, pérdida de conocimiento.

La **anafilaxia** es una reacción grave y rápida que afecta varios órganos y **puede causar la muerte** si no se trata de inmediato.

## Alérgenos principales

Organismos internacionales como el **Codex Alimentarius** y las normativas de muchos países establecen listas de alimentos que causan la mayoría de las reacciones y deben declararse. Entre los más reconocidos:

- **Cereales que contienen gluten** (trigo, centeno, cebada, avena y sus híbridos).
- **Crustáceos** y sus productos.
- **Huevos** y sus productos.
- **Pescado** y sus productos.
- **Maní** (cacahuate).
- **Soja**.
- **Leche** y sus productos (incluida la lactosa en algunas normativas).
- **Frutos secos de cáscara** (almendras, avellanas, nueces, castañas de cajú, pistachos, entre otros).
- **Sésamo**.
- **Sulfitos** por encima de cierta concentración.

Algunas normativas incluyen además otros (por ejemplo, moluscos, mostaza, apio, altramuz). **La lista exigible es la de la normativa de su país o del país de destino del producto.**

## No hay cura: solo evitar

Para una persona alérgica, la única protección es **no consumir** el alérgeno. Por eso depende de que la empresa **informe correctamente** y **evite la contaminación cruzada**.`,
          example:
            "Una niña con alergia a la leche tuvo una reacción grave después de comer un pan que, según la etiqueta, no contenía lácteos. La investigación mostró que el pan se elaboraba en la misma amasadora que un producto con leche, sin limpieza adecuada entre ambos. El caso derivó en un retiro del producto y en cambios en la secuencia de producción.",
          activity:
            "Revise las etiquetas de cinco productos (de su empresa o comprados) e identifique qué alérgenos declaran y cómo están presentados.",
        },
      ],
      quiz: [
        { prompt: "¿Qué diferencia a una alergia de una intolerancia?", options: ["Son lo mismo", "La alergia involucra al sistema inmunitario y puede ser grave aun con cantidades mínimas", "La intolerancia siempre es mortal", "La alergia solo causa molestias leves"], correct: 1, explanation: "Por eso las trazas importan." },
        { prompt: "¿Qué es la anafilaxia?", options: ["Una dieta", "Una reacción alérgica grave y rápida que puede causar la muerte", "Un tipo de intolerancia", "Un aditivo"], correct: 1, explanation: "Requiere atención inmediata." },
        { prompt: "¿Cuál de estos es un alérgeno principal ampliamente reconocido?", options: ["Arroz", "Maní", "Sal", "Azúcar"], correct: 1, explanation: "Integra las listas del Codex y de muchos países." },
        { prompt: "¿Qué lista de alérgenos debe cumplir una empresa?", options: ["Cualquier lista de Internet", "La de la normativa de su país o del país de destino", "La que elija ventas", "Ninguna"], correct: 1, explanation: "Las listas varían entre países." },
      ],
    },
    {
      title: "Identificación de alérgenos",
      summary:
        "Para controlar los alérgenos hay que saber dónde están: en materias primas, ingredientes compuestos, aditivos, coadyuvantes y productos en proceso. Las fichas técnicas de proveedores " +
        "y una matriz de alérgenos por materia prima, receta y línea son las herramientas básicas, y deben actualizarse ante cualquier cambio.",
      lessons: [
        {
          title: "Saber qué hay en cada producto",
          minutes: 35,
          content: `## Dónde están los alérgenos

- En **ingredientes evidentes**: harina de trigo, leche, huevo, maní.
- En **ingredientes compuestos**: salsas, rellenos, chocolates, premezclas, condimentos.
- En **derivados** con otros nombres: caseína y suero (leche), albúmina (huevo), lecitina de soja, almidones de trigo, gluten.
- En **aditivos y coadyuvantes** de elaboración, aromas, antiaglutinantes.
- En **materiales de proceso**: aceites de fritura compartidos, desmoldantes, harina para espolvorear.

## Información de los proveedores

- Solicitar a cada proveedor la **ficha técnica** con la declaración de alérgenos, incluida la posible **presencia por contaminación cruzada** en su planta.
- Pedir que **avisen cualquier cambio** de formulación, origen o planta.
- Verificar en la **recepción** que el producto y la etiqueta coincidan con lo aprobado.
- No aceptar **sustituciones** de materias primas sin evaluar sus alérgenos.

## Matriz de alérgenos

Tabla que relaciona cada **materia prima** y cada **producto** con los alérgenos que contiene o puede contener.

| Materia prima / producto | Gluten | Leche | Huevo | Soja | Maní | Frutos secos | Sésamo | … |
|---|---|---|---|---|---|---|---|---|
| Harina de trigo | ✔ | | | | | | | |
| Chocolate cobertura | | ✔ | | ✔ | | Puede contener | | |
| Galleta de vainilla (receta) | ✔ | ✔ | ✔ | ✔ | | Puede contener | | |

La matriz se usa para:
- Planificar la **producción** y las secuencias.
- Elaborar el **rotulado**.
- Responder **consultas** de clientes y consumidores.

## Mantener la información actualizada

Revisar la matriz ante **nuevos productos, cambios de receta, nuevos proveedores** o cambios informados por ellos. Un dato desactualizado puede terminar en un rotulado incorrecto.

## Identificación en el depósito

Identificar visualmente las materias primas con alérgenos (por ejemplo, etiquetas o colores según el procedimiento) y almacenarlas de forma **separada** y **cerrada**.`,
          example:
            "Una fábrica de alfajores cambió de proveedor de dulce de leche. El nuevo producto contenía almidón de trigo, que el anterior no tenía. Como la matriz se actualizó en la aprobación del proveedor, la etiqueta se modificó antes del primer lote y se evitó un producto con gluten no declarado.",
          caseStudy:
            "En una cocina de comedor, el proveedor reemplazó sin aviso el caldo en polvo habitual por otra marca. Nadie revisó la etiqueta y el nuevo caldo contiene apio y trigo. El menú del día está rotulado para personas celíacas. " +
            "Identifique las fallas en la gestión de alérgenos y proponga los controles que habrían evitado el problema.",
          activity:
            "Elabore una matriz de alérgenos para tres productos o recetas que conozca, con sus materias primas.",
        },
      ],
      quiz: [
        { prompt: "La caseína y el suero son derivados de:", options: ["Huevo", "Leche", "Trigo", "Soja"], correct: 1, explanation: "Son proteínas de la leche." },
        { prompt: "¿Qué debe solicitarse a cada proveedor?", options: ["Solo el precio", "La ficha técnica con la declaración de alérgenos y aviso de cambios", "Fotos del producto", "Nada"], correct: 1, explanation: "Es la base de la identificación." },
        { prompt: "La matriz de alérgenos sirve para:", options: ["Calcular sueldos", "Planificar la producción, elaborar el rotulado y responder consultas", "Decorar la planta", "Elegir colores"], correct: 1, explanation: "Concentra la información de alérgenos." },
        { prompt: "Un cambio de proveedor de un ingrediente compuesto exige:", options: ["Nada", "Revisar sus alérgenos y actualizar la matriz y el rotulado si corresponde", "Solo cambiar el precio", "Usarlo sin revisar"], correct: 1, explanation: "Puede introducir alérgenos nuevos." },
      ],
    },
    {
      title: "Prevención de la contaminación cruzada",
      summary:
        "La contaminación cruzada con alérgenos ocurre cuando un alérgeno pasa a un producto que no debería contenerlo. Se previene con separación en el almacenamiento, planificación de secuencias, " +
        "equipos y utensilios dedicados o limpieza validada entre productos, control de reprocesos y prácticas del personal.",
      lessons: [
        {
          title: "Que el alérgeno no llegue donde no debe",
          minutes: 40,
          content: `## Vías de contaminación cruzada con alérgenos

- **Equipos compartidos** sin limpieza adecuada entre productos.
- **Polvo y aerosoles**: harinas, leche en polvo, frutos secos molidos que se dispersan en el aire.
- **Utensilios, paños y recipientes** compartidos.
- **Manos y ropa** del personal.
- **Reprocesos** que se incorporan a productos sin ese alérgeno.
- **Almacenamiento**: envases abiertos o derrames sobre otros productos.
- **Aceites de fritura** compartidos.

## Medidas de control

**Almacenamiento**
- Separar las materias primas con alérgenos, en recipientes **cerrados** e **identificados**.
- Ubicarlas **debajo** de las que no los contienen, para evitar derrames sobre ellas.

**Planificación de la producción**
- **Secuenciar**: elaborar primero los productos **sin** alérgenos y después los que los contienen.
- Agrupar productos con los mismos alérgenos.
- Si es posible, **líneas, equipos o turnos dedicados** para alérgenos de alto riesgo.

**Limpieza entre productos**
- Limpieza **completa** del equipo al pasar de un producto con alérgeno a uno sin él, siguiendo un procedimiento **validado** (que demuestra que elimina el alérgeno).
- Desarmar las piezas donde se acumula producto.
- **Verificar** antes de reiniciar: inspección visual y, según el plan, **pruebas de alérgenos en superficie**.
- Registrar la limpieza y la liberación de la línea.

**Utensilios y personal**
- Utensilios **identificados** (por ejemplo, de color) para productos con alérgenos.
- Cambio de delantal o guantes y lavado de manos al pasar de un producto con alérgenos a uno sin ellos.

**Reprocesos**
- Usar reprocesos solo en productos **con los mismos alérgenos**.
- Registrar su origen y destino (ver BM-005).

## En cocinas y servicios de comida

- Preparar los platos para personas alérgicas **primero**, con utensilios y superficies limpios.
- No freír en aceite usado para productos con alérgenos.
- Separar y **tapar** el plato preparado, identificarlo y entregarlo **directamente** a quien lo pidió.`,
          example:
            "Una planta de cereales para desayuno producía una variedad con maní y otras sin maní en la misma línea. Implementó una secuencia semanal (las variedades sin maní al inicio de la semana), una limpieza validada con pruebas de superficie para maní antes de liberar la línea, y dejó de usar reprocesos mixtos. Las pruebas de producto terminado sin maní se mantuvieron negativas.",
          caseStudy:
            "En una fábrica de helados se elabora primero el sabor avellana y luego el de vainilla (sin frutos secos), con un enjuague rápido de la máquina entre ambos por falta de tiempo. Los restos de helado de avellana se reprocesan en el de vainilla. " +
            "Identifique los riesgos y proponga un plan de control para esta secuencia.",
          activity:
            "Revise la planificación de producción (o el orden de preparación en cocina) de un día típico y proponga una secuencia que reduzca el riesgo de contaminación cruzada con alérgenos.",
        },
      ],
      quiz: [
        { prompt: "La secuencia de producción recomendada es:", options: ["Primero los productos con alérgenos", "Primero los productos sin alérgenos y luego los que los contienen", "Al azar", "No importa"], correct: 1, explanation: "Reduce el riesgo de arrastre." },
        { prompt: "Una limpieza validada entre productos es aquella que:", options: ["Se hace rápido", "Demostró que elimina el alérgeno", "Usa más agua", "Se registra después de la semana"], correct: 1, explanation: "Hay evidencia de su eficacia." },
        { prompt: "Los reprocesos con un alérgeno pueden usarse en:", options: ["Cualquier producto", "Productos que contienen el mismo alérgeno", "Productos para alérgicos", "Ningún caso"], correct: 1, explanation: "Evita introducir alérgenos no declarados." },
        { prompt: "En una cocina, el plato para una persona alérgica conviene prepararlo:", options: ["Al final con los mismos utensilios", "Primero, con utensilios y superficies limpios, identificado y entregado directamente", "Junto a los demás", "En el mismo aceite de fritura"], correct: 1, explanation: "Minimiza el contacto con alérgenos." },
      ],
    },
    {
      title: "Rotulado y comunicación al consumidor",
      summary:
        "La información sobre alérgenos debe ser correcta y estar disponible: en la etiqueta de los productos envasados según la normativa, y en la atención al público para productos sin envasar o servidos. " +
        "Los errores de etiqueta son una causa frecuente de retiros. Las advertencias precautorias deben usarse solo tras evaluar el riesgo.",
      lessons: [
        {
          title: "Informar bien para proteger",
          minutes: 30,
          content: `## Rotulado de productos envasados

La normativa de rotulado de cada país establece **cómo** declarar los alérgenos: en la lista de ingredientes, con una mención específica, en un formato destacado, etc. Principios generales:
- Declarar **todos** los alérgenos presentes como ingrediente, incluidos los de ingredientes compuestos y aditivos.
- Usar los **nombres** que exige la normativa y que el consumidor reconozca.
- Que la información sea **legible** y esté en el idioma requerido.

## Advertencias precautorias ("puede contener")

Se usan para informar un **riesgo de contaminación cruzada** que no puede eliminarse por completo. Buenas prácticas:
- Usarlas **solo después de evaluar el riesgo** y aplicar las medidas de control posibles.
- **No usarlas como sustituto** de las buenas prácticas.
- Seguir la forma que establezca la normativa aplicable.

El uso indiscriminado reduce las opciones de las personas alérgicas y hace que dejen de confiar en las advertencias.

## Control de etiquetas en la producción

Muchos retiros se deben a **errores de etiqueta**: envase de un sabor usado para otro, etiquetas viejas tras un cambio de receta.
- Verificar al inicio de cada producción y en cada cambio que **el envase o etiqueta corresponda** al producto.
- Retirar de la línea las etiquetas y envases del producto anterior.
- Controlar las **nuevas versiones** de etiquetas al cambiar recetas y destruir las anteriores.
- Registrar la verificación.

## Productos sin envasar y servicio de comidas

En panaderías, rotiserías, comedores, restaurantes y catering:
- Contar con **información escrita y actualizada** de los alérgenos de cada preparación (por ejemplo, la matriz).
- **Capacitar** al personal para responder con exactitud.
- Ante la duda, **no adivinar**: consultar al responsable o informar que no se puede garantizar.
- Registrar y comunicar a cocina los **pedidos especiales** de forma clara.

## Frases útiles en la atención

- "Le confirmo con la ficha de alérgenos de este plato."
- "Este producto contiene huevo y leche, y se elabora en un ambiente donde también se usan frutos secos."
- "No puedo garantizarle que no tenga trazas; prefiero ser honesto con usted."`,
          example:
            "Un restaurante recibió a un cliente con alergia a los frutos secos. El mozo consultó la matriz de alérgenos, informó qué platos los contenían o podían contenerlos, y cocina preparó el plato elegido aparte, identificado. El cliente volvió con su familia y dejó una reseña destacando la seriedad del local.",
          caseStudy:
            "En una fábrica de galletitas, al cambiar de sabor, quedaron rollos de envoltorio del sabor anterior (sin maní) junto a la máquina, y una parte del lote con maní se envasó en ellos. " +
            "Describa los controles de etiquetado que debieron aplicarse y qué debería hacer ahora la empresa con ese lote.",
          activity:
            "Verifique que la etiqueta de un producto de su empresa declare todos los alérgenos que figuran en su matriz. Si atiende al público, practique la respuesta a una consulta sobre alérgenos.",
        },
      ],
      quiz: [
        { prompt: "Las advertencias precautorias (\"puede contener\") deben usarse:", options: ["En todos los productos por las dudas", "Solo después de evaluar el riesgo y aplicar las medidas de control posibles", "Para reemplazar la limpieza", "Nunca"], correct: 1, explanation: "No sustituyen las buenas prácticas." },
        { prompt: "Una causa frecuente de retiros relacionados con alérgenos es:", options: ["El uso del envase o etiqueta equivocados", "El exceso de limpieza", "Las etiquetas claras", "La trazabilidad"], correct: 0, explanation: "Por eso se verifican envases en cada cambio." },
        { prompt: "Si un cliente consulta por alérgenos y el empleado no está seguro:", options: ["Responde lo que cree", "Consulta la información escrita o al responsable, sin adivinar", "Dice que no tiene nada", "Cambia de tema"], correct: 1, explanation: "Una respuesta equivocada puede ser grave." },
        { prompt: "Al cambiar una receta, las etiquetas anteriores deben:", options: ["Usarse hasta agotarse", "Retirarse y destruirse según el procedimiento", "Mezclarse con las nuevas", "Guardarse en la línea"], correct: 1, explanation: "Evita declaraciones incorrectas." },
      ],
    },
    {
      title: "Gestión de incidentes",
      summary:
        "Ante un error de rotulado, una contaminación cruzada detectada o un reclamo por reacción alérgica, la empresa actúa con rapidez: protege a las personas, retiene el producto, evalúa el riesgo, " +
        "activa el retiro si corresponde, informa a la autoridad según la normativa y analiza la causa. Ante una reacción en el local, se llama a emergencias.",
      lessons: [
        {
          title: "Cuando algo sale mal",
          minutes: 30,
          content: `## Situaciones de incidente

- Se detecta un **alérgeno no declarado** en un producto (por error de receta, de proveedor o de etiqueta).
- Una **prueba de alérgenos** da positivo en un producto que no debería contenerlos.
- Un **reclamo** de un consumidor que sufrió una reacción.
- Un **proveedor** informa un cambio o contaminación en una materia prima.

## Acciones en la empresa

1. **Detener y retener**: bloquear el producto y los lotes potencialmente afectados (ver BM-005).
2. **Informar** de inmediato al responsable de calidad y a la dirección.
3. **Evaluar el riesgo**: qué alérgeno, qué lotes, dónde está el producto.
4. **Decidir** el retiro del mercado o de consumidores si el producto salió, y **notificar** a la autoridad sanitaria según la normativa.
5. **Corregir**: etiqueta, receta, limpieza, proveedor o secuencia.
6. **Analizar la causa** (ver CA-005) y actualizar la matriz, los procedimientos y la capacitación.
7. **Registrar** todo el incidente.

## Atención de un reclamo por reacción alérgica

- Escuchar con empatía y tomar **todos los datos**: producto, lote, vencimiento, lugar de compra, síntomas.
- Solicitar, si es posible, el **envase** y el producto restante.
- Derivar de inmediato a calidad.
- No minimizar ni discutir el caso.

## Reacción alérgica en un local o comedor

Si una persona presenta síntomas de reacción alérgica, especialmente **dificultad para respirar, hinchazón de cara o garganta, mareo o desmayo**:
1. **Llamar de inmediato al servicio de emergencias** médicas.
2. Si la persona tiene **su autoinyector de adrenalina** indicado por su médico, ayudarla a usarlo según sus instrucciones.
3. No dejarla sola; mantenerla en la posición que le resulte más cómoda para respirar, salvo indicación de emergencias.
4. Informar al responsable y **conservar** el alimento consumido.

Las empresas con servicio de comidas deben capacitar a su personal en **primeros auxilios** según la normativa y las recomendaciones locales.

## Prevención: cultura de alérgenos

- Capacitar a **todo** el personal, incluidos temporales y nuevos ingresos.
- Revisar la **matriz** y las **etiquetas** periódicamente.
- Incluir los alérgenos en las **auditorías internas** y en el plan HACCP (ver BM-004).
- Fomentar que cualquier persona **reporte** una duda o un posible error sin temor.`,
          example:
            "Un operario notó que el lote de chocolate recibido tenía una etiqueta que mencionaba \"puede contener maní\", distinta de la aprobada. Lo reportó antes de usarlo. Calidad retuvo el lote, consultó al proveedor y confirmó que había cambiado de planta. La empresa evaluó el riesgo y actualizó su matriz y sus etiquetas antes de producir.",
          caseStudy:
            "En el comedor de una empresa, un funcionario con alergia al pescado empieza a tener dificultad para respirar y hinchazón en los labios después de comer un guiso que, según el menú, no contenía pescado. " +
            "Describa las acciones inmediatas del personal del comedor y, luego, las acciones de la empresa para investigar y prevenir que se repita.",
          activity:
            "Averigüe cuál es el procedimiento de su empresa ante un reclamo o un incidente con alérgenos y el número de emergencias médicas de su localidad.",
        },
      ],
      quiz: [
        { prompt: "Ante una persona con dificultad para respirar tras comer, lo primero es:", options: ["Esperar a ver si mejora", "Llamar de inmediato al servicio de emergencias médicas", "Darle agua y seguir trabajando", "Discutir si comió algo con alérgenos"], correct: 1, explanation: "La anafilaxia puede ser mortal." },
        { prompt: "Si se detecta un alérgeno no declarado en un producto, primero se debe:", options: ["Seguir despachando", "Retener los lotes afectados e informar a calidad y a la dirección", "Cambiar la etiqueta sin avisar", "Esperar reclamos"], correct: 1, explanation: "Protege a los consumidores." },
        { prompt: "Ante un reclamo por reacción alérgica, conviene:", options: ["Minimizarlo", "Escuchar con empatía, tomar datos completos y derivar a calidad", "Pedir que no lo comente", "Ignorarlo"], correct: 1, explanation: "Es información crítica." },
        { prompt: "Un operario que detecta una etiqueta de proveedor distinta de la aprobada debe:", options: ["Usar el producto igual", "Reportarlo antes de usarlo", "Tirar la etiqueta", "Cambiar de proveedor por su cuenta"], correct: 1, explanation: "Puede haber un cambio en los alérgenos." },
      ],
    },
  ],
  finalExam: {
    questionsPerAttempt: 12,
    questions: [
      { prompt: "Una alergia alimentaria:", options: ["Es igual a una intolerancia", "Es una reacción del sistema inmunitario que puede ser grave aun con cantidades mínimas", "Solo produce molestias leves", "Se cura comiendo de a poco el alimento"], correct: 1, explanation: "Por eso las trazas importan." },
      { prompt: "La intolerancia a la lactosa es:", options: ["Una alergia grave", "Una intolerancia que generalmente no pone en riesgo la vida", "Una enfermedad autoinmune", "Un tipo de anafilaxia"], correct: 1, explanation: "Es distinta de la alergia a la proteína de la leche." },
      { prompt: "La lecitina de soja contiene el alérgeno:", options: ["Huevo", "Soja", "Leche", "Pescado"], correct: 1, explanation: "Es un derivado de la soja." },
      { prompt: "¿Cuál de estos alimentos suele estar en las listas de alérgenos principales?", options: ["Tomate", "Sésamo", "Papa", "Sal"], correct: 1, explanation: "Integra las listas del Codex y de muchos países." },
      { prompt: "La matriz de alérgenos debe actualizarse ante:", options: ["Nada", "Nuevos productos, cambios de receta o de proveedor", "Cambios de personal administrativo", "El cambio de estación"], correct: 1, explanation: "Un dato desactualizado puede causar errores de rotulado." },
      { prompt: "Las materias primas con alérgenos se almacenan:", options: ["Abiertas y arriba de las demás", "Cerradas, identificadas y debajo de las que no los contienen", "Mezcladas", "En la línea de producción"], correct: 1, explanation: "Evita derrames y confusiones." },
      { prompt: "Antes de liberar una línea tras un producto con alérgenos se debe:", options: ["Enjuagar rápido", "Aplicar la limpieza validada, verificar y registrar", "Producir directamente", "Cambiar solo los guantes"], correct: 1, explanation: "Asegura que no queden restos del alérgeno." },
      { prompt: "Usar \"puede contener\" en todos los productos sin evaluar el riesgo:", options: ["Es una buena práctica", "Reduce las opciones de las personas alérgicas y no reemplaza las buenas prácticas", "Es obligatorio", "Elimina el riesgo"], correct: 1, explanation: "Debe usarse tras evaluar el riesgo." },
      { prompt: "Un error frecuente que causa retiros por alérgenos es:", options: ["Usar el envase de otro sabor", "Verificar las etiquetas", "Actualizar la matriz", "Capacitar al personal"], correct: 0, explanation: "Se previene con el control de etiquetas en cada cambio." },
      { prompt: "En una cocina, para servir a una persona alérgica conviene:", options: ["Freír en el aceite común", "Preparar primero, con utensilios limpios, identificar y entregar directamente", "Usar la misma tabla de los demás platos", "Adivinar los ingredientes"], correct: 1, explanation: "Minimiza el contacto con alérgenos." },
      { prompt: "Si no sabe si un plato contiene un alérgeno, el empleado debe:", options: ["Decir que no lo contiene", "Consultar la información escrita o al responsable", "Inventar una respuesta", "Cambiar de tema"], correct: 1, explanation: "Una respuesta equivocada puede ser grave." },
      { prompt: "Ante un lote con alérgeno no declarado que ya salió al mercado:", options: ["No hacer nada", "Evaluar y activar el retiro y notificar a la autoridad según la normativa", "Esperar reclamos", "Cambiar solo las etiquetas futuras"], correct: 1, explanation: "Protege a los consumidores." },
      { prompt: "Los alérgenos deben incluirse en:", options: ["Solo el marketing", "La matriz, el plan HACCP, las auditorías y la capacitación", "Ningún sistema", "Solo en compras"], correct: 1, explanation: "Es una gestión integral." },
      { prompt: "¿Qué lista de alérgenos de declaración obligatoria se aplica?", options: ["La del país donde se comercializa el producto según su normativa", "Cualquiera", "La que elija la empresa", "Ninguna"], correct: 0, explanation: "Las listas varían entre países." },
    ],
  },
  resources: [
    { title: "Plantilla de matriz de alérgenos", description: "Materias primas, recetas y líneas frente a los alérgenos de declaración obligatoria." },
    { title: "Procedimiento de cambio de producto con alérgenos", description: "Secuencia, limpieza validada, verificación y liberación de la línea." },
    { title: "Lista de verificación de etiquetas", description: "Control al inicio y en cada cambio de producto." },
    { title: "Guía de atención de consultas sobre alérgenos", description: "Frases y pasos para el personal de atención al público." },
    { title: "Procedimiento ante una reacción alérgica en el local", description: "Llamado a emergencias, asistencia y registro." },
  ],
  references: [
    { title: "Norma General para el Etiquetado de los Alimentos Preenvasados (CXS 1-1985, revisión vigente)", publisher: "Comisión del Codex Alimentarius — FAO/OMS", url: "https://www.fao.org/fao-who-codexalimentarius/es/" },
    { title: "Código de prácticas sobre la gestión de los alérgenos alimentarios por parte de los operadores de empresas de alimentos (CXC 80-2020)", publisher: "Comisión del Codex Alimentarius — FAO/OMS", year: 2020 },
    { title: "Principios Generales de Higiene de los Alimentos (CXC 1-1969, revisión vigente)", publisher: "Comisión del Codex Alimentarius — FAO/OMS" },
    { title: "Instituto Nacional de Alimentación y Nutrición (INAN) — normativa sanitaria y de rotulado de alimentos de Paraguay", publisher: "Ministerio de Salud Pública y Bienestar Social, Paraguay", url: "https://www.inan.gov.py/" },
  ],
};

export default course;
