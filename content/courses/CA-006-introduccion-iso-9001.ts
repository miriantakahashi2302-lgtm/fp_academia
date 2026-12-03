import type { Course } from "../types";

/**
 * CA-006 — redactado en otra sesión de trabajo y recuperado desde su exportación HTML
 * (docs/cursos/CA-006.html publicada). Curso regulatorio: requiere revisión de especialista.
 * Agregado al recuperarlo: ejemplo empresarial del módulo 2, lección 1 (regla editorial).
 */
const course: Course = {
  "code": "CA-006",
  "academy": "CA",
  "title": "Introducción a ISO 9001",
  "description": "Curso para comprender qué exige la norma ISO 9001 a un sistema de gestión de la calidad, cómo se organizan sus requisitos, qué cambió en la edición 2026 y qué papel cumple cada funcionario para que el sistema funcione en la práctica y no solo en los papeles.",
  "audience": "Funcionarios de empresas certificadas o en proceso de certificación, jefaturas, responsables de calidad y personas que se integran a equipos de implementación.",
  "level": "basico",
  "durationMinutes": 335,
  "objectives": [
    "Explicar qué es ISO 9001, para qué sirve y qué significa estar certificado.",
    "Reconocer los siete principios de la gestión de la calidad.",
    "Ubicar los requisitos dentro de la estructura de cláusulas 4 a 10 y relacionarlos con el ciclo PDCA.",
    "Identificar los principales cambios de la edición 2026 respecto de la de 2015.",
    "Describir cómo cada funcionario contribuye al sistema: procesos, registros, no conformidades y mejora.",
    "Comprender las etapas de una certificación y de la transición a la nueva edición."
  ],
  "prerequisites": [
    "CA-004 Introducción a la gestión de calidad.",
    "Recomendado: CA-003 Ciclo PDCA."
  ],
  "competencies": [
    "Comprensión de requisitos normativos",
    "Enfoque a procesos",
    "Pensamiento basado en riesgos",
    "Cultura de calidad"
  ],
  "passingScore": 75,
  "isRegulatory": true,
  "disclaimer": "Este curso ofrece una introducción general a ISO 9001:2026. No reproduce el texto de la norma, no constituye una certificación ni reemplaza la lectura de la norma oficial, que debe adquirirse a través de ISO o del organismo nacional de normalización. Contenido regulatorio: requiere revisión de un especialista antes de publicarse.",
  "version": "1.0.0",
  "updatedAt": "2026-12-02",
  "modules": [
    {
      "title": "ISO 9001: qué es y por qué importa",
      "lessons": [
        {
          "title": "La norma y la familia ISO 9000",
          "minutes": 25,
          "content": "## ¿Qué es ISO 9001?\n\nISO 9001 es una **norma internacional** publicada por la Organización Internacional de Normalización (ISO). Establece los **requisitos** que debe cumplir un **sistema de gestión de la calidad (SGC)** para que una organización pueda demostrar que entrega, de forma **coherente**, productos y servicios que satisfacen al cliente y cumplen los requisitos legales aplicables, y que busca **mejorar** de manera continua.\n\nEs **genérica**: se aplica a una fábrica, una distribuidora, un hospital, una municipalidad o una empresa de software, sin importar su tamaño.\n\n## La familia de normas\n\n| Norma | Para qué sirve |\n|---|---|\n| ISO 9000 | Fundamentos y vocabulario: define los términos que usa la familia |\n| ISO 9001 | Requisitos del sistema de gestión de la calidad. Es la única **certificable** |\n| ISO 9004 | Orientación para lograr el éxito sostenido, más allá de los requisitos mínimos |\n| ISO 19011 | Directrices para auditar sistemas de gestión |\n\n## Requisito no es lo mismo que recomendación\n\nEn el lenguaje de las normas ISO, **\"debe\"** expresa un requisito obligatorio para quien quiere cumplir la norma; **\"debería\"** expresa una recomendación y **\"puede\"** un permiso o una posibilidad.\n\nLa norma dice **qué** hay que lograr, no **cómo** hacerlo: cada organización diseña sus propios procesos para cumplir los requisitos.",
          "example": "Una distribuidora de productos de consumo masivo con 120 funcionarios y una fábrica de envases con 40 aplican la misma norma. La distribuidora centra su sistema en la preparación de pedidos y la entrega; la fábrica, en el control de la producción. Los requisitos son los mismos, los procesos para cumplirlos son distintos.",
          "activity": "Busque en su empresa un documento que use la palabra 'debe' y otro que use 'debería'. Explique con sus palabras la diferencia entre ambos en la práctica."
        },
        {
          "title": "Los siete principios de la gestión de la calidad",
          "minutes": 25,
          "content": "ISO 9001 se construye sobre siete principios descritos en ISO 9000. No son requisitos auditables por sí mismos, pero explican el **espíritu** de la norma.\n\n| Principio | Idea central | En el día a día |\n|---|---|---|\n| Enfoque al cliente | Cumplir requisitos y superar expectativas | Escuchar reclamos y medir satisfacción |\n| Liderazgo | Los líderes establecen el propósito y la dirección | La gerencia participa, no solo firma |\n| Compromiso de las personas | Personas competentes y facultadas | Capacitar y reconocer aportes |\n| Enfoque a procesos | Gestionar actividades como procesos interrelacionados | Saber quién recibe lo que hago |\n| Mejora | Mejorar de forma permanente | Proyectos Kaizen, acciones correctivas |\n| Toma de decisiones basada en evidencia | Decidir con datos y análisis | Indicadores en lugar de opiniones |\n| Gestión de las relaciones | Gestionar a proveedores y otras partes interesadas | Evaluar y desarrollar proveedores |",
          "caseStudy": "En una reunión, un jefe propone cambiar de proveedor de cajas 'porque el nuevo vendedor le cayó bien', sin revisar entregas tardías ni rechazos del proveedor actual. ¿Qué principios se están dejando de lado? ¿Qué datos pediría antes de decidir?",
          "activity": "Elija dos principios y escriba un ejemplo concreto de su área en que se apliquen bien y otro en que no se apliquen."
        },
        {
          "title": "Certificación y la edición 2026",
          "minutes": 20,
          "content": "## ¿Qué significa estar certificado?\n\nLa **certificación** es la confirmación, por parte de un **organismo de certificación independiente**, de que el sistema de una organización cumple los requisitos de ISO 9001. ISO **no certifica**: elabora la norma. Conviene que el organismo esté **acreditado**, es decir, evaluado a su vez por un organismo de acreditación.\n\nLa certificación es **voluntaria**, aunque muchos clientes, licitaciones o exportaciones la exigen.\n\n## Una nueva edición\n\nISO publicó la **sexta edición, ISO 9001:2026**, el 16 de septiembre de 2026. Reemplaza a la edición de 2015 y a su enmienda de 2024. Es una **evolución**, no una ruptura: mantiene la estructura y los principios conocidos.\n\nLas organizaciones certificadas con la edición 2015 cuentan con un **período de transición**, informado por los organismos de certificación, de alrededor de **tres años**. El plazo exacto debe confirmarse con el organismo de certificación de cada empresa.\n\n**Beneficios habituales:** procesos más ordenados, menos errores y reprocesos, decisiones con datos, mayor confianza de clientes y acceso a nuevos mercados. **Riesgo habitual:** un sistema \"de papel\" que existe solo para la auditoría.",
          "example": "Una empresa paraguaya de logística se certificó para participar en licitaciones de una multinacional. El primer año redujo los pedidos con errores porque estandarizó la verificación antes de la carga, algo que ningún cliente le había exigido de forma explícita.",
          "activity": "Averigüe si su empresa está certificada, con qué edición de la norma, qué organismo la certifica y cuál es el alcance que figura en el certificado."
        }
      ],
      "summary": "ISO 9001 es la norma internacional que establece los requisitos de un sistema de gestión de la calidad. Es voluntaria, aplicable a cualquier organización y certificable por organismos independientes. Se apoya en siete principios de gestión de la calidad y su sexta edición se publicó en septiembre de 2026.",
      "quiz": [
        {
          "prompt": "¿Qué establece ISO 9001?",
          "options": [
            "Los precios máximos de los productos",
            "Los requisitos de un sistema de gestión de la calidad",
            "El reglamento interno de cada empresa",
            "Las leyes laborales"
          ],
          "correct": 1,
          "explanation": "Es la norma de requisitos del SGC, aplicable a cualquier organización."
        },
        {
          "prompt": "¿Quién emite el certificado ISO 9001 de una empresa?",
          "options": [
            "La organización ISO en Ginebra",
            "El propio gerente general",
            "Un organismo de certificación independiente",
            "El ministerio de trabajo"
          ],
          "correct": 2,
          "explanation": "ISO elabora la norma; los organismos de certificación auditan y certifican."
        },
        {
          "prompt": "En una norma ISO, la palabra 'debe' indica:",
          "options": [
            "Un requisito",
            "Una recomendación",
            "Un permiso",
            "Un ejemplo"
          ],
          "correct": 0,
          "explanation": "'Debería' es recomendación y 'puede' es permiso o posibilidad."
        },
        {
          "prompt": "¿Cuál de estos es uno de los siete principios de la gestión de la calidad?",
          "options": [
            "Reducción de personal",
            "Toma de decisiones basada en evidencia",
            "Control absoluto del jefe",
            "Auditoría externa anual"
          ],
          "correct": 1,
          "explanation": "Decidir con datos y análisis es uno de los siete principios."
        },
        {
          "prompt": "¿Cuándo se publicó ISO 9001:2026?",
          "options": [
            "En enero de 2015",
            "En marzo de 2024",
            "En diciembre de 2025",
            "En septiembre de 2026"
          ],
          "correct": 3,
          "explanation": "La sexta edición se publicó el 16 de septiembre de 2026."
        }
      ]
    },
    {
      "title": "Estructura de la norma y contexto de la organización",
      "lessons": [
        {
          "title": "Las diez cláusulas y el ciclo PDCA",
          "minutes": 25,
          "example": "Una empresa de logística ubicó sus actividades en el ciclo: el plan anual de objetivos de calidad y el análisis de riesgos en Planificar; la preparación y entrega de pedidos en Hacer; la reunión mensual de indicadores y la auditoría interna en Verificar; y las acciones correctivas por reclamos en Actuar. Al presentarlo así al auditor, pudo mostrar cómo su sistema se mejora de forma continua.",
          "content": "ISO 9001:2026 adopta la **estructura armonizada** que comparten las normas ISO de sistemas de gestión (como ISO 14001 de ambiente o ISO 45001 de seguridad y salud en el trabajo). Esto facilita integrar varios sistemas en uno.\n\n| Cláusula | Tema | Etapa PDCA |\n|---|---|---|\n| 1 a 3 | Objeto y campo de aplicación, referencias normativas, términos | No contienen requisitos |\n| 4 | Contexto de la organización | Planificar |\n| 5 | Liderazgo | Centro del ciclo |\n| 6 | Planificación | Planificar |\n| 7 | Apoyo | Hacer |\n| 8 | Operación | Hacer |\n| 9 | Evaluación del desempeño | Verificar |\n| 10 | Mejora | Actuar |\n\nLos requisitos auditables están en las cláusulas **4 a 10**. La edición 2026 incorpora además orientación sobre la **intención** de los requisitos, para aplicarlos de manera más uniforme.",
          "activity": "Dibuje el ciclo PDCA y ubique en él cuatro actividades reales de su área (por ejemplo, la reunión mensual de indicadores en 'Verificar')."
        },
        {
          "title": "Contexto, partes interesadas y alcance",
          "minutes": 25,
          "content": "## Comprender el contexto\n\nLa organización debe identificar las **cuestiones externas e internas** que afectan su capacidad de lograr los resultados previstos del sistema: mercado, competencia, tecnología, normativa, situación económica, cultura interna, capacidades del personal. Desde la enmienda de 2024, incorporada en la edición 2026, también debe considerar si el **cambio climático** es una cuestión pertinente.\n\n## Partes interesadas\n\nSon las personas u organizaciones que pueden afectar o verse afectadas por las decisiones de la empresa: clientes, consumidores, funcionarios, proveedores, autoridades sanitarias o tributarias, accionistas, la comunidad. Se identifican las **pertinentes** y sus **requisitos**.\n\n| Parte interesada | Requisito pertinente (ejemplo) |\n|---|---|\n| Cliente supermercado | Entregas en la ventana horaria acordada |\n| Autoridad sanitaria | Registros sanitarios vigentes y rotulado correcto |\n| Funcionarios | Instrucciones claras y capacitación |\n| Proveedor clave | Pronóstico de compras con anticipación |\n\n## Alcance\n\nEl **alcance** define qué productos, servicios, procesos y sedes cubre el sistema. Debe estar documentado. Si un requisito no se aplica (por ejemplo, diseño y desarrollo en una empresa que solo distribuye), debe justificarse.",
          "caseStudy": "Una fábrica de galletitas define su alcance como 'elaboración de galletitas en la planta de Luque', pero también envasa productos de terceros en otra sede y recibe reclamos de esos productos. ¿Es adecuado el alcance? ¿Qué preguntas haría antes de definirlo?",
          "activity": "Haga una lista de cinco partes interesadas de su área y escriba un requisito pertinente de cada una."
        },
        {
          "title": "Enfoque a procesos",
          "minutes": 25,
          "content": "Un **proceso** es un conjunto de actividades que transforma **entradas** en **salidas**. La norma pide determinar los procesos necesarios para el sistema y gestionarlos.\n\nPara cada proceso conviene definir:\n\n- **Entradas y salidas**, y quién las provee y quién las recibe.\n- **Secuencia e interacción** con otros procesos (un **mapa de procesos** ayuda).\n- **Criterios y métodos** de control, con **indicadores**.\n- **Recursos** y **responsables**.\n- **Riesgos y oportunidades** del proceso.\n\n| Tipo | Ejemplos |\n|---|---|\n| Estratégicos | Planificación, revisión por la dirección |\n| Operativos o clave | Ventas, compras, producción, despacho |\n| De apoyo | Recursos humanos, mantenimiento, tecnología |\n\nEl enfoque a procesos evita los \"silos\": cada área entiende que su salida es la entrada de otra.",
          "example": "En una distribuidora, el proceso de ventas entrega pedidos al depósito. Al medir 'pedidos con datos incompletos' descubrieron que el 8 % de los errores de despacho comenzaba en ventas. Un campo obligatorio en el sistema resolvió buena parte del problema.",
          "activity": "Describa un proceso en el que participa: entradas, actividades, salidas, cliente interno y un indicador que podría medirlo."
        }
      ],
      "summary": "La norma sigue la estructura armonizada de ISO: cláusulas 4 a 10 con los requisitos, que se relacionan con el ciclo PDCA. La cláusula 4 pide entender el contexto y las partes interesadas, definir el alcance y gestionar los procesos del sistema.",
      "quiz": [
        {
          "prompt": "¿En qué cláusulas están los requisitos auditables de ISO 9001?",
          "options": [
            "1 a 3",
            "4 a 10",
            "Solo la 8",
            "En los anexos"
          ],
          "correct": 1,
          "explanation": "Las cláusulas 1 a 3 no contienen requisitos."
        },
        {
          "prompt": "La cláusula 9, evaluación del desempeño, corresponde a la etapa del PDCA:",
          "options": [
            "Planificar",
            "Hacer",
            "Verificar",
            "Actuar"
          ],
          "correct": 2,
          "explanation": "Seguimiento, medición, auditoría interna y revisión por la dirección."
        },
        {
          "prompt": "¿Qué tema, incorporado por la enmienda de 2024, debe considerarse al analizar el contexto?",
          "options": [
            "El color corporativo",
            "El cambio climático, si es pertinente",
            "La cantidad de sucursales",
            "El organigrama"
          ],
          "correct": 1,
          "explanation": "La edición 2026 incorpora esa consideración."
        },
        {
          "prompt": "¿Qué es el alcance del sistema?",
          "options": [
            "Los productos, servicios, procesos y sedes que cubre",
            "El presupuesto anual",
            "La lista de clientes",
            "La política de calidad"
          ],
          "correct": 0,
          "explanation": "Debe estar documentado y justificar los requisitos no aplicables."
        },
        {
          "prompt": "Un proceso transforma:",
          "options": [
            "Opiniones en órdenes",
            "Entradas en salidas",
            "Jefes en equipos",
            "Documentos en archivos"
          ],
          "correct": 1,
          "explanation": "Es la definición básica de proceso."
        }
      ]
    },
    {
      "title": "Liderazgo y planificación",
      "lessons": [
        {
          "title": "Liderazgo, política y cultura de calidad",
          "minutes": 25,
          "content": "## Liderazgo y compromiso\n\nLa **alta dirección** debe demostrar liderazgo: asumir la responsabilidad por la eficacia del sistema, asegurar recursos, integrar los requisitos en los procesos del negocio, comunicar la importancia de la calidad y apoyar a otros líderes.\n\nLa edición 2026 pone **mayor énfasis** en el liderazgo, la **cultura de calidad** y el **comportamiento ético**: la calidad no es tarea solo del departamento de calidad.\n\n## Política de la calidad\n\nEs una declaración breve de las intenciones de la dirección. Debe ser apropiada al propósito de la organización, servir de marco para los objetivos, incluir el compromiso de cumplir requisitos y de mejorar, estar **documentada**, **comunicada** y **entendida**.\n\n## Roles y responsabilidades\n\nLa dirección asigna y comunica responsabilidades y autoridades: quién asegura que los procesos funcionen, quién informa el desempeño del sistema y quién promueve el enfoque al cliente.\n\n## ¿Cómo se ve una cultura de calidad?\n\n- Las personas informan errores sin miedo a represalias.\n- Los jefes no presionan para \"liberar igual\" un producto dudoso.\n- Los datos se presentan como son, aunque no sean buenos.",
          "caseStudy": "A fin de mes, un supervisor pide despachar un lote con una etiqueta mal impresa 'para cumplir la meta', y anota que el control fue conforme. ¿Qué dice esta situación sobre la cultura de calidad y la ética? ¿Qué debería ocurrir?",
          "activity": "Lea la política de calidad de su empresa. Explique con sus palabras qué compromiso le toca cumplir a usted en su puesto."
        },
        {
          "title": "Riesgos, oportunidades, objetivos y cambios",
          "minutes": 30,
          "content": "## Pensamiento basado en riesgos\n\nAl planificar, la organización determina los **riesgos** (lo que podría salir mal) y las **oportunidades** (lo que podría aprovechar) a abordar para lograr los resultados previstos y prevenir efectos no deseados. La edición 2026 da **más claridad** a esta consideración y la orienta a apoyar la **toma de decisiones**, diferenciando mejor el tratamiento de riesgos y de oportunidades.\n\nNo exige un método formal de gestión de riesgos: puede bastar una matriz simple de probabilidad e impacto.\n\n| Riesgo u oportunidad | Acción |\n|---|---|\n| Riesgo: proveedor único de materia prima | Homologar un segundo proveedor |\n| Riesgo: corte de energía en cámara de frío | Generador y alarma de temperatura |\n| Oportunidad: clientes piden compras en línea | Evaluar un canal de pedidos digital |\n\n## Objetivos de la calidad\n\nDeben ser **coherentes** con la política, **medibles**, con seguimiento, comunicados y actualizados. Para cada uno se planifica qué se hará, con qué recursos, quién es responsable, cuándo termina y cómo se evaluarán los resultados.\n\nEjemplo: \"Reducir los reclamos por entregas incompletas de 2,5 % a 1 % de los pedidos al cierre de junio\".\n\n## Planificación de los cambios\n\nLos cambios en el sistema (nuevos procesos, cambios de estructura, sistemas informáticos) se realizan de manera **planificada**, considerando su propósito, consecuencias, recursos y responsabilidades.",
          "example": "Una empresa de alimentos identificó como riesgo la rotación del personal de envasado. Como acción, creó un programa de inducción de dos días con un compañero tutor. Los rechazos por envases mal sellados en el primer mes de cada nuevo ingreso bajaron a la mitad.",
          "activity": "Redacte un objetivo de calidad para su área con número, fecha y responsable. Identifique un riesgo que podría impedir lograrlo."
        }
      ],
      "summary": "La alta dirección debe liderar el sistema, establecer la política de calidad y promover una cultura de calidad y un comportamiento ético, aspectos que la edición 2026 refuerza. La planificación aborda riesgos y oportunidades, fija objetivos medibles y gestiona los cambios de forma ordenada.",
      "quiz": [
        {
          "prompt": "¿Qué aspectos refuerza la edición 2026 en el liderazgo?",
          "options": [
            "La cultura de calidad y el comportamiento ético",
            "La reducción de documentos",
            "El uso de uniformes",
            "La auditoría de proveedores"
          ],
          "correct": 0,
          "explanation": "Pone mayor énfasis en liderazgo, cultura de calidad y ética."
        },
        {
          "prompt": "La política de la calidad debe:",
          "options": [
            "Ser secreta",
            "Estar documentada, comunicada y entendida",
            "Cambiar cada mes",
            "Escribirla el auditor"
          ],
          "correct": 1,
          "explanation": "Además, ser marco para los objetivos."
        },
        {
          "prompt": "¿Cuál es un objetivo de calidad bien formulado?",
          "options": [
            "Mejorar mucho",
            "Ser los mejores",
            "Reducir los reclamos por entregas incompletas de 2,5 % a 1 % a junio",
            "Trabajar con calidad"
          ],
          "correct": 2,
          "explanation": "Es medible y tiene plazo."
        },
        {
          "prompt": "El pensamiento basado en riesgos exige:",
          "options": [
            "Un software especial",
            "Un método formal de gestión de riesgos certificado",
            "Contratar un consultor",
            "Determinar y abordar riesgos y oportunidades"
          ],
          "correct": 3,
          "explanation": "La norma no impone un método específico."
        }
      ]
    },
    {
      "title": "Apoyo y operación",
      "lessons": [
        {
          "title": "Recursos, competencia, toma de conciencia e información documentada",
          "minutes": 30,
          "content": "## Recursos\n\nPersonas, **infraestructura** (edificios, equipos, tecnología), **ambiente** adecuado para los procesos, recursos de **seguimiento y medición** (equipos calibrados cuando corresponde) y el **conocimiento** de la organización.\n\n## Competencia y toma de conciencia\n\nLa organización determina la competencia necesaria para cada puesto, se asegura de que las personas la tengan (educación, formación, experiencia) y conserva **evidencia**. Además, cada persona debe ser **consciente** de:\n\n- La política y los objetivos de la calidad.\n- Su contribución a la eficacia del sistema.\n- Las consecuencias de no cumplir los requisitos.\n\n## Información documentada\n\n| Tipo | Se usa para | Ejemplo |\n|---|---|---|\n| Mantener | Describir cómo se hace | Procedimiento, instructivo, política |\n| Conservar | Evidenciar lo que se hizo | Registro de control, certificado de capacitación |\n\nDebe estar **identificada**, **revisada y aprobada**, **disponible** donde se necesita, **protegida** y con **control de versiones**. Puede ser papel o digital.\n\n**Regla práctica:** un registro se completa en el momento, con datos reales, de forma legible y sin borrar. Un registro completado \"después\" no es evidencia confiable.",
          "caseStudy": "En el depósito hay tres versiones impresas del instructivo de recepción pegadas en distintas paredes; cada turno trabaja con una distinta. ¿Qué requisito de control de la información documentada falla? ¿Cómo lo resolvería?",
          "activity": "Identifique un documento y un registro que use en su trabajo. Indique dónde está la versión vigente y quién lo aprueba."
        },
        {
          "title": "Del pedido a la entrega",
          "minutes": 30,
          "content": "La cláusula 8 abarca el corazón del negocio. Sus principales requisitos:\n\n| Tema | Qué se busca |\n|---|---|\n| Requisitos del cliente | Comunicarse con el cliente y **revisar** que se puede cumplir antes de comprometerse |\n| Diseño y desarrollo | Planificar, verificar y validar nuevos productos o servicios, si aplica |\n| Proveedores externos | Evaluar, seleccionar y hacer seguimiento a quienes proveen productos o servicios |\n| Producción y prestación | Condiciones controladas, identificación y trazabilidad, cuidado de la propiedad del cliente, preservación |\n| Liberación | Verificar que se cumplen los requisitos **antes** de entregar |\n| Salidas no conformes | Identificar y controlar lo que no cumple para evitar su uso o entrega no intencionada |\n\n## ¿Qué hacer con una salida no conforme?\n\n- **Identificarla y separarla** (etiqueta, zona de retención).\n- Decidir: corregir, reprocesar, reclasificar, devolver, descartar o, con autorización, aceptar bajo concesión.\n- **Registrar** la no conformidad, la decisión y quién autorizó.",
          "example": "Un centro de distribución detectó cajas con la fecha de vencimiento ilegible. En lugar de despacharlas, las separó con una etiqueta roja de 'retenido', informó al responsable de calidad y registró la decisión de reetiquetar con la autorización del proveedor.",
          "caseStudy": "Un vendedor promete a un cliente entregar 500 unidades en 24 horas sin consultar el stock ni la capacidad de transporte. Al día siguiente solo se entregan 300. ¿Qué requisito de la operación no se cumplió?",
          "activity": "Piense en el último producto o servicio que entregó su área. ¿Quién verificó que cumplía antes de liberarlo? ¿Dónde queda registrado?"
        }
      ],
      "summary": "El apoyo asegura personas competentes y conscientes, infraestructura, comunicación e información documentada controlada. La operación cubre desde los requisitos del cliente hasta la entrega: diseño, proveedores externos, producción, liberación y control de las salidas no conformes.",
      "quiz": [
        {
          "prompt": "¿Cuál es un ejemplo de información documentada que se conserva como evidencia?",
          "options": [
            "Un procedimiento",
            "Un registro de control completado",
            "La política de calidad",
            "Un manual de bienvenida"
          ],
          "correct": 1,
          "explanation": "Los registros evidencian lo realizado."
        },
        {
          "prompt": "La toma de conciencia exige que cada persona conozca:",
          "options": [
            "El salario de su jefe",
            "Los precios de la competencia",
            "Su contribución al sistema y las consecuencias de no cumplir",
            "El número de la norma de memoria"
          ],
          "correct": 2,
          "explanation": "Además, la política y los objetivos de la calidad."
        },
        {
          "prompt": "Antes de comprometerse con un pedido, la organización debe:",
          "options": [
            "Revisar que puede cumplir los requisitos",
            "Cobrar por adelantado",
            "Pedir permiso al auditor",
            "Despachar de inmediato"
          ],
          "correct": 0,
          "explanation": "Es la revisión de los requisitos del cliente."
        },
        {
          "prompt": "¿Qué se hace primero con un producto no conforme?",
          "options": [
            "Despacharlo con descuento",
            "Ocultarlo",
            "Esperar al reclamo",
            "Identificarlo y separarlo"
          ],
          "correct": 3,
          "explanation": "Para evitar su uso o entrega no intencionada."
        }
      ]
    },
    {
      "title": "Evaluación, mejora y certificación",
      "lessons": [
        {
          "title": "Seguimiento, auditoría interna y revisión por la dirección",
          "minutes": 25,
          "content": "## Seguimiento y medición\n\nLa organización decide **qué** medir, **cómo**, **cuándo** y **cuándo analizar** los resultados. Incluye la **satisfacción del cliente**: encuestas, reclamos, felicitaciones, devoluciones, recompra.\n\n## Auditoría interna\n\nSe realizan a intervalos planificados para verificar que el sistema cumple los requisitos propios y los de la norma, y que se implementa y mantiene eficazmente. Los auditores deben ser objetivos e imparciales (ver CA-007).\n\n## Revisión por la dirección\n\nLa alta dirección revisa el sistema periódicamente con datos: resultados de auditorías, satisfacción de clientes, cumplimiento de objetivos, desempeño de procesos y proveedores, no conformidades, riesgos y oportunidades, recursos. Sus **salidas** son decisiones sobre mejoras, cambios y recursos.",
          "example": "En su revisión semestral, la dirección de una empresa de servicios vio que el 40 % de los reclamos venía de una sola sucursal. Decidió reforzar la capacitación en esa sucursal y asignó un supervisor; tres meses después se verificó el resultado.",
          "activity": "Nombre dos indicadores de su área. ¿Quién los mide, cada cuánto y a quién se presentan?"
        },
        {
          "title": "No conformidad, acción correctiva y mejora continua",
          "minutes": 25,
          "content": "## Ante una no conformidad\n\n1. **Reaccionar**: controlar y corregir (corrección inmediata).\n2. **Analizar la causa** (5 porqués, Ishikawa; ver CA-005).\n3. Verificar si existen o podrían ocurrir no conformidades similares.\n4. **Implementar acciones correctivas** que eliminen la causa.\n5. **Revisar la eficacia** de las acciones.\n6. Actualizar riesgos y oportunidades y el sistema, si corresponde.\n\n| Corrección | Acción correctiva |\n|---|---|\n| Reemplazar la caja dañada que llegó al cliente | Cambiar el método de estiba que causaba los golpes |\n| Actúa sobre el efecto | Actúa sobre la causa |\n\n## Mejora continua\n\nLa organización debe mejorar continuamente la conveniencia, adecuación y eficacia del sistema, usando los resultados del análisis, la revisión por la dirección y las ideas de las personas.",
          "caseStudy": "Por tercera vez en el año un cliente reclama facturas con precios desactualizados. Cada vez se emitió una nota de crédito y se cerró el reclamo. ¿Qué falta? Proponga cómo seguir.",
          "activity": "Recuerde un problema repetitivo de su área. Distinga la corrección que se aplicó y la acción correctiva que eliminaría la causa."
        },
        {
          "title": "El camino a la certificación y la transición",
          "minutes": 25,
          "content": "## Etapas habituales\n\n| Etapa | Qué ocurre |\n|---|---|\n| Diagnóstico | Comparar la situación actual con los requisitos |\n| Implementación | Definir procesos, documentar, capacitar, generar registros (varios meses) |\n| Auditoría interna y revisión por la dirección | Al menos un ciclo completo antes de certificar |\n| Auditoría de certificación etapa 1 | Revisión de documentación y preparación |\n| Auditoría de certificación etapa 2 | Evaluación en sitio de la implementación y eficacia |\n| Certificado | Vigencia habitual de tres años, con auditorías de seguimiento periódicas y una recertificación |\n\n## Transición de 2015 a 2026\n\n- Conseguir la norma nueva y comparar los cambios con el sistema actual (análisis de brechas).\n- Ajustar liderazgo y cultura de calidad, riesgos y oportunidades, gestión de cambios y contexto (incluido el cambio climático).\n- Capacitar a la dirección, a los auditores internos y al personal clave.\n- Acordar con el organismo de certificación la auditoría de transición, dentro del plazo informado.\n\n**Su papel en una auditoría externa:** responder con la verdad, mostrar cómo trabaja y los registros reales, y decir \"no lo sé, le consulto a quien corresponde\" cuando no sepa.",
          "example": "Una empresa certificada con la edición 2015 hizo un análisis de brechas en octubre de 2026. Encontró que tenía bien cubiertos los procesos, pero que su matriz de riesgos no consideraba oportunidades y que la cultura de calidad no tenía ninguna acción concreta. Preparó un plan de seis meses.",
          "activity": "Prepare tres respuestas para un auditor externo: qué hace en su puesto, cómo sabe que lo hace bien y qué registro lo demuestra."
        }
      ],
      "summary": "La organización mide, analiza y evalúa su desempeño, realiza auditorías internas y revisiones por la dirección. Las no conformidades se tratan eliminando sus causas y el sistema se mejora de forma continua. La certificación verifica todo esto mediante auditorías de un organismo independiente.",
      "quiz": [
        {
          "prompt": "¿Cuál es la diferencia entre corrección y acción correctiva?",
          "options": [
            "Son lo mismo",
            "La corrección elimina la causa",
            "La acción correctiva actúa sobre la causa; la corrección, sobre el efecto",
            "La acción correctiva es opcional siempre"
          ],
          "correct": 2,
          "explanation": "Una corrige el resultado; la otra evita que se repita."
        },
        {
          "prompt": "¿Qué revisa la alta dirección en la revisión por la dirección?",
          "options": [
            "Solo las ventas",
            "El desempeño del sistema con datos: auditorías, clientes, objetivos, procesos",
            "El color de los uniformes",
            "Los currículum de los candidatos"
          ],
          "correct": 1,
          "explanation": "Y decide mejoras, cambios y recursos."
        },
        {
          "prompt": "¿Qué ocurre en la auditoría de certificación etapa 2?",
          "options": [
            "Se evalúa en sitio la implementación y eficacia del sistema",
            "Se compra la norma",
            "Se escribe la política",
            "Se paga la matrícula de ISO"
          ],
          "correct": 0,
          "explanation": "La etapa 1 revisa la documentación y preparación."
        },
        {
          "prompt": "¿Cuál es la actitud correcta ante una pregunta de un auditor que no sabe responder?",
          "options": [
            "Inventar una respuesta",
            "Decir que no existe ese proceso",
            "Retirarse de la entrevista",
            "Decir que no lo sabe y consultar a quien corresponde"
          ],
          "correct": 3,
          "explanation": "La honestidad es parte de la cultura de calidad."
        }
      ]
    }
  ],
  "finalExam": {
    "questionsPerAttempt": 10,
    "questions": [
      {
        "prompt": "ISO 9001 se aplica a:",
        "options": [
          "Solo fábricas grandes",
          "Solo empresas exportadoras",
          "Cualquier organización, sin importar su tamaño o rubro",
          "Solo empresas públicas"
        ],
        "correct": 2,
        "explanation": "Es una norma genérica."
      },
      {
        "prompt": "¿Cuál de las normas de la familia es certificable?",
        "options": [
          "ISO 9001",
          "ISO 9000",
          "ISO 9004",
          "ISO 19011"
        ],
        "correct": 0,
        "explanation": "Las demás son de vocabulario u orientación."
      },
      {
        "prompt": "¿Cuál NO es uno de los siete principios de la gestión de la calidad?",
        "options": [
          "Enfoque al cliente",
          "Mejora",
          "Gestión de las relaciones",
          "Maximización del precio de venta"
        ],
        "correct": 3,
        "explanation": "Los siete principios están descritos en ISO 9000."
      },
      {
        "prompt": "La edición ISO 9001:2026:",
        "options": [
          "Elimina la estructura de cláusulas",
          "Es una evolución que mantiene la estructura y los principios conocidos",
          "Solo aplica a empresas de tecnología",
          "Prohíbe los documentos en papel"
        ],
        "correct": 1,
        "explanation": "Introduce cambios específicos de claridad y relevancia."
      },
      {
        "prompt": "La cláusula 8 de la norma trata sobre:",
        "options": [
          "La operación",
          "El liderazgo",
          "El contexto",
          "La mejora"
        ],
        "correct": 0,
        "explanation": "Desde los requisitos del cliente hasta la entrega."
      },
      {
        "prompt": "Las partes interesadas pertinentes son:",
        "options": [
          "Solo los accionistas",
          "Solo los clientes",
          "Personas u organizaciones que afectan o se ven afectadas por la organización",
          "Solo los auditores"
        ],
        "correct": 2,
        "explanation": "Incluye clientes, funcionarios, proveedores, autoridades y otros."
      },
      {
        "prompt": "¿Qué debe hacerse si un requisito de la norma no aplica al alcance?",
        "options": [
          "Ignorarlo sin más",
          "Justificarlo",
          "Cambiar de norma",
          "Pedir permiso a ISO"
        ],
        "correct": 1,
        "explanation": "Por ejemplo, diseño y desarrollo en una distribuidora."
      },
      {
        "prompt": "Un objetivo de calidad debe ser:",
        "options": [
          "Secreto",
          "Ambiguo para no fallar",
          "Igual para todas las empresas",
          "Medible y coherente con la política"
        ],
        "correct": 3,
        "explanation": "Con responsable, plazo y forma de evaluar."
      },
      {
        "prompt": "Un registro confiable se completa:",
        "options": [
          "Al final del mes, de memoria",
          "En el momento, con datos reales",
          "Solo cuando viene el auditor",
          "Por el jefe, en nombre de todos"
        ],
        "correct": 1,
        "explanation": "Es evidencia de lo que realmente se hizo."
      },
      {
        "prompt": "Ante un producto no conforme, la organización debe:",
        "options": [
          "Identificarlo, separarlo y decidir su tratamiento",
          "Mezclarlo con el producto conforme",
          "Despacharlo si nadie lo nota",
          "Eliminar el registro"
        ],
        "correct": 0,
        "explanation": "Y registrar la decisión y quién autorizó."
      },
      {
        "prompt": "¿Qué enfatiza la edición 2026 en el liderazgo?",
        "options": [
          "La firma de documentos",
          "El control de horarios",
          "La cultura de calidad y el comportamiento ético",
          "La reducción de auditorías"
        ],
        "correct": 2,
        "explanation": "La calidad no es tarea de un solo departamento."
      },
      {
        "prompt": "¿Cuánto dura habitualmente el período de transición informado para pasar de la edición 2015 a la 2026?",
        "options": [
          "Un mes",
          "Seis meses",
          "Diez años",
          "Alrededor de tres años, a confirmar con el organismo de certificación"
        ],
        "correct": 3,
        "explanation": "El plazo exacto lo informa el organismo de certificación."
      }
    ]
  },
  "resources": [
    {
      "title": "Mapa de procesos modelo",
      "description": "Procesos estratégicos, operativos y de apoyo con sus interacciones."
    },
    {
      "title": "Ficha de proceso",
      "description": "Entradas, salidas, responsables, indicadores, riesgos y registros."
    },
    {
      "title": "Matriz de contexto y partes interesadas",
      "description": "Cuestiones internas y externas, partes interesadas y sus requisitos."
    },
    {
      "title": "Matriz de riesgos y oportunidades",
      "description": "Probabilidad, impacto, acciones, responsables y seguimiento."
    },
    {
      "title": "Lista de verificación para el análisis de brechas 2015–2026",
      "description": "Temas a revisar para la transición a la nueva edición."
    }
  ],
  "references": [
    {
      "title": "ISO 9001:2026 — Sistemas de gestión de la calidad. Requisitos (6.ª edición)",
      "publisher": "International Organization for Standardization (ISO)",
      "year": 2026
    },
    {
      "title": "ISO 9000:2015 — Sistemas de gestión de la calidad. Fundamentos y vocabulario",
      "publisher": "ISO"
    },
    {
      "title": "ISO 19011:2018 — Directrices para la auditoría de los sistemas de gestión",
      "publisher": "ISO"
    },
    {
      "title": "ISO launches update to world's most widely used quality management standard (comunicado, 16/09/2026)",
      "publisher": "iso.org"
    },
    {
      "title": "Juran's Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)",
      "publisher": "Joseph A. De Feo (ed.). McGraw-Hill",
      "year": 2016
    }
  ]
};

export default course;
