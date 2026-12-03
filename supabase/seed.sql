-- GENERADO AUTOMÁTICAMENTE por scripts/build-seed.ts — no editar a mano.
begin;

-- Planes comerciales iniciales (precios de referencia, editables por el superadministrador)
-- PRECIOS DE EJEMPLO en guaraníes: el superadministrador los ajusta en /admin/planes.
insert into public.plans (code, name, description, currency, price_monthly, price_yearly, max_users, max_storage_mb, max_ai_tokens_month, allows_custom_subdomain, features) values
  ('trial', 'Prueba gratuita', 'Prueba de 14 días con biblioteca global', 'PYG', 0, 0, 25, 500, 50000, false, '{"trial_days":14}'),
  ('esencial', 'Esencial', 'Pymes que inician su programa de capacitación', 'PYG', 350000, 3500000, 50, 2048, 200000, false, '{}'),
  ('profesional', 'Profesional', 'Empresas en crecimiento con contenidos propios', 'PYG', 1050000, 10500000, 250, 10240, 1000000, false, '{"advanced_reports":true}'),
  ('corporativo', 'Corporativo', 'Organizaciones con varias sucursales', 'PYG', 2800000, 28000000, 1000, 51200, 5000000, true, '{"advanced_reports":true,"custom_domain":true,"priority_support":true}')
on conflict (code) do nothing;

-- Academias
insert into public.course_categories (id, code, name, sort_order) values ('38fdb0bd-8283-4e69-ac0f-e977ae7ebe37', 'CS', 'Ciberseguridad y Cultura Digital', 1) on conflict (code) do update set name = excluded.name;
insert into public.course_categories (id, code, name, sort_order) values ('d27c4343-1cfc-44c7-ae03-d919b463b595', 'IA', 'Inteligencia Artificial y Productividad', 2) on conflict (code) do update set name = excluded.name;
insert into public.course_categories (id, code, name, sort_order) values ('e32fe501-023b-4a03-abab-53ee8393a87e', 'CA', 'Calidad y Mejora Continua', 3) on conflict (code) do update set name = excluded.name;
insert into public.course_categories (id, code, name, sort_order) values ('28329946-8960-40ca-aeb7-ade7927ef578', 'BM', 'Buenas Prácticas de Manufactura e Inocuidad', 4) on conflict (code) do update set name = excluded.name;
insert into public.course_categories (id, code, name, sort_order) values ('b0b26621-6652-41d2-a576-0d5ff3bebb64', 'HB', 'Habilidades y Desarrollo Profesional', 5) on conflict (code) do update set name = excluded.name;

-- CA-001 · Metodología 5S (v1.0.0)
delete from public.courses where id = 'cf32a381-c92d-4f23-a47f-6243b1459603';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('cf32a381-c92d-4f23-a47f-6243b1459603', null, 'CA-001', 'Metodología 5S', (select id from public.course_categories where code = 'CA'), 'Curso práctico para implementar y sostener la metodología 5S en oficinas, plantas industriales y depósitos. Recorre cada una de las cinco etapas con herramientas concretas, ejemplos de empresas latinoamericanas, un modelo de auditoría y un tablero de indicadores para medir el avance.', 'Todos los funcionarios, supervisores de área, encargados de depósito, personal administrativo y de planta.', 'basico', 300, array['Explicar el propósito y los beneficios de cada una de las 5S.','Aplicar la técnica de tarjeta roja para clasificar elementos necesarios e innecesarios.','Diseñar la ubicación de materiales según frecuencia de uso y aplicar controles visuales.','Convertir la limpieza en inspección e identificar fuentes de suciedad.','Redactar estándares visuales y rutinas que sostengan las mejoras.','Planificar una implementación 5S, realizar auditorías y calcular indicadores de cumplimiento.']::text[], array['Ninguno.']::text[], array['Orden y organización del puesto de trabajo','Trabajo en equipo','Mejora continua','Disciplina operativa']::text[], 70, null, false, null, '{"references":[{"title":"5 Pillars of the Visual Workplace: The Sourcebook for 5S Implementation","publisher":"Hiroyuki Hirano. Productivity Press","year":1995},{"title":"The 5S''s: Five Keys to a Total Quality Environment","publisher":"Takashi Osada. Asian Productivity Organization","year":1991},{"title":"Gemba Kaizen: A Commonsense, Low-Cost Approach to Management","publisher":"Masaaki Imai. McGraw-Hill","year":1997}],"resources":[{"title":"Plantilla de tarjeta roja","description":"Formato imprimible con los campos mínimos para la etapa de clasificación."},{"title":"Lista de verificación de auditoría 5S (15 ítems, escala 0–4)","description":"Modelo editable para auditorías mensuales con cálculo automático del porcentaje."},{"title":"Plan de limpieza por área","description":"Tabla con qué limpiar, método, frecuencia, responsable y tiempo estimado."},{"title":"Guía de código de colores para demarcación","description":"Plantilla para que la empresa defina y documente su propio código de colores."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('7ec5e567-911b-4319-a73b-d4956ce27b6f', 'cf32a381-c92d-4f23-a47f-6243b1459603', 1, 'Fundamentos de la metodología 5S', 'Las 5S son cinco prácticas de origen japonés —clasificar, ordenar, limpiar, estandarizar y disciplina— que crean un lugar de trabajo seguro, eficiente y visualmente controlado. Son la base de otras herramientas de mejora y requieren participación de todos, apoyo de la dirección y medición periódica.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('1532f745-07b3-4d4c-a936-a0e20b23a588', '7ec5e567-911b-4319-a73b-d4956ce27b6f', 1, '¿Qué son las 5S y por qué importan?', '## Origen y significado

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
- **No son un fin en sí mismo.** Son la base para trabajar con calidad, seguridad y productividad, y facilitan otras herramientas como Kaizen o Lean.', 'Una distribuidora de repuestos midió durante una semana el tiempo que sus vendedores de mostrador demoraban en encontrar piezas: en promedio 4 minutos por pedido. Con 120 pedidos diarios, eso representaba 8 horas de trabajo perdidas por día, el equivalente a una persona a tiempo completo dedicada solamente a buscar.', null, 'Durante una jornada, anote cada vez que busca algo (un archivo, una herramienta, un insumo) y cuánto tiempo le lleva. Al final del día sume el total y compárelo con su jornada laboral.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('47a390e7-8aca-4770-a893-e5608a6f80f5', '7ec5e567-911b-4319-a73b-d4956ce27b6f', 2, 'Roles, beneficios y factores de éxito', '## Roles en un programa 5S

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
- No eliminar las causas de la suciedad y limpiar siempre lo mismo.', null, 'Una empresa de servicios contables lanzó un "Día 5S" en todas sus oficinas sin preparación previa. Se descartaron carpetas que luego resultaron necesarias para una inspección tributaria y, tres meses después, los escritorios estaban igual que antes. ¿Qué factores de éxito se omitieron? Proponga cómo debería haberse planificado.', 'Identifique en su empresa un área candidata a piloto. Justifique su elección con tres criterios: impacto, visibilidad y disposición del equipo.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('408ea8f2-00b5-4b1a-a6a7-fe240a75bdc1', 'cf32a381-c92d-4f23-a47f-6243b1459603', '7ec5e567-911b-4319-a73b-d4956ce27b6f', 'module', 'Evaluación: Fundamentos de la metodología 5S');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2c8c2da4-0ca9-438e-a8a7-fc7c4ee64f07', '408ea8f2-00b5-4b1a-a6a7-fe240a75bdc1', 1, '¿Cuál es el orden correcto de las 5S?', '["Ordenar, clasificar, estandarizar, limpiar, disciplina","Estandarizar, clasificar, ordenar, limpiar, disciplina","Limpiar, ordenar, clasificar, disciplina, estandarizar","Clasificar, ordenar, limpiar, estandarizar, disciplina"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2c8c2da4-0ca9-438e-a8a7-fc7c4ee64f07', 3, 'La secuencia es Seiri (clasificar), Seiton (ordenar), Seiso (limpiar), Seiketsu (estandarizar) y Shitsuke (disciplina). Cada etapa se apoya en la anterior.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e8a5857d-fadb-48f7-adfd-06d1819bbbbe', '408ea8f2-00b5-4b1a-a6a7-fe240a75bdc1', 2, '¿Por qué una jornada de limpieza aislada no equivale a implementar 5S?', '["Porque sin estandarización y disciplina el desorden reaparece","Porque la limpieza no forma parte de las 5S","Porque las 5S solo se aplican en fábricas","Porque requiere certificación externa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e8a5857d-fadb-48f7-adfd-06d1819bbbbe', 0, 'Las 5S buscan sostener las mejoras en el tiempo. Sin estándares y hábitos, las condiciones vuelven a deteriorarse.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('142fa60c-9412-439b-a148-d5ebd3d5acc4', '408ea8f2-00b5-4b1a-a6a7-fe240a75bdc1', 3, '¿Quién es responsable de aplicar las 5S en un puesto de trabajo?', '["Cada persona en su propia área, con apoyo de su líder","Un auditor externo","Solo el coordinador 5S","Solo el personal de limpieza"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('142fa60c-9412-439b-a148-d5ebd3d5acc4', 0, 'Cada funcionario es responsable de su área; los líderes y el coordinador facilitan, capacitan y verifican.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1fe12bde-2168-4a59-a192-3f5de11ed252', '408ea8f2-00b5-4b1a-a6a7-fe240a75bdc1', 4, '¿Cuál es un error frecuente al iniciar un programa 5S?', '["Tomar fotografías del estado inicial","Medir con una auditoría base","Comprar estanterías y etiquetas antes de clasificar","Elegir un área piloto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1fe12bde-2168-4a59-a192-3f5de11ed252', 2, 'Primero se elimina lo innecesario. Comprar mobiliario antes de clasificar suele llevar a ordenar objetos que deberían descartarse.');
insert into public.course_modules (id, course_id, position, title, summary) values ('71fb6f9e-5b02-46e2-abb4-7aedc7df83e9', 'cf32a381-c92d-4f23-a47f-6243b1459603', 2, 'Seiri — Clasificar', 'Clasificar consiste en separar lo necesario de lo innecesario y decidir qué hacer con cada elemento. La técnica de tarjeta roja, un área de cuarentena y criterios claros de frecuencia de uso permiten liberar espacio sin descartar elementos valiosos ni documentos con obligación de conservación.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('da2de080-fb93-4a44-a50e-41b765254e34', '71fb6f9e-5b02-46e2-abb4-7aedc7df83e9', 1, 'Criterios para distinguir lo necesario', '## La pregunta central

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
- **Activos fijos:** su baja requiere autorización y registro contable.', 'En el depósito de una industria plástica se encontraron 37 moldes de productos discontinuados hacía más de cinco años. Tras evaluarlos con producción y comercial, se vendieron 30 como chatarra y se liberaron 60 m² de estanterías.', null, 'Recorra su puesto de trabajo y haga una lista de 10 elementos. Clasifique cada uno según la tabla de frecuencia de uso e indique la decisión que tomaría.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('da46e5df-9ceb-47b8-a53a-a68c46f851e9', '71fb6f9e-5b02-46e2-abb4-7aedc7df83e9', 2, 'La técnica de tarjeta roja', '## ¿Qué es?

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
- Valor recuperado por venta de excedentes.', null, 'En una oficina administrativa se colocaron 85 tarjetas rojas. A los 30 días se habían resuelto 40 y las demás seguían en el área de cuarentena, que se convirtió en un nuevo depósito desordenado. Identifique qué falló en el procedimiento y proponga tres medidas correctivas.', 'Diseñe una tarjeta roja para su empresa con los datos mínimos indicados y defina quién autoriza la disposición final de cada categoría.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('957e45d7-1337-4379-ab44-78f5e22bb490', 'cf32a381-c92d-4f23-a47f-6243b1459603', '71fb6f9e-5b02-46e2-abb4-7aedc7df83e9', 'module', 'Evaluación: Seiri — Clasificar');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a188bb0a-78bb-47c9-a580-d6b5113613fe', '957e45d7-1337-4379-ab44-78f5e22bb490', 1, 'Un elemento se usa aproximadamente una vez al mes. ¿Dónde conviene ubicarlo?', '["En el sector, en una zona menos accesible","En el área de cuarentena","Descartarlo inmediatamente","Sobre el escritorio"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a188bb0a-78bb-47c9-a580-d6b5113613fe', 0, 'Los elementos de uso mensual permanecen en el sector, pero no ocupan el espacio de acceso inmediato reservado a los de uso diario.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('34c65a07-06ff-47f1-a79f-28b9b5a42aa1', '957e45d7-1337-4379-ab44-78f5e22bb490', 2, '¿Para qué sirve el área de cuarentena?', '["Para guardar objetos personales","Para guardar productos terminados","Para almacenar definitivamente lo innecesario","Para dar un plazo en que otros sectores puedan reclamar elementos antes de decidir su destino"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('34c65a07-06ff-47f1-a79f-28b9b5a42aa1', 3, 'La cuarentena evita descartes impulsivos y permite que alguien justifique el uso de un elemento antes de la decisión final.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('17ec5814-911d-4d67-a6c3-c1c9843cb387', '957e45d7-1337-4379-ab44-78f5e22bb490', 3, 'Antes de descartar archivos antiguos, ¿qué debe verificarse?', '["Nada, si están en papel","Que ocupen mucho espacio","Los plazos legales y contractuales de conservación con el área responsable","Que tengan más de un año"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('17ec5814-911d-4d67-a6c3-c1c9843cb387', 2, 'Muchos documentos tienen plazos obligatorios de conservación. Su eliminación sin verificar puede generar incumplimientos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aa679553-ea26-421e-a497-49611c212107', '957e45d7-1337-4379-ab44-78f5e22bb490', 4, '¿Cuál es un indicador adecuado para la etapa de clasificación?', '["Cantidad de horas extra","Número de clientes nuevos","Metros de estantería liberados","Temperatura del depósito"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aa679553-ea26-421e-a497-49611c212107', 2, 'El espacio liberado y las tarjetas resueltas reflejan directamente el resultado de clasificar.');
insert into public.course_modules (id, course_id, position, title, summary) values ('d7fbbb56-a7ff-4486-a719-c9ade4a36eee', 'cf32a381-c92d-4f23-a47f-6243b1459603', 3, 'Seiton — Ordenar', 'Ordenar es asignar un lugar definido, identificado y lógico a cada elemento necesario, según su frecuencia de uso y la secuencia del trabajo. Los controles visuales —demarcaciones, siluetas, etiquetas y códigos de color— permiten detectar de un vistazo lo que falta o está fuera de lugar.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('9e13a1ec-d629-4338-ac32-0ad4716d7192', 'd7fbbb56-a7ff-4486-a719-c9ade4a36eee', 1, 'Principios para ubicar los elementos', '## Un lugar para cada cosa y cada cosa en su lugar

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

Usar un código simple y consistente, por ejemplo **Estante–Nivel–Posición** (E2-N3-P05). La codificación debe estar escrita en el lugar y en el listado o sistema de inventario.', 'En un taller de mantenimiento se pintaron siluetas de cada herramienta en un tablero junto a la línea. El supervisor detecta en segundos qué herramienta falta al final del turno y se redujeron las pérdidas de herramientas.', null, 'Dibuje un croquis de su puesto o estantería y proponga una nueva ubicación aplicando al menos tres de los principios vistos.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('42472ba4-b2bc-4d3e-a7af-33ab6fe6e100', 'd7fbbb56-a7ff-4486-a719-c9ade4a36eee', 2, 'Controles visuales', '## Gestión visual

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

- Estructura de carpetas compartidas con nombres estandarizados (por ejemplo, `AAAA-MM-DD_Cliente_TipoDocumento_v01`).
- Eliminación de duplicados y versiones obsoletas, respetando las políticas de conservación.
- Escritorio de computadora sin archivos sueltos.
- Bandeja de correo organizada con reglas y carpetas.

> El objetivo es el mismo: encontrar rápido, evitar errores y reducir el riesgo de usar información desactualizada.', null, 'En el depósito de una distribuidora de alimentos se demarcaron áreas con cinta amarilla, pero no se definió qué significaba cada color. A los dos meses había cajas en zonas de tránsito y productos vencidos mezclados con los vigentes. Proponga un código de colores y una regla FIFO aplicable a ese depósito.', 'Proponga una estructura de carpetas para la información digital de su área con una convención de nombres de archivos.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('7e3be35e-6685-42ad-a0f6-bb5c6598dccd', 'cf32a381-c92d-4f23-a47f-6243b1459603', 'd7fbbb56-a7ff-4486-a719-c9ade4a36eee', 'module', 'Evaluación: Seiton — Ordenar');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6611a610-fcc4-4ee8-af06-6ad9580ed5db', '7e3be35e-6685-42ad-a0f6-bb5c6598dccd', 1, '¿Qué principio indica ubicar más cerca lo que se usa con mayor frecuencia?', '["Demarcación","Frecuencia de uso","FIFO","Tarjeta roja"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6611a610-fcc4-4ee8-af06-6ad9580ed5db', 1, 'La frecuencia de uso determina la distancia al punto de trabajo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6cfc6291-04f5-4f66-ac9e-c0a79d73af5e', '7e3be35e-6685-42ad-a0f6-bb5c6598dccd', 2, '¿Qué significa FIFO aplicado al almacenamiento?', '["Lo último que ingresa se usa primero","Lo primero que ingresa se usa primero","Se almacena por tamaño","Se almacena por color"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6cfc6291-04f5-4f66-ac9e-c0a79d73af5e', 1, 'FIFO (first in, first out) asegura que se utilicen primero los productos más antiguos y reduce vencimientos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c9993151-bd7b-4bd3-af2d-c7520eed4375', '7e3be35e-6685-42ad-a0f6-bb5c6598dccd', 3, '¿Cuál es la función principal de un control visual?', '["Decorar el área","Reemplazar la capacitación","Registrar asistencia","Mostrar de inmediato si una situación es normal o anormal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c9993151-bd7b-4bd3-af2d-c7520eed4375', 3, 'La gestión visual permite detectar anomalías sin buscar ni preguntar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('61d2d8d6-6229-4df9-a3dd-b466f53c5a07', '7e3be35e-6685-42ad-a0f6-bb5c6598dccd', 4, '¿Las 5S se pueden aplicar a la información digital?', '["Sí, por ejemplo con estructuras de carpetas y nombres estandarizados","Solo si hay un sistema ERP","Solo en empresas tecnológicas","No, solo a objetos físicos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('61d2d8d6-6229-4df9-a3dd-b466f53c5a07', 0, 'Clasificar, ordenar y estandarizar archivos digitales reduce tiempos de búsqueda y errores por versiones desactualizadas.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c33e96eb-1352-44fa-afee-831018eb0c33', 'cf32a381-c92d-4f23-a47f-6243b1459603', 4, 'Seiso — Limpiar', 'Limpiar en el sentido de las 5S es también inspeccionar: al limpiar se detectan fugas, desgastes y anomalías. Se asignan responsables y frecuencias, y se atacan las fuentes de suciedad para que la limpieza sea cada vez más simple.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('7c125d3d-6e0f-4561-a9a3-9185261b70e9', 'c33e96eb-1352-44fa-afee-831018eb0c33', 1, 'Limpiar es inspeccionar', '## Más allá de la apariencia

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
- Utilizar productos de limpieza según su ficha técnica y no mezclarlos.', 'En una planta de envasado, los operadores comenzaron a limpiar sus máquinas cinco minutos antes del cierre de turno con una lista de verificación. En el primer mes detectaron dos rodamientos con ruido anormal que fueron reemplazados antes de que provocaran una parada.', null, 'Elabore el plan de limpieza de su puesto con la tabla propuesta e incluya al menos dos puntos de inspección.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('c8136e50-50c1-4b2c-af39-008117a90221', 'c33e96eb-1352-44fa-afee-831018eb0c33', 2, 'Eliminar las fuentes de suciedad', '## Limpiar menos, ensuciando menos

Si siempre se limpia lo mismo, el problema no está resuelto. El siguiente nivel de Seiso es **identificar y eliminar las fuentes de suciedad**.

## Pasos

1. **Registrar** dónde aparece la suciedad, de qué tipo es y con qué frecuencia.
2. **Rastrear el origen:** goteo, polvo del proceso, embalajes, tránsito de personas o vehículos.
3. **Analizar la causa** con herramientas simples como los cinco porqués.
4. **Implementar contramedidas:** reparar fugas, instalar protecciones o colectores, cambiar el embalaje, modificar el recorrido.
5. **Verificar** si la frecuencia o el tiempo de limpieza disminuyeron.

## Lugares de difícil acceso

Si un lugar es difícil de limpiar, suele ser también difícil de inspeccionar. Proponer mejoras: tapas transparentes, accesos desmontables, mobiliario elevado del piso.', null, 'En un centro de distribución se barría el mismo pasillo tres veces por turno por restos de film plástico. Al analizar la causa se encontró que el corte del film se hacía en el pasillo por falta de una mesa de embalaje. ¿Qué contramedida propondría y cómo mediría su efecto?', 'Identifique una fuente de suciedad recurrente en su área y aplique los cinco porqués para encontrar su causa.', 15);
insert into public.assessments (id, course_id, module_id, kind, title) values ('566909de-0d4c-46dd-a4a1-33f75ad12fdc', 'cf32a381-c92d-4f23-a47f-6243b1459603', 'c33e96eb-1352-44fa-afee-831018eb0c33', 'module', 'Evaluación: Seiso — Limpiar');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fd660735-05c2-4a2c-a334-5d7a5cb101d2', '566909de-0d4c-46dd-a4a1-33f75ad12fdc', 1, 'En las 5S, ¿por qué se dice que limpiar es inspeccionar?', '["Porque la limpieza la hace un inspector","Porque se debe limpiar antes de cada auditoría","Porque al limpiar se detectan anomalías como fugas o desgastes","Porque reemplaza el mantenimiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fd660735-05c2-4a2c-a334-5d7a5cb101d2', 2, 'El contacto cercano con el equipo durante la limpieza permite detectar problemas antes de que causen fallas o accidentes.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e574e1d3-708d-423e-ae8d-1b8a0c1e4afc', '566909de-0d4c-46dd-a4a1-33f75ad12fdc', 2, '¿Qué indica que hay que atacar la fuente de suciedad?', '["Que se limpia repetidamente el mismo lugar por la misma causa","Que el área está limpia","Que el personal es nuevo","Que hay pocos productos de limpieza"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e574e1d3-708d-423e-ae8d-1b8a0c1e4afc', 0, 'La suciedad recurrente señala una causa que, si se elimina, reduce el esfuerzo de limpieza.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4594463d-b2ac-4b3a-a441-e8b9c2272bac', '566909de-0d4c-46dd-a4a1-33f75ad12fdc', 3, '¿Qué precaución de seguridad corresponde al limpiar una máquina?', '["Aplicar los procedimientos de bloqueo y no limpiar equipos energizados","Limpiarla en funcionamiento para ahorrar tiempo","Mezclar productos para mayor eficacia","No usar protección personal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4594463d-b2ac-4b3a-a441-e8b9c2272bac', 0, 'Limpiar equipos en movimiento o energizados es una causa frecuente de accidentes graves.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('16f5c169-c4b5-4a90-a3cb-7a62400ee2d4', '566909de-0d4c-46dd-a4a1-33f75ad12fdc', 4, '¿Qué elementos debe incluir un plan de limpieza?', '["Solo el nombre del área","Solo el horario","Solo la lista de productos","Qué limpiar, método, frecuencia, responsable y tiempo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('16f5c169-c4b5-4a90-a3cb-7a62400ee2d4', 3, 'Un plan completo define qué, cómo, cuándo y quién, lo que permite verificar su cumplimiento.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c991d75d-4d06-4f51-a86e-4efb2aa3a91f', 'cf32a381-c92d-4f23-a47f-6243b1459603', 5, 'Seiketsu y Shitsuke — Estandarizar y sostener', 'Estandarizar fija por escrito y de forma visual cómo deben mantenerse las condiciones logradas. La disciplina convierte esos estándares en hábitos mediante el ejemplo de los líderes, la capacitación, las rutinas breves, las auditorías y el reconocimiento.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('15b620c6-7e46-4fe2-ad66-cfb654c97032', 'c991d75d-4d06-4f51-a86e-4efb2aa3a91f', 1, 'Estandarizar: hacer fácil lo correcto', '## ¿Qué se estandariza?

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

El nivel más alto de estandarización busca **evitar** que el desorden ocurra: eliminar lugares donde se acumulan objetos, limitar el espacio de almacenamiento, diseñar formularios que solo permitan completar lo necesario.', 'Una cadena de farmacias creó un estándar fotográfico para la trastienda de todas sus sucursales. Los supervisores zonales verifican en cada visita comparando con la foto, y las sucursales nuevas se habilitan ya ordenadas desde el primer día.', null, 'Tome una fotografía de su puesto ordenado y conviértala en un estándar visual: señale con flechas o números los elementos y su ubicación.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('cfdcfb8d-9f79-4887-aabf-34b41cfd136c', 'c991d75d-4d06-4f51-a86e-4efb2aa3a91f', 2, 'Disciplina: del cumplimiento al hábito', '## La S más difícil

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

Ante estas señales, el líder debe actuar rápido: conversar con el equipo, identificar causas y renovar compromisos.', null, 'Una planta logró 90% de cumplimiento 5S en la primera auditoría. Seis meses después el puntaje bajó a 62%. En entrevistas, los operarios señalaron que los supervisores dejaron de participar y que las auditorías se hacían solo antes de visitas de clientes. Elabore un plan de acción de tres meses para recuperar la disciplina.', 'Defina una rutina 5S diaria de cinco minutos para su equipo: qué se hace, quién la lidera y cómo se registra.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('5e6c87ed-2d12-42c9-a223-53d35473f1c1', 'cf32a381-c92d-4f23-a47f-6243b1459603', 'c991d75d-4d06-4f51-a86e-4efb2aa3a91f', 'module', 'Evaluación: Seiketsu y Shitsuke — Estandarizar y sostener');
insert into public.questions (id, assessment_id, position, prompt, options) values ('40abb3b7-bd9d-4342-a50f-74925fa1c9d3', '5e6c87ed-2d12-42c9-a223-53d35473f1c1', 1, '¿Cuál es una característica de un buen estándar 5S?', '["Lo elabora solo la gerencia","Es extenso y detallado","No se modifica nunca","Es visual y verificable por cualquier persona"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('40abb3b7-bd9d-4342-a50f-74925fa1c9d3', 3, 'Un estándar visual y verificable facilita su cumplimiento y control por todo el equipo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a2744634-2ced-40cb-aa4b-1c43fb25b122', '5e6c87ed-2d12-42c9-a223-53d35473f1c1', 2, '¿Qué práctica contribuye más a la disciplina?', '["Hacer auditorías solo antes de visitas de clientes","Sancionar cada desvío","Delegar todo al coordinador","El ejemplo de los líderes y las rutinas diarias breves"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a2744634-2ced-40cb-aa4b-1c43fb25b122', 3, 'La disciplina se construye con ejemplo, hábitos y reconocimiento, no solo con control.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9a0dd7f6-1b28-44f0-a213-586b8e0536b3', '5e6c87ed-2d12-42c9-a223-53d35473f1c1', 3, '¿Qué es una lección de un punto (one point lesson)?', '["Una auditoría de un solo punto","Una sanción","Un indicador financiero","Un documento breve y visual que explica una práctica concreta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9a0dd7f6-1b28-44f0-a213-586b8e0536b3', 3, 'Es una herramienta de capacitación rápida, con imágenes y pocas palabras.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ef09d81e-cde3-4d69-af26-46852be20f23', '5e6c87ed-2d12-42c9-a223-53d35473f1c1', 4, '¿Cuál es una señal de que la disciplina se está debilitando?', '["Los nuevos ingresos reciben capacitación 5S","Aumentan las propuestas de mejora","Los estándares se actualizan","Los puntajes de auditoría bajan durante varios períodos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ef09d81e-cde3-4d69-af26-46852be20f23', 3, 'Una tendencia descendente en las auditorías indica que los hábitos no se están sosteniendo.');
insert into public.course_modules (id, course_id, position, title, summary) values ('776325b2-cf46-47a8-a36c-12db9f524b6f', 'cf32a381-c92d-4f23-a47f-6243b1459603', 6, 'Implementación, auditorías e indicadores', 'Una implementación 5S exitosa se planifica por etapas, comienza por un área piloto y se mide con auditorías periódicas de puntaje estandarizado. Los indicadores de cumplimiento y los casos administrativos, industriales y logísticos muestran cómo adaptar la metodología a cada realidad.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('930910d7-c4e8-4d5d-ab27-69366fbd68e9', '776325b2-cf46-47a8-a36c-12db9f524b6f', 1, 'Plan de implementación y auditorías 5S', '## Etapas de implementación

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
- Shitsuke: "La rutina 5S se cumplió según el registro del período."', 'Una empresa metalúrgica audita mensualmente 12 áreas con equipos rotativos de dos personas. Los resultados se publican en un tablero en el comedor y el área con mayor mejora recibe un reconocimiento simbólico.', null, 'Construya una lista de verificación de 15 ítems (tres por cada S) para un área de su empresa usando la escala de 0 a 4.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('26bc1182-0004-451b-a1b7-acc3695839b9', '776325b2-cf46-47a8-a36c-12db9f524b6f', 2, 'Indicadores de cumplimiento y casos por tipo de organización', '## Indicadores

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

> Los resultados de cada caso son ilustrativos: cada organización debe medir su propia línea base y sus avances.', null, 'Un área obtuvo en su auditoría: Seiri 14/16, Seiton 10/16, Seiso 12/16, Seiketsu 6/16 y Shitsuke 8/16. Calcule el porcentaje de cumplimiento total y por S, identifique las dos etapas más débiles y proponga dos acciones para cada una.', 'Defina tres indicadores para el programa 5S de su área, con fórmula, frecuencia de medición, responsable y meta.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('2a562799-2f36-48b6-a297-9f0e24e92c1b', 'cf32a381-c92d-4f23-a47f-6243b1459603', '776325b2-cf46-47a8-a36c-12db9f524b6f', 'module', 'Evaluación: Implementación, auditorías e indicadores');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0122c0e6-c4d3-443f-aab8-36f5a424de7e', '2a562799-2f36-48b6-a297-9f0e24e92c1b', 1, 'Un área obtiene 48 puntos sobre un máximo de 60. ¿Cuál es su porcentaje de cumplimiento?', '["80%","60%","75%","48%"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0122c0e6-c4d3-443f-aab8-36f5a424de7e', 0, '48 ÷ 60 × 100 = 80%.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('52b1b114-8a32-484f-aee6-34f665774fbd', '2a562799-2f36-48b6-a297-9f0e24e92c1b', 2, '¿Por qué se recomiendan auditores rotativos de otras áreas?', '["Para reducir costos","Para sancionar a otras áreas","Para aportar una mirada más objetiva","Porque el área no puede autoevaluarse nunca"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('52b1b114-8a32-484f-aee6-34f665774fbd', 2, 'Quien no trabaja a diario en el área detecta con más facilidad lo que el equipo ya naturalizó.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3f752d14-4a99-4f32-a477-50ffd88ca912', '2a562799-2f36-48b6-a297-9f0e24e92c1b', 3, '¿Qué etapa va inmediatamente después del diagnóstico inicial?', '["Reconocimiento","Extensión a toda la empresa","Compra de mobiliario","Ejecución en el área piloto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3f752d14-4a99-4f32-a477-50ffd88ca912', 3, 'Con la línea base registrada, se ejecuta el piloto para aprender antes de extender.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5b2a3e95-3c02-42aa-a920-52bb3d0b95fc', '2a562799-2f36-48b6-a297-9f0e24e92c1b', 4, '¿Para qué sirve medir el cumplimiento por cada S?', '["Para identificar la etapa más débil y enfocar acciones","No tiene utilidad","Para premiar a individuos","Para reemplazar el puntaje total"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5b2a3e95-3c02-42aa-a920-52bb3d0b95fc', 0, 'El detalle por S permite priorizar acciones donde más se necesitan.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('0393d54d-1539-4036-af23-93d5f7d64aed', 'cf32a381-c92d-4f23-a47f-6243b1459603', 'final', 'Evaluación final: Metodología 5S', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('9ddae2fb-bc09-4745-abf0-397db6f104ca', '0393d54d-1539-4036-af23-93d5f7d64aed', 1, '¿Qué significa Seiri?', '["Limpiar","Ordenar","Clasificar","Estandarizar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9ddae2fb-bc09-4745-abf0-397db6f104ca', 2, 'Seiri es clasificar: separar lo necesario de lo innecesario.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('60dbbc0d-c3db-4b07-aed0-8224c422b1d9', '0393d54d-1539-4036-af23-93d5f7d64aed', 2, '¿Qué significa Seiton?', '["Disciplina","Clasificar","Limpiar","Ordenar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('60dbbc0d-c3db-4b07-aed0-8224c422b1d9', 3, 'Seiton es ordenar: un lugar para cada cosa y cada cosa en su lugar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b58b75db-23de-46e2-aa3b-a31a188e8bed', '0393d54d-1539-4036-af23-93d5f7d64aed', 3, '¿Qué significa Seiso?', '["Disciplina","Limpiar","Estandarizar","Ordenar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b58b75db-23de-46e2-aa3b-a31a188e8bed', 1, 'Seiso es limpiar, entendido también como inspeccionar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c45e74d3-30e0-407f-acee-7d1a6c86bfb6', '0393d54d-1539-4036-af23-93d5f7d64aed', 4, '¿Qué significa Seiketsu?', '["Ordenar","Clasificar","Estandarizar","Limpiar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c45e74d3-30e0-407f-acee-7d1a6c86bfb6', 2, 'Seiketsu es estandarizar para mantener las tres primeras S.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b11814a3-3aca-4e27-adaf-88d6c786ec42', '0393d54d-1539-4036-af23-93d5f7d64aed', 5, '¿Qué significa Shitsuke?', '["Limpiar","Disciplina","Ordenar","Clasificar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b11814a3-3aca-4e27-adaf-88d6c786ec42', 1, 'Shitsuke es disciplina: convertir las prácticas en hábitos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('db1d6b35-8f3a-4c80-a747-4c07867ad000', '0393d54d-1539-4036-af23-93d5f7d64aed', 6, '¿Qué herramienta se utiliza para identificar elementos cuya necesidad está en duda?', '["Kanban","Diagrama de Pareto","Siluetas","Tarjeta roja"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('db1d6b35-8f3a-4c80-a747-4c07867ad000', 3, 'La tarjeta roja identifica elementos a evaluar durante la clasificación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b0a9c666-f4c6-4ecc-a2f5-c5c51df8c22a', '0393d54d-1539-4036-af23-93d5f7d64aed', 7, 'Un elemento que nunca se usa y cuyo responsable se desconoce debe:', '["Guardarse en el escritorio del jefe","Recibir tarjeta roja y pasar a cuarentena para decidir su destino","Descartarse sin registro","Quedarse en el puesto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b0a9c666-f4c6-4ecc-a2f5-c5c51df8c22a', 1, 'Se etiqueta y evalúa ordenadamente antes de su disposición final.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1fbb5461-4efc-42b2-a226-71f6e386129a', '0393d54d-1539-4036-af23-93d5f7d64aed', 8, '¿Cuál es el propósito de las siluetas en un tablero de herramientas?', '["Decorar","Señalar herramientas defectuosas","Mostrar de inmediato qué herramienta falta","Reemplazar el inventario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1fbb5461-4efc-42b2-a226-71f6e386129a', 2, 'Es un control visual que hace evidente la ausencia de una herramienta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c31f0d37-07af-4462-a3de-36f40216dea4', '0393d54d-1539-4036-af23-93d5f7d64aed', 9, 'Si se limpia el mismo lugar varias veces por turno, lo recomendable es:', '["Identificar y eliminar la fuente de suciedad","Cambiar el producto de limpieza","Aumentar la frecuencia de limpieza","Ignorarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c31f0d37-07af-4462-a3de-36f40216dea4', 0, 'Eliminar la causa reduce el esfuerzo de limpieza de forma permanente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('393d9e32-67bb-4103-a1ec-a2477e90c0ab', '0393d54d-1539-4036-af23-93d5f7d64aed', 10, '¿Qué caracteriza a un buen estándar 5S?', '["Es visual, verificable y elaborado con quienes trabajan en el área","Es largo y técnico","Lo define un consultor externo sin consultar","Se mantiene sin cambios por años"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('393d9e32-67bb-4103-a1ec-a2477e90c0ab', 0, 'La participación y la claridad visual facilitan su cumplimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dc0399ed-ad1b-41ff-ab02-ae2235b7157b', '0393d54d-1539-4036-af23-93d5f7d64aed', 11, '¿Qué práctica fortalece la disciplina 5S?', '["Auditar solo cuando hay visitas","Sanciones sin retroalimentación","Rutinas diarias breves y ejemplo de los líderes","Eliminar el reconocimiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dc0399ed-ad1b-41ff-ab02-ae2235b7157b', 2, 'Los hábitos se construyen con constancia, ejemplo y reconocimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1af58df6-8121-462d-a6c7-b3ce8ccfadf0', '0393d54d-1539-4036-af23-93d5f7d64aed', 12, 'En una auditoría con 20 ítems calificados de 0 a 4, el área obtiene 60 puntos. Su cumplimiento es:', '["60%","75%","80%","65%"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1af58df6-8121-462d-a6c7-b3ce8ccfadf0', 1, 'Máximo: 20 × 4 = 80. Cumplimiento: 60 ÷ 80 × 100 = 75%.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bda6cb45-6474-4251-a712-f6969d8a9bfe', '0393d54d-1539-4036-af23-93d5f7d64aed', 13, '¿Qué debe verificarse antes de eliminar documentos durante Seiri?', '["Su tamaño","Los plazos legales y contractuales de conservación","Su color","Nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bda6cb45-6474-4251-a712-f6969d8a9bfe', 1, 'Algunos documentos deben conservarse por obligación legal o contractual.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('47dcf24c-e2bd-4567-adc7-c828a3a9131b', '0393d54d-1539-4036-af23-93d5f7d64aed', 14, '¿Por qué conviene comenzar con un área piloto?', '["Para evitar involucrar a la dirección","Para no medir","Para aprender y demostrar resultados antes de extender","Porque las 5S solo funcionan en un área"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('47dcf24c-e2bd-4567-adc7-c828a3a9131b', 2, 'El piloto permite ajustar el método y generar evidencia que motive a otras áreas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('21840fa2-7f54-4883-a147-83e92c3127f6', '0393d54d-1539-4036-af23-93d5f7d64aed', 15, '¿Cuál de estas afirmaciones sobre las 5S en oficinas es correcta?', '["Solo aplican al depósito de la oficina","Solo las aplica el personal de limpieza","Aplican a documentos físicos y digitales, escritorios y archivos","No aplican en oficinas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('21840fa2-7f54-4883-a147-83e92c3127f6', 2, 'Las 5S se adaptan a cualquier entorno, incluidos los administrativos y digitales.');

-- CA-002 · Mejora continua y metodología Kaizen (v1.0.0)
delete from public.courses where id = 'e420730f-38b1-493e-ac24-d40b4cf1e38f';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('e420730f-38b1-493e-ac24-d40b4cf1e38f', null, 'CA-002', 'Mejora continua y metodología Kaizen', (select id from public.course_categories where code = 'CA'), 'Curso práctico sobre la filosofía Kaizen: mejorar todos los días, un poco, con la participación de todos. Enseña a identificar oportunidades en el lugar de trabajo, organizar la participación de los funcionarios, implementar mejoras incrementales y dar seguimiento a sus resultados.', 'Funcionarios de todas las áreas, supervisores, líderes de equipo y responsables de procesos administrativos, industriales y de servicios.', 'basico', 180, array['Explicar los principios de la filosofía Kaizen y su diferencia con la innovación por grandes saltos.','Identificar oportunidades de mejora observando el lugar de trabajo (gemba) y los desperdicios.','Organizar la participación de los funcionarios mediante sistemas de sugerencias y equipos de mejora.','Ejecutar mejoras incrementales con un método estructurado y la hoja de mejora A3 simplificada.','Medir, estandarizar y reconocer las mejoras para sostenerlas en el tiempo.']::text[], array['Recomendado: CA-001 Metodología 5S.']::text[], array['Mejora continua','Trabajo en equipo','Resolución de problemas','Orientación a resultados']::text[], 70, null, false, null, '{"references":[{"title":"Kaizen: The Key to Japan''s Competitive Success","publisher":"Masaaki Imai. McGraw-Hill","year":1986},{"title":"Gemba Kaizen: A Commonsense, Low-Cost Approach to Management","publisher":"Masaaki Imai. McGraw-Hill","year":1997},{"title":"Toyota Production System: Beyond Large-Scale Production","publisher":"Taiichi Ohno. Productivity Press","year":1988},{"title":"Managing to Learn: Using the A3 Management Process","publisher":"John Shook. Lean Enterprise Institute","year":2008}],"resources":[{"title":"Formulario de sugerencias de una página","description":"Problema, idea, beneficio esperado y responsable de respuesta."},{"title":"Plantilla de hoja A3 simplificada","description":"Formato editable para documentar mejoras."},{"title":"Lista de observación de desperdicios","description":"Guía para recorrer el gemba con los ocho tipos de desperdicio."},{"title":"Modelo de tablero de mejora continua","description":"Indicadores, ideas por estado y reconocimientos."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('977cff3b-087c-4f73-a243-08b27765239d', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', 1, 'Filosofía Kaizen', 'Kaizen significa mejora continua: cambios pequeños, frecuentes y de bajo costo realizados por todas las personas de la organización. Se apoya en ir al lugar donde ocurre el trabajo, en datos, en estándares y en el respeto por las personas que hacen el trabajo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('efa12545-243a-43a7-abcf-98c5ebd134ed', '977cff3b-087c-4f73-a243-08b27765239d', 1, 'Mejorar un poco, todos los días', '## Significado

**Kaizen** es una palabra japonesa que puede traducirse como "cambio para mejor". En gestión se usa para describir la **mejora continua, gradual y con participación de todos**: directivos, mandos medios y personal operativo. La difundió internacionalmente Masaaki Imai a partir de la década de 1980.

## Kaizen e innovación

| Kaizen | Innovación |
|---|---|
| Pasos pequeños y frecuentes | Saltos grandes y ocasionales |
| Bajo costo, mucho esfuerzo de las personas | Alta inversión en tecnología o equipos |
| Participan todos | Participan especialistas |
| Mejora el proceso existente | Lo reemplaza |
| Resultados acumulativos | Resultados inmediatos pero puntuales |

Ambos son necesarios. Sin Kaizen, los beneficios de una innovación **se deterioran** con el tiempo; con Kaizen, se mantienen y amplían.

## Principios

1. **El proceso es mejorable siempre**: no hay "estado final".
2. **Ir al gemba**: el lugar real donde se crea valor (la línea, el mostrador, la ruta de reparto, la oficina). Observar los hechos reales, no suponer desde el escritorio.
3. **Datos antes que opiniones.**
4. **Estandarizar** lo que funciona: no hay mejora sin estándar que mejorar.
5. **Atacar las causas**, no culpar a las personas.
6. **Calidad primero**: no se sacrifica la calidad por velocidad.
7. **Respeto por las personas**: quien hace el trabajo es quien mejor lo conoce.

## Mantener y mejorar

La gestión diaria tiene dos funciones:
- **Mantener**: cumplir los estándares actuales.
- **Mejorar**: elevar los estándares.

Cuanto más alto el nivel jerárquico, más tiempo dedicado a mejorar; pero **todos** dedican parte de su tiempo a ambas.', 'En una distribuidora de bebidas, cada equipo de reparto propone una mejora por mes. En un año acumularon 140 cambios pequeños: rutas reordenadas, carga del camión según el orden de entrega, una lista de verificación de salida. Ninguno fue costoso, pero juntos redujeron el tiempo promedio por ruta.', null, 'Durante una semana, anote cada vez que algo en su trabajo le genera una pequeña molestia, demora o error. Al final, elija la que más se repite como primera oportunidad de mejora.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('dfd4483c-c581-4900-ac6d-71a3f431e82c', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', '977cff3b-087c-4f73-a243-08b27765239d', 'module', 'Evaluación: Filosofía Kaizen');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8b74a92d-b228-4a28-ae8f-63a51ddc9f7e', 'dfd4483c-c581-4900-ac6d-71a3f431e82c', 1, '¿Qué caracteriza a Kaizen frente a la innovación?', '["Grandes inversiones tecnológicas","Cambios solo de la gerencia","Cambios pequeños, frecuentes y con participación de todos","Reemplazar todos los procesos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8b74a92d-b228-4a28-ae8f-63a51ddc9f7e', 2, 'Kaizen se basa en mejoras incrementales y participativas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f2938df9-983e-4155-ad63-a1f1be324d03', 'dfd4483c-c581-4900-ac6d-71a3f431e82c', 2, '¿Qué significa ir al gemba?', '["Ir a una reunión","Revisar informes en la oficina","Ir al lugar real donde se realiza el trabajo","Contratar un consultor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f2938df9-983e-4155-ad63-a1f1be324d03', 2, 'Permite observar hechos reales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b1319b7f-bff5-4de5-ac44-7ba8095f7c58', 'dfd4483c-c581-4900-ac6d-71a3f431e82c', 3, '¿Por qué es necesario estandarizar en Kaizen?', '["Porque sin estándar no hay base para mejorar ni para sostener la mejora","No es necesario","Por exigencia legal","Para impedir cambios"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b1319b7f-bff5-4de5-ac44-7ba8095f7c58', 0, 'El estándar fija el nivel actual y permite mejorarlo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2b2010a4-f7b7-40ed-ad45-71e99eb37f05', 'dfd4483c-c581-4900-ac6d-71a3f431e82c', 4, 'Ante un error, el enfoque Kaizen busca:', '["Sancionar al equipo","La causa en el proceso","Ignorarlo","Al culpable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2b2010a4-f7b7-40ed-ad45-71e99eb37f05', 1, 'Se ataca la causa, no a las personas.');
insert into public.course_modules (id, course_id, position, title, summary) values ('1fe9ad69-71d5-45bd-a56b-0b5766c5adf2', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', 2, 'Identificación de oportunidades', 'Las oportunidades de mejora se encuentran observando el trabajo real, buscando desperdicios, escuchando a clientes y funcionarios y revisando datos de errores, demoras y reclamos. Cada oportunidad se describe como un problema concreto y medible antes de pensar en soluciones.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('72d90d0b-9b36-4725-aac5-2ad9a3dc1870', '1fe9ad69-71d5-45bd-a56b-0b5766c5adf2', 1, 'Ver los desperdicios y los problemas', '## Fuentes de oportunidades

- **Observación directa** en el gemba.
- **Datos**: errores, retrabajos, demoras, reclamos, accidentes, horas extra.
- **Voz del cliente** (externo o interno).
- **Voz de los funcionarios**: quienes hacen el trabajo detectan lo que no funciona.
- **Comparación** con otras áreas o sucursales que lo hacen mejor.

## Los desperdicios (muda)

En la tradición Lean se identifican tipos de desperdicio, es decir, actividades que consumen recursos sin agregar valor para el cliente:

| Desperdicio | Ejemplo administrativo | Ejemplo operativo |
|---|---|---|
| Esperas | Aprobaciones que demoran días | Máquina parada esperando material |
| Transporte | Documentos que pasan por muchas manos | Traslados innecesarios de materiales |
| Movimientos | Buscar archivos, ir a la impresora lejana | Agacharse a buscar herramientas |
| Sobreprocesamiento | Informes que nadie lee, firmas duplicadas | Pasos de control repetidos |
| Inventario | Bandejas llenas de pendientes | Stock excesivo |
| Sobreproducción | Copias impresas "por las dudas" | Producir antes de lo necesario |
| Defectos | Datos mal cargados que hay que corregir | Productos no conformes |
| Talento no aprovechado | Ideas del personal que nadie escucha | Operarios sin participación en mejoras |

## Las 3M

Además de **muda** (desperdicio), se mencionan **mura** (irregularidad: picos y valles de trabajo) y **muri** (sobrecarga de personas o equipos). Las tres se relacionan: la irregularidad provoca sobrecargas, y estas generan errores y desperdicios.

## Describir el problema antes que la solución

Una oportunidad bien planteada responde:
- **¿Qué** ocurre? (hecho observable)
- **¿Dónde y cuándo?**
- **¿Cuánto?** (magnitud medida)
- **¿Qué impacto** tiene en el cliente, la seguridad, la calidad o el costo?

- ❌ "Hay que comprar un sistema nuevo." (es una solución)
- ✅ "El 18% de los pedidos de la sucursal Centro se despacha con al menos un error de cantidad; cada error genera en promedio 2 horas de retrabajo." (es un problema medible)', 'Una supervisora de administración observó durante dos días el circuito de facturas de proveedores. Descubrió que cada factura recorría cinco escritorios y esperaba en total 6 días, aunque el trabajo real sumaba menos de 30 minutos. La espera, no el trabajo, era el problema.', 'En un centro de atención telefónica, los agentes se quejan de que "el sistema es lento". El jefe propone cambiar de proveedor de software. Antes de decidir, ¿qué observaciones y datos recogería en el gemba? Redacte el problema en forma concreta y medible con datos supuestos razonables.', 'Recorra su área durante 20 minutos con la tabla de desperdicios e identifique al menos uno de cada tipo. Elija uno y descríbalo respondiendo qué, dónde, cuánto e impacto.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('590ad715-9b2e-444c-a23d-390e9c53f67c', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', '1fe9ad69-71d5-45bd-a56b-0b5766c5adf2', 'module', 'Evaluación: Identificación de oportunidades');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1e4f6f86-8dfb-40da-a8b9-f2af269333c4', '590ad715-9b2e-444c-a23d-390e9c53f67c', 1, 'Una aprobación que demora tres días es un desperdicio de tipo:', '["Transporte","Espera","Defectos","Inventario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1e4f6f86-8dfb-40da-a8b9-f2af269333c4', 1, 'El trabajo queda detenido esperando.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('39f64ceb-dc6b-4f29-a048-1f11c0ba4b00', '590ad715-9b2e-444c-a23d-390e9c53f67c', 2, '¿Qué es muri?', '["Sobrecarga de personas o equipos","Un tipo de estándar","Desperdicio","Irregularidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('39f64ceb-dc6b-4f29-a048-1f11c0ba4b00', 0, 'Muri es la sobrecarga.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('66f41967-b130-4bb6-a39a-8d2e4f880886', '590ad715-9b2e-444c-a23d-390e9c53f67c', 3, '¿Cuál es un problema bien planteado?', '["\"Comprar un software\"","\"El 12% de las órdenes llega incompleto y genera 3 horas diarias de retrabajo\"","\"Todo funciona mal\"","\"Necesitamos más personal\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('66f41967-b130-4bb6-a39a-8d2e4f880886', 1, 'Es concreto y medible, sin proponer aún una solución.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b29409b8-71b5-46d1-afc2-998aac4e6444', '590ad715-9b2e-444c-a23d-390e9c53f67c', 4, 'Las ideas del personal que nadie escucha corresponden al desperdicio de:', '["Transporte","Talento no aprovechado","Sobreproducción","Inventario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b29409b8-71b5-46d1-afc2-998aac4e6444', 1, 'No aprovechar el conocimiento de las personas es una pérdida.');
insert into public.course_modules (id, course_id, position, title, summary) values ('115cb828-8bc2-4f39-a023-366eb1f06c66', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', 3, 'Participación de los funcionarios', 'Kaizen funciona cuando todos participan. Los sistemas de sugerencias con respuesta rápida, los equipos de mejora, los eventos Kaizen y las reuniones diarias breves canalizan las ideas. El papel del líder es facilitar, remover obstáculos y reconocer, no imponer soluciones.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('634ab782-7bce-4b0c-af79-404e160da1f6', '115cb828-8bc2-4f39-a023-366eb1f06c66', 1, 'Mecanismos de participación', '## Sistema de sugerencias

Un buen sistema:
- Es **simple**: un formulario breve (problema, idea, beneficio esperado) en papel o digital.
- Da **respuesta rápida**: idealmente en días, no meses.
- **Prioriza la implementación** por el propio proponente o su equipo, con apoyo.
- **Reconoce** la participación, no solo las grandes ideas.
- Publica las mejoras implementadas.

> Un sistema de sugerencias sin respuesta es peor que no tenerlo: enseña que opinar no sirve.

## Equipos de mejora

Grupos pequeños (4 a 8 personas) del mismo proceso que se reúnen periódicamente para resolver problemas de su área con un método estructurado. Tradicionalmente se los llamó **círculos de calidad**.

## Evento Kaizen (Kaizen blitz)

Un equipo multidisciplinario se dedica intensivamente, durante **2 a 5 días**, a mejorar un proceso acotado: observa, mide, rediseña, prueba y estandariza. Útil para problemas con mucho impacto que requieren foco. Requiere preparación previa y seguimiento posterior.

## Reuniones diarias breves

Reuniones de **10 a 15 minutos**, de pie, frente a un tablero visual del área:
- Resultados de ayer (seguridad, calidad, entregas).
- Problemas detectados y responsables.
- Ideas de mejora en curso.

## El rol del líder

- **Preguntar** antes que responder: "¿Qué observaste? ¿Qué propondrías?"
- **Remover obstáculos**: recursos, autorizaciones, tiempo.
- **Dar el ejemplo** participando.
- **Reconocer** públicamente.
- **No castigar** los errores de quien intenta mejorar.

## Reconocimiento

Más valioso que los premios económicos suele ser el **reconocimiento visible**: tablero de mejoras, mención en reuniones, presentación de la mejora a la dirección.', 'Una planta de alimentos implementó un tablero de ideas en cada sector. Cada idea recibe respuesta en 72 horas: se aprueba, se pide más información o se explica por qué no. En el primer semestre, el 70% de las ideas aprobadas fueron implementadas por los mismos proponentes.', 'Una empresa tiene un buzón de sugerencias desde hace tres años. Recibe pocas ideas y la mayoría nunca obtuvo respuesta. El gerente concluye que "al personal no le interesa mejorar". ¿Está de acuerdo con su conclusión? Rediseñe el sistema de sugerencias aplicando lo visto.', 'Diseñe un formulario de sugerencias de una página para su área y defina quién responde, en qué plazo y cómo se reconoce la participación.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('21c52e5b-9579-4b2a-a40f-0ccac4bcafa9', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', '115cb828-8bc2-4f39-a023-366eb1f06c66', 'module', 'Evaluación: Participación de los funcionarios');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d7a8737a-474c-4d6d-ac24-847e4d0b02e2', '21c52e5b-9579-4b2a-a40f-0ccac4bcafa9', 1, '¿Qué hace fracasar un sistema de sugerencias?', '["No dar respuesta a las ideas","Responder rápido","Un formulario simple","Reconocer la participación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d7a8737a-474c-4d6d-ac24-847e4d0b02e2', 0, 'Sin respuesta, las personas dejan de participar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('807442fe-1eb9-430d-a942-0e8a6c208207', '21c52e5b-9579-4b2a-a40f-0ccac4bcafa9', 2, '¿Qué es un evento Kaizen?', '["Una auditoría externa","Trabajo intensivo de 2 a 5 días de un equipo para mejorar un proceso acotado","Una fiesta de fin de año","Una capacitación teórica"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('807442fe-1eb9-430d-a942-0e8a6c208207', 1, 'Concentra esfuerzo en un problema de alto impacto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4d73aa61-4f4f-47d6-ae58-57aff9a5b3a8', '21c52e5b-9579-4b2a-a40f-0ccac4bcafa9', 3, '¿Cuál es el rol del líder en Kaizen?', '["Evitar participar","Imponer soluciones","Facilitar, remover obstáculos y reconocer","Castigar los errores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4d73aa61-4f4f-47d6-ae58-57aff9a5b3a8', 2, 'El líder habilita la participación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fe453426-83bb-4f9f-a323-88b82bb58f83', '21c52e5b-9579-4b2a-a40f-0ccac4bcafa9', 4, '¿Cuánto debería durar una reunión diaria de equipo?', '["10 a 15 minutos","Todo el turno","2 horas","1 minuto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fe453426-83bb-4f9f-a323-88b82bb58f83', 0, 'Son breves y enfocadas en resultados y problemas.');
insert into public.course_modules (id, course_id, position, title, summary) values ('4a5aaa90-98cf-4ce4-a06c-0b2419f9c55b', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', 4, 'Mejoras incrementales', 'Una mejora incremental sigue un método: entender la situación actual, analizar causas, proponer contramedidas simples, probarlas a pequeña escala, verificar resultados y estandarizar. La hoja A3 resume este recorrido en una sola página.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('1eb56ad2-ee2d-43f1-aad3-811b784f06f7', '4a5aaa90-98cf-4ce4-a06c-0b2419f9c55b', 1, 'Método paso a paso y hoja A3', '## Método de mejora en siete pasos

1. **Definir el problema** (qué, dónde, cuánto, impacto) y la meta.
2. **Comprender la situación actual**: observar, mapear el proceso, medir la línea base.
3. **Analizar causas**: cinco porqués, diagrama de Ishikawa, datos (ver CA-005).
4. **Proponer contramedidas** simples, de bajo costo y rápidas de probar.
5. **Probar** a pequeña escala (un turno, una sucursal, un tipo de pedido).
6. **Verificar** resultados contra la línea base.
7. **Estandarizar y difundir** si funcionó; si no, volver al paso 3.

Este método aplica el ciclo **PDCA** (Planificar, Hacer, Verificar, Actuar), desarrollado en el curso CA-003.

## Ideas de mejora de bajo costo

- Eliminar pasos o firmas innecesarias.
- Combinar tareas o cambiar su orden.
- Simplificar formularios.
- Acercar materiales al punto de uso.
- Agregar ayudas visuales y listas de verificación.
- **Poka-yoke** (a prueba de errores): dispositivos o diseños que impiden el error o lo hacen evidente. Por ejemplo, conectores que solo encajan en una posición, campos obligatorios en un formulario, plantillas con la forma de la pieza.

## La hoja A3

Resume la mejora en una página (originalmente del tamaño de papel A3):

| Lado izquierdo | Lado derecho |
|---|---|
| Título y responsable | Contramedidas propuestas |
| Antecedentes (por qué importa) | Plan de implementación (qué, quién, cuándo) |
| Situación actual (datos, gráfico) | Resultados (antes y después) |
| Meta | Seguimiento y estandarización |
| Análisis de causas | Lecciones aprendidas |

Ventajas: obliga a pensar con orden, facilita la conversación con el líder y deja registro del aprendizaje.', 'En la recepción de un hospital privado, los pacientes esperaban en promedio 22 minutos para la admisión. El equipo observó que el 40% del tiempo se perdía buscando órdenes médicas incompletas. Probaron durante una semana una llamada de confirmación el día anterior con la lista de documentos a traer. La espera bajó a 11 minutos y se estandarizó en todas las sedes.', 'Un depósito tiene un 6% de errores de despacho por confusión entre productos de envase similar. Desarrolle una hoja A3 simplificada: problema, situación actual, causas probables, dos contramedidas de bajo costo (al menos una poka-yoke), plan de prueba y cómo mediría el resultado.', 'Complete una hoja A3 sobre la oportunidad que identificó en el módulo 2. Si es posible, revísela con su supervisor.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('dd93066c-d375-402a-a946-2020641e1694', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', '4a5aaa90-98cf-4ce4-a06c-0b2419f9c55b', 'module', 'Evaluación: Mejoras incrementales');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3dd66fc7-27e0-4ec9-ae3b-901ec00fc934', 'dd93066c-d375-402a-a946-2020641e1694', 1, '¿Qué paso va después de proponer contramedidas?', '["Probar a pequeña escala","Celebrar","Estandarizar en toda la empresa","Definir el problema"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3dd66fc7-27e0-4ec9-ae3b-901ec00fc934', 0, 'La prueba piloto reduce riesgos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4e6f96b3-f643-4b8e-a430-cdd0305d3968', 'dd93066c-d375-402a-a946-2020641e1694', 2, '¿Qué es un poka-yoke?', '["Un premio","Un tipo de reunión","Un diseño o dispositivo que impide o evidencia el error","Un indicador financiero"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4e6f96b3-f643-4b8e-a430-cdd0305d3968', 2, 'Previene errores en la fuente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ee5120f6-82e0-49d2-a0fc-b91bb8b4b01a', 'dd93066c-d375-402a-a946-2020641e1694', 3, '¿Qué ventaja tiene la hoja A3?', '["Obliga a pensar con orden y resume la mejora en una página","Evita hablar con el líder","Reemplaza los datos","Ocupa muchas páginas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ee5120f6-82e0-49d2-a0fc-b91bb8b4b01a', 0, 'Es una herramienta de pensamiento y comunicación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c14ea840-5e91-44a4-a608-006be015db87', 'dd93066c-d375-402a-a946-2020641e1694', 4, 'Si la prueba no da resultado, ¿qué hace?', '["Abandona la mejora continua","Estandariza igual","Vuelve a analizar causas y prueba otra contramedida","Culpa al equipo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c14ea840-5e91-44a4-a608-006be015db87', 2, 'El ciclo continúa hasta lograr la mejora.');
insert into public.course_modules (id, course_id, position, title, summary) values ('34a3b05b-10de-47d2-a596-e08beab17eaf', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', 5, 'Seguimiento de resultados', 'Una mejora existe cuando sus resultados se miden, se sostienen y se convierten en el nuevo estándar. El seguimiento incluye indicadores antes y después, verificaciones periódicas, tableros visuales, difusión a otras áreas y reconocimiento al equipo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('cd4e6a50-7b9e-484d-a6c0-ceb9a278b57c', '34a3b05b-10de-47d2-a596-e08beab17eaf', 1, 'Medir, sostener y difundir', '## Medir antes y después

Para cada mejora defina:
- **Indicador** (por ejemplo, tiempo de ciclo, % de errores, reclamos por mes).
- **Línea base** (valor antes).
- **Meta**.
- **Frecuencia** de medición y responsable.

Muestre la evolución en un **gráfico de tendencia**: un dato aislado puede ser casualidad; varias mediciones consecutivas muestran si la mejora se sostiene.

## Sostener la mejora

- **Actualizar el estándar**: procedimiento, instructivo visual, lista de verificación.
- **Capacitar** a todos los que realizan el proceso, incluidos turnos y reemplazos.
- **Verificar** periódicamente que el estándar se cumple (por ejemplo, en recorridos del líder).
- **Revisar** si el indicador vuelve a empeorar y reaccionar rápido.

## Tablero de mejora continua

Un tablero visual del área puede incluir:
- Indicadores clave con su tendencia.
- Ideas recibidas, en análisis, en prueba e implementadas.
- Hojas A3 en curso.
- Reconocimientos.

## Indicadores del programa Kaizen

| Indicador | Qué muestra |
|---|---|
| Ideas por persona por año | Nivel de participación |
| % de ideas respondidas en plazo | Salud del sistema de sugerencias |
| % de ideas implementadas | Capacidad de ejecución |
| Resultados acumulados (tiempo, costo, errores) | Impacto en el negocio |

## Difundir (yokoten)

Una mejora probada en un área puede **replicarse** en otras con procesos similares. Compartir las hojas A3 y presentar las mejoras multiplica su valor.

## Reconocer

Celebre los logros del equipo y comunique los resultados. El reconocimiento refuerza la cultura de mejora continua.', 'Una cadena de farmacias redujo los errores de reposición en una sucursal con etiquetas de color por laboratorio y una lista de verificación. Tras tres meses de resultados estables, el gerente regional pidió presentar la mejora en la reunión mensual y la replicaron en 14 sucursales.', 'Un equipo de producción logró bajar el tiempo de cambio de formato de 50 a 25 minutos en una prueba. Seis meses después, el tiempo promedio volvió a 45 minutos. Identifique qué falló en el seguimiento y proponga un plan para sostener la mejora.', 'Defina indicador, línea base, meta, frecuencia y responsable para la mejora de su hoja A3, y diseñe cómo la mostraría en un tablero visual.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('efe8ee41-7d54-467f-a983-7bc8fe2f0400', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', '34a3b05b-10de-47d2-a596-e08beab17eaf', 'module', 'Evaluación: Seguimiento de resultados');
insert into public.questions (id, assessment_id, position, prompt, options) values ('99183a5c-6d05-4a50-adbd-aaca6e318650', 'efe8ee41-7d54-467f-a983-7bc8fe2f0400', 1, '¿Por qué usar un gráfico de tendencia?', '["Para ocultar datos","No es útil","Porque varias mediciones muestran si la mejora se sostiene","Por estética"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('99183a5c-6d05-4a50-adbd-aaca6e318650', 2, 'Un dato aislado puede ser casualidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b1dbc30e-bb13-4719-a4a4-e0fed1ed3a8c', 'efe8ee41-7d54-467f-a983-7bc8fe2f0400', 2, '¿Qué significa yokoten?', '["Sancionar","Reducir el personal","Difundir y replicar una mejora probada en otras áreas","Un tipo de desperdicio"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b1dbc30e-bb13-4719-a4a4-e0fed1ed3a8c', 2, 'Multiplica el valor de cada mejora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d067e5ad-9695-448d-a55c-954327bed9aa', 'efe8ee41-7d54-467f-a983-7bc8fe2f0400', 3, '¿Qué indicador muestra la salud del sistema de sugerencias?', '["Temperatura","Ventas","Ausentismo","% de ideas respondidas en plazo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d067e5ad-9695-448d-a55c-954327bed9aa', 3, 'Refleja si las ideas son atendidas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b93f4c95-8d33-471e-a8a6-764be34a2ec2', 'efe8ee41-7d54-467f-a983-7bc8fe2f0400', 4, 'Una mejora se deteriora con el tiempo. ¿Qué faltó probablemente?', '["Actualizar el estándar, capacitar y verificar su cumplimiento","Cambiar de equipo","Más presupuesto","Nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b93f4c95-8d33-471e-a8a6-764be34a2ec2', 0, 'Sin estandarización y verificación, las mejoras se pierden.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('ab7fd269-9704-445f-ac76-58cc0de04882', 'e420730f-38b1-493e-ac24-d40b4cf1e38f', 'final', 'Evaluación final: Mejora continua y metodología Kaizen', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('8ac515ee-681f-4da2-a624-8aa79b36c01f', 'ab7fd269-9704-445f-ac76-58cc0de04882', 1, 'Kaizen significa:', '["Cambio para mejor, mejora continua","Control estadístico","Innovación radical","Reducción de personal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8ac515ee-681f-4da2-a624-8aa79b36c01f', 0, 'Mejora continua con participación de todos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bc7030ec-cb91-4966-a377-6c6b8deceada', 'ab7fd269-9704-445f-ac76-58cc0de04882', 2, '¿Quiénes participan en Kaizen?', '["Solo los ingenieros","Solo la gerencia","Todas las personas de la organización","Solo consultores externos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bc7030ec-cb91-4966-a377-6c6b8deceada', 2, 'Es una mejora participativa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dc86f440-ed19-4077-a2fa-f2071842dfc3', 'ab7fd269-9704-445f-ac76-58cc0de04882', 3, '¿Qué es el gemba?', '["El lugar real donde se crea valor","Un indicador","Una reunión mensual","Un software"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dc86f440-ed19-4077-a2fa-f2071842dfc3', 0, 'Allí se observan los hechos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ba0f1fd4-eb24-4642-ad0c-6f6a5ee0f45a', 'ab7fd269-9704-445f-ac76-58cc0de04882', 4, 'Documentos que pasan innecesariamente por muchas manos son un desperdicio de:', '["Transporte","Sobreproducción","Inventario","Defectos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ba0f1fd4-eb24-4642-ad0c-6f6a5ee0f45a', 0, 'Movimiento innecesario de información o materiales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f0d7c5f6-fa0c-4899-ae62-68f9248274bd', 'ab7fd269-9704-445f-ac76-58cc0de04882', 5, 'Antes de proponer soluciones, conviene:', '["Culpar a alguien","Esperar","Describir el problema de forma concreta y medible","Comprar equipos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f0d7c5f6-fa0c-4899-ae62-68f9248274bd', 2, 'Un buen planteo orienta el análisis.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5d0105b5-117b-436e-a3df-b39824ac3898', 'ab7fd269-9704-445f-ac76-58cc0de04882', 6, '¿Qué hace exitoso a un sistema de sugerencias?', '["Formularios largos","Premios solo a ideas grandes","Buzón cerrado","Respuesta rápida, implementación y reconocimiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5d0105b5-117b-436e-a3df-b39824ac3898', 3, 'Motiva la participación continua.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bf9e63b5-3842-4924-a119-35525a0d00b2', 'ab7fd269-9704-445f-ac76-58cc0de04882', 7, '¿Cuál es una contramedida de bajo costo?', '["Una lista de verificación o una ayuda visual","Construir una planta nueva","Contratar 10 personas","Cambiar todo el sistema"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bf9e63b5-3842-4924-a119-35525a0d00b2', 0, 'Kaizen privilegia mejoras simples.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4de18cc5-85ec-4754-a165-7cb8b13ea366', 'ab7fd269-9704-445f-ac76-58cc0de04882', 8, 'Un campo obligatorio que impide enviar un formulario incompleto es un ejemplo de:', '["Poka-yoke","Yokoten","Mura","Muda"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4de18cc5-85ec-4754-a165-7cb8b13ea366', 0, 'Previene el error en la fuente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7343249e-6084-4bee-a0d7-7da35c80d639', 'ab7fd269-9704-445f-ac76-58cc0de04882', 9, '¿Qué contiene una hoja A3?', '["Solo firmas","Problema, situación actual, meta, causas, contramedidas, plan y resultados","Solo la solución","Solo gráficos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7343249e-6084-4bee-a0d7-7da35c80d639', 1, 'Resume todo el recorrido de la mejora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('58296985-29d1-4835-a58f-82d308f106b8', 'ab7fd269-9704-445f-ac76-58cc0de04882', 10, '¿Por qué probar a pequeña escala?', '["Para reducir riesgos y aprender antes de extender","No conviene","Para demorar","Por obligación legal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('58296985-29d1-4835-a58f-82d308f106b8', 0, 'Permite ajustar sin grandes costos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8fe5c498-c08c-45c6-aa78-8bb4de236891', 'ab7fd269-9704-445f-ac76-58cc0de04882', 11, '¿Qué asegura que una mejora se sostenga?', '["Olvidarla","Un correo de felicitación","Estándar actualizado, capacitación y verificación periódica","Cambiar el indicador"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8fe5c498-c08c-45c6-aa78-8bb4de236891', 2, 'Son los mecanismos de sostenimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('803f76ad-bb16-4cc3-a7dc-385958849ab8', 'ab7fd269-9704-445f-ac76-58cc0de04882', 12, 'El porcentaje de ideas implementadas mide:', '["Las ventas","La capacidad de ejecución del programa","El clima","La participación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('803f76ad-bb16-4cc3-a7dc-385958849ab8', 1, 'Indica si las ideas se convierten en cambios reales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4c955a8a-6d7e-403f-ad40-be3c8f336704', 'ab7fd269-9704-445f-ac76-58cc0de04882', 13, '¿Qué relación tiene Kaizen con la innovación?', '["Son complementarias: Kaizen sostiene y amplía los beneficios de la innovación","No tienen relación","Kaizen reemplaza la innovación","Son incompatibles"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4c955a8a-6d7e-403f-ad40-be3c8f336704', 0, 'Ambas son necesarias.');

-- CA-003 · Ciclo PDCA (v1.0.0)
delete from public.courses where id = 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', null, 'CA-003', 'Ciclo PDCA', (select id from public.course_categories where code = 'CA'), 'Curso práctico sobre el ciclo PDCA —Planificar, Hacer, Verificar, Actuar—, el método base de la mejora continua y de los sistemas de gestión. Recorre cada fase con herramientas concretas y un caso que se desarrolla de principio a fin en contextos administrativos, industriales y de servicios.', 'Funcionarios, supervisores, líderes de proyectos de mejora y responsables de procesos de cualquier área.', 'basico', 180, array['Explicar el propósito y la lógica del ciclo PDCA y su relación con la mejora continua.','Planificar una mejora: definir el problema, la meta, analizar causas y elaborar un plan de acción.','Ejecutar el plan de forma controlada, a pequeña escala y registrando datos.','Verificar resultados comparando con la línea base y la meta.','Actuar: estandarizar lo que funcionó o ajustar y reiniciar el ciclo.','Aplicar el PDCA a problemas reales de la empresa y a la gestión diaria.']::text[], array['Ninguno. Recomendado: CA-002 Mejora continua y metodología Kaizen.']::text[], array['Resolución de problemas','Planificación','Gestión basada en datos','Mejora continua']::text[], 70, null, false, null, '{"references":[{"title":"Out of the Crisis","publisher":"W. Edwards Deming. MIT Press","year":1986},{"title":"The New Economics for Industry, Government, Education","publisher":"W. Edwards Deming. MIT Press","year":1993},{"title":"Statistical Method from the Viewpoint of Quality Control","publisher":"Walter A. Shewhart. Graduate School of the Department of Agriculture (Washington)","year":1939},{"title":"Kaizen: The Key to Japan''s Competitive Success","publisher":"Masaaki Imai. McGraw-Hill","year":1986}],"resources":[{"title":"Plantilla de ciclo PDCA en una página","description":"Secciones para cada fase con espacio para datos y gráficos."},{"title":"Plan de acción 5W2H","description":"Tabla editable con seguimiento de estado."},{"title":"Tablero de seguimiento de acciones","description":"Pendiente, en curso, terminada, atrasada."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('2f8781b7-8b27-4d53-ac89-377ea5214219', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 1, 'Planificar (Plan)', 'Planificar es la fase más importante del ciclo: se define el problema con datos, se establece la meta, se analizan las causas y se diseña un plan de acción con responsables y fechas. Un buen plan también define cómo se medirá el resultado.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('aa885fb3-0f24-4d8a-ab41-7d472b516ed2', '2f8781b7-8b27-4d53-ac89-377ea5214219', 1, 'Qué es el PDCA y cómo se planifica', '## Origen y lógica

El ciclo PDCA se asocia a **Walter Shewhart** y fue difundido por **W. Edwards Deming**, que más adelante prefirió llamarlo **PDSA** (Plan-Do-Study-Act, con "estudiar" en lugar de "verificar") para destacar el aprendizaje. Es un método **científico aplicado a la gestión**: plantear una hipótesis de mejora, probarla, analizar el resultado y decidir.

| Fase | Pregunta clave |
|---|---|
| **P**lanificar | ¿Qué queremos lograr, por qué ocurre el problema y qué haremos? |
| **H**acer (Do) | ¿Ejecutamos lo planificado de forma controlada? |
| **V**erificar (Check/Study) | ¿Funcionó? ¿Qué aprendimos? |
| **A**ctuar (Act) | ¿Estandarizamos o ajustamos? |

El ciclo **gira continuamente**: cada vuelta eleva el nivel de desempeño, y el estándar alcanzado se convierte en el punto de partida de la siguiente.

## Pasos de la fase Planificar

1. **Seleccionar y definir el problema**: qué, dónde, cuándo, cuánto, impacto.
2. **Medir la línea base**: datos de la situación actual.
3. **Fijar la meta**: concreta, medible y con plazo. Ejemplo: "Reducir los errores de facturación del 4% al 1,5% en tres meses".
4. **Analizar las causas**: cinco porqués, Ishikawa, Pareto (ver CA-005). Verificar las causas con datos.
5. **Elaborar el plan de acción**.
6. **Definir cómo se medirá**: indicador, frecuencia y responsable.

## Plan de acción 5W2H

| Pregunta | Contenido |
|---|---|
| ¿Qué? (What) | Acción concreta |
| ¿Por qué? (Why) | Causa que ataca |
| ¿Dónde? (Where) | Lugar o proceso |
| ¿Cuándo? (When) | Fecha de inicio y fin |
| ¿Quién? (Who) | Responsable |
| ¿Cómo? (How) | Forma de hacerlo |
| ¿Cuánto? (How much) | Costo o recursos |

## Error frecuente

Saltar de "Planificar" a "Hacer" sin analizar causas. Se ejecutan soluciones que atacan síntomas y el problema vuelve.', 'Una empresa de servicios tenía un 4% de facturas emitidas con errores. Antes de actuar, el equipo midió durante un mes y clasificó los errores: el 65% se debía a datos de clientes desactualizados. El plan se enfocó en esa causa en lugar de "capacitar más al personal de facturación", que era la primera idea.', null, 'Elija un problema de su área y complete los pasos 1 a 3 de la fase Planificar: definición, línea base (aunque sea estimada) y meta medible con plazo.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('28f9d366-1551-42b6-a30a-aeba39653509', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', '2f8781b7-8b27-4d53-ac89-377ea5214219', 'module', 'Evaluación: Planificar (Plan)');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f264c9ac-ea23-4a5a-af47-4c52bd601d28', '28f9d366-1551-42b6-a30a-aeba39653509', 1, '¿Qué significan las siglas PDCA?', '["Planificar, Diseñar, Calcular, Auditar","Planificar, Hacer, Verificar, Actuar","Pensar, Decidir, Corregir, Aprobar","Producir, Distribuir, Controlar, Ajustar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f264c9ac-ea23-4a5a-af47-4c52bd601d28', 1, 'Plan, Do, Check, Act.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4420df51-2ed9-4750-a6bb-7db0e644f040', '28f9d366-1551-42b6-a30a-aeba39653509', 2, '¿Cuál es una meta bien formulada?', '["\"Reducir los reclamos del 5% al 2% en seis meses\"","\"Trabajar más\"","\"Ser los mejores\"","\"Mejorar la calidad\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4420df51-2ed9-4750-a6bb-7db0e644f040', 0, 'Es concreta, medible y tiene plazo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('320f65f5-3d63-4104-a06f-96e0bab34d66', '28f9d366-1551-42b6-a30a-aeba39653509', 3, '¿Qué herramienta organiza el plan con qué, por qué, dónde, cuándo, quién, cómo y cuánto?', '["Kanban","Pareto","5W2H","Histograma"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('320f65f5-3d63-4104-a06f-96e0bab34d66', 2, 'Asegura que cada acción esté completamente definida.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c2f2028f-cde0-443f-ab38-d38ed3aeefc2', '28f9d366-1551-42b6-a30a-aeba39653509', 4, '¿Qué error es frecuente en la fase Planificar?', '["Asignar responsables","Pasar a ejecutar soluciones sin analizar causas","Fijar una meta","Medir la línea base"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c2f2028f-cde0-443f-ab38-d38ed3aeefc2', 1, 'Atacar síntomas hace que el problema vuelva.');
insert into public.course_modules (id, course_id, position, title, summary) values ('6a9e3d6b-f862-452e-ab6b-a193106fa980', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 2, 'Hacer (Do)', 'Hacer es ejecutar el plan de forma controlada: comunicar y capacitar a los involucrados, implementar preferentemente a pequeña escala, registrar lo que ocurre y recoger los datos definidos en la planificación, incluidos los problemas inesperados.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ec2aef3b-0de8-4c63-afe1-15651d29f203', '6a9e3d6b-f862-452e-ab6b-a193106fa980', 1, 'Ejecutar de forma controlada', '## Preparar la ejecución

- **Comunicar** el objetivo y las acciones a todas las personas involucradas.
- **Capacitar** en los nuevos pasos, formularios o herramientas.
- **Asegurar recursos**: materiales, tiempo, autorizaciones.

## Empezar en pequeño

Siempre que sea posible, pruebe primero:
- En **un turno**, una línea, una sucursal o un tipo de cliente.
- Durante un **período acotado** (una o dos semanas).

Ventajas: menor riesgo, aprendizaje rápido, facilidad para corregir, evidencia para convencer.

## Registrar todo

Durante la ejecución:
- Recoja los **datos del indicador** definido, con la frecuencia establecida.
- Anote **qué se hizo realmente** (puede diferir del plan).
- Registre **problemas, imprevistos y observaciones** de las personas.
- Mantenga constantes las demás condiciones para poder atribuir el resultado a la acción.

## Seguimiento del plan

Un tablero simple con cada acción del plan y su estado (pendiente, en curso, terminada, atrasada) permite detectar desvíos a tiempo.

| Acción | Responsable | Fecha | Estado | Observaciones |
|---|---|---|---|---|

## Errores frecuentes

- Implementar en toda la empresa sin prueba previa.
- No registrar datos durante la prueba.
- Cambiar varias cosas a la vez sin saber cuál produjo el efecto.
- No informar a los involucrados, que luego resisten el cambio.', 'Para reducir errores de facturación, la empresa probó durante dos semanas, solo con clientes corporativos, una validación de datos al momento de tomar el pedido. El equipo registró cada factura, los errores detectados y las demoras que generaba la validación.', 'Una gerencia quiere implementar de inmediato en sus 20 sucursales un nuevo procedimiento de cierre de caja propuesto por un analista, sin prueba piloto, "porque es urgente". ¿Qué riesgos tiene esta decisión? Proponga cómo ejecutar la fase Hacer de forma controlada sin perder demasiado tiempo.', 'Para el problema elegido en el módulo anterior, defina dónde y durante cuánto tiempo haría la prueba piloto, y qué datos registraría.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('e594b56c-d134-4029-afbb-ab4515323d1f', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', '6a9e3d6b-f862-452e-ab6b-a193106fa980', 'module', 'Evaluación: Hacer (Do)');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8135897e-9463-403b-af12-92e741282c0f', 'e594b56c-d134-4029-afbb-ab4515323d1f', 1, '¿Por qué conviene probar a pequeña escala?', '["Porque es obligatorio","Para demorar el proyecto","Para no medir","Para reducir riesgos y aprender rápido"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8135897e-9463-403b-af12-92e741282c0f', 3, 'Permite corregir antes de extender.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3ea878fb-e725-4867-aadf-858eada6641e', 'e594b56c-d134-4029-afbb-ab4515323d1f', 2, 'Durante la fase Hacer, ¿qué se debe registrar?', '["Datos del indicador, lo que realmente se hizo e imprevistos","Nada","Solo las opiniones","Solo los éxitos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3ea878fb-e725-4867-aadf-858eada6641e', 0, 'Sin registros no se puede verificar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('27e9c6ae-08ea-4859-a928-05f46046049d', 'e594b56c-d134-4029-afbb-ab4515323d1f', 3, '¿Qué problema genera cambiar muchas cosas a la vez?', '["No se sabe qué cambio produjo el efecto","Se ahorra tiempo siempre","Ninguno","Mejora la medición"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('27e9c6ae-08ea-4859-a928-05f46046049d', 0, 'Dificulta aprender del resultado.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c521a95c-f1eb-48a0-a280-45fa4e2c4f0b', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 3, 'Verificar (Check)', 'Verificar es comparar los resultados con la línea base y la meta, usando datos y gráficos de tendencia; confirmar si las acciones se ejecutaron como se planificaron, analizar efectos no deseados y extraer aprendizajes, tanto si se logró la meta como si no.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('59b0e839-e0e8-4100-ae2e-f77e9a63a476', 'c521a95c-f1eb-48a0-a280-45fa4e2c4f0b', 1, '¿Funcionó? Datos y aprendizajes', '## Preguntas de verificación

1. ¿Se ejecutaron las acciones **como se planificaron**?
2. ¿Cuál es el **resultado** del indicador comparado con la **línea base** y la **meta**?
3. ¿El resultado se mantiene **en el tiempo** o fue puntual?
4. ¿Hubo **efectos no deseados** (más demoras, más costos, otros errores)?
5. ¿Qué **aprendimos** sobre las causas del problema?

## Herramientas

- **Gráfico de tendencia** o de control: muestra la evolución antes, durante y después.
- **Comparación antes/después** con el mismo método de medición.
- **Pareto antes/después**: ¿bajó la causa que se atacó?
- **Opinión de los involucrados** y clientes.

## Interpretar con cuidado

- Una sola medición favorable **no prueba** la mejora: busque varias mediciones consecutivas.
- Considere factores externos (estacionalidad, cambios de demanda, otros proyectos).
- Si no se alcanzó la meta, **no es un fracaso**: es información. Pregunte si la causa era la correcta, si la acción fue suficiente o si se ejecutó bien.

## Resultados posibles

| Resultado | Interpretación | Siguiente paso |
|---|---|---|
| Meta alcanzada y sostenida | La hipótesis era correcta | Estandarizar (Actuar) |
| Mejora parcial | La causa era correcta, la acción insuficiente | Ajustar la acción |
| Sin mejora | Causa equivocada o mala ejecución | Volver a Planificar |
| Empeoramiento | Efecto no previsto | Revertir y analizar |', 'Tras la prueba de dos semanas, los errores de facturación de clientes corporativos bajaron del 4,1% al 1,2%. Pero la toma de pedidos se alargó un minuto promedio. El equipo lo registró como efecto no deseado para resolverlo en el siguiente paso.', 'Un equipo aplicó una mejora para reducir accidentes leves y, en el primer mes, los accidentes bajaron de 6 a 2. El gerente quiere declarar el éxito y cerrar el proyecto. En los dos años anteriores, el mismo mes del año registró entre 1 y 3 accidentes. ¿Es suficiente la evidencia? ¿Qué haría para verificar correctamente?', 'Defina, para su caso, cómo verificaría el resultado: qué gráfico usaría, cuántas mediciones consideraría suficientes y qué efectos no deseados vigilaría.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('7c607680-a736-4737-ad39-695999d69e1e', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 'c521a95c-f1eb-48a0-a280-45fa4e2c4f0b', 'module', 'Evaluación: Verificar (Check)');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ffcb0cca-b88d-4edc-a107-b7848a1e5692', '7c607680-a736-4737-ad39-695999d69e1e', 1, '¿Una sola medición favorable prueba que la mejora funciona?', '["Solo si es muy buena","Sí","No, se requieren varias mediciones que muestren tendencia sostenida","Solo en producción"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ffcb0cca-b88d-4edc-a107-b7848a1e5692', 2, 'Puede ser variación casual.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cd64b0f3-7694-4131-a84d-78f8b98641d6', '7c607680-a736-4737-ad39-695999d69e1e', 2, 'Si la causa era correcta pero la mejora fue parcial, conviene:', '["Cambiar de problema","Ajustar o reforzar la acción","Estandarizar igual","Abandonar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cd64b0f3-7694-4131-a84d-78f8b98641d6', 1, 'La hipótesis era buena; la acción, insuficiente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('eda3d927-a8cb-44e1-ae80-7bafe58b055c', '7c607680-a736-4737-ad39-695999d69e1e', 3, '¿Por qué Deming prefirió "Study" (estudiar) en lugar de "Check"?', '["No hay diferencia de sentido","Para destacar el análisis y el aprendizaje, no solo el control","Porque es más corto","Por una moda"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('eda3d927-a8cb-44e1-ae80-7bafe58b055c', 1, 'Verificar es también aprender.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e5436526-9cc8-4af2-a9df-2f2caf10317e', '7c607680-a736-4737-ad39-695999d69e1e', 4, '¿Qué debe considerarse al interpretar resultados?', '["Solo la opinión del jefe","Factores externos como estacionalidad","El color del gráfico","Nada más que el último dato"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e5436526-9cc8-4af2-a9df-2f2caf10317e', 1, 'Evita conclusiones equivocadas.');
insert into public.course_modules (id, course_id, position, title, summary) values ('f01d1ba8-8ad4-4a1a-ab3f-95fa9eff08d9', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 4, 'Actuar (Act)', 'Actuar consiste en decidir con base en la verificación: si funcionó, estandarizar, capacitar y difundir; si no, ajustar y reiniciar el ciclo. Cada vuelta termina con un nuevo estándar y con la selección del siguiente problema a mejorar.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('a3b09959-02f8-450c-ab87-6f8c1fe5ecab', 'f01d1ba8-8ad4-4a1a-ab3f-95fa9eff08d9', 1, 'Estandarizar o ajustar', '## Si funcionó: estandarizar

1. **Documentar** el nuevo método: procedimiento, instructivo visual, lista de verificación, cambios en el sistema.
2. **Capacitar** a todas las personas involucradas, incluidos turnos y reemplazos.
3. **Extender** gradualmente al resto de las áreas o sucursales aplicables.
4. **Incorporar controles** para que el estándar se cumpla (verificaciones, indicadores en el tablero).
5. **Resolver los efectos no deseados** detectados.

## Si no funcionó: ajustar

- Revisar el análisis de causas.
- Modificar la acción o probar otra.
- **Iniciar un nuevo ciclo** con lo aprendido.

## Cerrar el ciclo

- **Comunicar** resultados y aprendizajes.
- **Reconocer** al equipo.
- **Registrar** la experiencia (por ejemplo, en una hoja A3).
- **Seleccionar** el próximo problema: siempre hay una siguiente vuelta.

## El estándar como escalón

Una imagen habitual es la de una **rueda que sube por una rampa**: el PDCA hace subir el desempeño y el **estándar actúa como cuña** que impide que la rueda retroceda. Sin estandarización, lo ganado se pierde.

## SDCA: mantener antes de mejorar

En la gestión diaria se usa también el ciclo **SDCA** (Estandarizar, Hacer, Verificar, Actuar) para **mantener** el estándar vigente. Cuando el proceso es estable con SDCA, se aplica PDCA para **mejorarlo**.', 'Con los resultados de la prueba, la empresa incorporó la validación de datos al sistema de pedidos para todos los clientes, agregó un campo con autocompletado que eliminó el minuto extra y capacitó a todos los vendedores. Tres meses después, los errores se mantenían en 1,3%.', 'Un taller de mantenimiento mejoró el tiempo de reparación con un nuevo orden de herramientas, pero el cambio solo lo conocen los técnicos del turno mañana. El turno tarde sigue trabajando como antes. ¿Qué paso del Actuar se omitió? Elabore un plan de estandarización.', 'Para su caso, describa qué documentaría, a quién capacitaría y qué control establecería si la mejora funcionara.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('22fa19a4-371c-452c-a802-6aecab3c6ec4', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 'f01d1ba8-8ad4-4a1a-ab3f-95fa9eff08d9', 'module', 'Evaluación: Actuar (Act)');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5b0c3d1f-71f9-44a7-a0f9-ee93bbb9c1ae', '22fa19a4-371c-452c-a802-6aecab3c6ec4', 1, 'Si la mejora funcionó, ¿qué se hace en la fase Actuar?', '["Se olvida","Se cambia el indicador","Se estandariza, se capacita y se extiende","Se vuelve a la situación anterior"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5b0c3d1f-71f9-44a7-a0f9-ee93bbb9c1ae', 2, 'Así se sostiene la mejora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1e28c931-2918-4c7f-a1da-a6ef7d59a803', '22fa19a4-371c-452c-a802-6aecab3c6ec4', 2, '¿Qué representa la cuña en la imagen de la rueda en la rampa?', '["El estándar que impide retroceder","El gerente","El presupuesto","El cliente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1e28c931-2918-4c7f-a1da-a6ef7d59a803', 0, 'Sin estándar, el desempeño vuelve atrás.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bc7641fc-a259-4e69-ae59-468635149f55', '22fa19a4-371c-452c-a802-6aecab3c6ec4', 3, '¿Para qué sirve el ciclo SDCA?', '["Para mantener el estándar vigente","Para auditar finanzas","Para despedir personal","Para innovar radicalmente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bc7641fc-a259-4e69-ae59-468635149f55', 0, 'Estabiliza antes de mejorar.');
insert into public.course_modules (id, course_id, position, title, summary) values ('f8378bf0-ea5d-4863-a6d2-d3042b5403ca', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 5, 'Aplicación empresarial', 'El PDCA se aplica en proyectos de mejora, en la gestión diaria, en la planificación anual y en los sistemas de gestión. Su potencia está en usarlo de forma disciplinada y repetida, con datos, en problemas reales y con la participación de quienes hacen el trabajo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('5b07fcb4-a6c4-4ef6-af7b-fd58fabdefe3', 'f8378bf0-ea5d-4863-a6d2-d3042b5403ca', 1, 'PDCA en la práctica', '## Niveles de aplicación

| Nivel | Ejemplo | Duración típica de un ciclo |
|---|---|---|
| Gestión diaria | Ajuste de un problema en la línea o en el mostrador | Horas o días |
| Proyecto de mejora | Reducir errores de despacho | Semanas o meses |
| Gestión del área | Plan anual con metas e indicadores | Un año, revisado mensualmente |
| Sistema de gestión | Normas de gestión de calidad, ambiente o seguridad estructuradas en PDCA | Continuo |

## Ejemplos por tipo de organización

**Administración:** reducción del tiempo de cierre contable mensual de 10 a 6 días. P: mapeo del cierre y causas de demora; H: prueba de conciliaciones semanales; V: medición de dos cierres; A: nuevo calendario estándar.

**Industria:** reducción de mermas en una línea de envasado. P: Pareto de causas de merma; H: ajuste de parámetros en un turno; V: comparación de mermas; A: nueva hoja de parámetros y capacitación.

**Servicios:** reducción de reclamos en un call center. P: clasificación de reclamos; H: guion mejorado para el motivo principal; V: reclamos y satisfacción; A: actualización del guion y capacitación.

**Salud y seguridad:** reducción de incidentes por manipulación de cargas. P: análisis de incidentes; H: ayudas mecánicas en un sector; V: incidentes y opinión de los operarios; A: extensión y procedimiento.

## Consejos para que funcione

- Comience con **problemas acotados** y visibles.
- Use **datos simples** pero reales.
- Haga **ciclos cortos**: es mejor dar varias vueltas rápidas que una sola muy larga.
- **Documente** en una hoja (A3 o equivalente).
- Involucre a **quienes hacen el trabajo**.
- Revise el avance en **reuniones periódicas breves**.

## Señales de un PDCA mal aplicado

- Planes sin metas medibles.
- Acciones sin responsables ni fechas.
- Nadie mide después de implementar.
- Las mejoras no se estandarizan.
- El ciclo "termina" y no se elige el siguiente problema.', 'Un hotel aplicó ciclos PDCA mensuales sobre los comentarios de huéspedes. En el primer ciclo atacó las demoras del check-in; en el segundo, el ruido en ciertas habitaciones; en el tercero, la variedad del desayuno. Cada mes tenía una meta, un responsable y un indicador visible en la sala del personal.', 'Desarrolle un ciclo PDCA completo para este problema: en una distribuidora, el 9% de los pedidos se entrega fuera del horario acordado con el cliente. Indique para cada fase qué haría, con qué herramienta y qué resultado esperaría (puede suponer datos razonables).', 'Presente a su supervisor o equipo un ciclo PDCA completo para el problema que trabajó en este curso, usando una sola página.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('4d708695-6089-440e-adba-2bcb854ae02e', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 'f8378bf0-ea5d-4863-a6d2-d3042b5403ca', 'module', 'Evaluación: Aplicación empresarial');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aef4f745-5ec6-471d-a1b5-bc44b3ac8e50', '4d708695-6089-440e-adba-2bcb854ae02e', 1, '¿Por qué conviene hacer ciclos cortos?', '["Para evitar medir","Porque generan aprendizaje más rápido y menos riesgo","Porque son obligatorios","No conviene"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aef4f745-5ec6-471d-a1b5-bc44b3ac8e50', 1, 'Varias vueltas rápidas suelen superar a una sola muy larga.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('94c3db58-6e4d-45f1-a172-4ebd88197a17', '4d708695-6089-440e-adba-2bcb854ae02e', 2, '¿Cuál es una señal de un PDCA mal aplicado?', '["Metas medibles","Estandarización","Acciones sin responsables ni fechas","Datos reales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('94c3db58-6e4d-45f1-a172-4ebd88197a17', 2, 'Sin responsables, las acciones no se ejecutan.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('28575d38-6ecb-45cc-a2d9-c6ed2798a182', '4d708695-6089-440e-adba-2bcb854ae02e', 3, 'Muchos sistemas de gestión normalizados se estructuran según:', '["Un sorteo","El ciclo PDCA","El presupuesto","El organigrama"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('28575d38-6ecb-45cc-a2d9-c6ed2798a182', 1, 'El PDCA es su lógica de base.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('350ddd35-e8d1-408f-aae5-8777fb8a7740', 'bdeacc24-6307-4e80-a8f4-ef4e1cc6ce30', 'final', 'Evaluación final: Ciclo PDCA', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('753dd0f6-0a76-4e56-aaef-cb34cc64d04f', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 1, '¿En qué fase se analizan las causas del problema?', '["Hacer","Actuar","Verificar","Planificar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('753dd0f6-0a76-4e56-aaef-cb34cc64d04f', 3, 'El análisis de causas forma parte de la planificación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d872f323-4591-4d3b-a0ac-b51da7202d55', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 2, '¿Quién difundió ampliamente el ciclo PDCA?', '["Frederick Taylor","Henry Ford","W. Edwards Deming","Peter Drucker"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d872f323-4591-4d3b-a0ac-b51da7202d55', 2, 'Deming lo difundió a partir de las ideas de Shewhart.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('29b314a9-1a9b-4da3-ab29-1ec2bed90f1c', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 3, '¿Qué es la línea base?', '["El presupuesto","La meta final","La medición de la situación antes de la mejora","El responsable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('29b314a9-1a9b-4da3-ab29-1ec2bed90f1c', 2, 'Permite comparar resultados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e78f304f-33db-41ea-a571-5782fe9bc7dd', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 4, 'En la fase Hacer, lo recomendable es:', '["Ejecutar a pequeña escala registrando datos","Cambiar la meta","No informar a nadie","Implementar en toda la empresa de inmediato"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e78f304f-33db-41ea-a571-5782fe9bc7dd', 0, 'Reduce riesgos y genera evidencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1100fdc7-179f-4d07-af3c-451d3741c2db', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 5, 'Si no se logró la meta, ¿qué significa?', '["Que hay información para revisar causas o acciones","Que se debe ocultar el resultado","Que hay que despedir al responsable","Que el PDCA no sirve"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1100fdc7-179f-4d07-af3c-451d3741c2db', 0, 'Todo resultado genera aprendizaje.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('20b6d280-0d0b-4675-a2ac-dcadaa22b06a', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 6, '¿Qué se hace en Actuar si la mejora funcionó?', '["Nada","Volver al método anterior","Estandarizar, capacitar y extender","Eliminar el indicador"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('20b6d280-0d0b-4675-a2ac-dcadaa22b06a', 2, 'Consolida la mejora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b737f9ed-233c-4949-a612-54b4494f63ad', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 7, 'En el 5W2H, "¿Quién?" corresponde a:', '["El responsable","La fecha","El lugar","El costo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b737f9ed-233c-4949-a612-54b4494f63ad', 0, 'Toda acción necesita un responsable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7bc7af06-1947-4081-a7be-71fdcf8a92b8', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 8, 'Una mejora redujo errores pero aumentó el tiempo de atención. Esto es:', '["Un éxito sin matices","Irrelevante","Una prueba de fracaso total","Un efecto no deseado que debe resolverse"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7bc7af06-1947-4081-a7be-71fdcf8a92b8', 3, 'Se identifica en Verificar y se trata en Actuar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4dd45b3f-63f5-4481-a723-c73245fe2362', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 9, '¿Qué ciclo se usa para mantener un estándar vigente?', '["SDCA","5S","FIFO","ABC"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4dd45b3f-63f5-4481-a723-c73245fe2362', 0, 'Estandarizar, Hacer, Verificar, Actuar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a4297186-a644-46e2-ab24-1b1eb44afb8f', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 10, '¿Cuál es una meta medible?', '["\"Mejorar la atención\"","\"Trabajar mejor\"","\"Ser más eficientes\"","\"Reducir el tiempo de espera de 20 a 10 minutos en dos meses\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a4297186-a644-46e2-ab24-1b1eb44afb8f', 3, 'Tiene indicador, valor y plazo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('628633d6-4acd-4be6-ad88-228eb9e6e7cb', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 11, '¿Qué ocurre si no se estandariza una mejora?', '["Se mantiene sola","Nada","Mejora más","Lo ganado tiende a perderse"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('628633d6-4acd-4be6-ad88-228eb9e6e7cb', 3, 'El estándar sostiene la mejora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('877495f5-78db-4936-a67e-683f4a50a81b', '350ddd35-e8d1-408f-aae5-8777fb8a7740', 12, 'Después de cerrar un ciclo PDCA, corresponde:', '["Cambiar de método","Terminar la mejora continua","Seleccionar el siguiente problema e iniciar otra vuelta","Esperar un año"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('877495f5-78db-4936-a67e-683f4a50a81b', 2, 'El ciclo es continuo.');

-- CA-004 · Introducción a la gestión de calidad (v1.0.0)
delete from public.courses where id = '6f03a33a-8cce-4c7d-a287-e6759c3906f1';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('6f03a33a-8cce-4c7d-a287-e6759c3906f1', null, 'CA-004', 'Introducción a la gestión de calidad', (select id from public.course_categories where code = 'CA'), 'Curso introductorio que explica qué es la calidad en productos y servicios, cómo se relaciona con la satisfacción del cliente, por qué gestionar por procesos, cómo medir con indicadores y cómo cada funcionario contribuye a la mejora continua de su organización.', 'Todos los funcionarios, especialmente quienes se incorporan a empresas con sistemas de gestión de calidad o en proceso de implementarlos.', 'basico', 180, array['Explicar qué es la calidad desde la perspectiva del cliente y de la organización.','Distinguir las dimensiones de la calidad en productos y en servicios.','Describir cómo se mide y gestiona la satisfacción del cliente.','Representar un proceso con sus entradas, actividades, salidas, responsables y clientes.','Construir y leer indicadores de calidad básicos.','Reconocer su papel en la mejora continua y el costo de la mala calidad.']::text[], array['Ninguno.']::text[], array['Orientación al cliente','Pensamiento por procesos','Gestión basada en datos','Mejora continua']::text[], 70, null, false, null, '{"references":[{"title":"Juran''s Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)","publisher":"Joseph A. De Feo (ed.). McGraw-Hill","year":2016},{"title":"Competing on the Eight Dimensions of Quality","publisher":"David A. Garvin. Harvard Business Review","year":1987},{"title":"SERVQUAL: A Multiple-Item Scale for Measuring Consumer Perceptions of Service Quality","publisher":"A. Parasuraman, V. A. Zeithaml y L. L. Berry. Journal of Retailing, 64(1)","year":1988},{"title":"ISO 9000 — Sistemas de gestión de la calidad: fundamentos y vocabulario (referencia general)","publisher":"International Organization for Standardization (ISO)"}],"resources":[{"title":"Plantilla SIPOC","description":"Formato para describir procesos a alto nivel."},{"title":"Ficha de indicador","description":"Nombre, objetivo, fórmula, fuente, frecuencia, meta y responsable."},{"title":"Registro de reclamos","description":"Campos mínimos para registrar, resolver y analizar reclamos."},{"title":"Calculadora de costo de la mala calidad","description":"Planilla por categorías: prevención, evaluación, fallas internas y externas."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('bcc41b99-8a36-44dc-a6ec-8ea857a7ec33', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 1, 'Calidad de productos y servicios', 'La calidad es el grado en que un producto o servicio cumple los requisitos y expectativas del cliente. Tiene varias dimensiones, y en los servicios se suma la experiencia de la persona. La mala calidad tiene costos visibles y ocultos que suelen ser mucho mayores que prevenirla.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('36267a25-efd2-412f-a8d9-a6a2907d10bb', 'bcc41b99-8a36-44dc-a6ec-8ea857a7ec33', 1, '¿Qué es calidad?', '## Definiciones útiles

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

Invertir en **prevención** suele reducir mucho más los costos de fallas. Las fallas externas son las más caras: además del costo directo, dañan la reputación.', 'Una panificadora registraba un 3% de productos devueltos por los supermercados. Al calcular el costo total (producto, flete de retorno, descuentos y horas administrativas), equivalía a tres veces el costo de un programa de control de temperatura de hornos que evitaba la mayor parte del problema.', null, 'Elija un producto o servicio de su empresa y analícelo con las dimensiones de calidad correspondientes. Identifique cuál es la más importante para sus clientes.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('d7dff33d-06e1-4210-a3fd-8babb9a210cd', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 'bcc41b99-8a36-44dc-a6ec-8ea857a7ec33', 'module', 'Evaluación: Calidad de productos y servicios');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b62208b3-21dd-41f2-a6dc-81e82007db2b', 'd7dff33d-06e1-4210-a3fd-8babb9a210cd', 1, '¿Qué significa calidad como "adecuación al uso"?', '["Que tenga muchas funciones","Que el producto sea caro","Que sea nuevo","Que sirva para lo que el cliente lo necesita"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b62208b3-21dd-41f2-a6dc-81e82007db2b', 3, 'Definición asociada a J. M. Juran.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cb1c2ce8-5ae2-4bd9-a12d-a77a03df9b2e', 'd7dff33d-06e1-4210-a3fd-8babb9a210cd', 2, '¿Qué categoría de costo de calidad suele ser la más cara?', '["Capacitación","Fallas externas","Evaluación","Prevención"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cb1c2ce8-5ae2-4bd9-a12d-a77a03df9b2e', 1, 'Incluye reclamos, devoluciones y pérdida de clientes.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('efca9941-4be2-458f-a7d0-89c5c88bfe05', 'd7dff33d-06e1-4210-a3fd-8babb9a210cd', 3, '"Hacer lo prometido, bien y a la primera" corresponde a:', '["Confiabilidad","Elementos tangibles","Estética","Empatía"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('efca9941-4be2-458f-a7d0-89c5c88bfe05', 0, 'Es una dimensión clave en servicios.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ee67815d-eaee-4e01-a27f-1207400b3db0', 'd7dff33d-06e1-4210-a3fd-8babb9a210cd', 4, 'La capacitación del personal es un costo de:', '["Falla externa","Prevención","Evaluación","Falla interna"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ee67815d-eaee-4e01-a27f-1207400b3db0', 1, 'Previene errores.');
insert into public.course_modules (id, course_id, position, title, summary) values ('f1de1ace-c869-4a10-a9de-6d4c65dab973', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 2, 'Satisfacción del cliente', 'La satisfacción resulta de comparar lo que el cliente esperaba con lo que percibió. Se gestiona entendiendo sus necesidades, midiendo su percepción, tratando bien los reclamos y considerando también a los clientes internos dentro de la organización.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('e41b3cd6-1b64-4908-acb0-7a0fd6ba93f5', 'f1de1ace-c869-4a10-a9de-6d4c65dab973', 1, 'Entender y medir al cliente', '## Expectativas y percepción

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
- Acciones visibles a partir de los resultados: medir y no actuar desgasta la relación.', 'Una empresa de internet descubrió, al analizar sus reclamos, que el 40% se refería a la misma situación: técnicos que no avisaban si llegaban tarde. Implementó un mensaje automático con el horario estimado y los reclamos por ese motivo bajaron a la mitad en dos meses.', 'Un supermercado mide la satisfacción con una encuesta anual muy extensa. El resultado general es "bueno", pero la cantidad de clientes frecuentes viene bajando. ¿Qué limitaciones tiene su forma de medir? Proponga un sistema mejor para escuchar al cliente.', 'Identifique quiénes son los clientes internos y externos de su trabajo y anote qué espera cada uno de usted.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('d06c6df8-67e3-4dbf-a2f4-c40bfbd71e3b', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 'f1de1ace-c869-4a10-a9de-6d4c65dab973', 'module', 'Evaluación: Satisfacción del cliente');
insert into public.questions (id, assessment_id, position, prompt, options) values ('27f5fce7-0dba-4663-afef-37af4389a3b1', 'd06c6df8-67e3-4dbf-a2f4-c40bfbd71e3b', 1, '¿Cuándo un cliente queda insatisfecho?', '["Cuando la percepción queda por debajo de la expectativa","Siempre que paga","Cuando la percepción supera la expectativa","Nunca"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('27f5fce7-0dba-4663-afef-37af4389a3b1', 0, 'La satisfacción depende de la comparación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2d8021b2-0ff4-4184-af30-31f351cbcd2d', 'd06c6df8-67e3-4dbf-a2f4-c40bfbd71e3b', 2, '¿Qué es un cliente interno?', '["Un proveedor","Un accionista","Un cliente que entra al local","El área o persona de la empresa que recibe su trabajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2d8021b2-0ff4-4184-af30-31f351cbcd2d', 3, 'Ejemplo: producción es cliente de compras.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f856fdc7-0361-4c68-a961-d37e583e92c8', 'd06c6df8-67e3-4dbf-a2f4-c40bfbd71e3b', 3, '¿Por qué un reclamo es una oportunidad?', '["Porque obliga a despedir","Porque muchos insatisfechos no reclaman y se van","No lo es","Porque genera ingresos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f856fdc7-0361-4c68-a961-d37e583e92c8', 1, 'Permite corregir y retener al cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d06c702c-34a6-46ba-ac74-ee3779bedddc', 'd06c6df8-67e3-4dbf-a2f4-c40bfbd71e3b', 4, '¿Qué desgasta la relación con los clientes encuestados?', '["Medir y no actuar","Agradecer","Responder reclamos","Encuestas breves"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d06c702c-34a6-46ba-ac74-ee3779bedddc', 0, 'Esperan ver cambios.');
insert into public.course_modules (id, course_id, position, title, summary) values ('965e98cc-4e05-484b-a97f-04282819b386', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 3, 'Enfoque basado en procesos', 'Un proceso es un conjunto de actividades que transforma entradas en salidas para un cliente. Gestionar por procesos implica conocerlos, representarlos, asignar dueños, medirlos y entender cómo se conectan, en lugar de mirar solo los departamentos aislados.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('45f63d03-5fb5-4a22-aa59-0c26a3ab088d', '965e98cc-4e05-484b-a97f-04282819b386', 1, 'Ver la organización como procesos', '## ¿Qué es un proceso?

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

Los problemas más costosos suelen estar **entre departamentos**: en las entregas de un área a otra, donde nadie es responsable del resultado completo. Mirar procesos completos permite resolverlos.', 'En una empresa de seguros, cada área medía su propia eficiencia y todas cumplían sus metas, pero el cliente esperaba 25 días por una indemnización. Al mapear el proceso completo, se vio que 20 de esos días eran esperas entre áreas. Se nombró un dueño del proceso y el plazo bajó a 9 días.', 'En una empresa de mantenimiento, los técnicos se quejan de que los repuestos llegan tarde y compras dice que los pedidos llegan incompletos. Cada área culpa a la otra. Construya el SIPOC del proceso "provisión de repuestos para órdenes de trabajo" e identifique dónde podrían originarse los problemas.', 'Elabore el SIPOC y un diagrama de flujo simple de un proceso en el que usted participa.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('3c5af3d5-e78f-4197-a9a2-5fb3717ad2ea', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', '965e98cc-4e05-484b-a97f-04282819b386', 'module', 'Evaluación: Enfoque basado en procesos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('201024d5-0d92-4aca-a00b-e43044a2fbe3', '3c5af3d5-e78f-4197-a9a2-5fb3717ad2ea', 1, '¿Qué representa la "C" en SIPOC?', '["Clientes","Calidad","Controles","Costos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('201024d5-0d92-4aca-a00b-e43044a2fbe3', 0, 'Customers: quienes reciben las salidas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5e5c0a81-d159-4fca-a472-51db7cff5626', '3c5af3d5-e78f-4197-a9a2-5fb3717ad2ea', 2, 'Compras y RRHH son típicamente procesos:', '["Operativos","Estratégicos","De apoyo","Externos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5e5c0a81-d159-4fca-a472-51db7cff5626', 2, 'Dan soporte a los procesos clave.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a2ca7c90-ce12-4923-a471-dc36b9f50879', '3c5af3d5-e78f-4197-a9a2-5fb3717ad2ea', 3, '¿Qué hace el dueño del proceso?', '["Es responsable del proceso de punta a punta","Controla solo su departamento","Audita a otras empresas","Factura"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a2ca7c90-ce12-4923-a471-dc36b9f50879', 0, 'Asegura el resultado completo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('28c1d9c4-d50d-4919-ae33-79fc6d999476', '3c5af3d5-e78f-4197-a9a2-5fb3717ad2ea', 4, '¿Dónde suelen estar los problemas más costosos?', '["En la publicidad","Dentro de una sola tarea","En las entregas entre departamentos","En la cafetería"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('28c1d9c4-d50d-4919-ae33-79fc6d999476', 2, 'Nadie es responsable del resultado completo.');
insert into public.course_modules (id, course_id, position, title, summary) values ('bdb06b25-1850-4faf-afd8-9f017793f1be', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 4, 'Indicadores', 'Los indicadores permiten saber si los procesos cumplen sus objetivos. Un buen indicador tiene definición, fórmula, fuente, frecuencia, meta y responsable, y se analiza en su tendencia para tomar decisiones.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('2c421380-635f-41ca-af7d-5c87ac095484', 'bdb06b25-1850-4faf-afd8-9f017793f1be', 1, 'Medir para gestionar', '## ¿Qué es un indicador?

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
- **Evitar efectos perversos**: un indicador mal diseñado puede incentivar conductas no deseadas (por ejemplo, cerrar reclamos sin resolverlos para cumplir el tiempo de respuesta).', 'Un centro de servicios técnicos medía solo el "tiempo de cierre de órdenes". Los técnicos cerraban rápido, pero las visitas repetidas aumentaban. Agregaron el indicador "reparaciones resueltas en la primera visita" y equilibraron velocidad con calidad.', 'Un área de atención tiene 32 indicadores en una planilla que se actualiza mensualmente y nadie analiza. Seleccione cinco indicadores esenciales para un área de atención al cliente, elabore la ficha de uno de ellos y proponga cómo y cuándo se revisarían.', 'Diseñe la ficha completa de un indicador para el proceso que mapeó en el módulo anterior.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c27aa4b1-2fd0-40c4-a0ea-d3ce7768e186', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 'bdb06b25-1850-4faf-afd8-9f017793f1be', 'module', 'Evaluación: Indicadores');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5129a716-a057-4591-ad07-9e4203a5a3b8', 'c27aa4b1-2fd0-40c4-a0ea-d3ce7768e186', 1, 'Si 285 de 300 pedidos se entregaron a tiempo, el indicador es:', '["95%","90%","85%","98%"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5129a716-a057-4591-ad07-9e4203a5a3b8', 0, '285 ÷ 300 × 100 = 95%.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0097d5fa-68cc-4b21-a075-3aa3bc0e3dd3', 'c27aa4b1-2fd0-40c4-a0ea-d3ce7768e186', 2, '¿Qué ventaja tienen los indicadores anticipados?', '["Permiten actuar antes de que ocurra el resultado","No requieren datos","Reemplazan a todos los demás","Son más bonitos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0097d5fa-68cc-4b21-a075-3aa3bc0e3dd3', 0, 'Miden factores que influyen en el resultado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c8fb234a-11b0-41cc-aaa5-c2a3208516bd', 'c27aa4b1-2fd0-40c4-a0ea-d3ce7768e186', 3, '¿Cuál es un efecto perverso de un indicador?', '["Incentivar conductas no deseadas para cumplir la meta","Reducir costos","Aumentar la satisfacción","Mejorar la calidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c8fb234a-11b0-41cc-aaa5-c2a3208516bd', 0, 'Por eso se diseñan con cuidado y se combinan.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('74d5a82e-fd1e-4dbe-aa4a-51a1190af5a5', 'c27aa4b1-2fd0-40c4-a0ea-d3ce7768e186', 4, '¿Qué campo NO forma parte de la ficha de indicador?', '["Responsable","Meta","Color favorito del jefe","Fórmula"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('74d5a82e-fd1e-4dbe-aa4a-51a1190af5a5', 2, 'La ficha define fórmula, fuente, frecuencia, meta y responsable.');
insert into public.course_modules (id, course_id, position, title, summary) values ('d7d3b0aa-66ab-4093-ac11-cee6f87c1928', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 5, 'Mejora continua y el papel de cada funcionario', 'La calidad se construye todos los días con el trabajo de cada persona: cumplir los estándares, detectar y reportar problemas, proponer mejoras y participar en su implementación. Los sistemas de gestión de calidad ordenan este esfuerzo, pero dependen de las personas.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('937dedf7-da52-4cfd-ad45-a63a441fe418', 'd7d3b0aa-66ab-4093-ac11-cee6f87c1928', 1, 'Calidad es tarea de todos', '## Principios de gestión de calidad ampliamente aceptados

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

Una cultura de calidad se reconoce cuando las personas **detienen el trabajo** ante un defecto, **hablan** de los errores para aprender, **usan datos** para decidir y **mejoran** sin que se lo pidan.', 'En una imprenta, los operarios tienen autorización para detener la máquina si detectan un defecto de color, sin pedir permiso. Al principio hubo más paradas, pero en seis meses las reimpresiones por reclamos de clientes bajaron de forma importante.', 'Un operario detecta que una pieza viene con una pequeña falla del proceso anterior. Su supervisor le dice: "Déjala pasar, estamos atrasados; control final lo va a detectar". Analice la situación desde los principios de calidad y explique qué debería ocurrir.', 'Escriba tres compromisos concretos de calidad para su puesto de trabajo, vinculados a sus clientes internos o externos.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('e8a245e6-fc6a-4fc5-ad2f-762a7fc7001a', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 'd7d3b0aa-66ab-4093-ac11-cee6f87c1928', 'module', 'Evaluación: Mejora continua y el papel de cada funcionario');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9e7bbc9c-a07d-4443-ad7a-de2c3c967571', 'e8a245e6-fc6a-4fc5-ad2f-762a7fc7001a', 1, '¿Qué significa "no pasar defectos al siguiente paso"?', '["Detectar y tratar el defecto donde se origina","Pasarlos para que otro los resuelva","Ignorar el control","Ocultar los defectos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9e7bbc9c-a07d-4443-ad7a-de2c3c967571', 0, 'Evita que el problema crezca y llegue al cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f2297c48-ff55-4d5c-a071-147a30c4a956', 'e8a245e6-fc6a-4fc5-ad2f-762a7fc7001a', 2, '¿Cuál es un principio de gestión de calidad?', '["Decisiones por intuición exclusivamente","Trabajar sin procesos","Decisiones basadas en evidencia","Ocultar errores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f2297c48-ff55-4d5c-a071-147a30c4a956', 2, 'Es uno de los siete principios.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f2bf0c51-6756-454f-a3bd-0d9f19495564', 'e8a245e6-fc6a-4fc5-ad2f-762a7fc7001a', 3, '¿Por qué es importante hacer bien a la primera?', '["No importa","Por estética","Porque no hay controles","Porque corregir es más caro"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f2bf0c51-6756-454f-a3bd-0d9f19495564', 3, 'Evita costos de fallas.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('1a89c471-d29e-4fcc-ab53-b22f4afe09ef', '6f03a33a-8cce-4c7d-a287-e6759c3906f1', 'final', 'Evaluación final: Introducción a la gestión de calidad', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('62d92202-bebb-45e5-a6bb-bee8a8aa4926', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 1, 'La calidad desde la perspectiva del cliente se relaciona con:', '["El tamaño de la empresa","La cantidad de empleados","El precio más alto","El cumplimiento de sus requisitos y expectativas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('62d92202-bebb-45e5-a6bb-bee8a8aa4926', 3, 'Es la base de la gestión de calidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('906dc4fb-1966-4d49-af6c-46e4360cc787', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 2, 'Un retrabajo en planta es un costo de:', '["Prevención","Evaluación","Falla interna","Falla externa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('906dc4fb-1966-4d49-af6c-46e4360cc787', 2, 'Se detecta antes de llegar al cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6641b8dd-a2c0-4f15-a03e-d7dc96172a5e', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 3, 'Una devolución de un cliente es un costo de:', '["Prevención","Falla interna","Evaluación","Falla externa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6641b8dd-a2c0-4f15-a03e-d7dc96172a5e', 3, 'Ocurre después de la entrega.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('61e69085-202f-4563-ae9e-e6c6bb11964f', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 4, 'Prometer plazos que no se pueden cumplir:', '["Es una buena práctica comercial","No afecta","Aumenta la satisfacción","Eleva la expectativa y genera insatisfacción"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('61e69085-202f-4563-ae9e-e6c6bb11964f', 3, 'La satisfacción compara expectativa y percepción.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9fbcba5c-4334-49a7-a223-aecfc16c5f32', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 5, 'Producción es cliente interno de:', '["Sus propios clientes externos","Nadie","La competencia","Compras, que le provee materiales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9fbcba5c-4334-49a7-a223-aecfc16c5f32', 3, 'Recibe el trabajo de compras.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cb0bd443-edd6-41eb-ac9f-781fcaa300f5', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 6, '¿Qué herramienta resume proveedores, entradas, proceso, salidas y clientes?', '["Pareto","Histograma","5S","SIPOC"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cb0bd443-edd6-41eb-ac9f-781fcaa300f5', 3, 'Da una visión de alto nivel del proceso.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('417626f4-c52a-4525-aeed-057bb164ab9c', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 7, 'Los procesos que crean el producto o servicio para el cliente son:', '["Estratégicos","Operativos o clave","De apoyo","Administrativos siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('417626f4-c52a-4525-aeed-057bb164ab9c', 1, 'Generan valor directo para el cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f79b745e-790b-469e-a71d-08746ae40081', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 8, 'Si 47 de 50 encuestados están satisfechos, el porcentaje de satisfacción es:', '["97%","94%","90%","47%"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f79b745e-790b-469e-a71d-08746ae40081', 1, '47 ÷ 50 × 100 = 94%.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d06310b7-6280-4595-aee3-4124d4f1a27f', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 9, '¿Qué es preferible en un tablero de indicadores?', '["Ningún indicador","Muchos indicadores que nadie analiza","Pocos indicadores relevantes, visibles y analizados","Solo indicadores financieros"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d06310b7-6280-4595-aee3-4124d4f1a27f', 2, 'Facilita decidir y actuar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('455de8f7-c19d-4651-a83c-1c763e3b825b', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 10, 'Un indicador que solo mide rapidez de cierre puede provocar:', '["Nada","Cierres sin resolver el problema","Más calidad siempre","Menos reclamos siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('455de8f7-c19d-4651-a83c-1c763e3b825b', 1, 'Es un efecto perverso; se equilibra con indicadores de calidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('49184f85-fdb7-44eb-a8e6-36a73359a1e6', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 11, '¿Qué rol tiene el liderazgo en la calidad?', '["Ninguno","Establecer propósito y crear condiciones para que las personas participen","Solo firmar documentos","Delegar todo a calidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('49184f85-fdb7-44eb-a8e6-36a73359a1e6', 1, 'Es uno de los principios de gestión de calidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1bc3ab00-ab3d-4e55-a915-35792344a2da', '1a89c471-d29e-4fcc-ab53-b22f4afe09ef', 12, 'Ante un defecto heredado del paso anterior, lo correcto es:', '["Repararlo en secreto","Detenerlo y reportarlo según el procedimiento","Ocultarlo","Dejarlo pasar por apuro"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1bc3ab00-ab3d-4e55-a915-35792344a2da', 1, 'No se pasan defectos al siguiente paso.');

-- CA-005 · Resolución de problemas y análisis de causa raíz (v1.0.0)
delete from public.courses where id = 'ce4737b8-9adb-469a-a750-7ee0efae3d69';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('ce4737b8-9adb-469a-a750-7ee0efae3d69', null, 'CA-005', 'Resolución de problemas y análisis de causa raíz', (select id from public.course_categories where code = 'CA'), 'Curso práctico para resolver problemas de forma definitiva: priorizar con el diagrama de Pareto, explorar causas con el diagrama de Ishikawa, profundizar con los cinco porqués, verificar las causas con datos y definir acciones correctivas eficaces que eviten la repetición.', 'Supervisores, analistas, responsables de calidad, mantenimiento, operaciones y atención al cliente, y cualquier funcionario que participe en equipos de mejora.', 'intermedio', 180, array['Distinguir síntomas, causas directas y causas raíz.','Aplicar los cinco porqués evitando sus errores frecuentes.','Construir un diagrama de Ishikawa con las categorías adecuadas al proceso.','Elaborar e interpretar un diagrama de Pareto para priorizar.','Verificar las causas con datos antes de actuar.','Definir correcciones, acciones correctivas y preventivas, y verificar su eficacia.']::text[], array['Recomendado: CA-003 Ciclo PDCA.']::text[], array['Resolución de problemas','Pensamiento analítico','Gestión basada en datos']::text[], 75, null, false, null, '{"references":[{"title":"Guide to Quality Control","publisher":"Kaoru Ishikawa. Asian Productivity Organization","year":1976},{"title":"Toyota Production System: Beyond Large-Scale Production","publisher":"Taiichi Ohno. Productivity Press","year":1988},{"title":"The Quality Toolbox (2.ª ed.)","publisher":"Nancy R. Tague. ASQ Quality Press","year":2005},{"title":"Juran''s Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)","publisher":"Joseph A. De Feo (ed.). McGraw-Hill","year":2016}],"resources":[{"title":"Plantilla de cinco porqués","description":"Con columna de evidencia para cada respuesta."},{"title":"Plantilla de diagrama de Ishikawa (6M)","description":"Editable, con espacio para subcausas y marcas de verificación."},{"title":"Calculadora de Pareto","description":"Planilla que ordena, calcula porcentajes y grafica el acumulado."},{"title":"Formulario de acción correctiva (8D simplificado)","description":"Desde la descripción del problema hasta la verificación de eficacia."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('3581819f-a471-49f1-ac0b-c45ef5fb5513', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', 1, 'Cinco porqués', 'Los cinco porqués consisten en preguntar sucesivamente por qué ocurre un problema hasta llegar a una causa sobre la que se pueda actuar para que no se repita. Es simple pero exige hechos, no suposiciones, y suele revelar fallas de sistema más que errores individuales.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('bc8c4e65-0616-48c8-ac9d-f9fac25b6fdb', '3581819f-a471-49f1-ac0b-c45ef5fb5513', 1, 'Síntomas, causas y la técnica de los porqués', '## Síntoma, causa directa y causa raíz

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

Problemas de complejidad baja o media, con una cadena causal relativamente clara. Para problemas con muchas causas posibles, comience con Ishikawa y use los porqués en cada rama.', 'Un operario se cortó la mano al limpiar una máquina. El primer informe decía "descuido del operario". Aplicando los porqués: la protección se había retirado para limpiar; no existía un procedimiento de bloqueo para esa tarea; el instructivo de limpieza se escribió antes de que se instalara esa máquina. La acción fue actualizar instructivos y capacitar, no sancionar.', null, 'Aplique los cinco porqués a un problema reciente de su área. Verifique que cada respuesta esté respaldada por un hecho y que la última sea accionable.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('61f2927a-a866-45a9-af87-0bf3e14dd612', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', '3581819f-a471-49f1-ac0b-c45ef5fb5513', 'module', 'Evaluación: Cinco porqués');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bb15cf20-5ed0-4ee5-a245-19d42bc3c6be', '61f2927a-a866-45a9-af87-0bf3e14dd612', 1, '¿Qué es la causa raíz?', '["La persona que se equivocó","La primera causa que se ocurre","El síntoma visible","La causa que, si se elimina, impide que el problema se repita"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bb15cf20-5ed0-4ee5-a245-19d42bc3c6be', 3, 'Actuar sobre ella evita la repetición.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ea6d750b-3f10-45f6-a256-273f72114c11', '61f2927a-a866-45a9-af87-0bf3e14dd612', 2, '¿Cuál es un error frecuente en los cinco porqués?', '["Avanzar de a un eslabón","Usar hechos verificados","Llegar a una causa accionable","Terminar el análisis en la culpa de una persona"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ea6d750b-3f10-45f6-a256-273f72114c11', 3, 'Hay que preguntar por qué el sistema permitió el error.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d2963a36-c809-4a2a-ae89-2bdb4dba3e90', '61f2927a-a866-45a9-af87-0bf3e14dd612', 3, '¿Siempre deben hacerse exactamente cinco preguntas?', '["No, el número es orientativo","Siempre diez","Sí","Solo tres"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d2963a36-c809-4a2a-ae89-2bdb4dba3e90', 0, 'Se pregunta hasta llegar a una causa raíz accionable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8371f955-0b8a-4477-a18b-3953ee6abf86', '61f2927a-a866-45a9-af87-0bf3e14dd612', 4, '"Porque llovió" como respuesta final es un problema porque:', '["No tiene problema","Es muy precisa","Es falsa","No es accionable; hay que preguntar por qué afectó"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8371f955-0b8a-4477-a18b-3953ee6abf86', 3, 'La causa debe permitir una acción.');
insert into public.course_modules (id, course_id, position, title, summary) values ('4479b63c-748b-4f91-a06e-6e937d2df019', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', 2, 'Diagrama de Ishikawa', 'El diagrama de Ishikawa o de causa y efecto organiza las causas posibles de un problema en categorías, como métodos, máquinas, materiales, mano de obra, medición y medio ambiente. Es una herramienta de equipo para explorar ampliamente antes de verificar con datos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ba250821-2924-4483-a7b7-93aac84ccbc0', '4479b63c-748b-4f91-a06e-6e937d2df019', 1, 'Explorar causas en equipo', '## Qué es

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

El Ishikawa muestra **causas posibles**, no comprobadas. Su valor está en **abrir el análisis** y orientar la recolección de datos.', 'Un restaurante con muchas quejas por demoras en la cocina armó un Ishikawa con cocineros, mozos y el encargado. Surgieron 24 causas posibles. Al verificar con datos, tres explicaban la mayor parte de las demoras: comandas ilegibles, falta de preparación previa de ingredientes y una sola plancha para todos los platos.', 'En una oficina de atención, el tiempo promedio para resolver una solicitud aumentó de 2 a 5 días en el último trimestre. Construya un diagrama de Ishikawa con al menos dos causas posibles por categoría y seleccione las tres que verificaría primero, justificando por qué.', 'Con su equipo, elabore un diagrama de Ishikawa para un problema real del área y marque las causas que necesitan verificación con datos.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('af4eb209-f9e0-4245-a53c-c8fae6cd2f59', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', '4479b63c-748b-4f91-a06e-6e937d2df019', 'module', 'Evaluación: Diagrama de Ishikawa');
insert into public.questions (id, assessment_id, position, prompt, options) values ('376581a4-951f-4146-a0dc-543cf69c06f9', 'af4eb209-f9e0-4245-a53c-c8fae6cd2f59', 1, '¿Qué se ubica en la "cabeza" del diagrama de Ishikawa?', '["El efecto o problema","La solución","El responsable","El presupuesto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('376581a4-951f-4146-a0dc-543cf69c06f9', 0, 'Las espinas representan las causas posibles.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bbc9f293-9b76-4420-a774-6ea7c07df46b', 'af4eb209-f9e0-4245-a53c-c8fae6cd2f59', 2, '¿Cuál de estas es una categoría de las 6M?', '["Mercados","Monedas","Medición","Marketing"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bbc9f293-9b76-4420-a774-6ea7c07df46b', 2, 'Métodos, máquinas, materiales, mano de obra, medición y medio ambiente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('10bb69e5-8592-4879-ac22-760b6a3251bc', 'af4eb209-f9e0-4245-a53c-c8fae6cd2f59', 3, 'Las causas en un Ishikawa son:', '["Causas comprobadas","Soluciones","Causas posibles que deben verificarse","Indicadores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('10bb69e5-8592-4879-ac22-760b6a3251bc', 2, 'El diagrama abre el análisis; los datos confirman.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5aceb4d9-e904-4617-ad29-6bc1dd9092dc', 'af4eb209-f9e0-4245-a53c-c8fae6cd2f59', 4, '¿Quiénes conviene que participen en su construcción?', '["Solo el gerente","Un consultor externo solo","Un equipo que conoce el proceso desde distintas funciones","Los clientes únicamente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5aceb4d9-e904-4617-ad29-6bc1dd9092dc', 2, 'Aporta distintas miradas.');
insert into public.course_modules (id, course_id, position, title, summary) values ('350850fb-742d-4621-acb2-c7b431f656fd', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', 3, 'Diagrama de Pareto', 'El diagrama de Pareto ordena las causas o tipos de problemas de mayor a menor frecuencia o impacto y muestra el porcentaje acumulado. Ayuda a concentrar el esfuerzo en los pocos factores que explican la mayor parte del problema.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('3f1a378c-2b22-4ca3-aea8-6d4cb22743f6', '350850fb-742d-4621-acb2-c7b431f656fd', 1, 'Priorizar lo vital', '## El principio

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
- Compare Pareto **antes y después** de las acciones para verificar la mejora.', 'Un fabricante de muebles registró durante un mes los motivos de rechazo en control final. El Pareto mostró que "rayas en la superficie" y "medidas fuera de tolerancia" sumaban el 72% de los rechazos. Un Pareto de segundo nivel reveló que el 60% de las rayas ocurría en el traslado entre lijado y pintura.', 'Un área de mantenimiento registró las causas de parada de una línea en un mes (en minutos): falta de material 420, falla eléctrica 95, cambio de formato 310, atasco de cinta 680, falta de operario 60, otros 85. Construya la tabla de Pareto con porcentajes y acumulado, e indique en qué causas concentraría el esfuerzo.', 'Diseñe una hoja de registro para recolectar durante dos semanas los tipos de un problema frecuente de su área, con la que luego pueda construir un Pareto.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c85fa914-f6eb-4d2c-a9f6-e3e67b29bcaa', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', '350850fb-742d-4621-acb2-c7b431f656fd', 'module', 'Evaluación: Diagrama de Pareto');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9cb7aee4-8da7-43ff-a9c0-1b61d948f554', 'c85fa914-f6eb-4d2c-a9f6-e3e67b29bcaa', 1, '¿Qué muestra el diagrama de Pareto?', '["Las causas posibles por categoría","Las causas ordenadas de mayor a menor con el porcentaje acumulado","Un organigrama","La secuencia de un proceso"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9cb7aee4-8da7-43ff-a9c0-1b61d948f554', 1, 'Permite priorizar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1fd90ed0-4b9e-4057-a897-0bcc6e32ac9f', 'c85fa914-f6eb-4d2c-a9f6-e3e67b29bcaa', 2, 'Si un tipo de reclamo tiene 30 casos de un total de 120, representa:', '["30%","25%","40%","20%"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1fd90ed0-4b9e-4057-a897-0bcc6e32ac9f', 1, '30 ÷ 120 × 100 = 25%.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4c77ce7e-d1d5-49d9-a674-f92fcb728854', 'c85fa914-f6eb-4d2c-a9f6-e3e67b29bcaa', 3, 'La proporción 80/20 es:', '["Un requisito legal","Una norma ISO","Una ley exacta","Una regla práctica orientativa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4c77ce7e-d1d5-49d9-a674-f92fcb728854', 3, 'Las proporciones reales varían.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('50f8895a-66bc-4f60-ada3-0eaebe963eed', 'c85fa914-f6eb-4d2c-a9f6-e3e67b29bcaa', 4, '¿Por qué considerar el impacto económico además de la frecuencia?', '["Porque lo exige el banco","No es necesario","Porque un problema menos frecuente puede ser el más costoso","Para complicar el análisis"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('50f8895a-66bc-4f60-ada3-0eaebe963eed', 2, 'Prioriza por impacto real.');
insert into public.course_modules (id, course_id, position, title, summary) values ('a0e20959-d9ac-4976-a18e-bc78c7dfb9cf', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', 4, 'Identificación y verificación de causas', 'Antes de actuar hay que confirmar que las causas seleccionadas realmente explican el problema. Se usan datos, observación directa, estratificación, pruebas y comparaciones. Una causa verificada reduce el riesgo de invertir en acciones inútiles.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('6497849c-2f6d-43e2-a4f0-674bd38535d6', 'a0e20959-d9ac-4976-a18e-bc78c7dfb9cf', 1, 'Pasar de la sospecha a la evidencia', '## Por qué verificar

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

Que dos cosas ocurran juntas no prueba que una cause la otra. Busque el **mecanismo**: cómo, concretamente, la causa produce el efecto.', 'Un laboratorio sospechaba que los resultados fuera de rango se debían a un reactivo de un proveedor nuevo. Al estratificar, vio que los desvíos aparecían también con el proveedor anterior, pero solo en un equipo. La causa real era la calibración de ese equipo.', 'En una fábrica de envases se sospecha que los defectos de sellado se deben a la humedad ambiente. Un supervisor propone instalar deshumidificadores (costo alto). Diseñe cómo verificaría esta causa antes de invertir: qué datos recogería, cómo los estratificaría y qué resultado confirmaría o descartaría la hipótesis.', 'Para la causa más probable de su Ishikawa, defina un método de verificación y los datos que necesita.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('cac83ccc-3e2c-4e4f-a30d-acc77bf7e555', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', 'a0e20959-d9ac-4976-a18e-bc78c7dfb9cf', 'module', 'Evaluación: Identificación y verificación de causas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e9ffce9b-bb54-44a7-ad10-011c0a57bcb2', 'cac83ccc-3e2c-4e4f-a30d-acc77bf7e555', 1, '¿Qué es estratificar los datos?', '["Separarlos por factores como turno, máquina o proveedor","Sumarlos","Borrarlos","Graficarlos en 3D"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e9ffce9b-bb54-44a7-ad10-011c0a57bcb2', 0, 'Revela dónde se concentra el problema.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fb2d39e2-768b-4fc3-a8bf-1c6bd8aa74e2', 'cac83ccc-3e2c-4e4f-a30d-acc77bf7e555', 2, 'Si los errores son 3,1% en un turno y 0,6% en los otros, la causa probablemente:', '["Está asociada a ese turno","No existe","Es aleatoria","Es del cliente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fb2d39e2-768b-4fc3-a8bf-1c6bd8aa74e2', 0, 'La estratificación focaliza el análisis.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('66e97a4f-f51a-4e4f-abad-708e7b3a9e62', 'cac83ccc-3e2c-4e4f-a30d-acc77bf7e555', 3, '¿Qué indica que una causa es real?', '["Que el jefe lo crea","Que el problema disminuye al eliminarla o controlarla","Que es barata de corregir","Que es la primera idea"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('66e97a4f-f51a-4e4f-abad-708e7b3a9e62', 1, 'Es una prueba de causalidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0561122f-782e-4274-a8ad-b0a60ad167bb', 'cac83ccc-3e2c-4e4f-a30d-acc77bf7e555', 4, 'Que dos variables ocurran juntas:', '["No prueba por sí solo que una cause la otra","Prueba causalidad","Indica un error de medición","Es irrelevante siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0561122f-782e-4274-a8ad-b0a60ad167bb', 0, 'Hay que identificar el mecanismo.');
insert into public.course_modules (id, course_id, position, title, summary) values ('6d14ea1b-20db-4fb1-a4f7-9a8ca2f842da', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', 5, 'Acciones correctivas', 'Ante un problema se distinguen la corrección (resolver el caso), la acción correctiva (eliminar la causa para que no se repita) y la acción preventiva (evitar problemas potenciales). Las acciones eficaces atacan la causa raíz, tienen responsable y plazo, y se verifican.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('00fc3309-cd97-4966-a597-c716830f7b01', '6d14ea1b-20db-4fb1-a4f7-9a8ca2f842da', 1, 'Corregir, eliminar la causa y prevenir', '## Tres tipos de respuesta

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

1. Equipo. 2. Descripción del problema. 3. Contención inmediata. 4. Causa raíz verificada. 5. Acciones correctivas. 6. Implementación y verificación. 7. Prevención de recurrencia (estándares, otras áreas). 8. Reconocimiento al equipo.', 'Una empresa de transporte tenía reclamos por facturas con montos erróneos. La primera respuesta fue capacitar al personal, sin resultado. El análisis mostró que el sistema permitía modificar tarifas manualmente. La acción correctiva fue bloquear esa edición y requerir aprobación para excepciones: los errores prácticamente desaparecieron.', 'Un cliente recibió dos veces productos vencidos. La empresa reemplazó los productos y envió un correo a los depositeros recordando revisar fechas. Un mes después ocurrió de nuevo. Clasifique lo que se hizo (corrección, acción correctiva, preventiva), explique por qué falló y proponga acciones según la jerarquía de eficacia.', 'Para el problema que analizó en este curso, elabore el plan de acción con al menos una acción de los tres primeros niveles de la jerarquía y defina cómo verificará su eficacia.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('679e41a8-1b57-46b3-ae19-e223787df834', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', '6d14ea1b-20db-4fb1-a4f7-9a8ca2f842da', 'module', 'Evaluación: Acciones correctivas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('154a7d4b-1b12-442e-a6dc-961dd7b2220a', '679e41a8-1b57-46b3-ae19-e223787df834', 1, 'Reemplazar el producto defectuoso de un cliente es:', '["Una acción preventiva","Una corrección","Una acción correctiva","Una auditoría"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('154a7d4b-1b12-442e-a6dc-961dd7b2220a', 1, 'Resuelve el caso inmediato, no la causa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0ca35acf-a6ea-4168-a6eb-dad29c60c136', '679e41a8-1b57-46b3-ae19-e223787df834', 2, '¿Cuál es la acción más eficaz según la jerarquía?', '["Colocar un cartel","Capacitar","Eliminar la causa rediseñando el proceso","Enviar un recordatorio"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0ca35acf-a6ea-4168-a6eb-dad29c60c136', 2, 'Elimina la posibilidad del problema.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('65d43976-6f8c-46a1-a7ab-ea514583caff', '679e41a8-1b57-46b3-ae19-e223787df834', 3, 'Si el problema se repite después de la acción correctiva:', '["Se sanciona al personal","Se cambia el indicador","Se cierra igual","Se reabre el análisis de causa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('65d43976-6f8c-46a1-a7ab-ea514583caff', 3, 'La causa o la acción no eran las correctas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fa595d18-b0d0-40e2-a423-e5c5cec3cbdf', '679e41a8-1b57-46b3-ae19-e223787df834', 4, '¿Qué distingue a una acción preventiva?', '["Actúa sobre un problema que ya ocurrió","Es siempre más barata","No requiere responsable","Evita un problema potencial antes de que ocurra"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fa595d18-b0d0-40e2-a423-e5c5cec3cbdf', 3, 'Se anticipa a fallas posibles.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('652b44f9-0e95-48e2-a255-6e99c1489ada', 'ce4737b8-9adb-469a-a750-7ee0efae3d69', 'final', 'Evaluación final: Resolución de problemas y análisis de causa raíz', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('169eff4a-5972-4b39-a970-99914a4f7159', '652b44f9-0e95-48e2-a255-6e99c1489ada', 1, 'Atacar solo los síntomas provoca:', '["Mejoras permanentes","Que el problema se repita","Que el problema desaparezca","Menos trabajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('169eff4a-5972-4b39-a970-99914a4f7159', 1, 'La causa raíz sigue presente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('600db639-7041-42b2-aef0-5179812338ee', '652b44f9-0e95-48e2-a255-6e99c1489ada', 2, 'Los cinco porqués deben basarse en:', '["Hechos verificados","Opiniones del jefe","Suposiciones","Intuición"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('600db639-7041-42b2-aef0-5179812338ee', 0, 'Cada respuesta necesita respaldo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ecc5d24e-a75c-4767-a9aa-92c6b99ab4ed', '652b44f9-0e95-48e2-a255-6e99c1489ada', 3, 'En un análisis de porqués, terminar en "el operario se equivocó" indica que:', '["Falta preguntar por qué el sistema permitió el error","El análisis está completo","No hay más causas","Hay que sancionarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ecc5d24e-a75c-4767-a9aa-92c6b99ab4ed', 0, 'La causa raíz suele estar en el sistema.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('46396a9b-769f-494d-aaf7-3f3bbce20376', '652b44f9-0e95-48e2-a255-6e99c1489ada', 4, '¿Qué categoría del Ishikawa incluye la calibración de instrumentos?', '["Medición","Medio ambiente","Materiales","Mano de obra"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('46396a9b-769f-494d-aaf7-3f3bbce20376', 0, 'Se refiere a la confiabilidad de las mediciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e54393bd-2a71-4368-a338-931e8a07b965', '652b44f9-0e95-48e2-a255-6e99c1489ada', 5, 'Las causas del Ishikawa deben:', '["Descartarse","Implementarse todas de inmediato","Verificarse con datos antes de actuar","Asignarse al gerente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e54393bd-2a71-4368-a338-931e8a07b965', 2, 'Son hipótesis.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ad2d0da1-ad68-4ffd-aed5-bc20392f6be3', '652b44f9-0e95-48e2-a255-6e99c1489ada', 6, 'En un Pareto, las categorías se ordenan:', '["Por fecha","De mayor a menor frecuencia o impacto","Al azar","Alfabéticamente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ad2d0da1-ad68-4ffd-aed5-bc20392f6be3', 1, 'Destaca los pocos vitales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5ff93f2c-391f-4b1d-af0d-960fac68d84f', '652b44f9-0e95-48e2-a255-6e99c1489ada', 7, 'De 200 defectos, 90 son de un tipo. ¿Qué porcentaje representa?', '["20%","55%","45%","90%"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5ff93f2c-391f-4b1d-af0d-960fac68d84f', 2, '90 ÷ 200 × 100 = 45%.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('909f9686-f628-4e88-a0f2-a71c367d5c9c', '652b44f9-0e95-48e2-a255-6e99c1489ada', 8, '¿Qué técnica revela si un problema se concentra en un turno, máquina o proveedor?', '["5W2H","Organigrama","Estratificación","Lluvia de ideas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('909f9686-f628-4e88-a0f2-a71c367d5c9c', 2, 'Separa los datos por factores.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('65e29c06-010c-408b-ab22-d55ac93c42e7', '652b44f9-0e95-48e2-a255-6e99c1489ada', 9, 'Una acción correctiva busca:', '["Eliminar la causa para que no se repita","Ocultar el problema","Resolver el caso puntual","Sancionar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('65e29c06-010c-408b-ab22-d55ac93c42e7', 0, 'Ataca la causa raíz.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('88f887f4-c708-4eee-a7bc-0201d2979f3c', '652b44f9-0e95-48e2-a255-6e99c1489ada', 10, '¿Por qué "capacitar nuevamente" rara vez basta como única acción?', '["Porque es cara","Porque está prohibida","Porque no elimina causas de sistema ni impide el error","Porque la capacitación es inútil"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('88f887f4-c708-4eee-a7bc-0201d2979f3c', 2, 'Las acciones de diseño y a prueba de errores son más eficaces.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3f8d3b79-5ac7-47f4-a031-c2294c6c26d2', '652b44f9-0e95-48e2-a255-6e99c1489ada', 11, '¿Cómo se verifica la eficacia de una acción correctiva?', '["Confirmando que se firmó el plan","No se verifica","Comprobando que el problema no se repite y el indicador mejora","Preguntando al responsable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3f8d3b79-5ac7-47f4-a031-c2294c6c26d2', 2, 'La eficacia se demuestra con resultados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cf92c3ea-128e-49ba-a371-f0a3fcc36ef0', '652b44f9-0e95-48e2-a255-6e99c1489ada', 12, '¿Qué paso del informe de 8 disciplinas protege al cliente mientras se investiga?', '["Formación del equipo","Prevención de recurrencia","Reconocimiento","Contención inmediata"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cf92c3ea-128e-49ba-a371-f0a3fcc36ef0', 3, 'Evita que el problema siga afectando.');

-- CA-006 · Introducción a ISO 9001 (v1.0.0)
delete from public.courses where id = '3b1ed535-82b6-4af8-a0af-753d4132c135';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('3b1ed535-82b6-4af8-a0af-753d4132c135', null, 'CA-006', 'Introducción a ISO 9001', (select id from public.course_categories where code = 'CA'), 'Curso para comprender qué exige la norma ISO 9001 a un sistema de gestión de la calidad, cómo se organizan sus requisitos, qué cambió en la edición 2026 y qué papel cumple cada funcionario para que el sistema funcione en la práctica y no solo en los papeles.', 'Funcionarios de empresas certificadas o en proceso de certificación, jefaturas, responsables de calidad y personas que se integran a equipos de implementación.', 'basico', 335, array['Explicar qué es ISO 9001, para qué sirve y qué significa estar certificado.','Reconocer los siete principios de la gestión de la calidad.','Ubicar los requisitos dentro de la estructura de cláusulas 4 a 10 y relacionarlos con el ciclo PDCA.','Identificar los principales cambios de la edición 2026 respecto de la de 2015.','Describir cómo cada funcionario contribuye al sistema: procesos, registros, no conformidades y mejora.','Comprender las etapas de una certificación y de la transición a la nueva edición.']::text[], array['CA-004 Introducción a la gestión de calidad.','Recomendado: CA-003 Ciclo PDCA.']::text[], array['Comprensión de requisitos normativos','Enfoque a procesos','Pensamiento basado en riesgos','Cultura de calidad']::text[], 75, null, true, 'Este curso ofrece una introducción general a ISO 9001:2026. No reproduce el texto de la norma, no constituye una certificación ni reemplaza la lectura de la norma oficial, que debe adquirirse a través de ISO o del organismo nacional de normalización. Contenido regulatorio: requiere revisión de un especialista antes de publicarse.', '{"references":[{"title":"ISO 9001:2026 — Sistemas de gestión de la calidad. Requisitos (6.ª edición)","publisher":"International Organization for Standardization (ISO)","year":2026},{"title":"ISO 9000:2015 — Sistemas de gestión de la calidad. Fundamentos y vocabulario","publisher":"ISO"},{"title":"ISO 19011:2018 — Directrices para la auditoría de los sistemas de gestión","publisher":"ISO"},{"title":"ISO launches update to world''s most widely used quality management standard (comunicado, 16/09/2026)","publisher":"iso.org"},{"title":"Juran''s Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)","publisher":"Joseph A. De Feo (ed.). McGraw-Hill","year":2016}],"resources":[{"title":"Mapa de procesos modelo","description":"Procesos estratégicos, operativos y de apoyo con sus interacciones."},{"title":"Ficha de proceso","description":"Entradas, salidas, responsables, indicadores, riesgos y registros."},{"title":"Matriz de contexto y partes interesadas","description":"Cuestiones internas y externas, partes interesadas y sus requisitos."},{"title":"Matriz de riesgos y oportunidades","description":"Probabilidad, impacto, acciones, responsables y seguimiento."},{"title":"Lista de verificación para el análisis de brechas 2015–2026","description":"Temas a revisar para la transición a la nueva edición."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('60c60b97-21d9-487c-aa07-c882e0415079', '3b1ed535-82b6-4af8-a0af-753d4132c135', 1, 'ISO 9001: qué es y por qué importa', 'ISO 9001 es la norma internacional que establece los requisitos de un sistema de gestión de la calidad. Es voluntaria, aplicable a cualquier organización y certificable por organismos independientes. Se apoya en siete principios de gestión de la calidad y su sexta edición se publicó en septiembre de 2026.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('b6ed8a5f-6832-44f4-af86-99cb4bfc4cad', '60c60b97-21d9-487c-aa07-c882e0415079', 1, 'La norma y la familia ISO 9000', '## ¿Qué es ISO 9001?

ISO 9001 es una **norma internacional** publicada por la Organización Internacional de Normalización (ISO). Establece los **requisitos** que debe cumplir un **sistema de gestión de la calidad (SGC)** para que una organización pueda demostrar que entrega, de forma **coherente**, productos y servicios que satisfacen al cliente y cumplen los requisitos legales aplicables, y que busca **mejorar** de manera continua.

Es **genérica**: se aplica a una fábrica, una distribuidora, un hospital, una municipalidad o una empresa de software, sin importar su tamaño.

## La familia de normas

| Norma | Para qué sirve |
|---|---|
| ISO 9000 | Fundamentos y vocabulario: define los términos que usa la familia |
| ISO 9001 | Requisitos del sistema de gestión de la calidad. Es la única **certificable** |
| ISO 9004 | Orientación para lograr el éxito sostenido, más allá de los requisitos mínimos |
| ISO 19011 | Directrices para auditar sistemas de gestión |

## Requisito no es lo mismo que recomendación

En el lenguaje de las normas ISO, **"debe"** expresa un requisito obligatorio para quien quiere cumplir la norma; **"debería"** expresa una recomendación y **"puede"** un permiso o una posibilidad.

La norma dice **qué** hay que lograr, no **cómo** hacerlo: cada organización diseña sus propios procesos para cumplir los requisitos.', 'Una distribuidora de productos de consumo masivo con 120 funcionarios y una fábrica de envases con 40 aplican la misma norma. La distribuidora centra su sistema en la preparación de pedidos y la entrega; la fábrica, en el control de la producción. Los requisitos son los mismos, los procesos para cumplirlos son distintos.', null, 'Busque en su empresa un documento que use la palabra ''debe'' y otro que use ''debería''. Explique con sus palabras la diferencia entre ambos en la práctica.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('86afe081-2191-4514-a186-5e9417d840ba', '60c60b97-21d9-487c-aa07-c882e0415079', 2, 'Los siete principios de la gestión de la calidad', 'ISO 9001 se construye sobre siete principios descritos en ISO 9000. No son requisitos auditables por sí mismos, pero explican el **espíritu** de la norma.

| Principio | Idea central | En el día a día |
|---|---|---|
| Enfoque al cliente | Cumplir requisitos y superar expectativas | Escuchar reclamos y medir satisfacción |
| Liderazgo | Los líderes establecen el propósito y la dirección | La gerencia participa, no solo firma |
| Compromiso de las personas | Personas competentes y facultadas | Capacitar y reconocer aportes |
| Enfoque a procesos | Gestionar actividades como procesos interrelacionados | Saber quién recibe lo que hago |
| Mejora | Mejorar de forma permanente | Proyectos Kaizen, acciones correctivas |
| Toma de decisiones basada en evidencia | Decidir con datos y análisis | Indicadores en lugar de opiniones |
| Gestión de las relaciones | Gestionar a proveedores y otras partes interesadas | Evaluar y desarrollar proveedores |', null, 'En una reunión, un jefe propone cambiar de proveedor de cajas ''porque el nuevo vendedor le cayó bien'', sin revisar entregas tardías ni rechazos del proveedor actual. ¿Qué principios se están dejando de lado? ¿Qué datos pediría antes de decidir?', 'Elija dos principios y escriba un ejemplo concreto de su área en que se apliquen bien y otro en que no se apliquen.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ef57f511-5d08-447b-ab19-dac279627f51', '60c60b97-21d9-487c-aa07-c882e0415079', 3, 'Certificación y la edición 2026', '## ¿Qué significa estar certificado?

La **certificación** es la confirmación, por parte de un **organismo de certificación independiente**, de que el sistema de una organización cumple los requisitos de ISO 9001. ISO **no certifica**: elabora la norma. Conviene que el organismo esté **acreditado**, es decir, evaluado a su vez por un organismo de acreditación.

La certificación es **voluntaria**, aunque muchos clientes, licitaciones o exportaciones la exigen.

## Una nueva edición

ISO publicó la **sexta edición, ISO 9001:2026**, el 16 de septiembre de 2026. Reemplaza a la edición de 2015 y a su enmienda de 2024. Es una **evolución**, no una ruptura: mantiene la estructura y los principios conocidos.

Las organizaciones certificadas con la edición 2015 cuentan con un **período de transición**, informado por los organismos de certificación, de alrededor de **tres años**. El plazo exacto debe confirmarse con el organismo de certificación de cada empresa.

**Beneficios habituales:** procesos más ordenados, menos errores y reprocesos, decisiones con datos, mayor confianza de clientes y acceso a nuevos mercados. **Riesgo habitual:** un sistema "de papel" que existe solo para la auditoría.', 'Una empresa paraguaya de logística se certificó para participar en licitaciones de una multinacional. El primer año redujo los pedidos con errores porque estandarizó la verificación antes de la carga, algo que ningún cliente le había exigido de forma explícita.', null, 'Averigüe si su empresa está certificada, con qué edición de la norma, qué organismo la certifica y cuál es el alcance que figura en el certificado.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('f872cde6-3a71-44a8-afd0-b07714e4b00c', '3b1ed535-82b6-4af8-a0af-753d4132c135', '60c60b97-21d9-487c-aa07-c882e0415079', 'module', 'Evaluación: ISO 9001: qué es y por qué importa');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d21e0866-f100-46df-a141-5b029eb204b9', 'f872cde6-3a71-44a8-afd0-b07714e4b00c', 1, '¿Qué establece ISO 9001?', '["Los precios máximos de los productos","El reglamento interno de cada empresa","Los requisitos de un sistema de gestión de la calidad","Las leyes laborales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d21e0866-f100-46df-a141-5b029eb204b9', 2, 'Es la norma de requisitos del SGC, aplicable a cualquier organización.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('975bfaec-98ae-434f-a597-07f7629ee435', 'f872cde6-3a71-44a8-afd0-b07714e4b00c', 2, '¿Quién emite el certificado ISO 9001 de una empresa?', '["El ministerio de trabajo","El propio gerente general","La organización ISO en Ginebra","Un organismo de certificación independiente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('975bfaec-98ae-434f-a597-07f7629ee435', 3, 'ISO elabora la norma; los organismos de certificación auditan y certifican.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7e23a57e-4b8f-4916-a84b-df8bb68d3af5', 'f872cde6-3a71-44a8-afd0-b07714e4b00c', 3, 'En una norma ISO, la palabra ''debe'' indica:', '["Una recomendación","Un permiso","Un requisito","Un ejemplo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7e23a57e-4b8f-4916-a84b-df8bb68d3af5', 2, '''Debería'' es recomendación y ''puede'' es permiso o posibilidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('506e0815-74e9-4002-a68f-908aa1758629', 'f872cde6-3a71-44a8-afd0-b07714e4b00c', 4, '¿Cuál de estos es uno de los siete principios de la gestión de la calidad?', '["Auditoría externa anual","Reducción de personal","Toma de decisiones basada en evidencia","Control absoluto del jefe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('506e0815-74e9-4002-a68f-908aa1758629', 2, 'Decidir con datos y análisis es uno de los siete principios.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('26130ca2-4e6d-45f4-abf6-bc381a8753ea', 'f872cde6-3a71-44a8-afd0-b07714e4b00c', 5, '¿Cuándo se publicó ISO 9001:2026?', '["En enero de 2015","En marzo de 2024","En diciembre de 2025","En septiembre de 2026"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('26130ca2-4e6d-45f4-abf6-bc381a8753ea', 3, 'La sexta edición se publicó el 16 de septiembre de 2026.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c4da3145-1db1-4602-a897-f16929411277', '3b1ed535-82b6-4af8-a0af-753d4132c135', 2, 'Estructura de la norma y contexto de la organización', 'La norma sigue la estructura armonizada de ISO: cláusulas 4 a 10 con los requisitos, que se relacionan con el ciclo PDCA. La cláusula 4 pide entender el contexto y las partes interesadas, definir el alcance y gestionar los procesos del sistema.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('a3fee864-a65a-4692-afb7-2ed830b7aaf0', 'c4da3145-1db1-4602-a897-f16929411277', 1, 'Las diez cláusulas y el ciclo PDCA', 'ISO 9001:2026 adopta la **estructura armonizada** que comparten las normas ISO de sistemas de gestión (como ISO 14001 de ambiente o ISO 45001 de seguridad y salud en el trabajo). Esto facilita integrar varios sistemas en uno.

| Cláusula | Tema | Etapa PDCA |
|---|---|---|
| 1 a 3 | Objeto y campo de aplicación, referencias normativas, términos | No contienen requisitos |
| 4 | Contexto de la organización | Planificar |
| 5 | Liderazgo | Centro del ciclo |
| 6 | Planificación | Planificar |
| 7 | Apoyo | Hacer |
| 8 | Operación | Hacer |
| 9 | Evaluación del desempeño | Verificar |
| 10 | Mejora | Actuar |

Los requisitos auditables están en las cláusulas **4 a 10**. La edición 2026 incorpora además orientación sobre la **intención** de los requisitos, para aplicarlos de manera más uniforme.', 'Una empresa de logística ubicó sus actividades en el ciclo: el plan anual de objetivos de calidad y el análisis de riesgos en Planificar; la preparación y entrega de pedidos en Hacer; la reunión mensual de indicadores y la auditoría interna en Verificar; y las acciones correctivas por reclamos en Actuar. Al presentarlo así al auditor, pudo mostrar cómo su sistema se mejora de forma continua.', null, 'Dibuje el ciclo PDCA y ubique en él cuatro actividades reales de su área (por ejemplo, la reunión mensual de indicadores en ''Verificar'').', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('4f02c76d-349c-4106-a47d-dfe2272c3224', 'c4da3145-1db1-4602-a897-f16929411277', 2, 'Contexto, partes interesadas y alcance', '## Comprender el contexto

La organización debe identificar las **cuestiones externas e internas** que afectan su capacidad de lograr los resultados previstos del sistema: mercado, competencia, tecnología, normativa, situación económica, cultura interna, capacidades del personal. Desde la enmienda de 2024, incorporada en la edición 2026, también debe considerar si el **cambio climático** es una cuestión pertinente.

## Partes interesadas

Son las personas u organizaciones que pueden afectar o verse afectadas por las decisiones de la empresa: clientes, consumidores, funcionarios, proveedores, autoridades sanitarias o tributarias, accionistas, la comunidad. Se identifican las **pertinentes** y sus **requisitos**.

| Parte interesada | Requisito pertinente (ejemplo) |
|---|---|
| Cliente supermercado | Entregas en la ventana horaria acordada |
| Autoridad sanitaria | Registros sanitarios vigentes y rotulado correcto |
| Funcionarios | Instrucciones claras y capacitación |
| Proveedor clave | Pronóstico de compras con anticipación |

## Alcance

El **alcance** define qué productos, servicios, procesos y sedes cubre el sistema. Debe estar documentado. Si un requisito no se aplica (por ejemplo, diseño y desarrollo en una empresa que solo distribuye), debe justificarse.', null, 'Una fábrica de galletitas define su alcance como ''elaboración de galletitas en la planta de Luque'', pero también envasa productos de terceros en otra sede y recibe reclamos de esos productos. ¿Es adecuado el alcance? ¿Qué preguntas haría antes de definirlo?', 'Haga una lista de cinco partes interesadas de su área y escriba un requisito pertinente de cada una.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('b0703c47-e07a-47a6-a23f-25e547435520', 'c4da3145-1db1-4602-a897-f16929411277', 3, 'Enfoque a procesos', 'Un **proceso** es un conjunto de actividades que transforma **entradas** en **salidas**. La norma pide determinar los procesos necesarios para el sistema y gestionarlos.

Para cada proceso conviene definir:

- **Entradas y salidas**, y quién las provee y quién las recibe.
- **Secuencia e interacción** con otros procesos (un **mapa de procesos** ayuda).
- **Criterios y métodos** de control, con **indicadores**.
- **Recursos** y **responsables**.
- **Riesgos y oportunidades** del proceso.

| Tipo | Ejemplos |
|---|---|
| Estratégicos | Planificación, revisión por la dirección |
| Operativos o clave | Ventas, compras, producción, despacho |
| De apoyo | Recursos humanos, mantenimiento, tecnología |

El enfoque a procesos evita los "silos": cada área entiende que su salida es la entrada de otra.', 'En una distribuidora, el proceso de ventas entrega pedidos al depósito. Al medir ''pedidos con datos incompletos'' descubrieron que el 8 % de los errores de despacho comenzaba en ventas. Un campo obligatorio en el sistema resolvió buena parte del problema.', null, 'Describa un proceso en el que participa: entradas, actividades, salidas, cliente interno y un indicador que podría medirlo.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('410a74ce-b335-4019-af1e-66230547268d', '3b1ed535-82b6-4af8-a0af-753d4132c135', 'c4da3145-1db1-4602-a897-f16929411277', 'module', 'Evaluación: Estructura de la norma y contexto de la organización');
insert into public.questions (id, assessment_id, position, prompt, options) values ('145168f8-9590-42b9-a097-8885eec16227', '410a74ce-b335-4019-af1e-66230547268d', 1, '¿En qué cláusulas están los requisitos auditables de ISO 9001?', '["En los anexos","Solo la 8","4 a 10","1 a 3"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('145168f8-9590-42b9-a097-8885eec16227', 2, 'Las cláusulas 1 a 3 no contienen requisitos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('31f015c6-d785-4d40-a8fa-056bc982f2cf', '410a74ce-b335-4019-af1e-66230547268d', 2, 'La cláusula 9, evaluación del desempeño, corresponde a la etapa del PDCA:', '["Actuar","Planificar","Hacer","Verificar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('31f015c6-d785-4d40-a8fa-056bc982f2cf', 3, 'Seguimiento, medición, auditoría interna y revisión por la dirección.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('90d97575-81bf-4790-aab1-03b1991bc6d7', '410a74ce-b335-4019-af1e-66230547268d', 3, '¿Qué tema, incorporado por la enmienda de 2024, debe considerarse al analizar el contexto?', '["El color corporativo","La cantidad de sucursales","El organigrama","El cambio climático, si es pertinente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('90d97575-81bf-4790-aab1-03b1991bc6d7', 3, 'La edición 2026 incorpora esa consideración.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c13534c7-9252-4a08-a881-becc787960c2', '410a74ce-b335-4019-af1e-66230547268d', 4, '¿Qué es el alcance del sistema?', '["La lista de clientes","La política de calidad","Los productos, servicios, procesos y sedes que cubre","El presupuesto anual"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c13534c7-9252-4a08-a881-becc787960c2', 2, 'Debe estar documentado y justificar los requisitos no aplicables.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9ec70499-aa24-4566-aa27-3289741b0bf2', '410a74ce-b335-4019-af1e-66230547268d', 5, 'Un proceso transforma:', '["Documentos en archivos","Opiniones en órdenes","Jefes en equipos","Entradas en salidas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9ec70499-aa24-4566-aa27-3289741b0bf2', 3, 'Es la definición básica de proceso.');
insert into public.course_modules (id, course_id, position, title, summary) values ('e68a946c-6fbe-4052-a9a6-5c12458c7a91', '3b1ed535-82b6-4af8-a0af-753d4132c135', 3, 'Liderazgo y planificación', 'La alta dirección debe liderar el sistema, establecer la política de calidad y promover una cultura de calidad y un comportamiento ético, aspectos que la edición 2026 refuerza. La planificación aborda riesgos y oportunidades, fija objetivos medibles y gestiona los cambios de forma ordenada.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('4b37e043-4a69-43a8-a705-780e57fa08d9', 'e68a946c-6fbe-4052-a9a6-5c12458c7a91', 1, 'Liderazgo, política y cultura de calidad', '## Liderazgo y compromiso

La **alta dirección** debe demostrar liderazgo: asumir la responsabilidad por la eficacia del sistema, asegurar recursos, integrar los requisitos en los procesos del negocio, comunicar la importancia de la calidad y apoyar a otros líderes.

La edición 2026 pone **mayor énfasis** en el liderazgo, la **cultura de calidad** y el **comportamiento ético**: la calidad no es tarea solo del departamento de calidad.

## Política de la calidad

Es una declaración breve de las intenciones de la dirección. Debe ser apropiada al propósito de la organización, servir de marco para los objetivos, incluir el compromiso de cumplir requisitos y de mejorar, estar **documentada**, **comunicada** y **entendida**.

## Roles y responsabilidades

La dirección asigna y comunica responsabilidades y autoridades: quién asegura que los procesos funcionen, quién informa el desempeño del sistema y quién promueve el enfoque al cliente.

## ¿Cómo se ve una cultura de calidad?

- Las personas informan errores sin miedo a represalias.
- Los jefes no presionan para "liberar igual" un producto dudoso.
- Los datos se presentan como son, aunque no sean buenos.', null, 'A fin de mes, un supervisor pide despachar un lote con una etiqueta mal impresa ''para cumplir la meta'', y anota que el control fue conforme. ¿Qué dice esta situación sobre la cultura de calidad y la ética? ¿Qué debería ocurrir?', 'Lea la política de calidad de su empresa. Explique con sus palabras qué compromiso le toca cumplir a usted en su puesto.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('89e69b4e-f16d-4e44-adaa-f817c7b7ceea', 'e68a946c-6fbe-4052-a9a6-5c12458c7a91', 2, 'Riesgos, oportunidades, objetivos y cambios', '## Pensamiento basado en riesgos

Al planificar, la organización determina los **riesgos** (lo que podría salir mal) y las **oportunidades** (lo que podría aprovechar) a abordar para lograr los resultados previstos y prevenir efectos no deseados. La edición 2026 da **más claridad** a esta consideración y la orienta a apoyar la **toma de decisiones**, diferenciando mejor el tratamiento de riesgos y de oportunidades.

No exige un método formal de gestión de riesgos: puede bastar una matriz simple de probabilidad e impacto.

| Riesgo u oportunidad | Acción |
|---|---|
| Riesgo: proveedor único de materia prima | Homologar un segundo proveedor |
| Riesgo: corte de energía en cámara de frío | Generador y alarma de temperatura |
| Oportunidad: clientes piden compras en línea | Evaluar un canal de pedidos digital |

## Objetivos de la calidad

Deben ser **coherentes** con la política, **medibles**, con seguimiento, comunicados y actualizados. Para cada uno se planifica qué se hará, con qué recursos, quién es responsable, cuándo termina y cómo se evaluarán los resultados.

Ejemplo: "Reducir los reclamos por entregas incompletas de 2,5 % a 1 % de los pedidos al cierre de junio".

## Planificación de los cambios

Los cambios en el sistema (nuevos procesos, cambios de estructura, sistemas informáticos) se realizan de manera **planificada**, considerando su propósito, consecuencias, recursos y responsabilidades.', 'Una empresa de alimentos identificó como riesgo la rotación del personal de envasado. Como acción, creó un programa de inducción de dos días con un compañero tutor. Los rechazos por envases mal sellados en el primer mes de cada nuevo ingreso bajaron a la mitad.', null, 'Redacte un objetivo de calidad para su área con número, fecha y responsable. Identifique un riesgo que podría impedir lograrlo.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c3f987c8-75e5-4e8b-a9ba-4d071a0962c1', '3b1ed535-82b6-4af8-a0af-753d4132c135', 'e68a946c-6fbe-4052-a9a6-5c12458c7a91', 'module', 'Evaluación: Liderazgo y planificación');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8dc6537c-1d67-4221-a8fe-6074796d8aeb', 'c3f987c8-75e5-4e8b-a9ba-4d071a0962c1', 1, '¿Qué aspectos refuerza la edición 2026 en el liderazgo?', '["La cultura de calidad y el comportamiento ético","La auditoría de proveedores","El uso de uniformes","La reducción de documentos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8dc6537c-1d67-4221-a8fe-6074796d8aeb', 0, 'Pone mayor énfasis en liderazgo, cultura de calidad y ética.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('734e0c1e-55a1-4a4d-adc5-c97f564025a6', 'c3f987c8-75e5-4e8b-a9ba-4d071a0962c1', 2, 'La política de la calidad debe:', '["Cambiar cada mes","Ser secreta","Escribirla el auditor","Estar documentada, comunicada y entendida"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('734e0c1e-55a1-4a4d-adc5-c97f564025a6', 3, 'Además, ser marco para los objetivos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2b6392d7-1d31-411c-a698-8065e5a6c71d', 'c3f987c8-75e5-4e8b-a9ba-4d071a0962c1', 3, '¿Cuál es un objetivo de calidad bien formulado?', '["Reducir los reclamos por entregas incompletas de 2,5 % a 1 % a junio","Ser los mejores","Mejorar mucho","Trabajar con calidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2b6392d7-1d31-411c-a698-8065e5a6c71d', 0, 'Es medible y tiene plazo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('eb71a3ce-7e84-48c9-aceb-8b3d9dc4df20', 'c3f987c8-75e5-4e8b-a9ba-4d071a0962c1', 4, 'El pensamiento basado en riesgos exige:', '["Contratar un consultor","Un método formal de gestión de riesgos certificado","Determinar y abordar riesgos y oportunidades","Un software especial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('eb71a3ce-7e84-48c9-aceb-8b3d9dc4df20', 2, 'La norma no impone un método específico.');
insert into public.course_modules (id, course_id, position, title, summary) values ('b052f4c2-5a66-491d-ae67-1568ab497ef5', '3b1ed535-82b6-4af8-a0af-753d4132c135', 4, 'Apoyo y operación', 'El apoyo asegura personas competentes y conscientes, infraestructura, comunicación e información documentada controlada. La operación cubre desde los requisitos del cliente hasta la entrega: diseño, proveedores externos, producción, liberación y control de las salidas no conformes.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('d68162a3-3504-4458-a2d2-556c9cf1866e', 'b052f4c2-5a66-491d-ae67-1568ab497ef5', 1, 'Recursos, competencia, toma de conciencia e información documentada', '## Recursos

Personas, **infraestructura** (edificios, equipos, tecnología), **ambiente** adecuado para los procesos, recursos de **seguimiento y medición** (equipos calibrados cuando corresponde) y el **conocimiento** de la organización.

## Competencia y toma de conciencia

La organización determina la competencia necesaria para cada puesto, se asegura de que las personas la tengan (educación, formación, experiencia) y conserva **evidencia**. Además, cada persona debe ser **consciente** de:

- La política y los objetivos de la calidad.
- Su contribución a la eficacia del sistema.
- Las consecuencias de no cumplir los requisitos.

## Información documentada

| Tipo | Se usa para | Ejemplo |
|---|---|---|
| Mantener | Describir cómo se hace | Procedimiento, instructivo, política |
| Conservar | Evidenciar lo que se hizo | Registro de control, certificado de capacitación |

Debe estar **identificada**, **revisada y aprobada**, **disponible** donde se necesita, **protegida** y con **control de versiones**. Puede ser papel o digital.

**Regla práctica:** un registro se completa en el momento, con datos reales, de forma legible y sin borrar. Un registro completado "después" no es evidencia confiable.', null, 'En el depósito hay tres versiones impresas del instructivo de recepción pegadas en distintas paredes; cada turno trabaja con una distinta. ¿Qué requisito de control de la información documentada falla? ¿Cómo lo resolvería?', 'Identifique un documento y un registro que use en su trabajo. Indique dónde está la versión vigente y quién lo aprueba.', 30);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('97ece957-ab4a-4c1b-a810-b0dc95a2d810', 'b052f4c2-5a66-491d-ae67-1568ab497ef5', 2, 'Del pedido a la entrega', 'La cláusula 8 abarca el corazón del negocio. Sus principales requisitos:

| Tema | Qué se busca |
|---|---|
| Requisitos del cliente | Comunicarse con el cliente y **revisar** que se puede cumplir antes de comprometerse |
| Diseño y desarrollo | Planificar, verificar y validar nuevos productos o servicios, si aplica |
| Proveedores externos | Evaluar, seleccionar y hacer seguimiento a quienes proveen productos o servicios |
| Producción y prestación | Condiciones controladas, identificación y trazabilidad, cuidado de la propiedad del cliente, preservación |
| Liberación | Verificar que se cumplen los requisitos **antes** de entregar |
| Salidas no conformes | Identificar y controlar lo que no cumple para evitar su uso o entrega no intencionada |

## ¿Qué hacer con una salida no conforme?

- **Identificarla y separarla** (etiqueta, zona de retención).
- Decidir: corregir, reprocesar, reclasificar, devolver, descartar o, con autorización, aceptar bajo concesión.
- **Registrar** la no conformidad, la decisión y quién autorizó.', 'Un centro de distribución detectó cajas con la fecha de vencimiento ilegible. En lugar de despacharlas, las separó con una etiqueta roja de ''retenido'', informó al responsable de calidad y registró la decisión de reetiquetar con la autorización del proveedor.', 'Un vendedor promete a un cliente entregar 500 unidades en 24 horas sin consultar el stock ni la capacidad de transporte. Al día siguiente solo se entregan 300. ¿Qué requisito de la operación no se cumplió?', 'Piense en el último producto o servicio que entregó su área. ¿Quién verificó que cumplía antes de liberarlo? ¿Dónde queda registrado?', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('85d2ad6f-d99b-4967-a5fc-621e51aae1f4', '3b1ed535-82b6-4af8-a0af-753d4132c135', 'b052f4c2-5a66-491d-ae67-1568ab497ef5', 'module', 'Evaluación: Apoyo y operación');
insert into public.questions (id, assessment_id, position, prompt, options) values ('30ba4924-6ec2-40f1-a025-6db408c8cc61', '85d2ad6f-d99b-4967-a5fc-621e51aae1f4', 1, '¿Cuál es un ejemplo de información documentada que se conserva como evidencia?', '["Un manual de bienvenida","Un procedimiento","La política de calidad","Un registro de control completado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('30ba4924-6ec2-40f1-a025-6db408c8cc61', 3, 'Los registros evidencian lo realizado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c7018bdc-9811-4a0d-aae8-852818f5ae81', '85d2ad6f-d99b-4967-a5fc-621e51aae1f4', 2, 'La toma de conciencia exige que cada persona conozca:', '["Los precios de la competencia","Su contribución al sistema y las consecuencias de no cumplir","El número de la norma de memoria","El salario de su jefe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c7018bdc-9811-4a0d-aae8-852818f5ae81', 1, 'Además, la política y los objetivos de la calidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a382d12d-b316-46ec-a700-ae100e043a43', '85d2ad6f-d99b-4967-a5fc-621e51aae1f4', 3, 'Antes de comprometerse con un pedido, la organización debe:', '["Despachar de inmediato","Pedir permiso al auditor","Cobrar por adelantado","Revisar que puede cumplir los requisitos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a382d12d-b316-46ec-a700-ae100e043a43', 3, 'Es la revisión de los requisitos del cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f1734914-b2d3-44fb-a819-3fc7fbb2a1c5', '85d2ad6f-d99b-4967-a5fc-621e51aae1f4', 4, '¿Qué se hace primero con un producto no conforme?', '["Esperar al reclamo","Identificarlo y separarlo","Despacharlo con descuento","Ocultarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f1734914-b2d3-44fb-a819-3fc7fbb2a1c5', 1, 'Para evitar su uso o entrega no intencionada.');
insert into public.course_modules (id, course_id, position, title, summary) values ('e638ea08-f03e-4d50-a436-ccb314c50aae', '3b1ed535-82b6-4af8-a0af-753d4132c135', 5, 'Evaluación, mejora y certificación', 'La organización mide, analiza y evalúa su desempeño, realiza auditorías internas y revisiones por la dirección. Las no conformidades se tratan eliminando sus causas y el sistema se mejora de forma continua. La certificación verifica todo esto mediante auditorías de un organismo independiente.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('b23f75fe-e730-4dcd-a3a7-f5e85dfed3d3', 'e638ea08-f03e-4d50-a436-ccb314c50aae', 1, 'Seguimiento, auditoría interna y revisión por la dirección', '## Seguimiento y medición

La organización decide **qué** medir, **cómo**, **cuándo** y **cuándo analizar** los resultados. Incluye la **satisfacción del cliente**: encuestas, reclamos, felicitaciones, devoluciones, recompra.

## Auditoría interna

Se realizan a intervalos planificados para verificar que el sistema cumple los requisitos propios y los de la norma, y que se implementa y mantiene eficazmente. Los auditores deben ser objetivos e imparciales (ver CA-007).

## Revisión por la dirección

La alta dirección revisa el sistema periódicamente con datos: resultados de auditorías, satisfacción de clientes, cumplimiento de objetivos, desempeño de procesos y proveedores, no conformidades, riesgos y oportunidades, recursos. Sus **salidas** son decisiones sobre mejoras, cambios y recursos.', 'En su revisión semestral, la dirección de una empresa de servicios vio que el 40 % de los reclamos venía de una sola sucursal. Decidió reforzar la capacitación en esa sucursal y asignó un supervisor; tres meses después se verificó el resultado.', null, 'Nombre dos indicadores de su área. ¿Quién los mide, cada cuánto y a quién se presentan?', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('4e85b321-7431-4c9a-a1da-0bfc1cb5fab7', 'e638ea08-f03e-4d50-a436-ccb314c50aae', 2, 'No conformidad, acción correctiva y mejora continua', '## Ante una no conformidad

1. **Reaccionar**: controlar y corregir (corrección inmediata).
2. **Analizar la causa** (5 porqués, Ishikawa; ver CA-005).
3. Verificar si existen o podrían ocurrir no conformidades similares.
4. **Implementar acciones correctivas** que eliminen la causa.
5. **Revisar la eficacia** de las acciones.
6. Actualizar riesgos y oportunidades y el sistema, si corresponde.

| Corrección | Acción correctiva |
|---|---|
| Reemplazar la caja dañada que llegó al cliente | Cambiar el método de estiba que causaba los golpes |
| Actúa sobre el efecto | Actúa sobre la causa |

## Mejora continua

La organización debe mejorar continuamente la conveniencia, adecuación y eficacia del sistema, usando los resultados del análisis, la revisión por la dirección y las ideas de las personas.', null, 'Por tercera vez en el año un cliente reclama facturas con precios desactualizados. Cada vez se emitió una nota de crédito y se cerró el reclamo. ¿Qué falta? Proponga cómo seguir.', 'Recuerde un problema repetitivo de su área. Distinga la corrección que se aplicó y la acción correctiva que eliminaría la causa.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('3f435ad5-a153-4f08-a46c-18ecac2ae1d3', 'e638ea08-f03e-4d50-a436-ccb314c50aae', 3, 'El camino a la certificación y la transición', '## Etapas habituales

| Etapa | Qué ocurre |
|---|---|
| Diagnóstico | Comparar la situación actual con los requisitos |
| Implementación | Definir procesos, documentar, capacitar, generar registros (varios meses) |
| Auditoría interna y revisión por la dirección | Al menos un ciclo completo antes de certificar |
| Auditoría de certificación etapa 1 | Revisión de documentación y preparación |
| Auditoría de certificación etapa 2 | Evaluación en sitio de la implementación y eficacia |
| Certificado | Vigencia habitual de tres años, con auditorías de seguimiento periódicas y una recertificación |

## Transición de 2015 a 2026

- Conseguir la norma nueva y comparar los cambios con el sistema actual (análisis de brechas).
- Ajustar liderazgo y cultura de calidad, riesgos y oportunidades, gestión de cambios y contexto (incluido el cambio climático).
- Capacitar a la dirección, a los auditores internos y al personal clave.
- Acordar con el organismo de certificación la auditoría de transición, dentro del plazo informado.

**Su papel en una auditoría externa:** responder con la verdad, mostrar cómo trabaja y los registros reales, y decir "no lo sé, le consulto a quien corresponde" cuando no sepa.', 'Una empresa certificada con la edición 2015 hizo un análisis de brechas en octubre de 2026. Encontró que tenía bien cubiertos los procesos, pero que su matriz de riesgos no consideraba oportunidades y que la cultura de calidad no tenía ninguna acción concreta. Preparó un plan de seis meses.', null, 'Prepare tres respuestas para un auditor externo: qué hace en su puesto, cómo sabe que lo hace bien y qué registro lo demuestra.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('b8b24988-f009-4a84-a56e-5be79c485cd7', '3b1ed535-82b6-4af8-a0af-753d4132c135', 'e638ea08-f03e-4d50-a436-ccb314c50aae', 'module', 'Evaluación: Evaluación, mejora y certificación');
insert into public.questions (id, assessment_id, position, prompt, options) values ('de9e6d55-28f5-434f-a3da-5c651a73c9cc', 'b8b24988-f009-4a84-a56e-5be79c485cd7', 1, '¿Cuál es la diferencia entre corrección y acción correctiva?', '["La corrección elimina la causa","La acción correctiva es opcional siempre","Son lo mismo","La acción correctiva actúa sobre la causa; la corrección, sobre el efecto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('de9e6d55-28f5-434f-a3da-5c651a73c9cc', 3, 'Una corrige el resultado; la otra evita que se repita.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d72c351c-29e1-42b8-a41e-9619667d10cf', 'b8b24988-f009-4a84-a56e-5be79c485cd7', 2, '¿Qué revisa la alta dirección en la revisión por la dirección?', '["El desempeño del sistema con datos: auditorías, clientes, objetivos, procesos","El color de los uniformes","Los currículum de los candidatos","Solo las ventas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d72c351c-29e1-42b8-a41e-9619667d10cf', 0, 'Y decide mejoras, cambios y recursos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('04ce7e44-f825-44e5-a07d-1507edbb6895', 'b8b24988-f009-4a84-a56e-5be79c485cd7', 3, '¿Qué ocurre en la auditoría de certificación etapa 2?', '["Se evalúa en sitio la implementación y eficacia del sistema","Se escribe la política","Se compra la norma","Se paga la matrícula de ISO"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('04ce7e44-f825-44e5-a07d-1507edbb6895', 0, 'La etapa 1 revisa la documentación y preparación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1001d896-8d31-4deb-a0f5-d4284c765c67', 'b8b24988-f009-4a84-a56e-5be79c485cd7', 4, '¿Cuál es la actitud correcta ante una pregunta de un auditor que no sabe responder?', '["Decir que no existe ese proceso","Decir que no lo sabe y consultar a quien corresponde","Retirarse de la entrevista","Inventar una respuesta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1001d896-8d31-4deb-a0f5-d4284c765c67', 1, 'La honestidad es parte de la cultura de calidad.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('e161d56b-ef5f-44f0-ab84-2970f232a11b', '3b1ed535-82b6-4af8-a0af-753d4132c135', 'final', 'Evaluación final: Introducción a ISO 9001', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('a958dc54-9f57-43d9-a64a-163e169ff7d2', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 1, 'ISO 9001 se aplica a:', '["Solo empresas públicas","Solo empresas exportadoras","Cualquier organización, sin importar su tamaño o rubro","Solo fábricas grandes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a958dc54-9f57-43d9-a64a-163e169ff7d2', 2, 'Es una norma genérica.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8d06f8ab-7451-4a63-aa50-8aae521ffc06', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 2, '¿Cuál de las normas de la familia es certificable?', '["ISO 9004","ISO 9001","ISO 19011","ISO 9000"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8d06f8ab-7451-4a63-aa50-8aae521ffc06', 1, 'Las demás son de vocabulario u orientación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d6d69c3e-efaa-457b-acf9-52af225c77b7', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 3, '¿Cuál NO es uno de los siete principios de la gestión de la calidad?', '["Mejora","Enfoque al cliente","Gestión de las relaciones","Maximización del precio de venta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d6d69c3e-efaa-457b-acf9-52af225c77b7', 3, 'Los siete principios están descritos en ISO 9000.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('54dbfe18-a756-4223-abb9-8ee288ca3013', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 4, 'La edición ISO 9001:2026:', '["Solo aplica a empresas de tecnología","Prohíbe los documentos en papel","Es una evolución que mantiene la estructura y los principios conocidos","Elimina la estructura de cláusulas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('54dbfe18-a756-4223-abb9-8ee288ca3013', 2, 'Introduce cambios específicos de claridad y relevancia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d932703e-1d2f-4a59-a694-ab6e0c70123e', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 5, 'La cláusula 8 de la norma trata sobre:', '["La operación","La mejora","El contexto","El liderazgo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d932703e-1d2f-4a59-a694-ab6e0c70123e', 0, 'Desde los requisitos del cliente hasta la entrega.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e2b0d6a3-6576-4696-acb0-d96a307533d0', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 6, 'Las partes interesadas pertinentes son:', '["Solo los clientes","Personas u organizaciones que afectan o se ven afectadas por la organización","Solo los accionistas","Solo los auditores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e2b0d6a3-6576-4696-acb0-d96a307533d0', 1, 'Incluye clientes, funcionarios, proveedores, autoridades y otros.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7f62d773-2c19-4d56-a949-2a508c0601fb', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 7, '¿Qué debe hacerse si un requisito de la norma no aplica al alcance?', '["Pedir permiso a ISO","Justificarlo","Ignorarlo sin más","Cambiar de norma"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7f62d773-2c19-4d56-a949-2a508c0601fb', 1, 'Por ejemplo, diseño y desarrollo en una distribuidora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b35bc918-c2e2-417e-a154-9051169dabc8', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 8, 'Un objetivo de calidad debe ser:', '["Ambiguo para no fallar","Secreto","Medible y coherente con la política","Igual para todas las empresas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b35bc918-c2e2-417e-a154-9051169dabc8', 2, 'Con responsable, plazo y forma de evaluar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fc3037da-109f-418b-a8d2-b624300b482e', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 9, 'Un registro confiable se completa:', '["Solo cuando viene el auditor","Al final del mes, de memoria","En el momento, con datos reales","Por el jefe, en nombre de todos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fc3037da-109f-418b-a8d2-b624300b482e', 2, 'Es evidencia de lo que realmente se hizo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d32fd8c4-74a8-4de4-a412-a185737e3cb6', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 10, 'Ante un producto no conforme, la organización debe:', '["Eliminar el registro","Identificarlo, separarlo y decidir su tratamiento","Mezclarlo con el producto conforme","Despacharlo si nadie lo nota"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d32fd8c4-74a8-4de4-a412-a185737e3cb6', 1, 'Y registrar la decisión y quién autorizó.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('50e74a8e-b347-4660-ab74-cbedf43df2c5', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 11, '¿Qué enfatiza la edición 2026 en el liderazgo?', '["La firma de documentos","La reducción de auditorías","La cultura de calidad y el comportamiento ético","El control de horarios"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('50e74a8e-b347-4660-ab74-cbedf43df2c5', 2, 'La calidad no es tarea de un solo departamento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a13ee7df-fd75-4c54-a288-949bdd2f7320', 'e161d56b-ef5f-44f0-ab84-2970f232a11b', 12, '¿Cuánto dura habitualmente el período de transición informado para pasar de la edición 2015 a la 2026?', '["Seis meses","Diez años","Un mes","Alrededor de tres años, a confirmar con el organismo de certificación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a13ee7df-fd75-4c54-a288-949bdd2f7320', 3, 'El plazo exacto lo informa el organismo de certificación.');

-- CA-007 · Auditorías internas y gestión de no conformidades (v1.0.0)
delete from public.courses where id = 'd66a984f-82f3-4bcb-a8c1-49962a9bb154';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('d66a984f-82f3-4bcb-a8c1-49962a9bb154', null, 'CA-007', 'Auditorías internas y gestión de no conformidades', (select id from public.course_categories where code = 'CA'), 'Curso para participar en auditorías internas de sistemas de gestión —como auditor o como área auditada— y para gestionar no conformidades: planificación, recolección de evidencias, redacción de hallazgos, acciones correctivas y seguimiento hasta verificar su eficacia.', 'Auditores internos en formación, responsables de calidad, jefaturas y funcionarios de áreas que serán auditadas.', 'intermedio', 200, array['Explicar el propósito de una auditoría interna y los principios que la guían.','Planificar un programa y un plan de auditoría, y preparar listas de verificación.','Recolectar evidencias objetivas mediante entrevistas, observación y revisión de registros.','Clasificar y redactar hallazgos claros, verificables y basados en evidencia.','Gestionar no conformidades con análisis de causa y acciones correctivas.','Dar seguimiento y verificar la eficacia de las acciones.']::text[], array['CA-004 Introducción a la gestión de calidad.','Recomendado: CA-005 Resolución de problemas y análisis de causa raíz.']::text[], array['Auditoría interna','Análisis de evidencias','Comunicación objetiva','Gestión de acciones correctivas']::text[], 75, null, false, 'Este curso brinda una formación introductoria en auditoría interna basada en prácticas generalmente aceptadas. No constituye una certificación de auditor ni reemplaza las normas aplicables, cuyos textos deben consultarse en sus fuentes oficiales.', '{"references":[{"title":"ISO 19011 — Directrices para la auditoría de los sistemas de gestión (referencia general)","publisher":"International Organization for Standardization (ISO)"},{"title":"The ASQ Auditing Handbook (4.ª ed.)","publisher":"J. P. Russell (ed.). ASQ Quality Press","year":2013},{"title":"Juran''s Quality Handbook: The Complete Guide to Performance Excellence (7.ª ed.)","publisher":"Joseph A. De Feo (ed.). McGraw-Hill","year":2016}],"resources":[{"title":"Plantilla de programa anual de auditorías","description":"Procesos, riesgo, frecuencia, fechas y equipo auditor."},{"title":"Plantilla de plan de auditoría","description":"Objetivo, alcance, criterios, equipo y agenda."},{"title":"Lista de verificación modelo","description":"Preguntas abiertas y evidencias a buscar por proceso."},{"title":"Formulario de no conformidad y acción correctiva","description":"Requisito, evidencia, incumplimiento, causa, acciones y verificación de eficacia."},{"title":"Registro de no conformidades","description":"Planilla con indicadores de seguimiento."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('2375cd15-be81-4647-a26c-a629d7944d83', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', 1, 'Planificación de la auditoría', 'Una auditoría interna es un proceso sistemático, independiente y documentado para obtener evidencias y evaluar en qué medida se cumplen los criterios. Se planifica en dos niveles: el programa anual, basado en riesgos, y el plan de cada auditoría, con objetivo, alcance, criterios, equipo y agenda.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('8fcaefb6-c7dc-43e9-acd2-49a6ed888411', '2375cd15-be81-4647-a26c-a629d7944d83', 1, 'Propósito, principios y programa', '## ¿Qué es una auditoría interna?

Un **proceso sistemático, independiente y documentado** para obtener **evidencias objetivas** y evaluarlas con el fin de determinar en qué medida se cumplen los **criterios de auditoría** (requisitos de una norma, procedimientos internos, requisitos legales o del cliente).

**No es** una inspección para buscar culpables: es una herramienta de la dirección para conocer el estado real del sistema y **mejorar**.

## Términos clave

| Término | Significado |
|---|---|
| Criterios | Requisitos contra los que se compara (norma, procedimiento, contrato) |
| Evidencia objetiva | Datos verificables: registros, observaciones, declaraciones confirmadas |
| Hallazgo | Resultado de comparar la evidencia con los criterios |
| Conclusión | Resultado de la auditoría tras considerar todos los hallazgos |
| Alcance | Procesos, áreas, sedes y período cubiertos |

## Principios del auditor

Las directrices internacionales para auditar sistemas de gestión (por ejemplo, la norma ISO 19011) destacan principios como:
- **Integridad**: honestidad, imparcialidad y responsabilidad.
- **Presentación ecuánime**: informar con veracidad y exactitud.
- **Debido cuidado profesional.**
- **Confidencialidad** de la información.
- **Independencia**: no auditar el propio trabajo.
- **Enfoque basado en evidencia.**
- **Enfoque basado en riesgos.**

## Programa de auditoría

Planificación de las auditorías de un período (generalmente un año). Considera:
- **Importancia y riesgos** de cada proceso.
- **Resultados de auditorías anteriores** y no conformidades abiertas.
- **Cambios** en procesos, personal o requisitos.
- **Reclamos** y desempeño.

Los procesos críticos o con problemas se auditan con mayor frecuencia.', 'Una empresa de alimentos organizó su programa anual auditando dos veces el proceso de recepción de materias primas (por los reclamos del año anterior) y una vez los procesos de apoyo como compras y capacitación.', null, 'Haga un listado de los procesos de su empresa y clasifíquelos por riesgo (alto, medio, bajo) para proponer cuántas veces al año auditaría cada uno.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('7313b5d7-71b7-4faa-a273-ae8d0b8db8c5', '2375cd15-be81-4647-a26c-a629d7944d83', 2, 'Plan de auditoría y lista de verificación', '## Plan de una auditoría

| Elemento | Ejemplo |
|---|---|
| Objetivo | Verificar el cumplimiento del procedimiento de despacho y su eficacia |
| Alcance | Proceso de despacho, depósito central, último trimestre |
| Criterios | Procedimiento de despacho v3, requisitos del cliente X |
| Equipo auditor | Auditor líder y un auditor, ninguno del área de logística |
| Fecha y agenda | Reunión de apertura, entrevistas, recorrido, revisión de registros, cierre |
| Documentos a revisar | Procedimiento, registros de despacho, reclamos |

El plan se **comunica con anticipación** al área auditada.

## Preparación

- **Leer** los criterios y la documentación del proceso.
- **Revisar** resultados de auditorías anteriores, indicadores y reclamos.
- **Preparar una lista de verificación**: preguntas y evidencias a buscar.

## Lista de verificación

Ayuda a no omitir aspectos importantes. Buenas preguntas son **abiertas** y orientadas a evidencias:

- ❌ "¿Cumplen el procedimiento?" (respuesta sí/no, sin evidencia)
- ✅ "¿Cómo verifican que el pedido está completo antes de cargarlo? ¿Dónde queda registrado? Muéstreme los registros de la última semana."

La lista es una guía, no un límite: si aparecen otros temas relevantes durante la auditoría, se investigan dentro del alcance.

## Reunión de apertura

Breve (10 a 15 minutos): presentar al equipo, confirmar objetivo, alcance y agenda, explicar cómo se informarán los hallazgos y aclarar dudas.', null, 'Un auditor interno de compras va a auditar el proceso de compras, que él mismo coordina, "porque es quien mejor lo conoce". Su lista de verificación tiene diez preguntas de respuesta sí/no. Identifique los problemas y proponga cómo corregirlos.', 'Prepare el plan y una lista de verificación de 10 preguntas abiertas para auditar un proceso que conozca, sin que sea el suyo.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('dffa67ee-f798-4fcf-aa71-d5aa4008e539', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', '2375cd15-be81-4647-a26c-a629d7944d83', 'module', 'Evaluación: Planificación de la auditoría');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5bf4f868-f372-422c-a8ae-11626398149b', 'dffa67ee-f798-4fcf-aa71-d5aa4008e539', 1, '¿Qué son los criterios de auditoría?', '["Los nombres de los auditados","Los horarios","Los requisitos contra los que se compara la evidencia","Las opiniones del auditor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5bf4f868-f372-422c-a8ae-11626398149b', 2, 'Normas, procedimientos, requisitos legales o del cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7d7acfbf-6c9f-4d75-a8c7-53119d7c06dc', 'dffa67ee-f798-4fcf-aa71-d5aa4008e539', 2, '¿Qué principio impide que una persona audite su propio trabajo?', '["Confidencialidad","Presentación ecuánime","Independencia","Debido cuidado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7d7acfbf-6c9f-4d75-a8c7-53119d7c06dc', 2, 'La independencia asegura objetividad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e6c3a435-e324-46b4-a4ba-5b6f80ff5b8a', 'dffa67ee-f798-4fcf-aa71-d5aa4008e539', 3, '¿Qué procesos se auditan con mayor frecuencia en un programa basado en riesgos?', '["Los críticos o con problemas recientes","Los más simples","Los que nadie conoce","Ninguno"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e6c3a435-e324-46b4-a4ba-5b6f80ff5b8a', 0, 'Se prioriza según riesgo e importancia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f424874a-dccc-4de8-a697-05e110cc6819', 'dffa67ee-f798-4fcf-aa71-d5aa4008e539', 4, '¿Cuál es una buena pregunta de auditoría?', '["\"¿Les gusta su trabajo?\"","\"¿Cómo verifican el pedido antes de cargarlo? Muéstreme los registros.\"","\"¿Está todo bien?\"","\"¿Cumplen el procedimiento?\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f424874a-dccc-4de8-a697-05e110cc6819', 1, 'Es abierta y orientada a evidencia.');
insert into public.course_modules (id, course_id, position, title, summary) values ('87e3a222-0488-4e18-a945-4087991b41bf', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', 2, 'Evidencias', 'La evidencia objetiva se obtiene combinando entrevistas, observación de actividades y revisión de documentos y registros, con muestreo adecuado. Todo lo que se afirma en un hallazgo debe poder verificarse y quedar registrado en las notas del auditor.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('6cf22f4e-2fad-409f-a84c-b0d18bf8a51f', '87e3a222-0488-4e18-a945-4087991b41bf', 1, 'Recolectar evidencia objetiva', '## Tres fuentes de evidencia

| Fuente | Ejemplo | Cuidado |
|---|---|---|
| **Entrevistas** | Preguntar al operario cómo realiza la tarea | Confirmar lo dicho con registros u observación |
| **Observación** | Ver cómo se prepara un despacho | Observar sin interferir |
| **Documentos y registros** | Procedimiento vigente, planillas de control, informes del sistema | Verificar versión, fecha, firmas, completitud |

**Triangulación**: una evidencia es más sólida cuando varias fuentes coinciden.

## Técnicas de entrevista

- Entrevistar a **quien realiza el trabajo**, no solo al jefe.
- Presentarse, explicar el propósito y generar confianza.
- Preguntas **abiertas**: qué, cómo, cuándo, quién, dónde, muéstreme.
- **Escuchar** más de lo que se habla.
- No discutir, no juzgar, no sugerir respuestas.
- Agradecer y confirmar lo entendido.

## Muestreo

No se revisa todo: se toma una **muestra** representativa.
- Defina el **tamaño** según el volumen y el riesgo (por ejemplo, 10 a 25 registros).
- Seleccione registros de **distintos períodos, turnos o personas**.
- No deje que el auditado elija la muestra.
- Registre qué se revisó: "Se revisaron 20 órdenes de despacho de octubre (números …)".

## Notas del auditor

Registre durante la auditoría:
- Qué se revisó y a quién se entrevistó (cargo, no necesariamente nombre).
- Identificación de documentos y registros (número, fecha, versión).
- Observaciones concretas.

Las notas permiten **fundamentar** los hallazgos y responder preguntas posteriores.

## Evidencia insuficiente

Rumores, opiniones o suposiciones **no son evidencia**. Si algo no puede verificarse, se puede mencionar como aspecto a investigar, pero no como hallazgo.', 'Durante una auditoría de mantenimiento, el jefe aseguró que todas las máquinas tenían mantenimiento mensual. El auditor seleccionó 15 órdenes de trabajo de distintas máquinas y meses: 4 máquinas no tenían registro en dos de los últimos tres meses. Esa fue la evidencia del hallazgo.', 'Un auditor escucha en el comedor que "en el turno noche nunca se hace el control de temperatura". Al día siguiente quiere incluirlo como no conformidad en el informe. ¿Es correcto? ¿Qué debería hacer para determinar si existe un hallazgo?', 'Practique una entrevista de 10 minutos con un colega sobre una tarea de su proceso, usando solo preguntas abiertas, y registre notas como lo haría un auditor.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('7864b1db-fe5d-46d4-ae9a-c6c64f3b7565', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', '87e3a222-0488-4e18-a945-4087991b41bf', 'module', 'Evaluación: Evidencias');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b0a2a6e6-4443-4184-a3de-f75fa6c29687', '7864b1db-fe5d-46d4-ae9a-c6c64f3b7565', 1, '¿Qué es la triangulación de evidencias?', '["Usar tres auditores","Revisar tres documentos al azar","Dibujar un triángulo","Confirmar un hecho con varias fuentes coincidentes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b0a2a6e6-4443-4184-a3de-f75fa6c29687', 3, 'Fortalece la evidencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('19e44fd1-3312-404f-a08b-9099849bb501', '7864b1db-fe5d-46d4-ae9a-c6c64f3b7565', 2, '¿Quién debe elegir la muestra de registros?', '["El auditado","Nadie","El cliente","El auditor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('19e44fd1-3312-404f-a08b-9099849bb501', 3, 'Evita sesgos en la selección.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('888f4dfc-2c19-4085-a36d-a658113eb32c', '7864b1db-fe5d-46d4-ae9a-c6c64f3b7565', 3, 'Un comentario escuchado en el comedor es:', '["Una conclusión","Evidencia objetiva suficiente","Información a verificar, no evidencia por sí sola","Una no conformidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('888f4dfc-2c19-4085-a36d-a658113eb32c', 2, 'Debe confirmarse con registros u observación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('98f12c60-5196-4917-a2ec-9995b80ae84a', '7864b1db-fe5d-46d4-ae9a-c6c64f3b7565', 4, '¿A quién conviene entrevistar?', '["A quien realiza efectivamente el trabajo","A nadie","Solo al gerente","A un proveedor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('98f12c60-5196-4917-a2ec-9995b80ae84a', 0, 'Conoce cómo se hace en la práctica.');
insert into public.course_modules (id, course_id, position, title, summary) values ('2fe3239c-8939-415b-a137-7c8cf5c9a1cc', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', 3, 'Hallazgos', 'Los hallazgos resultan de comparar la evidencia con los criterios: pueden ser conformidades, no conformidades, observaciones u oportunidades de mejora. Una no conformidad bien redactada indica el requisito, la evidencia y el incumplimiento, de forma objetiva y sin culpar a personas.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('6d113d0c-99ec-47a1-ad38-8704ffaa9ce7', '2fe3239c-8939-415b-a137-7c8cf5c9a1cc', 1, 'Clasificar y redactar hallazgos', '## Tipos de hallazgos

| Tipo | Significado |
|---|---|
| **Conformidad** | Se cumple el requisito |
| **No conformidad mayor** | Incumplimiento que afecta la capacidad del sistema de lograr sus resultados, o ausencia total de un requisito, o riesgo significativo para el cliente |
| **No conformidad menor** | Incumplimiento puntual que no compromete el sistema |
| **Observación** | Situación que podría derivar en no conformidad si no se atiende |
| **Oportunidad de mejora** | Sugerencia para mejorar, aunque se cumpla el requisito |

La clasificación exacta y sus nombres varían según la organización: lo importante es que estén **definidos** y se apliquen de forma **consistente**.

## Redacción de una no conformidad

Tres partes:
1. **Requisito**: qué se exige (citar el criterio).
2. **Evidencia**: qué se encontró, con datos verificables.
3. **Incumplimiento**: por qué la evidencia no cumple el requisito.

**Ejemplo bien redactado:**
> **Requisito**: el procedimiento de despacho v3, punto 5.2, establece que cada pedido debe tener registrada la verificación de cantidades antes de la carga.
> **Evidencia**: de 20 órdenes de despacho de octubre revisadas, 6 (números 4512, 4520, 4533, 4541, 4547 y 4560) no tienen registro de verificación.
> **Incumplimiento**: no se registra la verificación de cantidades en todos los pedidos según lo exige el procedimiento.

**Mal redactado:**
> "El personal de despacho no cumple los procedimientos y trabaja desordenado."
(Generaliza, no tiene evidencia concreta, juzga a personas.)

## Reunión de cierre

- Agradecer la colaboración.
- Presentar las **conclusiones** y los hallazgos, comenzando por fortalezas.
- Confirmar que los hallazgos se **entienden** y que están basados en evidencia (el área puede aportar evidencia adicional).
- Explicar los **próximos pasos**: informe, plazos para acciones correctivas, seguimiento.

## Informe de auditoría

Incluye objetivo, alcance, criterios, equipo, fechas, resumen de conclusiones, hallazgos clasificados, fortalezas y distribución. Debe emitirse en un **plazo breve** acordado.', 'En una auditoría a un laboratorio, el auditor encontró una balanza con la etiqueta de calibración vencida hacía dos meses y registros de mediciones realizadas con ella. Redactó la no conformidad citando el requisito interno de calibración, identificando la balanza, las fechas y los registros afectados.', 'Redacte correctamente esta no conformidad: "En RRHH no capacitan a la gente". Datos: el procedimiento de inducción exige capacitación en seguridad dentro de los primeros 5 días; de 12 legajos de ingresos del último semestre revisados, 4 no tienen registro de esa capacitación.', 'Redacte una no conformidad y una oportunidad de mejora a partir de la entrevista o la lista de verificación que preparó en módulos anteriores.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('df631dc2-8f51-445d-a77e-1e9a2c925ed2', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', '2fe3239c-8939-415b-a137-7c8cf5c9a1cc', 'module', 'Evaluación: Hallazgos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1188a8d5-8003-4edc-afde-54e9f93b6532', 'df631dc2-8f51-445d-a77e-1e9a2c925ed2', 1, '¿Qué tres partes tiene una no conformidad bien redactada?', '["Problema, culpable y castigo","Fecha, hora y lugar","Nombre, cargo y sanción","Requisito, evidencia e incumplimiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1188a8d5-8003-4edc-afde-54e9f93b6532', 3, 'Permite que sea objetiva y verificable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3f99a0e4-388b-4f25-aa0a-a5f0708cdc5e', 'df631dc2-8f51-445d-a77e-1e9a2c925ed2', 2, 'Una sugerencia para mejorar aunque se cumpla el requisito es:', '["Oportunidad de mejora","No conformidad mayor","No conformidad menor","Conclusión"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3f99a0e4-388b-4f25-aa0a-a5f0708cdc5e', 0, 'No implica incumplimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c72ad828-4dc8-449f-a870-c6dc7b9c7c15', 'df631dc2-8f51-445d-a77e-1e9a2c925ed2', 3, '¿Qué hace inadecuada la frase "el personal trabaja desordenado"?', '["Es muy breve","Cita el requisito","Es demasiado precisa","Generaliza, no aporta evidencia y juzga a personas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c72ad828-4dc8-449f-a870-c6dc7b9c7c15', 3, 'Los hallazgos deben ser objetivos y concretos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9c047268-34b0-4471-a432-98158fde6571', 'df631dc2-8f51-445d-a77e-1e9a2c925ed2', 4, 'En la reunión de cierre se recomienda:', '["No explicar los próximos pasos","Discutir quién tuvo la culpa","Comenzar por las sanciones","Presentar conclusiones y hallazgos, comenzando por fortalezas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9c047268-34b0-4471-a432-98158fde6571', 3, 'Favorece la aceptación y la mejora.');
insert into public.course_modules (id, course_id, position, title, summary) values ('2b91c332-61ea-492f-a09d-05908b6c4c59', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', 4, 'Gestión de no conformidades y acciones correctivas', 'Cada no conformidad se gestiona en un circuito: registro, contención y corrección, análisis de causa raíz, plan de acciones correctivas con responsables y plazos, e implementación. Las no conformidades pueden provenir de auditorías, reclamos, controles internos o incidentes.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('d73508ff-75d1-430f-a100-f17f757e644e', '2b91c332-61ea-492f-a09d-05908b6c4c59', 1, 'Del hallazgo a la acción', '## Fuentes de no conformidades

- Auditorías internas y externas.
- Reclamos de clientes.
- Controles de calidad e inspecciones.
- Incidentes y accidentes.
- Incumplimiento de indicadores u objetivos.
- Detección por los propios funcionarios.

## Circuito de gestión

1. **Registrar**: descripción, fuente, fecha, área, clasificación.
2. **Contener y corregir**: limitar el impacto inmediato (por ejemplo, segregar producto, completar registros faltantes cuando corresponda).
3. **Analizar la causa raíz** (cinco porqués, Ishikawa, datos; ver CA-005).
4. **Evaluar** si existen o podrían ocurrir no conformidades similares en otros lugares.
5. **Definir acciones correctivas** que eliminen la causa.
6. **Implementar** con responsables y plazos.
7. **Verificar la eficacia** (siguiente módulo).
8. **Actualizar** documentación y riesgos si corresponde.

## Responsabilidades

- El **área auditada** es responsable de analizar causas y proponer acciones.
- El **auditor** no impone soluciones (preserva su independencia), pero puede evaluar si el plan es razonable.
- **Calidad** administra el registro y el seguimiento.
- La **dirección** asegura recursos y revisa los resultados.

## Ejemplo de plan

| No conformidad | Causa raíz | Acción correctiva | Responsable | Plazo |
|---|---|---|---|---|
| 6 de 20 pedidos sin verificación registrada | El campo de verificación no es obligatorio en el sistema y en picos de trabajo se omite | Hacer el campo obligatorio para habilitar la carga; ajustar dotación en picos | Jefe de logística / Sistemas | 30 días |

## Errores frecuentes

- Proponer solo la corrección ("completar los registros faltantes").
- "Capacitar nuevamente" como única acción.
- Plazos irreales o sin responsable.
- Cerrar la no conformidad apenas se implementa la acción, sin verificar eficacia.', 'Tras una no conformidad por registros de limpieza incompletos, el área analizó la causa: las planillas estaban en una oficina alejada del área de producción. La acción correctiva fue ubicar la planilla en el punto de uso con un soporte y un bolígrafo atado. Los registros se completaron de forma consistente desde entonces.', 'Un área responde a una no conformidad con el plan: "Acción: se completarán los registros faltantes. Responsable: el área. Plazo: a la brevedad". Evalúe el plan y reescríbalo de forma adecuada, suponiendo una causa raíz razonable.', 'Para la no conformidad que redactó en el módulo anterior, complete el circuito: contención, análisis de causa raíz y plan de acciones correctivas.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('7aad271b-b000-40fd-aafe-acfee7ef77c7', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', '2b91c332-61ea-492f-a09d-05908b6c4c59', 'module', 'Evaluación: Gestión de no conformidades y acciones correctivas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('42f15499-5a2d-44e4-a6cb-db544aacb3ba', '7aad271b-b000-40fd-aafe-acfee7ef77c7', 1, '¿Quién es responsable de proponer las acciones correctivas?', '["El cliente","El área auditada","El auditor","Un proveedor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('42f15499-5a2d-44e4-a6cb-db544aacb3ba', 1, 'El auditor preserva su independencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b1324751-15a1-4f7c-a840-6e0f4cd76ff2', '7aad271b-b000-40fd-aafe-acfee7ef77c7', 2, '"Completar los registros faltantes" es:', '["Una acción correctiva completa","Una acción preventiva","Una corrección que no elimina la causa","Una auditoría"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b1324751-15a1-4f7c-a840-6e0f4cd76ff2', 2, 'Hay que atacar por qué no se registró.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('74d03ccd-7cd7-4964-a72f-77061c4ea345', '7aad271b-b000-40fd-aafe-acfee7ef77c7', 3, '¿Qué paso sigue a la contención y corrección?', '["Cerrar la no conformidad","Analizar la causa raíz","Archivar","Sancionar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('74d03ccd-7cd7-4964-a72f-77061c4ea345', 1, 'Sin causa raíz no hay acción eficaz.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('043b996b-2d0f-4900-aa76-c61ff4bd0b2f', '7aad271b-b000-40fd-aafe-acfee7ef77c7', 4, '¿Por qué evaluar si existen no conformidades similares en otros lugares?', '["Para extender las acciones y prevenir repeticiones","Para ampliar sanciones","No es necesario","Para alargar el informe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('043b996b-2d0f-4900-aa76-c61ff4bd0b2f', 0, 'El mismo problema puede existir en otras áreas.');
insert into public.course_modules (id, course_id, position, title, summary) values ('3012e777-2c6e-4e3c-ad57-c5702b93f119', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', 5, 'Seguimiento', 'El seguimiento confirma que las acciones se implementaron en plazo y, sobre todo, que fueron eficaces: el problema no se repite. Se gestiona con un registro de no conformidades, indicadores del proceso de auditoría y la revisión periódica por la dirección.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ef8a2166-81ef-4222-ad15-959fa21b48af', '3012e777-2c6e-4e3c-ad57-c5702b93f119', 1, 'Verificar eficacia y cerrar', '## Dos verificaciones distintas

| Verificación | Pregunta | Cuándo |
|---|---|---|
| **Implementación** | ¿Se hizo lo planificado? | Al vencer el plazo de la acción |
| **Eficacia** | ¿Se eliminó la causa? ¿El problema dejó de ocurrir? | Después de un período suficiente de funcionamiento |

Una no conformidad se **cierra** cuando se verificó la **eficacia**, no solo la implementación.

## Cómo verificar la eficacia

- Revisar una **nueva muestra** de registros posteriores a la acción.
- Analizar la **tendencia** del indicador relacionado.
- Comprobar que **no hubo reclamos** o incidentes del mismo tipo.
- Observar en el lugar que el nuevo método se aplica.

Si no fue eficaz: **reabrir**, revisar el análisis de causa y definir nuevas acciones.

## Registro de no conformidades

| N.º | Fecha | Fuente | Área | Descripción | Clasificación | Causa raíz | Acción | Responsable | Plazo | Implementada | Eficaz | Cierre |
|---|---|---|---|---|---|---|---|---|---|---|---|---|

## Indicadores del proceso de auditoría y acciones

- % de auditorías del programa realizadas en plazo.
- % de acciones correctivas implementadas en plazo.
- % de no conformidades cerradas como eficaces.
- No conformidades **repetidas** (mismo problema, misma área).
- Antigüedad promedio de las no conformidades abiertas.

## Revisión por la dirección

Los resultados de auditorías y el estado de las acciones se presentan periódicamente a la dirección, que evalúa el desempeño del sistema, asigna recursos y define prioridades.

## Cultura

Las auditorías aportan valor cuando las áreas las ven como **ayuda para mejorar** y no como una amenaza. Auditores respetuosos, hallazgos objetivos y acciones útiles construyen esa confianza.', 'Tres meses después de hacer obligatorio el campo de verificación de cantidades, el auditor revisó 25 nuevas órdenes de despacho: todas tenían la verificación registrada, y los reclamos por cantidades incorrectas bajaron de 11 a 2 por mes. La no conformidad se cerró como eficaz.', 'El registro de no conformidades de una empresa muestra 48 no conformidades abiertas, 15 con más de un año de antigüedad, y la misma no conformidad de calibración repetida en las tres últimas auditorías. Analice la situación y proponga medidas de gestión para el responsable de calidad y la dirección.', 'Diseñe el registro de no conformidades para su área y defina cómo y cuándo verificaría la eficacia de la acción que planificó.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('bb560266-5f40-4968-a115-f77f236248bf', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', '3012e777-2c6e-4e3c-ad57-c5702b93f119', 'module', 'Evaluación: Seguimiento');
insert into public.questions (id, assessment_id, position, prompt, options) values ('29e1195d-4c29-4d04-ad0b-4ec0a653550d', 'bb560266-5f40-4968-a115-f77f236248bf', 1, '¿Cuándo se cierra una no conformidad?', '["Al final del año","Cuando se verifica la eficacia de la acción","Cuando se implementa la acción","Al registrarla"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('29e1195d-4c29-4d04-ad0b-4ec0a653550d', 1, 'Implementar no garantiza resolver.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('249fced6-e555-4528-a954-2bf5778b4c64', 'bb560266-5f40-4968-a115-f77f236248bf', 2, 'Una no conformidad que se repite en varias auditorías indica:', '["Que el auditor se equivoca","Buen funcionamiento","Nada relevante","Que las acciones no fueron eficaces o no atacaron la causa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('249fced6-e555-4528-a954-2bf5778b4c64', 3, 'Debe reabrirse el análisis.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d17bad0a-1e50-46d5-a563-57ddd1ac0059', 'bb560266-5f40-4968-a115-f77f236248bf', 3, '¿Qué indicador mide la gestión de acciones?', '["Cantidad de empleados","% de acciones correctivas implementadas en plazo","Temperatura de la oficina","Ventas por mes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d17bad0a-1e50-46d5-a563-57ddd1ac0059', 1, 'Refleja la capacidad de respuesta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6754972c-2637-46c3-a7a9-279c4cc6bcb5', 'bb560266-5f40-4968-a115-f77f236248bf', 4, '¿Quién revisa periódicamente los resultados de auditorías para decidir recursos y prioridades?', '["Solo el auditor","Un proveedor","La dirección","El cliente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6754972c-2637-46c3-a7a9-279c4cc6bcb5', 2, 'Forma parte de la revisión por la dirección.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 'd66a984f-82f3-4bcb-a8c1-49962a9bb154', 'final', 'Evaluación final: Auditorías internas y gestión de no conformidades', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('bc1cde00-fa2e-410d-a76a-8eefbbd08bb0', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 1, 'Una auditoría interna es:', '["Una inspección policial","Una búsqueda de culpables","Un proceso sistemático, independiente y documentado para evaluar el cumplimiento de criterios","Una reunión informal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bc1cde00-fa2e-410d-a76a-8eefbbd08bb0', 2, 'Es una herramienta de mejora para la dirección.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('98aecec8-80cf-4038-a391-8ff317aaeaa4', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 2, '¿Qué define el alcance de una auditoría?', '["El sueldo del auditor","El color del informe","Procesos, áreas, sedes y período cubiertos","La cantidad de preguntas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('98aecec8-80cf-4038-a391-8ff317aaeaa4', 2, 'Delimita qué se audita.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e6d0a161-0253-47c0-aa08-711cf0d2a510', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 3, 'El programa de auditoría se basa principalmente en:', '["Sorteo","Importancia y riesgos de los procesos y resultados anteriores","Orden alfabético","Preferencias personales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e6d0a161-0253-47c0-aa08-711cf0d2a510', 1, 'Enfoque basado en riesgos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('534b0646-8c94-4304-a8f1-d64f7a6ff173', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 4, '¿Qué es evidencia objetiva?', '["Una opinión","Un rumor","Una suposición del auditor","Datos verificables como registros, observaciones y declaraciones confirmadas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('534b0646-8c94-4304-a8f1-d64f7a6ff173', 3, 'Es la base de todo hallazgo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7c27d9fb-3875-4534-aba4-e1b80947c5e7', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 5, 'Al revisar registros, el auditor debe:', '["Seleccionar una muestra representativa él mismo","No revisar registros","Revisar los que el área elige","Revisar solo uno"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7c27d9fb-3875-4534-aba4-e1b80947c5e7', 0, 'Evita sesgos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c58b79f8-8933-44c6-acd7-4044080a548f', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 6, 'Un incumplimiento que compromete la capacidad del sistema se clasifica habitualmente como:', '["No conformidad mayor","Conformidad","Observación","Oportunidad de mejora"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c58b79f8-8933-44c6-acd7-4044080a548f', 0, 'Por su impacto en el sistema.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('040a1e7d-e48a-4085-ad9a-32a738f97bf8', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 7, '¿Cuál es una no conformidad bien redactada?', '["\"Todo está mal\"","\"Mantenimiento no hace su trabajo\"","\"Faltan cosas\"","\"El plan exige mantenimiento mensual; 4 de 15 órdenes revisadas no tienen registro en septiembre; no se cumple la frecuencia\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('040a1e7d-e48a-4085-ad9a-32a738f97bf8', 3, 'Incluye requisito, evidencia e incumplimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('64664726-20bf-41cb-a51f-5058ba0b4e6d', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 8, '¿Por qué el auditor no impone las acciones correctivas?', '["Porque está prohibido opinar","Porque no le interesa","Porque no sabe","Para preservar su independencia; el área es responsable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('64664726-20bf-41cb-a51f-5058ba0b4e6d', 3, 'El área auditada analiza y propone.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4ed507cb-ee96-4e9b-ae68-9a93189b2b34', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 9, 'Completar registros faltantes sin analizar por qué faltaban es:', '["Solo una corrección","Un cierre válido","Una acción correctiva eficaz","Una acción preventiva"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4ed507cb-ee96-4e9b-ae68-9a93189b2b34', 0, 'No elimina la causa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('145585f6-97b2-43b9-ab14-3e4f5b03bdc9', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 10, '¿Cómo se verifica la eficacia de una acción?', '["Firmando el plan","Preguntando si se implementó","No se verifica","Revisando registros posteriores, tendencias y ausencia de repetición"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('145585f6-97b2-43b9-ab14-3e4f5b03bdc9', 3, 'La eficacia se demuestra con resultados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9fc80be1-56fa-4fa3-a295-7999803cb608', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 11, 'En la reunión de apertura se:', '["Cierra la auditoría","Redactan los hallazgos","Confirman objetivo, alcance y agenda","Presentan las sanciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9fc80be1-56fa-4fa3-a295-7999803cb608', 2, 'Prepara el trabajo de auditoría.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bdce8e68-e5fa-453b-a137-fd4ce45e42af', '2d4b4d76-9b9c-4af8-a5f8-73b9300e3a12', 12, '¿Qué actitud construye confianza en el proceso de auditoría?', '["Hallazgos objetivos y trato respetuoso","Buscar culpables","Hallazgos sin evidencia","Ocultar el informe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bdce8e68-e5fa-453b-a137-fd4ce45e42af', 0, 'Las áreas ven la auditoría como ayuda para mejorar.');

-- CA-008 · Lean Management y eliminación de desperdicios (v1.0.0)
delete from public.courses where id = '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', null, 'CA-008', 'Lean Management y eliminación de desperdicios', (select id from public.course_categories where code = 'CA'), 'Curso práctico sobre la gestión Lean: entregar más valor al cliente con menos recursos. Explica los cinco principios Lean, cómo mapear el flujo de valor, identificar y eliminar los desperdicios —sobreproducción, esperas, movimientos innecesarios, retrabajos y otros— y aplicar herramientas en planta, depósito y oficina.', 'Funcionarios de operaciones, logística, administración y servicios, supervisores, líderes de mejora y responsables de procesos.', 'intermedio', 200, array['Explicar los cinco principios del pensamiento Lean y el concepto de valor para el cliente.','Distinguir actividades que agregan valor, necesarias sin valor y desperdicio.','Identificar los ocho desperdicios en procesos industriales, logísticos y administrativos.','Elaborar un mapa simple del flujo de valor y calcular el tiempo de ciclo y la proporción de valor agregado.','Aplicar herramientas Lean básicas: flujo continuo, sistema pull, trabajo estandarizado, reducción de tiempos de cambio y gestión visual.','Planificar una mejora Lean y medir su resultado.']::text[], array['Recomendado: CA-001 Metodología 5S y CA-002 Mejora continua y metodología Kaizen.']::text[], array['Pensamiento Lean','Mejora de procesos','Eliminación de desperdicios','Orientación al cliente']::text[], 75, null, false, null, '{"references":[{"title":"Lean Thinking: Banish Waste and Create Wealth in Your Corporation","publisher":"James P. Womack y Daniel T. Jones. Simon & Schuster","year":1996},{"title":"The Machine That Changed the World","publisher":"James P. Womack, Daniel T. Jones y Daniel Roos. Rawson Associates","year":1990},{"title":"Toyota Production System: Beyond Large-Scale Production","publisher":"Taiichi Ohno. Productivity Press","year":1988},{"title":"Learning to See: Value Stream Mapping to Add Value and Eliminate Muda","publisher":"Mike Rother y John Shook. Lean Enterprise Institute","year":1999},{"title":"A Revolution in Manufacturing: The SMED System","publisher":"Shigeo Shingo. Productivity Press","year":1985}],"resources":[{"title":"Plantilla de mapa del flujo de valor simplificado","description":"Pasos, tiempos de proceso y espera, y cálculo de la proporción de valor agregado."},{"title":"Hoja de caminata de los ocho desperdicios","description":"Con ejemplos para industria, depósito y oficina."},{"title":"Guía SMED en tres pasos","description":"Formato para registrar y reducir tiempos de cambio."},{"title":"Tablero kanban con límite de trabajo en curso","description":"Modelo para equipos administrativos."},{"title":"Tablero de indicadores Lean","description":"Lead time, calidad a la primera, inventario y productividad."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('b2a1fc14-29b5-4c5b-a039-9b424cc2776c', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 1, 'Valor y principios Lean', 'Lean es una forma de gestionar que busca entregar al cliente exactamente el valor que necesita, en el momento oportuno y con el mínimo de recursos. Se basa en cinco principios: definir el valor, identificar el flujo de valor, hacer que fluya, producir según la demanda y buscar la perfección.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('3effba0e-0a2b-4ade-a9f5-77fb61471e72', 'b2a1fc14-29b5-4c5b-a039-9b424cc2776c', 1, 'Qué es Lean', '## Origen

Lean se inspira en el **Sistema de Producción Toyota**, desarrollado en Japón durante la segunda mitad del siglo XX bajo la conducción de Taiichi Ohno, entre otros. El término *lean* ("esbelto") se difundió a partir del estudio sobre la industria automotriz *The Machine That Changed the World* (1990) y del libro *Lean Thinking* de James Womack y Daniel Jones (1996).

Hoy se aplica en fábricas, hospitales, bancos, oficinas públicas, comercio y logística.

## Valor

**Valor** es lo que el cliente está dispuesto a pagar porque satisface su necesidad. Se define **desde el punto de vista del cliente**, no del proceso interno.

## Tipos de actividades

| Tipo | Definición | Ejemplo |
|---|---|---|
| **Agrega valor** | Transforma el producto o servicio de una forma que el cliente valora | Ensamblar, cocinar, reparar, entregar |
| **Necesaria sin valor** | No agrega valor para el cliente, pero hoy es necesaria (por ley, seguridad o limitaciones actuales) | Registros obligatorios, ciertas inspecciones |
| **Desperdicio** | Consume recursos sin agregar valor | Esperar, buscar, corregir, trasladar de más |

En muchos procesos, las actividades que agregan valor son una **pequeña fracción** del tiempo total.

## Los cinco principios Lean

1. **Valor:** definirlo desde el cliente.
2. **Flujo de valor:** identificar todos los pasos, desde el pedido hasta la entrega.
3. **Flujo:** hacer que el trabajo avance sin interrupciones ni esperas.
4. **Pull (tirar):** producir o hacer solo lo que el cliente o el proceso siguiente necesita, cuando lo necesita.
5. **Perfección:** mejorar continuamente (ver CA-002 Kaizen).

## Respeto por las personas

Lean no es "trabajar más rápido" ni "reducir personal": es **eliminar lo que dificulta el trabajo** y aprovechar el conocimiento de quienes lo hacen.', 'Un hospital analizó el recorrido de un paciente para hacerse una radiografía: de 2 horas en total, solo 10 minutos correspondían a la atención y el estudio. El resto eran esperas y traslados. Reorganizando turnos y circuitos, el tiempo total bajó a 45 minutos sin agregar personal.', null, 'Elija un proceso de su área y liste sus pasos. Clasifique cada uno como agrega valor, necesario sin valor o desperdicio.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('54338c73-f3ce-450a-abe4-433a63f380d3', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 'b2a1fc14-29b5-4c5b-a039-9b424cc2776c', 'module', 'Evaluación: Valor y principios Lean');
insert into public.questions (id, assessment_id, position, prompt, options) values ('483f87db-540a-4d0b-a4c0-5c665cbd3a74', '54338c73-f3ce-450a-abe4-433a63f380d3', 1, 'En Lean, el valor se define desde el punto de vista de:', '["El auditor","El proveedor","El cliente","El gerente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('483f87db-540a-4d0b-a4c0-5c665cbd3a74', 2, 'Es lo que el cliente está dispuesto a pagar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('558b723e-4117-4103-a07e-14a4d638e601', '54338c73-f3ce-450a-abe4-433a63f380d3', 2, '¿Qué principio implica producir solo lo que el proceso siguiente necesita?', '["Pull","Valor","Perfección","Flujo de valor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('558b723e-4117-4103-a07e-14a4d638e601', 0, 'El sistema pull evita la sobreproducción.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ab1e6c36-78f6-434a-afba-b51f4495ba16', '54338c73-f3ce-450a-abe4-433a63f380d3', 3, 'Un registro exigido por la ley que el cliente no valora es una actividad:', '["Que agrega valor","Necesaria sin valor","Opcional","De desperdicio puro que debe eliminarse ya"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ab1e6c36-78f6-434a-afba-b51f4495ba16', 1, 'Se mantiene, pero se busca simplificarla.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('edb2efef-877a-475d-a155-0d320bec569a', '54338c73-f3ce-450a-abe4-433a63f380d3', 4, 'Lean se inspira principalmente en:', '["La publicidad","La banca","La contabilidad de costos","El Sistema de Producción Toyota"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('edb2efef-877a-475d-a155-0d320bec569a', 3, 'Desarrollado en Japón en la segunda mitad del siglo XX.');
insert into public.course_modules (id, course_id, position, title, summary) values ('fc034e5a-eb3b-4c0f-aacd-45d0e4c952c7', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 2, 'Flujo de valor', 'El mapa del flujo de valor representa todos los pasos, esperas e información necesarios para entregar un producto o servicio. Permite ver dónde se acumula el tiempo, calcular la proporción de valor agregado y diseñar un estado futuro con mejor flujo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('0ab92fe2-9f4c-4c15-a246-2baa96cc0182', 'fc034e5a-eb3b-4c0f-aacd-45d0e4c952c7', 1, 'Mapear para ver', '## Mapa del flujo de valor

Herramienta difundida por Mike Rother y John Shook en *Learning to See* (1999). Representa en una hoja:
- Los **procesos** desde el pedido del cliente hasta la entrega.
- Los **inventarios** o colas entre procesos.
- El **flujo de información** (pedidos, programas).
- Una **línea de tiempos**: tiempo de proceso y tiempo de espera.

## Pasos para un mapa simple

1. Elegir un **producto o servicio** y su cliente.
2. **Caminar el proceso** en el lugar real (gemba), de la entrega hacia atrás.
3. Para cada paso, registrar: **tiempo de proceso**, **tiempo de espera** antes del paso, cantidad en espera, personas, porcentaje de errores.
4. Dibujar la secuencia y la línea de tiempos.
5. Calcular indicadores.

## Indicadores clave

- **Tiempo total de entrega (lead time):** desde el pedido hasta la entrega.
- **Tiempo de valor agregado:** suma de los tiempos de los pasos que agregan valor.
- **Proporción de valor agregado** = tiempo de valor agregado ÷ tiempo total × 100.

**Ejemplo (aprobación de un crédito):**

| Paso | Tiempo de proceso | Espera previa |
|---|---|---|
| Recepción de solicitud | 10 min | — |
| Verificación de documentos | 20 min | 1 día |
| Análisis de riesgo | 30 min | 2 días |
| Aprobación | 10 min | 1 día |
| Notificación al cliente | 5 min | 0,5 día |

Tiempo de proceso: 75 minutos. Tiempo total: 4,5 días (aproximadamente 36 horas laborales de 8 h) + 75 min.
**Proporción de valor agregado ≈ 75 ÷ (36 × 60 + 75) ≈ 3,4%.** Casi todo el tiempo es espera.

## Estado futuro

Con el mapa actual, el equipo diseña un **estado futuro**: menos esperas, menos traspasos, pasos combinados, controles en la fuente. Luego define un plan para llegar a él.', 'Una empresa de seguros mapeó la emisión de pólizas: 9 traspasos entre áreas y 6 días de espera para 40 minutos de trabajo. El estado futuro unificó la verificación y la emisión en un mismo equipo y eliminó dos aprobaciones redundantes. El tiempo total bajó a 1 día.', 'Un taller de reparación de equipos registra estos datos: recepción 15 min (espera 0), diagnóstico 40 min (espera 1 día), aprobación del presupuesto por el cliente (espera 2 días), reparación 90 min (espera 1 día por repuestos), prueba 20 min (espera 0,5 día), entrega 10 min. Calcule el tiempo de proceso, el tiempo total aproximado en horas laborales (8 h por día) y la proporción de valor agregado. Proponga dos cambios para el estado futuro.', 'Haga un mapa simple de un proceso de su área con los tiempos de proceso y de espera de cada paso, y calcule la proporción de valor agregado.', 35);
insert into public.assessments (id, course_id, module_id, kind, title) values ('d3d8ede7-2536-4f50-adc0-4ed1f1bf6cdd', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 'fc034e5a-eb3b-4c0f-aacd-45d0e4c952c7', 'module', 'Evaluación: Flujo de valor');
insert into public.questions (id, assessment_id, position, prompt, options) values ('42a8ad92-52db-4836-ab39-aeee2e23caa1', 'd3d8ede7-2536-4f50-adc0-4ed1f1bf6cdd', 1, '¿Qué muestra el mapa del flujo de valor?', '["Solo el organigrama","Las ventas por vendedor","Los sueldos","Los pasos, esperas e información desde el pedido hasta la entrega"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('42a8ad92-52db-4836-ab39-aeee2e23caa1', 3, 'Permite ver dónde se pierde el tiempo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('51699ebc-3b51-435e-a0e5-b3ca1809951b', 'd3d8ede7-2536-4f50-adc0-4ed1f1bf6cdd', 2, 'La proporción de valor agregado se calcula como:', '["Cantidad de pasos × 100","Personas ÷ pasos","Tiempo de espera ÷ tiempo total","Tiempo de valor agregado ÷ tiempo total × 100"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('51699ebc-3b51-435e-a0e5-b3ca1809951b', 3, 'Suele ser un porcentaje bajo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bb423191-b571-4ec3-ae1e-85a75d792ac6', 'd3d8ede7-2536-4f50-adc0-4ed1f1bf6cdd', 3, 'Al mapear, conviene:', '["Copiar el procedimiento escrito","Preguntar solo al gerente","Caminar el proceso en el lugar real","Hacerlo desde la oficina con suposiciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bb423191-b571-4ec3-ae1e-85a75d792ac6', 2, 'El proceso real suele diferir del escrito.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('56583b6a-dbd9-4eb1-aec0-81e52109207f', 'd3d8ede7-2536-4f50-adc0-4ed1f1bf6cdd', 4, 'En muchos procesos, la mayor parte del tiempo total corresponde a:', '["Actividades que agregan valor","Descansos","Esperas","Capacitación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('56583b6a-dbd9-4eb1-aec0-81e52109207f', 2, 'Por eso reducir esperas tiene gran impacto.');
insert into public.course_modules (id, course_id, position, title, summary) values ('46fb5d13-8e82-4638-ab8b-98e31986cd36', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 3, 'Los ocho desperdicios', 'Lean identifica ocho desperdicios: sobreproducción, esperas, transporte, sobreprocesamiento, inventario, movimientos innecesarios, defectos y retrabajos, y talento no aprovechado. La sobreproducción se considera la más grave porque genera muchos de los demás.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('380e4f44-dca1-4892-aab8-67f670498018', '46fb5d13-8e82-4638-ab8b-98e31986cd36', 1, 'Reconocer y eliminar desperdicios', '## Los ocho desperdicios

Taiichi Ohno describió siete desperdicios; más tarde se agregó el **talento no aprovechado**.

| Desperdicio | Industria / depósito | Oficina / servicios | Contramedidas típicas |
|---|---|---|---|
| **Sobreproducción** | Producir antes o más de lo pedido | Informes que nadie lee, copias "por las dudas" | Producir según demanda (pull), revisar necesidades |
| **Esperas** | Máquina parada esperando material | Aprobaciones que demoran, clientes en cola | Balancear cargas, reducir aprobaciones, flujo continuo |
| **Transporte** | Traslados innecesarios de materiales | Documentos que pasan por muchas manos | Acercar procesos, digitalizar, reducir traspasos |
| **Sobreprocesamiento** | Tolerancias más estrictas que las necesarias | Firmas duplicadas, cargar el mismo dato dos veces | Simplificar según lo que el cliente valora |
| **Inventario** | Stock excesivo, productos en proceso acumulados | Bandejas de pendientes, correos sin procesar | Lotes pequeños, límites de trabajo en curso |
| **Movimientos innecesarios** | Caminar a buscar herramientas, agacharse | Buscar archivos, ir a la impresora lejana | 5S, ergonomía, ubicar según uso |
| **Defectos y retrabajos** | Piezas no conformes, reprocesos | Datos mal cargados, facturas corregidas | Controles en la fuente, poka-yoke, estándares |
| **Talento no aprovechado** | Operarios sin participación en mejoras | Ideas del personal que nadie escucha | Sistemas de sugerencias, equipos de mejora |

## Por qué la sobreproducción es la más grave

Producir de más **oculta problemas** y genera otros desperdicios: inventario, transporte, espacio, manipulación, riesgo de obsolescencia y defectos que se detectan tarde.

## Esperas: el desperdicio más visible para el cliente

El cliente percibe las esperas directamente. Reducirlas mejora la satisfacción incluso sin cambiar el producto.

## Retrabajos

Cada error que se corrige consume el tiempo del trabajo original más el de la corrección, y a veces llega al cliente. **Hacer bien a la primera** es el objetivo (ver CA-005).

## Caminata de desperdicios

Recorrer el área con la tabla y anotar ejemplos concretos de cada desperdicio, con su frecuencia o magnitud estimada, ayuda a priorizar.', 'En una planta de alimentos se producían lotes grandes para "aprovechar" la preparación de la máquina. El depósito estaba lleno, se vencían productos y había que trasladar pallets varias veces. Al producir lotes más chicos según los pedidos semanales, el inventario bajó a la mitad y casi desaparecieron los vencimientos.', 'En el área de cuentas por pagar: las facturas llegan por correo, se imprimen, pasan por tres firmas, se escanean, se cargan a mano en el sistema (con errores frecuentes) y esperan en una bandeja hasta el día de pago. Identifique al menos cinco desperdicios distintos en este proceso y proponga una contramedida para cada uno.', 'Haga una caminata de desperdicios de 30 minutos en su área e identifique al menos un ejemplo concreto de cinco de los ocho desperdicios.', 35);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c19dd275-1ab5-4c47-a7c1-5ef8a03c1bf3', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', '46fb5d13-8e82-4638-ab8b-98e31986cd36', 'module', 'Evaluación: Los ocho desperdicios');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bf73d746-4729-4b7e-a88b-b2b1970f464f', 'c19dd275-1ab5-4c47-a7c1-5ef8a03c1bf3', 1, '¿Qué desperdicio se considera el más grave porque genera otros?', '["Movimientos","Talento no aprovechado","Transporte","Sobreproducción"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bf73d746-4729-4b7e-a88b-b2b1970f464f', 3, 'Genera inventario, traslados y oculta problemas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('950393d5-bacd-40ae-ae82-25631ab2eba4', 'c19dd275-1ab5-4c47-a7c1-5ef8a03c1bf3', 2, 'Cargar el mismo dato dos veces en distintos sistemas es:', '["Inventario","Transporte","Sobreprocesamiento","Valor agregado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('950393d5-bacd-40ae-ae82-25631ab2eba4', 2, 'Trabajo que el cliente no valora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('eb084cb9-36c1-44c1-a513-d8a8df9060d7', 'c19dd275-1ab5-4c47-a7c1-5ef8a03c1bf3', 3, 'Caminar varias veces a buscar herramientas es un desperdicio de:', '["Sobreproducción","Esperas","Defectos","Movimientos innecesarios"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('eb084cb9-36c1-44c1-a513-d8a8df9060d7', 3, 'Se reduce con 5S y orden según uso.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e0073371-3b54-4faa-a900-52849741d2b2', 'c19dd275-1ab5-4c47-a7c1-5ef8a03c1bf3', 4, 'Una contramedida típica para los defectos es:', '["Producir más","Más inventario","Más inspección final únicamente","Controles en la fuente y dispositivos a prueba de errores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e0073371-3b54-4faa-a900-52849741d2b2', 3, 'Evita que los errores ocurran o avancen.');
insert into public.course_modules (id, course_id, position, title, summary) values ('57462528-9a53-41fa-aa49-149703637ce3', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 4, 'Herramientas Lean', 'Las herramientas Lean más usadas son el flujo continuo, el sistema pull con kanban, el trabajo estandarizado, la reducción de tiempos de cambio (SMED), la gestión visual y el control de calidad en la fuente. Se aplican de forma gradual y adaptada a cada proceso.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('93efe4b7-3e36-4302-ada2-0a3b7e36d934', '57462528-9a53-41fa-aa49-149703637ce3', 1, 'Caja de herramientas', '## Flujo continuo y lotes pequeños

Hacer que el trabajo pase de un paso a otro **sin acumularse**. Reducir el tamaño de los lotes acorta el tiempo total y hace visibles los problemas.

**Ejemplo:** procesar las solicitudes de a una en lugar de juntarlas para revisarlas todas el viernes.

## Sistema pull y kanban

En lugar de "empujar" producción según un pronóstico, cada proceso **repone lo que el siguiente consumió**. El **kanban** (tarjeta o señal) indica qué y cuánto reponer.

**Ejemplo:** dos cajas de tornillos en la línea; cuando se vacía una, su tarjeta se envía al depósito para reponerla.

En oficinas, un **tablero kanban** (por hacer, en curso, terminado) con **límite de tareas en curso** ayuda a terminar antes de empezar más.

## Trabajo estandarizado

La mejor forma conocida y segura de hacer una tarea, documentada de manera visual: secuencia, tiempos y puntos clave de calidad y seguridad. Es la base para mejorar (no hay mejora sin estándar).

## SMED: reducción del tiempo de cambio

Método desarrollado por Shigeo Shingo para reducir el tiempo de cambio de formato de una máquina:
1. Separar las tareas que se pueden hacer **con la máquina funcionando** (externas) de las que requieren detenerla (internas).
2. Convertir tareas internas en externas (preparar herramientas y materiales antes).
3. Simplificar las tareas internas (fijaciones rápidas, medidas prefijadas).

El mismo principio aplica a la apertura de un local o la preparación de un quirófano.

## Gestión visual

Hacer visible el estado del proceso: tableros de producción por hora, demarcaciones, señales andon (luces o avisos de problema), indicadores en el área (ver CA-001).

## Calidad en la fuente (jidoka)

Detener el proceso ante una anomalía para que el defecto no avance, y dispositivos a prueba de errores (poka-yoke).

## Balanceo de la carga (heijunka)

Nivelar el volumen y la mezcla de trabajo para evitar picos y valles que generan esperas y sobrecargas.', 'En una línea de envasado, el cambio de formato tomaba 70 minutos. Aplicando SMED, el equipo preparó herramientas y piezas antes de detener la máquina, marcó las posiciones de ajuste y usó fijaciones rápidas. El cambio bajó a 25 minutos, lo que permitió producir lotes más pequeños según los pedidos.', 'Un área de compras procesa las solicitudes internas "cuando junta varias", lo que hace que algunas esperen hasta 10 días. Hay 45 solicitudes abiertas a la vez y cada comprador trabaja en muchas simultáneamente. Proponga cómo aplicar flujo continuo, un tablero kanban con límite de trabajo en curso y trabajo estandarizado en esta área.', 'Elija una herramienta de este módulo que sea aplicable en su área y describa cómo la implementaría en una prueba piloto de dos semanas.', 35);
insert into public.assessments (id, course_id, module_id, kind, title) values ('282feaf2-222b-4831-a87b-2fae32840afa', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', '57462528-9a53-41fa-aa49-149703637ce3', 'module', 'Evaluación: Herramientas Lean');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7a524697-4592-4808-aa92-ecbafb636f91', '282feaf2-222b-4831-a87b-2fae32840afa', 1, '¿Qué busca el sistema pull?', '["Acumular inventario","Producir según pronóstico al máximo","Reponer solo lo que el proceso siguiente consumió","Eliminar la planificación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7a524697-4592-4808-aa92-ecbafb636f91', 2, 'Evita la sobreproducción.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('682bf985-d4af-4f90-a74f-682ad7f584a4', '282feaf2-222b-4831-a87b-2fae32840afa', 2, 'En SMED, el primer paso es:', '["Comprar una máquina nueva","Aumentar los lotes","Separar tareas que se pueden hacer con la máquina funcionando de las que requieren detenerla","Eliminar el cambio"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('682bf985-d4af-4f90-a74f-682ad7f584a4', 2, 'Luego se convierten internas en externas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('edf7fa16-7731-472e-a4bb-12b81c30f469', '282feaf2-222b-4831-a87b-2fae32840afa', 3, 'El trabajo estandarizado es:', '["Una regla imposible de cambiar","La mejor forma conocida y segura de hacer una tarea, documentada","Un tipo de inventario","Una forma de controlar a las personas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('edf7fa16-7731-472e-a4bb-12b81c30f469', 1, 'Es la base para mejorar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bda8d8c7-2c68-4b14-a076-efd67c2dd369', '282feaf2-222b-4831-a87b-2fae32840afa', 4, 'Limitar las tareas en curso en un tablero kanban ayuda a:', '["Empezar más tareas","Trabajar menos","Ocultar problemas","Terminar más rápido y reducir esperas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bda8d8c7-2c68-4b14-a076-efd67c2dd369', 3, 'Mejora el flujo.');
insert into public.course_modules (id, course_id, position, title, summary) values ('abc3c98b-6609-4625-aaae-db5c766cb1dc', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 5, 'Implementación Lean y medición', 'Una implementación Lean comienza por un proceso piloto, con el equipo que lo realiza, apoyo de la dirección e indicadores claros. Se mide el antes y el después —tiempo total, calidad, inventario, productividad— y se estandariza y difunde lo que funciona.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('3cd9513a-0956-465b-aecc-6a743fbb7adf', 'abc3c98b-6609-4625-aaae-db5c766cb1dc', 1, 'De la teoría a los resultados', '## Pasos para empezar

1. **Elegir un proceso piloto** importante para el cliente y con problemas visibles.
2. **Formar el equipo** con quienes realizan el trabajo, un facilitador y el apoyo de la dirección.
3. **Mapear el estado actual** (módulo 2) y medir la línea base.
4. **Identificar desperdicios** (módulo 3) y priorizar.
5. **Diseñar el estado futuro** y un plan de acciones.
6. **Probar** las mejoras a pequeña escala (PDCA, ver CA-003).
7. **Estandarizar** lo que funcionó y **difundir**.

## Indicadores Lean

| Indicador | Qué muestra |
|---|---|
| Tiempo total de entrega (lead time) | Rapidez para el cliente |
| Proporción de valor agregado | Eficiencia del flujo |
| Trabajo en proceso o inventario | Acumulaciones |
| Calidad a la primera | % de unidades o trámites sin retrabajo |
| Productividad | Unidades o trámites por hora-persona |
| Entregas a tiempo | Cumplimiento con el cliente |
| Espacio liberado | Resultado de reducir inventarios y ordenar |

## Ejemplo de medición

Proceso de emisión de órdenes de compra:
- Antes: lead time 8 días; 12% con errores; 60 órdenes en proceso.
- Después: lead time 2 días; 3% con errores; 15 órdenes en proceso.

## Errores frecuentes

- Usar Lean como excusa para **recortar personal**: destruye la confianza y la participación.
- Copiar herramientas sin entender el **propósito**.
- Hacer un "evento" y no **sostener** los cambios.
- No involucrar a quienes hacen el trabajo.
- Medir solo eficiencia y olvidar al **cliente** y la **calidad**.

## Lean en oficinas y servicios

Los procesos administrativos suelen tener **más desperdicio que los productivos**, porque es menos visible: información que espera, aprobaciones, reprocesos de datos. Mapear y aplicar flujo, estandarización y gestión visual da resultados rápidos.

## Cultura Lean

Lean funciona cuando se vuelve una **forma de trabajar**: ir al gemba, preguntar "¿esto agrega valor al cliente?", resolver problemas en la causa y mejorar todos los días.', 'Una municipalidad aplicó Lean al trámite de habilitación de comercios. Unificó requisitos en un solo formulario, eliminó una inspección duplicada y creó un tablero visible del estado de cada trámite. El plazo promedio bajó de 45 a 12 días, sin incorporar personal.', 'La dirección de una empresa quiere "implementar Lean en toda la compañía en un mes" con un consultor que aplicará las herramientas en todas las áreas a la vez, y anuncia que espera "reducir costos de personal". Identifique los riesgos de este enfoque y proponga un plan de implementación más adecuado.', 'Para el proceso que mapeó en el módulo 2, defina tres indicadores Lean con su línea base y una meta, y planifique una prueba piloto de mejora.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('0024452c-95e2-41d5-a8dd-fa60734a4254', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 'abc3c98b-6609-4625-aaae-db5c766cb1dc', 'module', 'Evaluación: Implementación Lean y medición');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ffaafece-a48c-4af5-af3c-8572692a955e', '0024452c-95e2-41d5-a8dd-fa60734a4254', 1, '¿Por dónde conviene comenzar una implementación Lean?', '["Comprando software","Un proceso piloto importante con su equipo","Reduciendo personal","Toda la empresa a la vez"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ffaafece-a48c-4af5-af3c-8572692a955e', 1, 'Permite aprender y demostrar resultados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('715970d7-f84c-43d2-a6d9-673b48700df8', '0024452c-95e2-41d5-a8dd-fa60734a4254', 2, '¿Qué mide la calidad a la primera?', '["Las ventas","La cantidad de inspectores","El espacio del depósito","El % de unidades o trámites sin retrabajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('715970d7-f84c-43d2-a6d9-673b48700df8', 3, 'Refleja cuánto se hace bien sin corregir.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3e71204b-7890-428a-ad5d-b67aa8da5818', '0024452c-95e2-41d5-a8dd-fa60734a4254', 3, 'Usar Lean como excusa para recortar personal:', '["Es su objetivo principal","Destruye la confianza y la participación","Mejora la participación","No tiene efectos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3e71204b-7890-428a-ad5d-b67aa8da5818', 1, 'Lean se apoya en las personas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d3fb2f6a-7826-4952-a1d9-8174c3417d61', '0024452c-95e2-41d5-a8dd-fa60734a4254', 4, 'Los procesos administrativos suelen tener:', '["Ningún desperdicio","Solo valor agregado","Siempre menos problemas que la producción","Mucho desperdicio poco visible"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d3fb2f6a-7826-4952-a1d9-8174c3417d61', 3, 'Esperas y reprocesos de información.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('f11776a4-b0d9-4296-a6fb-af492e97d372', '1a0d6aa4-2744-4dfb-aa66-2f4bdc4bca91', 'final', 'Evaluación final: Lean Management y eliminación de desperdicios', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('20d8c84a-e0ae-4f06-ab12-e2241f6a007f', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 1, '¿Cuál es el objetivo central de Lean?', '["Trabajar más horas","Aumentar inventarios","Entregar el valor que el cliente necesita con el mínimo de recursos","Reducir personal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('20d8c84a-e0ae-4f06-ab12-e2241f6a007f', 2, 'Se centra en el valor y la eliminación de desperdicios.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('442a1387-1231-4e51-a53d-596d40529f2c', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 2, '¿Cuál NO es uno de los cinco principios Lean?', '["Flujo","Pull","Valor","Producción masiva por pronóstico"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('442a1387-1231-4e51-a53d-596d40529f2c', 3, 'Lean produce según la demanda.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8af3a0fe-3e2c-4aad-a9e6-8f0cf5fc6013', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 3, 'Un proceso con 60 minutos de valor agregado y 2.400 minutos de tiempo total tiene una proporción de valor agregado de:', '["2,5%","60%","25%","40%"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8af3a0fe-3e2c-4aad-a9e6-8f0cf5fc6013', 0, '60 ÷ 2.400 × 100 = 2,5%.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('896376a9-4fb0-4591-ab71-27a8878545c2', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 4, 'Las esperas entre aprobaciones son un desperdicio de:', '["Sobreproducción","Talento","Movimientos","Esperas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('896376a9-4fb0-4591-ab71-27a8878545c2', 3, 'El trabajo queda detenido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6b06b0cb-c1e9-424f-a83e-beab1974f7d9', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 5, 'Imprimir informes "por las dudas" que nadie lee es:', '["Sobreproducción","Valor agregado","Calidad","Inventario necesario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6b06b0cb-c1e9-424f-a83e-beab1974f7d9', 0, 'Se produce más de lo que se necesita.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f2baa42e-0117-4eb5-a108-64d4ef8958e0', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 6, 'Las ideas del personal que nadie escucha corresponden a:', '["Talento no aprovechado","Transporte","Esperas","Defectos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f2baa42e-0117-4eb5-a108-64d4ef8958e0', 0, 'Es el octavo desperdicio.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ae0dd4ce-83fb-4932-aa7f-708e7186d838', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 7, 'Un kanban es:', '["Una señal que indica qué y cuánto reponer","Un informe financiero","Una auditoría","Un tipo de máquina"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ae0dd4ce-83fb-4932-aa7f-708e7186d838', 0, 'Herramienta del sistema pull.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a7f4d101-1504-477a-ab3e-de8408a7e600', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 8, 'Preparar herramientas antes de detener la máquina para un cambio de formato aplica:', '["5W2H","SMED","SIPOC","Pareto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a7f4d101-1504-477a-ab3e-de8408a7e600', 1, 'Convierte tareas internas en externas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b47eca2e-2800-41f3-ab7e-eb4f248c1402', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 9, 'Detener el proceso ante una anomalía para que el defecto no avance es:', '["Heijunka","Jidoka (calidad en la fuente)","Sobreproducción","Kanban"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b47eca2e-2800-41f3-ab7e-eb4f248c1402', 1, 'Evita pasar defectos al paso siguiente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8254739d-949b-4124-ac67-cfb7f945f9a2', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 10, 'Reducir el tamaño de los lotes generalmente:', '["Aumenta el tiempo total","Aumenta el inventario","No tiene efecto","Acorta el tiempo total y hace visibles los problemas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8254739d-949b-4124-ac67-cfb7f945f9a2', 3, 'Mejora el flujo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f8f2ed79-dfc4-4b97-a7bd-319b19579e51', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 11, 'Un error frecuente al implementar Lean es:', '["Copiar herramientas sin entender su propósito","Medir la línea base","Empezar con un piloto","Involucrar a quienes hacen el trabajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f8f2ed79-dfc4-4b97-a7bd-319b19579e51', 0, 'Las herramientas sin propósito no se sostienen.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('44cc3043-dd13-49ba-ae13-b5d07f9d8144', 'f11776a4-b0d9-4296-a6fb-af492e97d372', 12, 'El mapa del flujo de valor conviene construirlo:', '["Copiando el manual","Caminando el proceso real en el gemba","Sin medir tiempos","Desde suposiciones en la oficina"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('44cc3043-dd13-49ba-ae13-b5d07f9d8144', 1, 'Refleja la realidad del proceso.');

-- CS-001 · Ciberseguridad para todos los funcionarios (v1.0.0)
delete from public.courses where id = 'cd6a28d1-f6f5-4db4-aa12-758fa9506599';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('cd6a28d1-f6f5-4db4-aa12-758fa9506599', null, 'CS-001', 'Ciberseguridad para todos los funcionarios', (select id from public.course_categories where code = 'CS'), 'Curso de concienciación que brinda a todo el personal los conocimientos y hábitos esenciales para proteger la información y los sistemas de la empresa: amenazas más frecuentes, contraseñas seguras, autenticación multifactor, protección de dispositivos y responsabilidades individuales.', 'Todos los funcionarios que utilizan computadoras, teléfonos, correo electrónico o sistemas de la empresa.', 'basico', 180, array['Explicar los conceptos de confidencialidad, integridad y disponibilidad de la información.','Reconocer las amenazas informáticas más frecuentes en el entorno laboral.','Crear y administrar contraseñas robustas y utilizar un gestor de contraseñas.','Activar y utilizar la autenticación multifactor de forma segura.','Aplicar medidas básicas de protección en computadoras y teléfonos.','Identificar sus responsabilidades y cómo reportar situaciones sospechosas.']::text[], array['Uso básico de computadora, correo electrónico y teléfono inteligente.']::text[], array['Uso seguro de la tecnología','Protección de la información','Reporte oportuno de incidentes']::text[], 70, 12, false, null, '{"references":[{"title":"NIST Special Publication 800-63B: Digital Identity Guidelines — Authentication and Authenticator Management","publisher":"National Institute of Standards and Technology (EE. UU.)"},{"title":"Secure Our World — recursos de concienciación","publisher":"Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)","url":"https://www.cisa.gov/secure-our-world"},{"title":"Protege tu empresa — guías y recursos de ciberseguridad","publisher":"Instituto Nacional de Ciberseguridad (INCIBE, España)","url":"https://www.incibe.es/empresas"}],"resources":[{"title":"Guía rápida: cómo crear una frase de contraseña","description":"Infografía de una página para exhibir en áreas comunes."},{"title":"Lista de verificación de seguridad del puesto de trabajo","description":"Diez controles que cada funcionario puede revisar en cinco minutos."},{"title":"Ficha del canal de reporte de incidentes","description":"Plantilla para que la empresa complete sus contactos oficiales."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('4b9d837c-61f6-4d54-ae73-f9e0bdc06202', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', 1, 'Conceptos fundamentales de ciberseguridad', 'La ciberseguridad protege la confidencialidad, integridad y disponibilidad de la información. La mayoría de los incidentes aprovecha errores humanos, por lo que cada funcionario es una parte esencial de la defensa de la empresa.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('8359a1b2-471f-4c2c-a55f-d7b2e9641b8e', '4b9d837c-61f6-4d54-ae73-f9e0bdc06202', 1, '¿Qué protegemos y por qué?', '## La información es un activo

Las bases de clientes, los precios, los contratos, las planillas de sueldos, los diseños de productos y las credenciales de acceso tienen valor para la empresa… y para los delincuentes.

## Los tres pilares

- **Confidencialidad:** solo acceden a la información las personas autorizadas. *Ejemplo de falla:* una planilla de sueldos enviada por error a un grupo de WhatsApp.
- **Integridad:** la información es exacta y no fue alterada sin autorización. *Ejemplo de falla:* un delincuente modifica el número de cuenta de un proveedor en una factura.
- **Disponibilidad:** la información y los sistemas funcionan cuando se necesitan. *Ejemplo de falla:* un programa malicioso cifra los archivos y el sistema de facturación queda detenido.

## El factor humano

Los atacantes saben que suele ser más fácil engañar a una persona que vulnerar un sistema bien configurado. Por eso usan correos falsos, llamadas, mensajes y sitios web fraudulentos. **La tecnología protege, pero las decisiones de cada persona son determinantes.**

## Ciberseguridad es responsabilidad de todos

- El área de tecnología configura y mantiene las defensas.
- La dirección define políticas y asigna recursos.
- **Cada funcionario** protege sus credenciales, sus dispositivos y la información que maneja, y reporta lo sospechoso.', 'Una empresa comercial recibió un correo que aparentaba ser de su proveedor habitual informando un cambio de cuenta bancaria. El pago se realizó sin verificar por teléfono y el dinero se transfirió a una cuenta de terceros. Se afectó la integridad de la información (datos bancarios falsos) y la empresa sufrió una pérdida económica.', null, 'Haga una lista de cinco tipos de información que usted maneja en su trabajo. Para cada uno indique qué pasaría si se divulga, se altera o deja de estar disponible.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('47ff1502-9b42-458f-ada1-d24434db8829', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', '4b9d837c-61f6-4d54-ae73-f9e0bdc06202', 'module', 'Evaluación: Conceptos fundamentales de ciberseguridad');
insert into public.questions (id, assessment_id, position, prompt, options) values ('66af6e94-7836-4f3f-a352-e527607f822d', '47ff1502-9b42-458f-ada1-d24434db8829', 1, '¿Qué pilar se afecta cuando una persona no autorizada lee información reservada?', '["Integridad","Confidencialidad","Trazabilidad","Disponibilidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('66af6e94-7836-4f3f-a352-e527607f822d', 1, 'La confidencialidad asegura que solo accedan personas autorizadas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f44ddede-73df-4251-a021-c4132ce0ce82', '47ff1502-9b42-458f-ada1-d24434db8829', 2, 'Un atacante cambia el número de cuenta en una factura. ¿Qué pilar se afecta?', '["Ninguno","Confidencialidad","Integridad","Disponibilidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f44ddede-73df-4251-a021-c4132ce0ce82', 2, 'La información fue alterada sin autorización: se afecta su integridad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('784d6209-6c69-49b2-a63e-572066540f0b', '47ff1502-9b42-458f-ada1-d24434db8829', 3, '¿Por qué los atacantes suelen dirigirse a las personas?', '["Porque la ley lo permite","Porque las personas no usan computadoras","Porque es más fácil engañar a una persona que vulnerar un sistema bien configurado","Porque los sistemas no tienen información"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('784d6209-6c69-49b2-a63e-572066540f0b', 2, 'La ingeniería social explota la confianza, la urgencia o la distracción de las personas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('32eaa517-88ab-49e5-ad48-776f30d52268', '47ff1502-9b42-458f-ada1-d24434db8829', 4, '¿Quién es responsable de la ciberseguridad en la empresa?', '["Solo la gerencia","Todos, cada uno según su función","El proveedor de Internet","Solo el área de tecnología"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('32eaa517-88ab-49e5-ad48-776f30d52268', 1, 'Tecnología, dirección y cada funcionario cumplen roles complementarios.');
insert into public.course_modules (id, course_id, position, title, summary) values ('042d633c-bda5-4c82-af08-91a3f3f00206', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', 2, 'Amenazas informáticas frecuentes', 'Las amenazas más comunes en el trabajo son el phishing, el software malicioso (incluido el ransomware), el robo de credenciales, los fraudes por suplantación y la fuga de información. Reconocer sus señales permite detenerlas antes de que causen daño.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('10f34b8b-4532-4008-a9d1-8240b7f0d153', '042d633c-bda5-4c82-af08-91a3f3f00206', 1, 'Conociendo a las amenazas', '## Phishing y sus variantes

Mensajes que suplantan a una entidad confiable (banco, proveedor, jefe, área de tecnología) para que la víctima haga clic en un enlace, abra un adjunto o entregue datos.

- **Phishing** por correo electrónico.
- **Smishing** por SMS.
- **Vishing** por llamada telefónica.
- Mensajes por **WhatsApp** y redes sociales.

## Software malicioso (malware)

Programas diseñados para dañar, espiar o tomar control de un equipo. Llegan por adjuntos, descargas de sitios no oficiales, memorias USB o enlaces.

- **Ransomware:** cifra los archivos y exige un pago para liberarlos. Puede detener la operación de toda la empresa.
- **Troyanos y spyware:** se ocultan para robar contraseñas o información.

## Robo y reutilización de credenciales

Cuando una contraseña se filtra en un sitio (por ejemplo, una tienda en línea), los delincuentes la prueban automáticamente en correos y sistemas corporativos. Si se reutiliza la misma contraseña, el acceso es inmediato.

## Fraude por suplantación

Un mensaje urgente que aparenta venir de un gerente o proveedor solicita una transferencia, un cambio de datos bancarios o la compra de tarjetas de regalo.

## Fuga de información

Envío de información a destinatarios equivocados, uso de servicios personales no autorizados para trabajar o pérdida de dispositivos sin protección.

## Señales de alerta comunes

- **Urgencia o amenaza:** "su cuenta será bloqueada hoy".
- **Solicitudes inusuales:** contraseñas, códigos, pagos fuera del procedimiento.
- **Remitentes o enlaces que no coinciden** con la organización que dicen representar.
- **Errores de redacción** o formatos extraños (aunque los fraudes actuales pueden estar muy bien escritos).
- **Ofertas demasiado buenas** para ser verdad.', null, 'Un viernes a última hora, una asistente administrativa recibe un WhatsApp con la foto del gerente general: "Estoy en una reunión, necesito que hagas urgente una transferencia a este proveedor, después te explico. No me llames". Identifique al menos cuatro señales de alerta y describa qué debería hacer la asistente.', 'Revise su bandeja de correo no deseado y, sin hacer clic en nada, identifique un mensaje sospechoso. Anote qué señales de alerta presenta.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('b1205982-7333-439f-a122-1a0ab20c7daf', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', '042d633c-bda5-4c82-af08-91a3f3f00206', 'module', 'Evaluación: Amenazas informáticas frecuentes');
insert into public.questions (id, assessment_id, position, prompt, options) values ('caa86e20-9dd0-411d-a9fc-41982a2d4a88', 'b1205982-7333-439f-a122-1a0ab20c7daf', 1, '¿Qué es el ransomware?', '["Una red Wi-Fi pública","Un programa que cifra archivos y exige un pago","Un tipo de contraseña","Un antivirus gratuito"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('caa86e20-9dd0-411d-a9fc-41982a2d4a88', 1, 'El ransomware impide el acceso a la información hasta que se paga un rescate, sin garantía de recuperación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('286cc5d9-c752-4b7b-abf7-f27767d09c36', 'b1205982-7333-439f-a122-1a0ab20c7daf', 2, '¿Qué nombre recibe el engaño por SMS?', '["Smishing","Vishing","Spoofing","Pharming"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('286cc5d9-c752-4b7b-abf7-f27767d09c36', 0, 'Smishing combina SMS y phishing.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('acef425e-1087-49b1-a72a-fd7b80e8b9e4', 'b1205982-7333-439f-a122-1a0ab20c7daf', 3, '¿Por qué es peligroso reutilizar la misma contraseña?', '["Porque es más lenta","Porque se olvida más fácil","Porque si se filtra en un sitio, pueden usarla en otros","No es peligroso"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('acef425e-1087-49b1-a72a-fd7b80e8b9e4', 2, 'Los atacantes prueban contraseñas filtradas en otros servicios de forma automatizada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5ab93602-0721-4811-a326-7f3f43d914f8', 'b1205982-7333-439f-a122-1a0ab20c7daf', 4, '¿Cuál es una señal de alerta típica de un mensaje fraudulento?', '["Que esté en español","Que tenga firma","Que provenga de un dominio conocido y esperado","Que genere urgencia y pida saltar procedimientos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5ab93602-0721-4811-a326-7f3f43d914f8', 3, 'La urgencia y la solicitud de evitar controles son tácticas habituales de manipulación.');
insert into public.course_modules (id, course_id, position, title, summary) values ('ef5cc9e8-7967-4b4e-aaa8-ba23b75753d3', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', 3, 'Contraseñas seguras y autenticación multifactor', 'Una contraseña robusta es larga, única para cada servicio y se guarda en un gestor de contraseñas. La autenticación multifactor agrega una segunda barrera que impide el acceso aunque la contraseña se filtre; nunca se deben compartir los códigos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('5789a2dc-79b1-44fa-a854-7a59d7086caf', 'ef5cc9e8-7967-4b4e-aaa8-ba23b75753d3', 1, 'Contraseñas robustas y gestores de contraseñas', '## ¿Qué hace fuerte a una contraseña?

- **Longitud:** es el factor más importante. Se recomienda usar frases de contraseña largas, por ejemplo de **15 caracteres o más**, salvo que la política de su empresa indique otra cosa.
- **Unicidad:** una contraseña distinta para cada servicio, especialmente para el correo corporativo.
- **Impredecibilidad:** no usar datos personales (nombres, fechas, número de documento), ni secuencias (123456, qwerty), ni el nombre de la empresa.

## Frases de contraseña

Combinar varias palabras sin relación evidente forma una contraseña larga y fácil de recordar, por ejemplo: *cactus-lámpara-río-violeta-27*. **No use este ejemplo:** cree una propia.

## Gestores de contraseñas

Un gestor de contraseñas almacena cifradas todas sus claves y solo requiere recordar una contraseña maestra. Ventajas:

- Permite usar contraseñas largas y distintas en cada servicio.
- Completa automáticamente solo en el sitio legítimo, lo que ayuda a detectar sitios falsos.
- Use el gestor **aprobado por su empresa** para las credenciales laborales.

## Prácticas que debe evitar

- Escribir contraseñas en papeles pegados al monitor.
- Compartirlas con compañeros, aunque sea "por un momento".
- Enviarlas por correo o chat.
- Guardarlas en archivos de texto sin protección.

## ¿Cuándo cambiarla?

Cámbiela **de inmediato** si sospecha que fue expuesta, si la ingresó en un sitio sospechoso o si el servicio informa una filtración.', 'En una empresa de transporte, un empleado utilizaba la misma contraseña para su correo corporativo y para una aplicación de compras. Cuando esa aplicación sufrió una filtración, los atacantes ingresaron a su correo y enviaron facturas falsas a clientes.', null, 'Revise si usa la misma contraseña en más de un servicio. Elabore un plan para cambiar las repetidas, comenzando por el correo y la banca.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('a4eedc46-1005-464d-a613-0f41560ac642', 'ef5cc9e8-7967-4b4e-aaa8-ba23b75753d3', 2, 'Autenticación multifactor (MFA)', '## ¿Qué es?

La autenticación multifactor exige **dos o más factores** de distinto tipo para ingresar:

1. **Algo que sabe:** contraseña o PIN.
2. **Algo que tiene:** teléfono con aplicación autenticadora, llave de seguridad física.
3. **Algo que es:** huella digital o reconocimiento facial.

Aunque un atacante obtenga su contraseña, sin el segundo factor no podrá ingresar.

## Métodos más habituales (de mayor a menor protección, en términos generales)

- **Llaves de seguridad físicas y passkeys:** resistentes al phishing.
- **Aplicaciones autenticadoras** con códigos temporales o notificaciones con número de verificación.
- **Códigos por SMS:** mejor que no tener MFA, pero más vulnerables (por ejemplo, ante duplicación de la línea).

## Reglas de oro

- **Nunca comparta un código de verificación.** Ningún banco, proveedor ni área de tecnología legítima se lo pedirá.
- **No apruebe notificaciones que no solicitó.** Si recibe solicitudes de acceso repetidas que usted no inició, rechácelas y repórtelas: alguien tiene su contraseña.
- **Guarde los códigos de recuperación** en un lugar seguro.
- **Informe** si pierde o cambia el teléfono asociado.', null, 'Un vendedor recibe a medianoche diez notificaciones seguidas para aprobar un inicio de sesión en su correo. Cansado, aprueba una para que dejen de llegar. Explique qué estaba ocurriendo, qué consecuencias puede tener y cuál era la respuesta correcta.', 'Verifique si su correo corporativo y su banca personal tienen MFA activado. Si no lo tienen, actívelo siguiendo las instrucciones oficiales del servicio o de su área de tecnología.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('30757d58-ade1-4e94-a57e-8aaeed771c24', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', 'ef5cc9e8-7967-4b4e-aaa8-ba23b75753d3', 'module', 'Evaluación: Contraseñas seguras y autenticación multifactor');
insert into public.questions (id, assessment_id, position, prompt, options) values ('da925da1-656f-4637-a560-aaa35dcd93e6', '30757d58-ade1-4e94-a57e-8aaeed771c24', 1, '¿Cuál es el factor más importante para la fortaleza de una contraseña?', '["La longitud","Que sea corta y fácil","Que incluya el nombre de la empresa","Que se cambie todos los días"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('da925da1-656f-4637-a560-aaa35dcd93e6', 0, 'Las contraseñas largas, como las frases de contraseña, son mucho más difíciles de descubrir.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0fd0a3b1-97b8-4910-a6e8-1583ce93c415', '30757d58-ade1-4e94-a57e-8aaeed771c24', 2, '¿Qué ventaja ofrece un gestor de contraseñas?', '["Permite usar la misma contraseña en todo","Elimina la necesidad de MFA","Permite usar contraseñas largas y únicas sin memorizarlas","Comparte contraseñas automáticamente con compañeros"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0fd0a3b1-97b8-4910-a6e8-1583ce93c415', 2, 'El gestor almacena cifradas contraseñas distintas para cada servicio.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('29877104-d7a2-409f-a385-367e5baa6b4e', '30757d58-ade1-4e94-a57e-8aaeed771c24', 3, 'Una persona que dice ser del área de tecnología le pide el código que recibió por SMS. ¿Qué hace?', '["Se lo da si llama desde un número local","Le envía la contraseña en su lugar","Se lo da si es amable","No lo comparte y reporta la situación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('29877104-d7a2-409f-a385-367e5baa6b4e', 3, 'Los códigos de verificación nunca se comparten: quien los pide intenta tomar su cuenta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('56b3b6e4-170f-497a-a84f-a52c49c1b514', '30757d58-ade1-4e94-a57e-8aaeed771c24', 4, 'Recibe solicitudes de aprobación de acceso que usted no inició. ¿Qué indica?', '["Que alguien probablemente tiene su contraseña","Que su teléfono está nuevo","Que debe aprobarlas","Un error del sistema sin importancia"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('56b3b6e4-170f-497a-a84f-a52c49c1b514', 0, 'Debe rechazarlas, cambiar la contraseña y reportar el incidente.');
insert into public.course_modules (id, course_id, position, title, summary) values ('0303e75e-2dd1-4dab-aac8-550e0c90060a', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', 4, 'Protección de dispositivos', 'Computadoras y teléfonos deben mantenerse actualizados, bloqueados cuando no se usan, protegidos con antivirus o herramientas aprobadas, y con aplicaciones solo de fuentes oficiales. Ante pérdida o robo, se reporta de inmediato.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('93047bcb-663b-4909-ac9a-e6500f4e7274', '0303e75e-2dd1-4dab-aac8-550e0c90060a', 1, 'Computadoras y teléfonos seguros', '## Actualizaciones

Las actualizaciones corrigen vulnerabilidades que los atacantes ya conocen. **Instálelas cuando el sistema lo solicite** o según el procedimiento de su área de tecnología; no las posponga indefinidamente.

## Bloqueo de pantalla

- Bloquee la computadora cada vez que se levante del puesto (en Windows: **tecla Windows + L**; en macOS: **Control + Comando + Q**).
- Configure el bloqueo automático tras pocos minutos de inactividad.
- En el teléfono, use PIN, patrón complejo o biometría.

## Software y aplicaciones

- Instale programas **solo desde fuentes oficiales** o aprobadas por la empresa.
- No desactive el antivirus ni las herramientas de seguridad.
- Desconfíe de "activadores", programas "crackeados" o extensiones desconocidas del navegador: son una vía frecuente de malware.

## Memorias USB y dispositivos externos

- No conecte memorias encontradas o de origen desconocido.
- Use los medios de almacenamiento autorizados y, de ser posible, cifrados.

## Pérdida o robo

Informe **de inmediato** a su supervisor y al área de tecnología. Cuanto antes se bloqueen el equipo y las cuentas, menor será el daño.

## Copias de seguridad

Guarde la información laboral en las ubicaciones definidas por la empresa (servidores o nubes corporativas), que cuentan con copias de seguridad. La información guardada solo en el escritorio del equipo puede perderse.', 'Un técnico de campo perdió su teléfono con acceso al sistema de órdenes de trabajo. Como lo reportó en menos de una hora, el área de tecnología cerró la sesión y bloqueó el acceso a distancia, sin consecuencias para la empresa.', null, 'Verifique en su computadora y teléfono: actualizaciones pendientes, bloqueo automático configurado y aplicaciones instaladas que ya no utiliza.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('8ea8588c-617f-4445-a0db-519a8134f0a2', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', '0303e75e-2dd1-4dab-aac8-550e0c90060a', 'module', 'Evaluación: Protección de dispositivos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0b0f585b-cca2-4068-ab90-ccc6199a6219', '8ea8588c-617f-4445-a0db-519a8134f0a2', 1, '¿Por qué es importante instalar actualizaciones?', '["Porque aceleran Internet","Para cambiar el fondo de pantalla","No es importante","Porque corrigen vulnerabilidades conocidas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0b0f585b-cca2-4068-ab90-ccc6199a6219', 3, 'Los atacantes aprovechan vulnerabilidades conocidas en equipos no actualizados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ab924fca-73f5-4f52-a82c-8500023e9eea', '8ea8588c-617f-4445-a0db-519a8134f0a2', 2, '¿Qué debe hacer al levantarse de su puesto?', '["Dejar la sesión abierta si vuelve pronto","Cerrar el navegador","Bloquear la sesión","Apagar el monitor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ab924fca-73f5-4f52-a82c-8500023e9eea', 2, 'Bloquear la sesión impide que otra persona use su cuenta en su ausencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('169ad6e7-1c36-4bda-af3d-a72e1ead7a58', '8ea8588c-617f-4445-a0db-519a8134f0a2', 3, 'Encuentra una memoria USB en el estacionamiento. ¿Qué hace?', '["La usa para sus archivos","La formatea en su computadora","La conecta para identificar al dueño","No la conecta y la entrega al área de tecnología o seguridad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('169ad6e7-1c36-4bda-af3d-a72e1ead7a58', 3, 'Las memorias abandonadas pueden contener malware diseñado para infectar al conectarlas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d136acc5-1692-4dae-a8a1-8eda65c35706', '8ea8588c-617f-4445-a0db-519a8134f0a2', 4, 'Pierde su teléfono con correo corporativo. ¿Cuándo lo reporta?', '["Solo si aparece","De inmediato","No es necesario si tenía PIN","Al final de la semana"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d136acc5-1692-4dae-a8a1-8eda65c35706', 1, 'Reportar de inmediato permite bloquear accesos antes de que se aprovechen.');
insert into public.course_modules (id, course_id, position, title, summary) values ('9c974072-92af-456d-a39f-e939efe210fd', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', 5, 'Responsabilidad del funcionario y reporte', 'Cada funcionario cumple las políticas de seguridad de la empresa, protege la información que maneja y reporta de inmediato cualquier situación sospechosa, sin intentar investigar por su cuenta y sin temor a represalias por errores reportados de buena fe.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('2f16edab-a74b-492b-ad7a-aadcec60ee98', '9c974072-92af-456d-a39f-e939efe210fd', 1, 'Mis responsabilidades y cómo reportar', '## Responsabilidades básicas

- Conocer y cumplir las **políticas de seguridad** y de uso aceptable de la empresa.
- Usar los recursos tecnológicos para fines laborales y de forma autorizada.
- Proteger credenciales, dispositivos e información.
- Acceder solo a la información necesaria para su trabajo.
- **Reportar** incidentes y situaciones sospechosas.

## ¿Qué reportar?

- Correos, mensajes o llamadas sospechosas.
- Haber hecho clic en un enlace o abierto un adjunto dudoso.
- Haber ingresado su contraseña en un sitio sospechoso.
- Comportamiento extraño del equipo (lentitud repentina, ventanas inesperadas, archivos con extensiones extrañas).
- Pérdida o robo de dispositivos.
- Información enviada a un destinatario equivocado.

## ¿Cómo reportar?

1. **Use el canal oficial** definido por su empresa (correo de seguridad, mesa de ayuda, botón de reporte, teléfono).
2. Describa **qué pasó, cuándo y qué hizo**.
3. **No reenvíe** el mensaje sospechoso a compañeros ni intente investigarlo por su cuenta.
4. Si el equipo parece infectado, **desconéctelo de la red** (cable o Wi-Fi) si así lo indica el procedimiento, pero no lo apague sin instrucciones.

## Una cultura sin culpas

Equivocarse le puede pasar a cualquiera. **Lo grave es ocultarlo.** Un reporte rápido permite contener el daño. Las empresas con buena cultura de seguridad agradecen y valoran los reportes hechos de buena fe.', null, 'Un analista de compras se da cuenta de que ingresó su usuario y contraseña en una página que imitaba al correo corporativo. Siente vergüenza y decide cambiar la contraseña sin avisar a nadie. ¿Es suficiente? ¿Qué riesgos persisten y qué debería hacer?', 'Averigüe cuál es el canal oficial de reporte de incidentes de seguridad en su empresa y guárdelo en sus contactos.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('a39da0d7-0ec8-47e2-abfe-96d2a676b88b', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', '9c974072-92af-456d-a39f-e939efe210fd', 'module', 'Evaluación: Responsabilidad del funcionario y reporte');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ffc02bef-ab70-4f41-a3d0-e568c19b122a', 'a39da0d7-0ec8-47e2-abfe-96d2a676b88b', 1, 'Hizo clic en un enlace sospechoso. ¿Qué es lo más adecuado?', '["Reportarlo de inmediato por el canal oficial","Reenviarlo a compañeros para que opinen","Borrar el correo y olvidarlo","No decir nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ffc02bef-ab70-4f41-a3d0-e568c19b122a', 0, 'El reporte inmediato permite al área responsable evaluar y contener posibles daños.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8969ddbe-aa13-4c7c-a8b7-06ebc0497a27', 'a39da0d7-0ec8-47e2-abfe-96d2a676b88b', 2, '¿Qué información conviene incluir al reportar?', '["Su opinión sobre el atacante","Solo su nombre","Nada, solo llamar","Qué pasó, cuándo y qué acciones realizó"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8969ddbe-aa13-4c7c-a8b7-06ebc0497a27', 3, 'Estos datos permiten evaluar el alcance y responder rápido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6a2a73f3-d617-4822-aa2c-c0fc8999d8d2', 'a39da0d7-0ec8-47e2-abfe-96d2a676b88b', 3, '¿Por qué una cultura sin culpas favorece la seguridad?', '["Porque evita usar antivirus","Porque elimina las políticas","Porque no hace falta capacitar","Porque las personas reportan rápido sus errores y se contiene el daño"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6a2a73f3-d617-4822-aa2c-c0fc8999d8d2', 3, 'El temor a represalias provoca ocultamiento, lo que agrava los incidentes.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fca1c3bb-7159-4b4d-aaa1-6a05e90b012c', 'a39da0d7-0ec8-47e2-abfe-96d2a676b88b', 4, '¿Qué debe evitar al recibir un mensaje sospechoso?', '["Verificar con el remitente por otro medio","Reportarlo","Reenviarlo a compañeros","Consultar el canal oficial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fca1c3bb-7159-4b4d-aaa1-6a05e90b012c', 2, 'Reenviar el mensaje aumenta el riesgo de que alguien caiga en el engaño.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('0cae5219-322d-47fb-a888-40c0ee7948fd', 'cd6a28d1-f6f5-4db4-aa12-758fa9506599', 'final', 'Evaluación final: Ciberseguridad para todos los funcionarios', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('d41e2f1d-a04f-427d-a9c9-e6a6d372f1bd', '0cae5219-322d-47fb-a888-40c0ee7948fd', 1, 'La disponibilidad de la información significa que:', '["Está cifrada","Solo la ven personas autorizadas","Es exacta y completa","Está accesible cuando se necesita"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d41e2f1d-a04f-427d-a9c9-e6a6d372f1bd', 3, 'Disponibilidad es poder acceder a la información y los sistemas cuando se requieren.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('eb114315-cae4-412e-a603-4e0ba7e6f299', '0cae5219-322d-47fb-a888-40c0ee7948fd', 2, '¿Cuál es la mejor práctica para contraseñas?', '["Anotarlas en el monitor","Contraseñas largas y únicas guardadas en un gestor aprobado","Usar la fecha de nacimiento","Una contraseña corta para todo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('eb114315-cae4-412e-a603-4e0ba7e6f299', 1, 'Longitud, unicidad y un gestor de contraseñas son la combinación recomendada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('93a3f0b6-b9e3-44cf-a89c-85785cf09167', '0cae5219-322d-47fb-a888-40c0ee7948fd', 3, '¿Qué protege la autenticación multifactor?', '["Acelera el inicio de sesión","Reemplaza el antivirus","Evita que el equipo se infecte","Impide el acceso aunque la contraseña se filtre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('93a3f0b6-b9e3-44cf-a89c-85785cf09167', 3, 'El segundo factor bloquea el acceso de quien solo conoce la contraseña.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('968776d7-bf69-44c4-abb3-7694a781a582', '0cae5219-322d-47fb-a888-40c0ee7948fd', 4, '¿Cuál de estos métodos de MFA es el más resistente al phishing?', '["Correo de confirmación","Llave de seguridad física o passkey","Código por SMS","Pregunta secreta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('968776d7-bf69-44c4-abb3-7694a781a582', 1, 'Las llaves físicas y passkeys verifican el sitio legítimo y resisten el phishing.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('748a221b-9951-4adf-a4c1-d0978cdbb4fb', '0cae5219-322d-47fb-a888-40c0ee7948fd', 5, 'Un mensaje de su ''gerente'' pide una transferencia urgente y que no lo llame. ¿Qué hace?', '["Lo ignora sin reportar","Transfiere para no demorar","Responde pidiendo más datos por el mismo chat","Verifica por un canal conocido y sigue el procedimiento de pagos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('748a221b-9951-4adf-a4c1-d0978cdbb4fb', 3, 'La verificación por un canal independiente es clave ante solicitudes inusuales de dinero.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c90e61e5-a704-453b-ab57-d8d4b02b7e53', '0cae5219-322d-47fb-a888-40c0ee7948fd', 6, '¿Qué es el phishing?', '["Una red privada","Un engaño que suplanta a una entidad confiable para obtener datos o acciones","Una copia de seguridad","Un antivirus"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c90e61e5-a704-453b-ab57-d8d4b02b7e53', 1, 'El phishing busca que la víctima entregue datos, haga clic o ejecute acciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('72284829-cb1d-4b9e-a1a7-c9cbb32e347b', '0cae5219-322d-47fb-a888-40c0ee7948fd', 7, '¿Dónde debe guardar la información laboral?', '["En una memoria USB personal","Solo en el escritorio de su computadora","En las ubicaciones corporativas definidas, que tienen copias de seguridad","En su correo personal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('72284829-cb1d-4b9e-a1a7-c9cbb32e347b', 2, 'Las ubicaciones corporativas aplican controles y respaldos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('51391007-495d-4ded-a39b-5c17d5bea7a0', '0cae5219-322d-47fb-a888-40c0ee7948fd', 8, 'Su computadora muestra archivos con extensiones extrañas y un mensaje de rescate. ¿Qué hace primero?', '["Paga el rescate","Intenta descifrar los archivos por su cuenta","Sigue el procedimiento: desconecta de la red si así se indica y reporta de inmediato","Apaga y se va a su casa sin avisar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('51391007-495d-4ded-a39b-5c17d5bea7a0', 2, 'La contención rápida y el reporte inmediato limitan la propagación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('23f1a340-a722-4ca5-a6d2-c0b856da9d51', '0cae5219-322d-47fb-a888-40c0ee7948fd', 9, '¿Qué hacer con un programa ''crackeado'' que un amigo le recomienda?', '["Desactivar el antivirus para instalarlo","Instalarlo si es gratis","No instalarlo: puede contener malware y violar licencias","Instalarlo solo en la computadora laboral"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('23f1a340-a722-4ca5-a6d2-c0b856da9d51', 2, 'Los programas piratas son una vía frecuente de infección.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('90810628-10aa-47a2-af27-46c8f3c81f29', '0cae5219-322d-47fb-a888-40c0ee7948fd', 10, '¿Cuándo debe cambiar inmediatamente una contraseña?', '["Cuando sospecha que fue expuesta","Nunca","Solo cuando la olvida","Cada vez que inicia sesión"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('90810628-10aa-47a2-af27-46c8f3c81f29', 0, 'Ante sospecha de exposición, el cambio inmediato reduce el riesgo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('30ef8401-9435-4254-a1af-74ad08f9f249', '0cae5219-322d-47fb-a888-40c0ee7948fd', 11, '¿Qué hacer si recibe notificaciones de acceso que no solicitó?', '["Aprobarlas","Ignorarlas","Desinstalar la aplicación","Rechazarlas, cambiar la contraseña y reportar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('30ef8401-9435-4254-a1af-74ad08f9f249', 3, 'Indican que alguien intenta acceder con su contraseña.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ded5f880-a517-444a-a002-22de9b5ec187', '0cae5219-322d-47fb-a888-40c0ee7948fd', 12, 'Envió por error una planilla con datos de clientes a un destinatario externo. ¿Qué hace?', '["Esperar a ver si el destinatario responde","Borrar el correo enviado","Reportarlo de inmediato por el canal oficial","Nada, ya no se puede deshacer"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ded5f880-a517-444a-a002-22de9b5ec187', 2, 'Un reporte rápido permite tomar medidas para limitar el impacto.');

-- CS-002 · Prevención de phishing e ingeniería social (v1.0.0)
delete from public.courses where id = 'a44ff71b-66fd-4280-adac-1975f783e500';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('a44ff71b-66fd-4280-adac-1975f783e500', null, 'CS-002', 'Prevención de phishing e ingeniería social', (select id from public.course_categories where code = 'CS'), 'Curso práctico para reconocer y frenar los engaños más utilizados contra empresas: correos fraudulentos, suplantación de identidad, enlaces maliciosos, fraudes por WhatsApp y técnicas de manipulación psicológica. Incluye un método de análisis de mensajes y el procedimiento de reporte.', 'Todos los funcionarios, con especial énfasis en áreas administrativas, finanzas, compras, ventas, atención al cliente y recepción.', 'basico', 150, array['Explicar cómo funciona la ingeniería social y qué emociones explota.','Analizar un correo electrónico e identificar señales de phishing en el remitente, el contenido, los enlaces y los adjuntos.','Reconocer fraudes por WhatsApp, SMS y llamadas telefónicas.','Verificar solicitudes sensibles mediante un canal independiente.','Reportar intentos de engaño de forma rápida y completa.']::text[], array['Recomendado: CS-001 Ciberseguridad para todos los funcionarios.']::text[], array['Detección de engaños digitales','Verificación de solicitudes','Reporte oportuno de incidentes']::text[], 70, 12, false, null, '{"references":[{"title":"Avoiding Social Engineering and Phishing Attacks","publisher":"Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)","url":"https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks"},{"title":"Phishing Activity Trends Reports","publisher":"Anti-Phishing Working Group (APWG)","url":"https://apwg.org/trendsreports/"},{"title":"Protege tu empresa — guías y recursos de ciberseguridad","publisher":"Instituto Nacional de Ciberseguridad (INCIBE, España)","url":"https://www.incibe.es/empresas"}],"resources":[{"title":"Tarjeta de bolsillo: 4 pasos para analizar un correo","description":"Remitente, contenido, enlaces y adjuntos en una página imprimible."},{"title":"Guía de verificación por canal independiente","description":"Plantilla para registrar contactos oficiales de proveedores, bancos y jefaturas."},{"title":"Simulación de phishing (guía para el administrador)","description":"Recomendaciones éticas para campañas internas de concienciación con aviso a la dirección."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('5e4bb9ac-c871-4351-a3b2-b652105edf42', 'a44ff71b-66fd-4280-adac-1975f783e500', 1, 'Ingeniería social: el arte de manipular', 'La ingeniería social manipula a las personas para que entreguen información, dinero o accesos. Explota la autoridad, la urgencia, el miedo, la curiosidad y la confianza. Reconocer el disparador emocional es el primer paso para detener el engaño.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('fb3dba1a-6798-4b8d-a331-10e16fc044c5', '5e4bb9ac-c871-4351-a3b2-b652105edf42', 1, 'Cómo piensa un estafador', '## ¿Qué es la ingeniería social?

Es el conjunto de técnicas para **manipular a una persona** de modo que realice una acción que la perjudica a ella o a su organización: revelar una contraseña, abrir un archivo, transferir dinero o dar acceso a un lugar.

## Las etapas de un ataque

1. **Investigación:** el atacante busca información pública. Sitio web de la empresa, redes sociales, perfiles profesionales, organigramas, nombres de proveedores, noticias.
2. **Contacto:** elige el canal y el pretexto (correo, llamada, WhatsApp, visita presencial).
3. **Manipulación:** crea una situación creíble y presiona para que la víctima actúe rápido.
4. **Explotación:** obtiene lo que buscaba y desaparece o profundiza el ataque.

## Disparadores psicológicos más usados

| Disparador | Ejemplo de frase |
|---|---|
| Autoridad | "Le escribo de parte del gerente general" |
| Urgencia | "Tiene que resolverse antes de las 12" |
| Miedo | "Su cuenta será suspendida" |
| Curiosidad | "Mire las fotos del evento de la empresa" |
| Codicia u oportunidad | "Ganó un premio, complete sus datos" |
| Ayuda o empatía | "Soy nuevo y no tengo acceso, ¿me pasa su usuario?" |
| Confidencialidad | "Esto es reservado, no lo comente con nadie" |

> Regla práctica: **cuanto más presión siente para actuar de inmediato, más motivos tiene para detenerse y verificar.**

## Información que usted publica

Cargo, nombre del jefe, viajes, cumpleaños o fotos del puesto de trabajo ayudan al atacante a construir un engaño creíble. Revise la privacidad de sus redes y evite publicar información interna de la empresa.', 'Un atacante consultó el perfil profesional de una analista de compras y descubrió el nombre de su jefe y de un proveedor frecuente. Con esos datos redactó un correo convincente que pedía actualizar la cuenta bancaria del proveedor. La analista sospechó porque el pedido insistía en no llamar por teléfono, y lo reportó.', null, 'Busque su propio nombre y el de su empresa en Internet y en redes sociales. Anote qué información podría usar un estafador para hacerse pasar por usted o por un colega.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('47fd4922-70e6-446b-aaa0-bbd15a0e0030', 'a44ff71b-66fd-4280-adac-1975f783e500', '5e4bb9ac-c871-4351-a3b2-b652105edf42', 'module', 'Evaluación: Ingeniería social: el arte de manipular');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bc8f28ca-43fc-4153-a8b6-54548f651797', '47fd4922-70e6-446b-aaa0-bbd15a0e0030', 1, '¿Qué busca principalmente la ingeniería social?', '["Manipular a una persona para que realice una acción perjudicial","Mejorar la velocidad de Internet","Reparar sistemas","Crear contraseñas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bc8f28ca-43fc-4153-a8b6-54548f651797', 0, 'La ingeniería social ataca a las personas, no a la tecnología, para obtener información, dinero o accesos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2706488c-2a7b-4afc-a4f0-c2fb87f191df', '47fd4922-70e6-446b-aaa0-bbd15a0e0030', 2, '"Esto es reservado, no lo comente con nadie" es un ejemplo de qué disparador?', '["Curiosidad","Empatía","Confidencialidad","Codicia"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2706488c-2a7b-4afc-a4f0-c2fb87f191df', 2, 'Pedir secreto aísla a la víctima y evita que consulte con alguien que detecte el engaño.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5da45695-bba8-43f9-a419-ecbd16168f40', '47fd4922-70e6-446b-aaa0-bbd15a0e0030', 3, '¿Qué hace el atacante en la etapa de investigación?', '["Recopila información pública sobre la víctima y la empresa","Borra evidencias","Cobra el rescate","Envía el virus"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5da45695-bba8-43f9-a419-ecbd16168f40', 0, 'Con información pública construye pretextos creíbles y personalizados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4610ab0e-b405-47cc-a732-97ee42c60b39', '47fd4922-70e6-446b-aaa0-bbd15a0e0030', 4, 'Ante un mensaje que exige actuar de inmediato, lo recomendable es:', '["Reenviarlo a todos","Responder pidiendo más plazo por el mismo medio","Detenerse y verificar por otro canal","Actuar rápido para no causar problemas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4610ab0e-b405-47cc-a732-97ee42c60b39', 2, 'La urgencia es una táctica de presión; verificar por un canal independiente rompe el engaño.');
insert into public.course_modules (id, course_id, position, title, summary) values ('5263c700-b80c-40b9-a240-05f908f39126', 'a44ff71b-66fd-4280-adac-1975f783e500', 2, 'Correos fraudulentos y suplantación de identidad', 'Un correo de phishing se analiza en cuatro partes: remitente, contenido, enlaces y adjuntos. La suplantación usa dominios parecidos, nombres visibles falsos o cuentas legítimas comprometidas, por lo que ninguna señal aislada garantiza que un mensaje sea seguro.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('abbc8d63-2891-46cd-a09c-a53018ff1254', '5263c700-b80c-40b9-a240-05f908f39126', 1, 'Método de análisis de un correo', '## 1. Remitente

- El **nombre visible** se puede escribir libremente: "Banco Nacional" puede ocultar una dirección cualquiera. Revise la **dirección completa**.
- Compare el **dominio** (lo que sigue a la @) con el real: `proveedor.com.py` frente a `proveedor-pagos.com` o `pr0veedor.com`.
- Atención a cuentas gratuitas (por ejemplo, de servicios de correo públicos) que dicen representar a una empresa.
- Un correo puede venir de una **cuenta legítima comprometida**: si el pedido es inusual, sospeche aunque el remitente sea conocido.

## 2. Contenido

- Saludo genérico ("Estimado cliente") cuando el remitente debería conocerlo.
- Presión, amenazas o premios.
- Solicitudes de **contraseñas, códigos, datos de tarjeta o cambios bancarios**.
- Pedidos para saltarse procedimientos ("no use el sistema", "no llame").
- Errores de redacción o formato. Ojo: muchos fraudes actuales están **muy bien escritos**, a veces con ayuda de IA.

## 3. Enlaces

- **Antes de hacer clic, pase el puntero** sobre el enlace (en el teléfono, mantenga presionado) y lea la dirección real.
- Lea el dominio **de derecha a izquierda** a partir de la primera barra: en `https://banco.com.seguridad-login.net/acceso` el dominio real es `seguridad-login.net`, no el banco.
- Desconfíe de acortadores de enlaces y de códigos QR en correos no esperados.
- El candado (HTTPS) **no garantiza** que el sitio sea legítimo: solo indica que la conexión está cifrada.

## 4. Adjuntos

- Archivos inesperados, aunque parezcan facturas o comprobantes.
- Extensiones peligrosas: ejecutables, scripts, archivos comprimidos con contraseña, documentos que piden "habilitar contenido" o macros.
- Archivos HTML que abren un formulario de inicio de sesión.

## Variantes dirigidas

- **Spear phishing:** dirigido a una persona concreta con datos reales.
- **Whaling:** dirigido a gerentes y directores.
- **Suplantación de marcas:** bancos, servicios de paquetería, organismos tributarios, proveedores de software.', 'Un asistente contable recibió un correo de "Facturación" con un PDF adjunto. Al pasar el puntero sobre el botón "Ver factura" observó que la dirección llevaba a un dominio desconocido terminado en .top. No hizo clic y lo reportó: el área de tecnología bloqueó el dominio para toda la empresa.', 'Analice este mensaje: remitente "Soporte TI <soporte@empresa-it-helpdesk.com>"; asunto "URGENTE: su buzón superó el límite"; texto: "Valide su cuenta en las próximas 2 horas o perderá sus correos"; botón "Validar ahora". Aplique el método de cuatro partes e indique al menos cinco señales de alerta.', 'Practique con tres correos legítimos de su bandeja: pase el puntero sobre cada enlace y escriba el dominio real al que apunta.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('4bcd9782-7b7a-46ae-ae47-21956c89f0fd', 'a44ff71b-66fd-4280-adac-1975f783e500', '5263c700-b80c-40b9-a240-05f908f39126', 'module', 'Evaluación: Correos fraudulentos y suplantación de identidad');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9f967b95-80cb-4a53-a40c-573741de716b', '4bcd9782-7b7a-46ae-ae47-21956c89f0fd', 1, 'En la dirección https://empresa.com.verificar-cuenta.net/login, ¿cuál es el dominio real?', '["empresa.com","login","verificar-cuenta.net","https"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9f967b95-80cb-4a53-a40c-573741de716b', 2, 'El dominio real es lo que aparece inmediatamente antes de la primera barra, leído de derecha a izquierda.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a3d1451d-f129-47e8-a2bc-f8590bba3f19', '4bcd9782-7b7a-46ae-ae47-21956c89f0fd', 2, '¿El candado HTTPS garantiza que un sitio es legítimo?', '["Solo en sitios de bancos","Sí, siempre","No, solo indica que la conexión está cifrada","Solo en teléfonos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a3d1451d-f129-47e8-a2bc-f8590bba3f19', 2, 'Los sitios fraudulentos también pueden tener HTTPS.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d9cad6fd-5c82-4cd5-aae1-a2cf0fc81ffd', '4bcd9782-7b7a-46ae-ae47-21956c89f0fd', 3, 'Un proveedor conocido le pide por correo cambiar su cuenta bancaria. ¿Qué hace?', '["Verifica por un canal independiente antes de cualquier cambio","Lo cambia, el remitente es conocido","Responde el correo pidiendo confirmación","Lo ignora sin avisar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d9cad6fd-5c82-4cd5-aae1-a2cf0fc81ffd', 0, 'Las cuentas legítimas pueden estar comprometidas; la verificación debe hacerse por un canal conocido, no respondiendo al mismo correo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fc12ce1f-617c-4a25-a9e3-08a0f1ef493a', '4bcd9782-7b7a-46ae-ae47-21956c89f0fd', 4, '¿Qué es el spear phishing?', '["Un engaño dirigido a una persona concreta con datos reales","Un filtro de correo","Un correo masivo genérico","Un antivirus"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fc12ce1f-617c-4a25-a9e3-08a0f1ef493a', 0, 'Usa información de la víctima para aumentar la credibilidad.');
insert into public.course_modules (id, course_id, position, title, summary) values ('ca7d9f37-9f4a-4a56-acc0-476c849391e1', 'a44ff71b-66fd-4280-adac-1975f783e500', 3, 'Fraudes por WhatsApp, SMS y teléfono', 'Los delincuentes usan mensajería y llamadas porque generan inmediatez y confianza. Las modalidades más frecuentes son la suplantación de jefes o familiares con número nuevo, el robo de cuentas mediante códigos de verificación, los SMS con enlaces y las falsas llamadas de soporte o del banco.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('2f026ae6-7259-447b-ae63-b2da1ecf7869', 'ca7d9f37-9f4a-4a56-acc0-476c849391e1', 1, 'Engaños por mensajería y llamadas', '## Modalidades frecuentes

### "Cambié de número"
Un mensaje desde un número desconocido con la foto y el nombre de un jefe, colega o familiar: "Este es mi nuevo número, agéndalo". Luego llega un pedido de dinero, de una transferencia urgente o de datos.

### Robo de cuenta de WhatsApp
El delincuente intenta registrar **su número** en otro teléfono y le pide, con un pretexto (premio, encuesta, error de envío), el **código de verificación** que usted recibe por SMS. Si lo entrega, pierde el control de la cuenta y el atacante escribe a sus contactos haciéndose pasar por usted.

**Protección:** active la **verificación en dos pasos** de WhatsApp (PIN propio) y nunca comparta códigos.

### SMS fraudulentos (smishing)
Paquetes retenidos, multas, premios o bloqueos de tarjeta con un enlace. Los organismos y bancos no suelen pedir datos sensibles por SMS con enlaces.

### Llamadas (vishing)
- Falso soporte técnico que pide instalar un programa de acceso remoto.
- Falso banco que pide confirmar códigos o claves "para cancelar una compra".
- Falso proveedor o cliente que solicita datos internos.

Los delincuentes pueden **falsificar el número** que aparece en pantalla.

## Regla de oro: verificar por un canal independiente

1. **No use** el número, enlace o contacto que le proporciona el mensaje.
2. Llame al número **que ya tenía registrado** o al oficial publicado por la organización.
3. Ante pedidos de dinero o datos de un jefe o colega, **confirme por otro medio** (llamada a su número conocido, en persona).
4. Si es un engaño, **repórtelo** y avise al contacto suplantado.

## Recepción y atención al público

Quien atiende llamadas debe verificar la identidad antes de dar información de funcionarios, clientes u horarios. No confirme datos personales por teléfono a desconocidos.', 'Una encargada de tesorería recibió un WhatsApp con la foto del director financiero: "Estoy sin batería, este es mi número provisorio, necesito que pagues hoy esta factura". Llamó al número habitual del director, que estaba en una reunión y no sabía nada del pedido.', 'Un vendedor recibe una llamada: "Le hablamos del banco, detectamos una compra sospechosa. Le enviaremos un código por SMS para anularla, díganoslo". El número que aparece coincide con el del banco. ¿Qué está ocurriendo realmente y cuál es la respuesta correcta?', 'Active la verificación en dos pasos en su WhatsApp (Ajustes → Cuenta → Verificación en dos pasos) y revise quién puede ver su foto de perfil.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('88b9c0c1-6dec-425c-a082-a873e76b7937', 'a44ff71b-66fd-4280-adac-1975f783e500', 'ca7d9f37-9f4a-4a56-acc0-476c849391e1', 'module', 'Evaluación: Fraudes por WhatsApp, SMS y teléfono');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c61ee57a-b0a1-4d23-acd0-b4882708529b', '88b9c0c1-6dec-425c-a082-a873e76b7937', 1, 'Alguien le pide por WhatsApp el código de seis dígitos que le llegó por SMS. ¿Qué intenta?', '["Enviarle un premio","Actualizar la aplicación","Tomar el control de su cuenta","Verificar su identidad para el banco"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c61ee57a-b0a1-4d23-acd0-b4882708529b', 2, 'Ese código permite registrar su cuenta en otro teléfono.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('70f5204c-6147-4005-a904-25f2d4bc6b91', '88b9c0c1-6dec-425c-a082-a873e76b7937', 2, '¿El número que aparece en una llamada garantiza quién llama?', '["Solo si es del extranjero","No, puede ser falsificado","Solo si es un número fijo","Sí"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('70f5204c-6147-4005-a904-25f2d4bc6b91', 1, 'La suplantación del identificador de llamada es una técnica conocida.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8dd0d032-91ba-4688-ad3d-ccb01dda6a20', '88b9c0c1-6dec-425c-a082-a873e76b7937', 3, 'Un jefe le escribe desde un número nuevo pidiendo una transferencia. ¿Qué hace?', '["Pide la transferencia a un compañero","Responde al mismo número pidiendo confirmación","Confirma llamando a su número conocido o en persona","Transfiere"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8dd0d032-91ba-4688-ad3d-ccb01dda6a20', 2, 'Verificar por un canal independiente rompe la suplantación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e675022d-353c-4d65-acd4-caad444922f2', '88b9c0c1-6dec-425c-a082-a873e76b7937', 4, '¿Qué protección conviene activar en WhatsApp?', '["Ubicación en tiempo real","Verificación en dos pasos","Descarga automática de archivos","Fondo de pantalla oscuro"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e675022d-353c-4d65-acd4-caad444922f2', 1, 'El PIN de verificación en dos pasos impide registrar su cuenta solo con el código SMS.');
insert into public.course_modules (id, course_id, position, title, summary) values ('8ec2b9d0-66c1-4b12-ac5b-3cd799c95790', 'a44ff71b-66fd-4280-adac-1975f783e500', 4, 'Cómo responder y reportar', 'Ante un mensaje sospechoso: no interactuar, verificar, reportar por el canal oficial y eliminar según el procedimiento. Si ya hizo clic, entregó datos o abrió un adjunto, lo importante es reportarlo de inmediato y cambiar contraseñas siguiendo las indicaciones del área responsable.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ccf91521-0ec2-4a70-a8da-0b10fe431bde', '8ec2b9d0-66c1-4b12-ac5b-3cd799c95790', 1, 'Protocolo de respuesta', '## Si recibe un mensaje sospechoso

1. **No haga clic**, no descargue, no responda y no llame a los números del mensaje.
2. **Verifique** por un canal independiente si existe alguna duda razonable.
3. **Reporte** por el canal oficial de su empresa (botón de reporte de phishing, correo de seguridad o mesa de ayuda).
4. **Elimine** el mensaje solo después de reportarlo, si así lo indica el procedimiento.
5. **No lo reenvíe** a compañeros "para que vean".

## Si ya interactuó

| Situación | Qué hacer de inmediato |
|---|---|
| Hizo clic en un enlace | Cierre la página y reporte |
| Ingresó usuario y contraseña | Reporte y cambie la contraseña desde el sitio oficial; revise que MFA esté activo |
| Abrió un adjunto o instaló algo | Reporte y siga las indicaciones (puede pedirse desconectar el equipo de la red) |
| Entregó un código de verificación | Reporte; intente recuperar la cuenta por los canales oficiales |
| Realizó un pago | Avise **de inmediato** a su jefe, a tesorería y al banco: las primeras horas son clave para intentar detener la transferencia |

## Qué información incluir en el reporte

- Medio (correo, WhatsApp, llamada, SMS) y fecha y hora.
- Remitente o número.
- Qué se solicitaba.
- Qué acciones realizó usted, si alguna.
- Si es correo, el mensaje adjunto como archivo o usando el botón de reporte, para conservar los encabezados técnicos.

## Por qué reportar importa

Un solo reporte permite bloquear el remitente o el sitio para toda la organización y alertar a otras personas que recibieron el mismo mensaje. **Reportar no es exagerar:** es la forma más eficaz de proteger a sus compañeros.', 'En una cooperativa, una cajera reportó un SMS sospechoso de "actualización de datos". En diez minutos el área de seguridad confirmó que 60 funcionarios lo habían recibido, bloqueó el enlace y envió una alerta general. Nadie entregó sus datos.', 'Un supervisor de logística abrió un archivo "Orden de compra.zip" y ahora su computadora está lenta y muestra ventanas extrañas. Tiene una reunión en cinco minutos. Ordene las acciones que debería realizar y explique por qué no conviene esperar a después de la reunión.', 'Identifique el canal oficial de reporte de su empresa y, si existe, ubique el botón de reporte de phishing en su correo.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('e98335b5-39b7-450c-afe6-bf734c91e26d', 'a44ff71b-66fd-4280-adac-1975f783e500', '8ec2b9d0-66c1-4b12-ac5b-3cd799c95790', 'module', 'Evaluación: Cómo responder y reportar');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c1e90b05-a20a-46df-ae4d-2483d7b182b1', 'e98335b5-39b7-450c-afe6-bf734c91e26d', 1, '¿Por qué no conviene reenviar un correo sospechoso a sus compañeros?', '["Porque aumenta la posibilidad de que alguien caiga en el engaño","No hay problema en hacerlo","Porque está prohibido por ley","Porque ocupa espacio"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c1e90b05-a20a-46df-ae4d-2483d7b182b1', 0, 'Se debe reportar por el canal oficial, no difundir el mensaje.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5e9bf979-2433-488f-ab1d-799d7502580c', 'e98335b5-39b7-450c-afe6-bf734c91e26d', 2, 'Ingresó su contraseña en un sitio falso. ¿Qué hace?', '["Cambiarla en el mismo sitio falso","Esperar a ver si pasa algo","Reportar y cambiar la contraseña desde el sitio oficial","Borrar el historial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5e9bf979-2433-488f-ab1d-799d7502580c', 2, 'Reportar permite revisar accesos; el cambio debe hacerse desde el sitio legítimo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b7f464a4-0c1b-42da-aacd-af115ce424f6', 'e98335b5-39b7-450c-afe6-bf734c91e26d', 3, 'Si realizó un pago a un estafador, ¿cuándo debe avisar?', '["Al final del mes","Solo si la empresa lo nota","De inmediato, a su jefe, tesorería y al banco","Nunca"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b7f464a4-0c1b-42da-aacd-af115ce424f6', 2, 'La rapidez aumenta la posibilidad de detener o recuperar la transferencia.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 'a44ff71b-66fd-4280-adac-1975f783e500', 'final', 'Evaluación final: Prevención de phishing e ingeniería social', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('b849c065-8649-4dd3-aefd-9015d4438390', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 1, '¿Qué disparador usa "su cuenta será suspendida hoy"?', '["Codicia","Miedo y urgencia","Empatía","Curiosidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b849c065-8649-4dd3-aefd-9015d4438390', 1, 'Combina amenaza y plazo corto para evitar que la víctima piense.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ce99da8d-6422-413c-a927-25d5efda5bfc', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 2, '¿Cuál es la mejor forma de verificar una solicitud sospechosa?', '["Responder el mismo mensaje","Usar un canal independiente y conocido","Llamar al número del mensaje","Preguntar en un grupo de WhatsApp"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ce99da8d-6422-413c-a927-25d5efda5bfc', 1, 'Los datos de contacto del mensaje pueden estar controlados por el atacante.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f949b3e8-7568-4ce7-a906-5a05b66c5cc6', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 3, 'El nombre visible de un correo dice "Banco Nacional". ¿Es suficiente para confiar?', '["Sí","Sí, si llega en horario laboral","No, hay que revisar la dirección completa y el contexto","Sí, si tiene logo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f949b3e8-7568-4ce7-a906-5a05b66c5cc6', 2, 'El nombre visible puede escribirse libremente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('354731aa-68d5-475e-af26-6d4cafc634e6', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 4, '¿Qué debe hacer antes de hacer clic en un enlace?', '["Desactivar el antivirus","Reenviarlo","Revisar la dirección real pasando el puntero o manteniendo presionado","Nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('354731aa-68d5-475e-af26-6d4cafc634e6', 2, 'Ver la dirección real permite detectar dominios falsos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('82e18d0c-55a2-4700-a316-7c73946f44d3', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 5, 'Un documento recibido le pide "habilitar contenido". ¿Qué indica?', '["Que el equipo está actualizado","Que es una factura","Que es seguro","Una señal de posible archivo malicioso"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('82e18d0c-55a2-4700-a316-7c73946f44d3', 3, 'Habilitar macros es una vía frecuente de infección.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('03e02e5e-f850-4744-aeab-4cf448e0aa57', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 6, '¿Qué es el vishing?', '["Engaño por SMS","Engaño por llamada telefónica","Un antivirus","Engaño por correo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('03e02e5e-f850-4744-aeab-4cf448e0aa57', 1, 'Vishing es phishing por voz.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('898d34f5-0a01-4764-a35c-ea2c3f7cd321', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 7, 'Un falso técnico le pide instalar un programa para "reparar" su equipo. ¿Qué hace?', '["Lo instala","No lo instala y reporta; contacta a soporte por el canal oficial","Apaga el equipo sin avisar","Le da su contraseña en lugar de instalar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('898d34f5-0a01-4764-a35c-ea2c3f7cd321', 1, 'Los programas de acceso remoto dan control total al atacante.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5b147591-9cf9-451a-ab9e-939590e3f5d9', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 8, '¿Por qué un correo de un remitente conocido puede ser fraudulento?', '["Porque los correos conocidos siempre son spam","No puede serlo","Porque el servidor falla","Porque su cuenta puede haber sido comprometida"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5b147591-9cf9-451a-ab9e-939590e3f5d9', 3, 'Por eso los pedidos inusuales se verifican aunque el remitente sea real.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('af119fc1-437b-4c37-afbe-e77a6c44ba87', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 9, '¿Qué información conviene incluir al reportar un intento de fraude?', '["Nada, basta con borrarlo","Medio, fecha, remitente, lo solicitado y las acciones que realizó","Solo su opinión","Solo el asunto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('af119fc1-437b-4c37-afbe-e77a6c44ba87', 1, 'Estos datos permiten evaluar y contener el incidente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4780efea-ae4a-4f65-a74c-52c010766772', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 10, '¿Qué protege la verificación en dos pasos de WhatsApp?', '["Las fotos del teléfono","El registro de su cuenta en otro teléfono","La batería","El fondo de pantalla"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4780efea-ae4a-4f65-a74c-52c010766772', 1, 'Exige un PIN propio además del código SMS.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aec262b5-e1e1-4e04-ae42-c2984ccd8da6', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 11, 'Un mensaje pide no comentar con nadie una transferencia "confidencial". Esto es:', '["Un procedimiento normal","Una señal de alerta de ingeniería social","Una política de calidad","Una práctica de seguridad recomendada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aec262b5-e1e1-4e04-ae42-c2984ccd8da6', 1, 'Aislar a la víctima impide que alguien detecte el engaño.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('366d728a-dbb6-4e3f-a61e-05186ec0daf1', '76c9ece1-efbf-46e1-ae44-abcb843dfaa2', 12, '¿Qué indica que muchos fraudes actuales estén bien redactados?', '["Que la ortografía no sirve como única señal de alerta","Que vienen de bancos","Que no hay que reportarlos","Que son legítimos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('366d728a-dbb6-4e3f-a61e-05186ec0daf1', 0, 'Hay que analizar remitente, enlaces, adjuntos y pedido, no solo la redacción.');

-- CS-003 · Protección de datos y confidencialidad (v1.0.0)
delete from public.courses where id = 'f26920f6-9787-43a5-a5a3-33235151f9a5';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('f26920f6-9787-43a5-a5a3-33235151f9a5', null, 'CS-003', 'Protección de datos y confidencialidad', (select id from public.course_categories where code = 'CS'), 'Curso para comprender qué información de la empresa es confidencial, cómo se clasifica, cómo tratar correctamente los datos personales de clientes, funcionarios y proveedores, y cómo compartir documentos de forma segura en el trabajo diario.', 'Todos los funcionarios que acceden a información de clientes, personal, proveedores o información interna de la empresa.', 'basico', 150, array['Reconocer la información confidencial y su valor para la empresa.','Aplicar un esquema de clasificación de la información y sus reglas de manejo.','Tratar los datos personales respetando los principios generales de protección de datos.','Compartir documentos de forma segura por medios digitales y físicos.','Actuar correctamente ante una fuga o exposición de información.']::text[], array['Recomendado: CS-001 Ciberseguridad para todos los funcionarios.']::text[], array['Manejo seguro de la información','Protección de datos personales','Discreción profesional']::text[], 75, 12, true, 'Este curso tiene fines formativos y de concienciación. No reemplaza la normativa vigente en su país, las indicaciones de la autoridad competente ni el asesoramiento de un profesional especializado. Su contenido debe ser revisado por especialistas antes de utilizarse como parte de un programa de cumplimiento. Las obligaciones legales sobre datos personales varían según el país; consulte la normativa vigente y al responsable de protección de datos de su empresa.', '{"references":[{"title":"Estándares de Protección de Datos Personales para los Estados Iberoamericanos","publisher":"Red Iberoamericana de Protección de Datos (RIPD)","year":2017,"url":"https://www.redipd.org/"},{"title":"NIST Privacy Framework: A Tool for Improving Privacy through Enterprise Risk Management, Version 1.0","publisher":"National Institute of Standards and Technology (NIST, EE. UU.)","year":2020,"url":"https://www.nist.gov/privacy-framework"},{"title":"ISO/IEC 27001 — Sistemas de gestión de la seguridad de la información (referencia general)","publisher":"International Organization for Standardization (ISO) / IEC"},{"title":"Protege tu empresa — guías sobre protección de la información","publisher":"Instituto Nacional de Ciberseguridad (INCIBE, España)","url":"https://www.incibe.es/empresas"}],"resources":[{"title":"Matriz de clasificación y reglas de manejo","description":"Tabla editable de niveles y acciones permitidas."},{"title":"Lista de verificación antes de enviar información","description":"Cinco preguntas para cada envío de documentos."},{"title":"Procedimiento de reporte de fugas de información","description":"Modelo de flujo y contactos responsables."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('a3cb7fc2-bf76-44db-ab07-8d0aeb5389db', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 1, 'Información confidencial', 'La información confidencial es aquella cuya divulgación no autorizada puede causar daños a la empresa, a sus clientes o a las personas. Incluye información comercial, financiera, técnica, de personal y de terceros confiada a la empresa. Su protección es un deber de todos los funcionarios.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('7729f0ca-e4db-4553-ae17-6dd3aaa50d8b', 'a3cb7fc2-bf76-44db-ab07-8d0aeb5389db', 1, '¿Qué es confidencial y por qué protegerlo?', '## Información confidencial en la empresa

Es toda información que **no debe divulgarse fuera de las personas autorizadas** porque su conocimiento por terceros podría causar perjuicios. Ejemplos habituales:

- **Comercial:** listas de clientes, precios y márgenes, condiciones negociadas, propuestas, planes de marketing.
- **Financiera:** estados contables no publicados, flujos de caja, deudas, inversiones.
- **Técnica:** fórmulas, procesos, diseños, código fuente, especificaciones de productos.
- **Estratégica:** proyectos de expansión, fusiones, cambios organizacionales.
- **De personal:** sueldos, evaluaciones, legajos, sanciones, información de salud.
- **De terceros:** información que clientes o proveedores confían a la empresa, frecuentemente bajo acuerdos de confidencialidad.

## Consecuencias de una divulgación

| Tipo de impacto | Ejemplo |
|---|---|
| Económico | Un competidor conoce los precios de una licitación |
| Legal | Incumplimiento de un acuerdo de confidencialidad o de normas de protección de datos |
| Reputacional | Publicación de datos de clientes |
| Personal | Exposición del sueldo o la salud de un colega |
| Operativo | Divulgación de procedimientos de seguridad |

## El deber de confidencialidad

Los funcionarios suelen tener un **deber de confidencialidad** establecido en el contrato, el reglamento interno o acuerdos específicos, que en muchos casos **continúa después de terminar la relación laboral**.

## Situaciones cotidianas de riesgo

- Conversaciones sobre clientes en ascensores, restaurantes o transporte público.
- Llamadas laborales en lugares públicos.
- Pantallas visibles para terceros, documentos sobre el escritorio.
- Publicaciones en redes sociales con fotos del lugar de trabajo.
- Comentar temas internos en grupos de mensajería familiares o de amigos.', 'Un vendedor comentó en una reunión social el descuento especial que la empresa daría a un cliente importante. Un asistente trabajaba para la competencia, que mejoró su oferta y ganó el contrato.', null, 'Haga una lista de cinco tipos de información confidencial que usted maneja y, para cada una, indique qué daño causaría su divulgación.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('a1a59cd6-be49-4524-a95b-9b8e2a6fcec0', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 'a3cb7fc2-bf76-44db-ab07-8d0aeb5389db', 'module', 'Evaluación: Información confidencial');
insert into public.questions (id, assessment_id, position, prompt, options) values ('38f665cc-9694-4ec5-a1af-07ef60d35c99', 'a1a59cd6-be49-4524-a95b-9b8e2a6fcec0', 1, '¿Cuál es un ejemplo de información confidencial?', '["La dirección de la casa matriz","El horario de atención publicado en el sitio web","El catálogo público de productos","Los márgenes de ganancia por cliente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('38f665cc-9694-4ec5-a1af-07ef60d35c99', 3, 'Los márgenes son información comercial sensible.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b1d24c5a-911a-422e-a698-c43e02ebbfde', 'a1a59cd6-be49-4524-a95b-9b8e2a6fcec0', 2, '¿El deber de confidencialidad termina al renunciar?', '["En muchos casos continúa después de la relación laboral","Solo si la empresa lo pide verbalmente","No existe","Sí, siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b1d24c5a-911a-422e-a698-c43e02ebbfde', 0, 'Contratos y acuerdos suelen extender la obligación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d9b48245-bda0-400a-afa8-8d10c25770f8', 'a1a59cd6-be49-4524-a95b-9b8e2a6fcec0', 3, '¿Qué situación representa un riesgo de divulgación?', '["Usar herramientas aprobadas","Bloquear la pantalla","Hablar de un cliente en un transporte público","Guardar documentos bajo llave"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d9b48245-bda0-400a-afa8-8d10c25770f8', 2, 'Terceros pueden escuchar información confidencial.');
insert into public.course_modules (id, course_id, position, title, summary) values ('ab1e3f92-3ab6-493f-a25f-0074f1ef4a81', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 2, 'Clasificación de la información', 'Clasificar la información según su sensibilidad permite aplicar el nivel de protección adecuado. Un esquema simple de cuatro niveles —pública, interna, confidencial y restringida— define reglas de acceso, almacenamiento, envío, impresión y destrucción.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('7f1d4bc7-4fb7-414d-a85c-33c8799ba1a8', 'ab1e3f92-3ab6-493f-a25f-0074f1ef4a81', 1, 'Niveles y reglas de manejo', '## Un esquema de cuatro niveles

| Nivel | Definición | Ejemplos |
|---|---|---|
| **Pública** | Autorizada para difusión externa | Sitio web, catálogos, avisos publicados |
| **Interna** | Para uso del personal; su divulgación tendría bajo impacto | Procedimientos generales, comunicados internos |
| **Confidencial** | Acceso limitado a quienes la necesitan; impacto significativo | Contratos, precios, datos de clientes, planillas de sueldos |
| **Restringida** | Acceso muy limitado; impacto grave | Datos de salud, credenciales, estrategias críticas, información sujeta a secreto |

Cada empresa adapta los nombres y criterios. Lo importante es que **todos sepan aplicarlos**.

## Reglas de manejo por nivel

| Acción | Interna | Confidencial | Restringida |
|---|---|---|---|
| Acceso | Personal de la empresa | Solo quien lo necesita | Personas nominadas |
| Almacenamiento | Ubicaciones corporativas | Carpetas con permisos limitados | Ubicaciones cifradas y controladas |
| Envío externo | Con criterio | Solo autorizado y por medio seguro | Solo con autorización expresa y cifrado |
| Impresión | Permitida | Retirar de inmediato, no dejar en la impresora | Evitar; si es necesario, control estricto |
| Destrucción | Papelera de reciclaje | Trituradora / borrado seguro | Destrucción certificada |

## Principio de necesidad de conocer

Acceda solo a la información **que necesita para su trabajo**, aunque el sistema le permita ver más. Si detecta que tiene accesos que no corresponden, infórmelo.

## Etiquetado

Marcar los documentos ("CONFIDENCIAL") en el encabezado, el nombre del archivo o las propiedades ayuda a que quienes los reciben sepan cómo tratarlos.

## ¿Quién clasifica?

Generalmente el **dueño de la información** (el área que la genera o es responsable). Ante dudas, trate la información con el nivel más alto que razonablemente le corresponda y consulte.', 'Una empresa de alimentos clasificó sus fórmulas como restringidas: solo tres personas tienen acceso, las fórmulas están en una carpeta cifrada y la planta trabaja con códigos de mezcla que no revelan los ingredientes exactos.', 'En una carpeta compartida llamada "Varios" hay planillas de sueldos, presentaciones comerciales públicas, contratos con clientes y fotos de un evento. Todo el personal tiene acceso. Clasifique cada tipo de documento y proponga cómo reorganizar la carpeta y sus permisos.', 'Revise tres documentos que creó o recibió esta semana y asigne a cada uno un nivel de clasificación, justificando su decisión.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('dec07f85-1efb-4aa4-a668-a7e30e6afe5f', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 'ab1e3f92-3ab6-493f-a25f-0074f1ef4a81', 'module', 'Evaluación: Clasificación de la información');
insert into public.questions (id, assessment_id, position, prompt, options) values ('27f12122-b502-4e5c-a776-207e7d7173d2', 'dec07f85-1efb-4aa4-a668-a7e30e6afe5f', 1, 'Una planilla con los sueldos de todo el personal corresponde, como mínimo, al nivel:', '["Pública","No requiere clasificación","Interna","Confidencial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('27f12122-b502-4e5c-a776-207e7d7173d2', 3, 'Su divulgación tiene un impacto significativo sobre las personas y la empresa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4a485810-0284-463c-aa7a-65bb8439d73d', 'dec07f85-1efb-4aa4-a668-a7e30e6afe5f', 2, '¿Qué indica el principio de necesidad de conocer?', '["Preguntar a la competencia","Compartir todo con su equipo","Acceder a todo lo que el sistema permite","Acceder solo a la información necesaria para su trabajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4a485810-0284-463c-aa7a-65bb8439d73d', 3, 'Limita la exposición de la información.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('887d947e-9b33-4386-a104-ea756d9ef7c7', 'dec07f85-1efb-4aa4-a668-a7e30e6afe5f', 3, 'Ante la duda sobre la clasificación de un documento, conviene:', '["Borrarlo","Tratarlo con el nivel más alto razonable y consultar","Tratarlo como público","Publicarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('887d947e-9b33-4386-a104-ea756d9ef7c7', 1, 'Es preferible sobreproteger que exponer.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e61352a7-460e-4ca8-a937-80a5e2d335fb', 'dec07f85-1efb-4aa4-a668-a7e30e6afe5f', 4, '¿Cómo se destruye un documento confidencial en papel?', '["En la papelera común","Rompiéndolo en dos","Reutilizándolo como borrador","Con trituradora u otro método seguro"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e61352a7-460e-4ca8-a937-80a5e2d335fb', 3, 'Los documentos en la basura común pueden recuperarse.');
insert into public.course_modules (id, course_id, position, title, summary) values ('8510cdd5-a475-4c74-a103-646c1ab68d30', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 3, 'Manejo de datos personales', 'Los datos personales identifican o permiten identificar a una persona. Su tratamiento se rige por principios ampliamente reconocidos —licitud, finalidad, proporcionalidad, calidad, seguridad, confidencialidad y respeto de los derechos de los titulares— que se concretan en la normativa de cada país.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('9bdeb226-3e9e-46b8-a24d-d1d76ead1ae5', '8510cdd5-a475-4c74-a103-646c1ab68d30', 1, 'Principios y derechos', '## ¿Qué es un dato personal?

Cualquier información sobre una **persona identificada o identificable**: nombre, número de documento, dirección, teléfono, correo, fotografía, voz, datos de ubicación, número de cuenta, entre otros.

**Datos sensibles:** aquellos cuyo uso indebido puede causar discriminación o daños graves, como salud, origen étnico, opiniones políticas, convicciones religiosas, vida sexual, datos biométricos o genéticos. Requieren protección reforzada.

## Principios generales

Las normativas de protección de datos de distintos países, y estándares de referencia regionales, coinciden en principios como:

1. **Licitud y lealtad:** tratar datos con una base legítima (consentimiento, contrato, obligación legal u otra prevista en la ley).
2. **Finalidad:** usarlos solo para los fines informados.
3. **Proporcionalidad o minimización:** solo los datos necesarios.
4. **Calidad:** datos exactos y actualizados.
5. **Conservación limitada:** no guardarlos más tiempo del necesario.
6. **Seguridad:** medidas técnicas y organizativas adecuadas.
7. **Confidencialidad:** deber de reserva de quienes acceden a ellos.
8. **Responsabilidad:** poder demostrar el cumplimiento.

## Derechos de los titulares

Las personas suelen tener derecho a **acceder** a sus datos, **rectificarlos**, solicitar su **supresión** u **oponerse** a ciertos tratamientos, entre otros, según la normativa aplicable. Si recibe un pedido de este tipo, **derívelo al área responsable** de la empresa: suele haber plazos legales para responder.

## En la práctica

- No use datos de clientes para fines personales ni para fines no informados.
- No comparta bases de datos por correo o mensajería sin autorización.
- No consulte datos de personas (clientes, colegas) por curiosidad.
- No pida más datos de los necesarios en formularios.
- Cuide los datos en papel: formularios, legajos, recetas, fotocopias de documentos.', 'Una clínica capacitó a su personal de recepción para no anunciar en voz alta el motivo de la consulta de los pacientes y para no dejar planillas de turnos visibles en el mostrador.', 'Un empleado de atención al cliente usa el teléfono de una clienta, obtenido de la base de datos de la empresa, para escribirle por motivos personales. ¿Qué principios se vulneraron? ¿Qué consecuencias puede tener para el empleado y la empresa?', 'Revise un formulario que use su área (alta de clientes, postulación, encuesta) e identifique si solicita datos innecesarios para su finalidad.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('71a6705c-b6f9-4022-aa63-0af7264f3399', 'f26920f6-9787-43a5-a5a3-33235151f9a5', '8510cdd5-a475-4c74-a103-646c1ab68d30', 'module', 'Evaluación: Manejo de datos personales');
insert into public.questions (id, assessment_id, position, prompt, options) values ('72fc50d9-29ff-44bc-a8d1-500891f9e9ff', '71a6705c-b6f9-4022-aa63-0af7264f3399', 1, '¿Cuál de estos es un dato sensible?', '["El nombre de la empresa","El horario de atención","El precio de un producto","Información de salud de una persona"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('72fc50d9-29ff-44bc-a8d1-500891f9e9ff', 3, 'Los datos de salud requieren protección reforzada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cf798868-9790-4cb6-a259-22f0362d3d1c', '71a6705c-b6f9-4022-aa63-0af7264f3399', 2, '¿Qué indica el principio de finalidad?', '["Guardar los datos para siempre","Usar los datos solo para los fines informados","Vender los datos","Usar los datos para cualquier fin"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cf798868-9790-4cb6-a259-22f0362d3d1c', 1, 'El uso debe ser coherente con el propósito por el que se recolectaron.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9f94d1f8-5fbe-4faf-aaab-80c8ae1f8d39', '71a6705c-b6f9-4022-aa63-0af7264f3399', 3, 'Un cliente pide saber qué datos suyos tiene la empresa. ¿Qué hace?', '["Le dice que no tiene derecho","Le envía toda la base de clientes","Deriva el pedido al área responsable","Lo ignora"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9f94d1f8-5fbe-4faf-aaab-80c8ae1f8d39', 2, 'Suele existir un derecho de acceso con plazos de respuesta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ff63b724-7bcf-4cf4-ad8a-069f498f2306', '71a6705c-b6f9-4022-aa63-0af7264f3399', 4, 'Consultar datos de un colega en el sistema por curiosidad es:', '["Parte del trabajo","Recomendable","Un uso indebido de datos personales","Aceptable si nadie se entera"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ff63b724-7bcf-4cf4-ad8a-069f498f2306', 2, 'Solo se accede a datos con una finalidad laboral legítima.');
insert into public.course_modules (id, course_id, position, title, summary) values ('b8847faa-81a1-40d9-aa88-9891d231c003', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 4, 'Intercambio seguro de documentos y protección de la información empresarial', 'Compartir información de forma segura implica elegir el canal correcto, verificar destinatarios, limitar permisos y plazos, proteger archivos y cuidar los documentos físicos. Ante una fuga o envío erróneo, se reporta de inmediato para limitar el daño.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('bc9364b4-f1a8-4606-a7ca-5d5a0a108400', 'b8847faa-81a1-40d9-aa88-9891d231c003', 1, 'Compartir sin exponer', '## Antes de enviar

1. **¿Debe compartirse?** ¿El destinatario necesita esta información o solo una parte?
2. **¿Por qué canal?** Prefiera los medios corporativos aprobados (enlaces de la nube corporativa con permisos) sobre adjuntos o mensajería personal.
3. **¿A quién?** Verifique la dirección: el **autocompletado** del correo es una causa frecuente de envíos erróneos.
4. **¿Con qué permisos?** Solo lectura cuando no se requiere edición; enlaces **nominales** (no "cualquiera con el enlace"); fecha de **vencimiento** del acceso.
5. **¿Está protegido?** Para archivos confidenciales, cifrado o contraseña enviada **por otro canal**.

## Errores frecuentes

- Usar "Responder a todos" con información sensible.
- Poner muchos destinatarios externos en "Para" o "CC" en lugar de "CCO", exponiendo sus correos.
- Compartir carpetas completas cuando solo se necesitaba un archivo.
- Enviar documentos con **metadatos, comentarios o control de cambios** que revelan información.
- Subir archivos de la empresa a servicios personales.

## Documentos físicos

- **Escritorio limpio:** guarde documentos al retirarse.
- Retire de inmediato las impresiones.
- Use sobres cerrados y registros para documentos confidenciales.
- Destruya con trituradora.

## Si ocurre una fuga o envío erróneo

1. **Reporte de inmediato** al responsable de seguridad o protección de datos.
2. Si es posible, **revoque el acceso** al enlace o pida al destinatario que elimine el mensaje (por escrito).
3. **No intente ocultarlo:** la empresa puede tener obligaciones de notificación a autoridades o personas afectadas en plazos cortos, según la normativa aplicable.', 'Un analista de RRHH debía enviar el recibo de sueldo a un funcionario y el autocompletado eligió a otra persona con el mismo nombre. Lo reportó de inmediato, se contactó al receptor, que confirmó la eliminación por escrito, y la empresa revisó el caso con su responsable de protección de datos.', 'Para trabajar desde su casa el fin de semana, una contadora reenvía a su correo personal una planilla con datos bancarios de 300 proveedores. Identifique los riesgos y proponga cómo podría haber trabajado de forma segura.', 'Revise los enlaces compartidos de su nube corporativa: identifique alguno con acceso "cualquiera con el enlace" o sin vencimiento y corrija sus permisos si corresponde.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('5b794a75-362e-4d49-a6cf-fdd33ae2660a', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 'b8847faa-81a1-40d9-aa88-9891d231c003', 'module', 'Evaluación: Intercambio seguro de documentos y protección de la información empresarial');
insert into public.questions (id, assessment_id, position, prompt, options) values ('370f0968-7975-46e1-a6a4-e494e55ab3ee', '5b794a75-362e-4d49-a6cf-fdd33ae2660a', 1, '¿Qué opción es más segura para compartir un documento confidencial?', '["Adjunto por mensajería personal","Enlace corporativo nominal con permisos limitados y vencimiento","Enlace público","Subirlo a una red social privada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('370f0968-7975-46e1-a6a4-e494e55ab3ee', 1, 'Permite controlar quién accede y por cuánto tiempo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e580a54f-feee-420c-a029-ebb1c627178e', '5b794a75-362e-4d49-a6cf-fdd33ae2660a', 2, 'Al enviar un correo a muchos clientes externos, conviene usar:', '["Responder a todos","CC","CCO","Para"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e580a54f-feee-420c-a029-ebb1c627178e', 2, 'CCO evita exponer las direcciones de los destinatarios.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1042a8af-e69c-4eea-a6a2-81e6493ffd8f', '5b794a75-362e-4d49-a6cf-fdd33ae2660a', 3, 'Envió información confidencial al destinatario equivocado. ¿Qué hace?', '["Esperar que no lo lea","Nada","Enviar otro correo pidiendo que lo ignore y no avisar a nadie","Reportarlo de inmediato y gestionar la eliminación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1042a8af-e69c-4eea-a6a2-81e6493ffd8f', 3, 'El reporte rápido permite mitigar y cumplir eventuales obligaciones de notificación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ace90b74-ac7e-43ce-aebc-9d60d971e5e7', '5b794a75-362e-4d49-a6cf-fdd33ae2660a', 4, '¿Qué información pueden revelar los metadatos de un archivo?', '["Solo la fecha de hoy","Ninguna","Solo el tamaño","Autor, comentarios o versiones anteriores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ace90b74-ac7e-43ce-aebc-9d60d971e5e7', 3, 'Conviene revisarlos antes de enviar documentos externos.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('a65697b4-5663-4cc5-a5be-a1ad9def298b', 'f26920f6-9787-43a5-a5a3-33235151f9a5', 'final', 'Evaluación final: Protección de datos y confidencialidad', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('49ed6bdf-7203-4758-aeff-f9d580276c3a', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 1, '¿Qué es la información confidencial?', '["Solo los documentos en papel","Solo la información financiera","La que no debe divulgarse fuera de las personas autorizadas","Toda la información de Internet"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('49ed6bdf-7203-4758-aeff-f9d580276c3a', 2, 'Su divulgación puede causar perjuicios.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9fb33966-ef4e-4757-a19e-2f27c81610c0', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 2, '¿Qué nivel corresponde a un catálogo publicado en el sitio web?', '["Interna","Pública","Confidencial","Restringida"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9fb33966-ef4e-4757-a19e-2f27c81610c0', 1, 'Está autorizado para difusión externa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7fbc3f1c-1fdd-460b-a9f8-d3c4c2e40f16', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 3, '¿Qué es un dato personal?', '["Solo el número de documento","Solo los datos de salud","Cualquier información sobre una persona identificada o identificable","Solo los datos de empleados"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7fbc3f1c-1fdd-460b-a9f8-d3c4c2e40f16', 2, 'Incluye nombre, contacto, imagen, ubicación y más.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3264240c-c0d3-4d7a-a2ba-17f173d6d768', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 4, '¿Qué principio indica no guardar datos más tiempo del necesario?', '["Calidad","Transparencia","Conservación limitada","Licitud"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3264240c-c0d3-4d7a-a2ba-17f173d6d768', 2, 'Los datos deben eliminarse cuando ya no son necesarios, respetando plazos legales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('003e202c-24e9-4bee-a43a-a0c04581956c', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 5, 'Usar la base de clientes para enviar ofertas de un negocio personal es:', '["Obligatorio","Aceptable","Una violación de la finalidad y la confidencialidad","Una buena práctica comercial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('003e202c-24e9-4bee-a43a-a0c04581956c', 2, 'Los datos solo se usan para fines legítimos de la empresa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4256b6e9-8b45-4bd7-a1ce-293c11bc62d3', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 6, '¿Qué hacer con una impresión confidencial?', '["Dejarla en la impresora","Reutilizarla como borrador","Retirarla de inmediato","Dejarla en la sala de reuniones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4256b6e9-8b45-4bd7-a1ce-293c11bc62d3', 2, 'Las impresiones abandonadas son una fuente frecuente de fugas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6e6fc06e-15e5-4b03-ada4-afd2ca6ae629', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 7, 'La contraseña de un archivo cifrado debe enviarse:', '["No hace falta contraseña","En el mismo correo","En el nombre del archivo","Por otro canal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6e6fc06e-15e5-4b03-ada4-afd2ca6ae629', 3, 'Si ambos viajan juntos, la protección no sirve.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1eb4f666-9305-4845-a82b-7d0136ea0cac', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 8, 'Un sistema le permite ver legajos de todo el personal, pero usted solo necesita los de su área. ¿Qué hace?', '["Los consulta todos","Los comparte con su jefe","Accede solo a lo necesario e informa el exceso de permisos","Los descarga"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1eb4f666-9305-4845-a82b-7d0136ea0cac', 2, 'Principio de necesidad de conocer.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aa6f96e9-e9f2-4d92-a2e4-3fd9db418c38', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 9, '¿Qué hace ante un pedido de supresión de datos de un cliente?', '["Le pide que lo haga él mismo","Lo deriva al área responsable","Lo ignora","Lo resuelve borrando todo de inmediato por su cuenta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aa6f96e9-e9f2-4d92-a2e4-3fd9db418c38', 1, 'El área responsable evalúa el pedido según la normativa y los plazos legales de conservación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a7646d21-dfab-4396-af74-7d4078b412bf', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 10, '¿Por qué no ocultar una fuga de datos?', '["Porque la empresa puede tener obligaciones de notificación en plazos cortos","Porque la ley prohíbe trabajar","Porque siempre se descubre","Porque no importa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a7646d21-dfab-4396-af74-7d4078b412bf', 0, 'El reporte oportuno permite cumplir y mitigar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6dc2624a-e8c3-44de-a517-85c6eaea5dbc', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 11, '¿Qué práctica reduce riesgos con documentos físicos?', '["Escritorio limpio al retirarse","Fotocopiar documentos de identidad de más","Tirar documentos en la basura común","Dejar carpetas abiertas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6dc2624a-e8c3-44de-a517-85c6eaea5dbc', 0, 'Evita accesos no autorizados fuera del horario.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('90b56a1d-a5f2-4992-a041-bd0798e525b0', 'a65697b4-5663-4cc5-a5be-a1ad9def298b', 12, 'Reenviar información de la empresa al correo personal para trabajar en casa:', '["No tiene riesgos","Expone la información fuera de los controles de la empresa","Es obligatorio","Es recomendable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('90b56a1d-a5f2-4992-a041-bd0798e525b0', 1, 'Deben usarse los medios corporativos de trabajo remoto.');

-- CS-004 · Uso seguro de Internet y herramientas digitales (v1.0.0)
delete from public.courses where id = 'f1cb932a-e91e-4c6c-a178-e0889029cfa0';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('f1cb932a-e91e-4c6c-a178-e0889029cfa0', null, 'CS-004', 'Uso seguro de Internet y herramientas digitales', (select id from public.course_categories where code = 'CS'), 'Curso práctico sobre hábitos digitales seguros: navegación, descargas, redes Wi-Fi, uso de dispositivos personales, trabajo remoto y buenas prácticas con las herramientas colaborativas que se usan a diario en la empresa.', 'Todos los funcionarios que usan Internet, correo, aplicaciones en la nube o trabajan de forma remota o híbrida.', 'basico', 140, array['Navegar de forma segura reconociendo sitios fraudulentos y configuraciones riesgosas del navegador.','Descargar e instalar software solo desde fuentes confiables y autorizadas.','Usar redes Wi-Fi de forma segura dentro y fuera de la empresa.','Aplicar reglas de seguridad al usar dispositivos personales para tareas laborales.','Trabajar de forma remota protegiendo la información y los equipos.']::text[], array['Recomendado: CS-001 Ciberseguridad para todos los funcionarios.']::text[], array['Uso seguro de la tecnología','Trabajo remoto seguro','Higiene digital']::text[], 70, 12, false, null, '{"references":[{"title":"Telework Guidance and Resources","publisher":"Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)","url":"https://www.cisa.gov/topics/risk-management/telework"},{"title":"NIST Special Publication 800-46 Rev. 2: Guide to Enterprise Telework, Remote Access, and Bring Your Own Device (BYOD) Security","publisher":"National Institute of Standards and Technology (NIST, EE. UU.)","year":2016},{"title":"Oficina de Seguridad del Internauta (OSI) — guías para usuarios","publisher":"INCIBE (España)","url":"https://www.osi.es/es"}],"resources":[{"title":"Lista de verificación de trabajo remoto seguro","description":"Entorno físico, equipo, red y videollamadas."},{"title":"Guía de configuración del router doméstico","description":"Pasos generales para cifrado, contraseñas y red de invitados."},{"title":"Modelo de política BYOD","description":"Requisitos mínimos para usar dispositivos personales en el trabajo."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('3bf4624a-a812-4e3c-a5db-17d654426973', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', 1, 'Navegación segura y descargas', 'La navegación segura combina un navegador actualizado, extensiones mínimas y aprobadas, atención a las direcciones y desconfianza ante ventanas emergentes y ofertas engañosas. El software se descarga solo de fuentes oficiales o del catálogo aprobado por la empresa.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('de7a2393-65b5-4e1d-a338-a54534fabec5', '3bf4624a-a812-4e3c-a5db-17d654426973', 1, 'Navegar sin caer en trampas', '## El navegador, su principal herramienta

- **Manténgalo actualizado:** las actualizaciones corrigen vulnerabilidades que se explotan solo con visitar un sitio.
- **Extensiones mínimas:** cada extensión puede leer lo que usted ve. Use solo las aprobadas.
- **No guarde contraseñas laborales** en el navegador si la empresa indica usar un gestor de contraseñas.
- **Cierre sesión** en equipos compartidos y no marque "recordarme".

## Señales de sitios peligrosos

- Dirección con errores o dominios extraños (`banco-seguro-login.xyz`).
- Ventanas que avisan de un "virus detectado" y piden llamar a un número o instalar algo: **son falsas alertas**. Cierre la pestaña; si no puede, cierre el navegador.
- Mensajes que piden permitir **notificaciones** para "continuar": luego envían publicidad engañosa o enlaces maliciosos.
- Ofertas imposibles, sorteos y encuestas con premios.
- Resultados patrocinados en buscadores que imitan sitios oficiales: verifique la dirección antes de ingresar credenciales.

## Consejo práctico

Para sitios sensibles (banca, sistemas de la empresa), **guárdelos como favoritos** e ingrese siempre desde allí, en lugar de buscarlos o hacer clic en enlaces recibidos.', 'Un empleado buscó el portal de su banco en un buscador y entró al primer resultado, un anuncio que imitaba al sitio oficial. Notó que la dirección no coincidía con la que tenía en favoritos y no ingresó sus datos.', null, 'Revise su navegador de trabajo: verifique que esté actualizado, liste las extensiones instaladas y revise qué sitios tienen permiso para enviarle notificaciones.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('6b67437e-2fcb-415c-ae58-e989f77db91b', '3bf4624a-a812-4e3c-a5db-17d654426973', 2, 'Descargas e instalación de software', '## Reglas básicas

1. Descargue software **solo del sitio oficial del fabricante** o del **catálogo aprobado por la empresa**.
2. No instale programas sin autorización en equipos de la empresa, aunque tenga permisos para hacerlo.
3. Desconfíe de "versiones gratis" de programas pagos, activadores, generadores de claves y programas "crackeados": son una vía frecuente de malware.
4. Durante la instalación, **lea cada paso** y rechace programas adicionales no solicitados.
5. En el teléfono, use solo las **tiendas oficiales** y revise los permisos que pide cada aplicación.

## Archivos descargados

- Verifique la **extensión real** del archivo: un "factura.pdf.exe" es un ejecutable.
- No ejecute archivos que no esperaba.
- Los archivos comprimidos con contraseña enviados por desconocidos son una técnica para evadir el antivirus.

## Software no autorizado (TI en la sombra)

Usar aplicaciones o servicios no aprobados —aunque sea con buena intención— puede **sacar información de la empresa** fuera de sus controles y generar problemas de licencias. Si necesita una herramienta, **solicítela** al área de tecnología.', null, 'Un diseñador necesitaba editar un video urgente y descargó de un sitio no oficial una versión "completa y gratuita" de un programa de edición. Al día siguiente, su equipo mostraba publicidad constante y el antivirus registró alertas. ¿Qué riesgos generó para la empresa y qué debió hacer?', 'Averigüe cómo se solicita software nuevo en su empresa y cuál es el catálogo de aplicaciones aprobadas.', 15);
insert into public.assessments (id, course_id, module_id, kind, title) values ('7dd37e14-7784-452f-a77c-fbd786f7554d', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', '3bf4624a-a812-4e3c-a5db-17d654426973', 'module', 'Evaluación: Navegación segura y descargas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('efd8cc27-8d22-4e41-a68b-3ef2f49a4f25', '7dd37e14-7784-452f-a77c-fbd786f7554d', 1, 'Aparece una ventana que dice "Su equipo tiene un virus, llame a este número". ¿Qué hace?', '["Ingresa su contraseña","Instala lo que indica","Llama al número","Cierra la pestaña o el navegador y, si persiste, avisa a soporte"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('efd8cc27-8d22-4e41-a68b-3ef2f49a4f25', 3, 'Es una falsa alerta para engañarlo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f483988c-00ef-4517-afd0-9e47b31fa2ac', '7dd37e14-7784-452f-a77c-fbd786f7554d', 2, '¿Cuál es la forma más segura de ingresar al portal de su banco?', '["Desde un enlace recibido por SMS","Desde una publicidad","Buscarlo en un buscador y entrar al primer resultado","Desde un favorito guardado con la dirección oficial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f483988c-00ef-4517-afd0-9e47b31fa2ac', 3, 'Evita sitios falsos y anuncios engañosos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a3d9cee3-b4cf-44ee-a236-0d221e1e532e', '7dd37e14-7784-452f-a77c-fbd786f7554d', 3, 'El archivo "informe.pdf.exe" es:', '["Un documento de texto","Un programa ejecutable","Un PDF","Una imagen"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a3d9cee3-b4cf-44ee-a236-0d221e1e532e', 1, 'La última extensión indica el tipo real del archivo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3cef4c36-ee0f-42f3-a9af-b059470ed2b8', '7dd37e14-7784-452f-a77c-fbd786f7554d', 4, 'Necesita una herramienta que la empresa no tiene. ¿Qué hace?', '["Usa una versión pirata","Usa su cuenta personal con datos de la empresa","La solicita al área de tecnología","La instala por su cuenta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3cef4c36-ee0f-42f3-a9af-b059470ed2b8', 2, 'Evita riesgos de seguridad y licencias.');
insert into public.course_modules (id, course_id, position, title, summary) values ('6ce5761d-a493-491b-aa1e-82e075d533ca', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', 2, 'Redes Wi-Fi y conexiones', 'Las redes Wi-Fi públicas o abiertas pueden ser falsas o estar vigiladas. Para trabajar fuera de la oficina, se recomienda usar la red del teléfono o la VPN corporativa, desactivar la conexión automática y proteger la red del hogar con una configuración adecuada.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('58933e5f-877b-43bb-a137-6350345fb6d6', '6ce5761d-a493-491b-aa1e-82e075d533ca', 1, 'Conectarse de forma segura', '## Riesgos de las redes públicas

- **Redes falsas** con nombres creíbles ("Aeropuerto_WiFi_Gratis", "Hotel-Invitados").
- **Interceptación** del tráfico no cifrado.
- **Portales de acceso** que piden datos personales o credenciales.
- Dispositivos de otros usuarios en la misma red que intentan acceder al suyo.

## Buenas prácticas fuera de la oficina

1. Prefiera la **conexión de datos de su teléfono** (punto de acceso personal con contraseña) antes que una Wi-Fi pública.
2. Si usa una red pública, active la **VPN corporativa** antes de acceder a sistemas de la empresa, si su empresa la provee.
3. **Verifique el nombre exacto** de la red con el personal del lugar.
4. Desactive la **conexión automática** a redes conocidas y la opción de compartir archivos.
5. Evite operaciones sensibles (banca, sistemas críticos) en redes públicas.
6. **Olvide la red** al terminar.

## La red de su hogar

- Cambie la **contraseña de administración** del router que vino de fábrica.
- Use cifrado **WPA2 o WPA3** con una contraseña robusta.
- Mantenga el router **actualizado**.
- Cree una **red de invitados** para visitas y dispositivos inteligentes (televisores, cámaras, asistentes de voz).

## En la oficina

- Conecte los equipos laborales solo a la red corporativa indicada.
- No conecte routers, repetidores ni puntos de acceso propios a la red de la empresa.
- La red de invitados es para visitas, no para equipos de trabajo.', 'Una gerente de ventas que viaja con frecuencia configuró su teléfono como punto de acceso con contraseña y lo usa en aeropuertos y hoteles. Para conectarse a los sistemas de la empresa siempre activa la VPN corporativa.', 'En un café aparecen dos redes: "Cafe_Central" y "Cafe_Central_Free", ambas abiertas. Un auditor necesita enviar un informe confidencial urgente. ¿Qué riesgos existen y qué alternativas seguras tiene?', 'Revise la configuración de su router doméstico: verifique el tipo de cifrado, si cambió la contraseña de administración y si existe una red de invitados.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('a6e90ab8-15fd-442b-a7db-3aa4aef43ed8', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', '6ce5761d-a493-491b-aa1e-82e075d533ca', 'module', 'Evaluación: Redes Wi-Fi y conexiones');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bb7c9b62-a4a9-499f-ac5a-10b7dbcffb5a', 'a6e90ab8-15fd-442b-a7db-3aa4aef43ed8', 1, '¿Cuál es la alternativa más segura a una Wi-Fi pública?', '["Otra Wi-Fi pública","Una red sin nombre","La conexión de datos del propio teléfono con contraseña","La red del vecino"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bb7c9b62-a4a9-499f-ac5a-10b7dbcffb5a', 2, 'Reduce el riesgo de redes falsas e interceptación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9f2478c6-e976-466c-a686-657091565318', 'a6e90ab8-15fd-442b-a7db-3aa4aef43ed8', 2, '¿Para qué sirve la VPN corporativa?', '["Para cifrar la conexión con los sistemas de la empresa","Para descargar películas","Para acelerar Internet","Para evitar actualizaciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9f2478c6-e976-466c-a686-657091565318', 0, 'Protege el tráfico en redes no confiables.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c91733d1-5aaa-45bc-a81b-4b28fb01e407', 'a6e90ab8-15fd-442b-a7db-3aa4aef43ed8', 3, '¿Qué conviene configurar en el router del hogar?', '["Red abierta para comodidad","Cifrado WPA2/WPA3, contraseña robusta y red de invitados","Dejar la contraseña de fábrica","Desactivar las actualizaciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c91733d1-5aaa-45bc-a81b-4b28fb01e407', 1, 'Son medidas básicas de protección de la red doméstica.');
insert into public.course_modules (id, course_id, position, title, summary) values ('54d3dab1-ca8c-470c-a9bf-9dbc7b9ba905', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', 3, 'Dispositivos personales y trabajo remoto', 'Usar dispositivos personales para el trabajo exige cumplir las reglas de la empresa: protección del equipo, separación de información, aplicaciones aprobadas y reporte de pérdidas. El trabajo remoto requiere además cuidar el entorno físico, las videollamadas y la información impresa.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('b941fc2c-e03e-4506-a994-1ca3bc49f435', '54d3dab1-ca8c-470c-a9bf-9dbc7b9ba905', 1, 'Dispositivos personales (BYOD)', '## Qué significa BYOD

*Bring Your Own Device* ("traiga su propio dispositivo") es el uso de teléfonos, tabletas o computadoras personales para acceder a correo, chats o sistemas de la empresa.

## Requisitos mínimos habituales

- **Bloqueo** con PIN robusto, patrón complejo o biometría.
- **Sistema operativo y aplicaciones actualizados.**
- **Cifrado** del dispositivo activado (en la mayoría de los teléfonos actuales viene activado con el bloqueo).
- Aplicaciones **solo de tiendas oficiales**.
- Acceso a la información de la empresa **solo mediante aplicaciones aprobadas** (no descargar documentos a la galería o a almacenamiento personal).
- Aceptar, cuando la empresa lo requiera, una **herramienta de gestión** que permita borrar la información corporativa en caso de pérdida.

## Separación de lo personal y lo laboral

- No reenvíe información de la empresa a sus cuentas o chats personales.
- No use la galería o la nube personal para fotos de documentos de trabajo.
- Cuidado con familiares que usan el mismo dispositivo.

## Al dejar la empresa o cambiar de dispositivo

Elimine la información y las cuentas corporativas, siguiendo el procedimiento de la empresa.', 'Una supervisora perdió su teléfono personal en un taxi. Como tenía el correo corporativo configurado en la aplicación aprobada, el área de tecnología eliminó a distancia solo la información de la empresa, sin afectar sus fotos personales.', null, 'Revise su teléfono: ¿tiene bloqueo, está actualizado y guarda archivos de trabajo fuera de las aplicaciones aprobadas?', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('3388cb21-a6d1-4209-a706-bc16e24d6597', '54d3dab1-ca8c-470c-a9bf-9dbc7b9ba905', 2, 'Trabajo remoto seguro', '## El entorno físico

- Ubíquese donde **otras personas no vean la pantalla** ni escuchen llamadas confidenciales.
- **Bloquee** el equipo al alejarse, también en casa.
- No deje documentos impresos a la vista; destrúyalos adecuadamente.
- Evite trabajar con información confidencial en espacios públicos.

## Videollamadas

- Use la plataforma **aprobada** por la empresa.
- Revise qué se ve detrás de usted o use fondos.
- Al **compartir pantalla**, comparta solo la ventana necesaria y cierre notificaciones.
- No publique enlaces de reuniones en lugares públicos; use salas de espera o contraseñas para reuniones sensibles.
- Avise y solicite autorización antes de **grabar**.

## Herramientas colaborativas

- Publique en el canal o grupo **correcto**; revise los miembros, especialmente si hay externos.
- Use permisos adecuados al compartir documentos.
- No use chats personales para coordinar temas confidenciales.

## Equipos de la empresa en casa

- Úselos solo para trabajo y solo usted.
- No instale juegos ni programas personales.
- Transpórtelos con cuidado y nunca los deje a la vista en un vehículo.', null, 'Durante una videollamada con un cliente, un analista compartió su pantalla completa. En ese momento apareció una notificación de chat con comentarios internos sobre el precio que la empresa estaba dispuesta a aceptar. ¿Qué prácticas habrían evitado la situación?', 'Prepare su espacio de trabajo remoto con una lista de verificación: privacidad visual y auditiva, bloqueo de pantalla, manejo de impresiones y configuración de videollamadas.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('adc877cc-32db-4b48-aa1c-9db63a0e21da', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', '54d3dab1-ca8c-470c-a9bf-9dbc7b9ba905', 'module', 'Evaluación: Dispositivos personales y trabajo remoto');
insert into public.questions (id, assessment_id, position, prompt, options) values ('09796dcb-0b46-41a5-a048-98dbb1ae6178', 'adc877cc-32db-4b48-aa1c-9db63a0e21da', 1, '¿Qué significa BYOD?', '["Un tipo de contraseña","Una red Wi-Fi","Un antivirus","Usar dispositivos personales para tareas laborales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('09796dcb-0b46-41a5-a048-98dbb1ae6178', 3, 'Bring Your Own Device: traiga su propio dispositivo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f20bb91e-0f3c-4c68-ad27-d10bd234aa21', 'adc877cc-32db-4b48-aa1c-9db63a0e21da', 2, 'Al compartir pantalla en una videollamada, conviene:', '["Mostrar el correo","Compartir la pantalla completa con todo abierto","Compartir solo la ventana necesaria y silenciar notificaciones","Compartir el escritorio con archivos visibles"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f20bb91e-0f3c-4c68-ad27-d10bd234aa21', 2, 'Evita exponer información no deseada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('04455a8f-a9b8-4138-a252-a531570abcdb', 'adc877cc-32db-4b48-aa1c-9db63a0e21da', 3, '¿Dónde guardar fotos de documentos de trabajo tomadas con un teléfono personal?', '["En la aplicación o almacenamiento corporativo aprobado","En una red social privada","En el chat familiar","En la galería personal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('04455a8f-a9b8-4138-a252-a531570abcdb', 0, 'La información de la empresa debe quedar bajo sus controles.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('50627707-f6ee-4f02-a2b1-d9707e81306d', 'adc877cc-32db-4b48-aa1c-9db63a0e21da', 4, '¿Un equipo de la empresa puede usarlo un familiar en casa?', '["Solo para juegos","No, debe usarse solo para trabajo y por el funcionario","Solo los fines de semana","Sí, sin restricciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('50627707-f6ee-4f02-a2b1-d9707e81306d', 1, 'El uso compartido aumenta los riesgos de seguridad.');
insert into public.course_modules (id, course_id, position, title, summary) values ('4ba872f2-3df0-4461-a066-37abb7617179', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', 4, 'Buenas prácticas digitales', 'La higiene digital consiste en hábitos simples y constantes: actualizar, respaldar, ordenar cuentas y accesos, cuidar la huella digital en redes sociales y desconfiar por defecto de lo inesperado. Pequeñas acciones diarias evitan la mayoría de los incidentes.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('d102764d-5571-42d0-a170-66dfbefc1f3e', '4ba872f2-3df0-4461-a066-37abb7617179', 1, 'Hábitos que protegen', '## Diez hábitos de higiene digital

1. **Actualice** sistemas y aplicaciones cuando se solicite.
2. **Bloquee** la sesión siempre que se aleje.
3. Use **contraseñas únicas** y un gestor aprobado, con **autenticación multifactor**.
4. Guarde la información en **ubicaciones corporativas con respaldo**.
5. **Verifique** antes de hacer clic, descargar o compartir.
6. **Revise permisos** de aplicaciones y extensiones periódicamente.
7. **Cierre cuentas** y elimine aplicaciones que ya no usa.
8. **Separe** lo personal de lo laboral.
9. **Cuide su huella digital:** lo que publica puede usarse para engañarlo a usted o a su empresa.
10. **Reporte** cualquier situación extraña.

## Redes sociales y la empresa

- Siga la **política de comunicación** de la empresa antes de publicar sobre ella.
- No publique fotos que muestren pantallas, documentos, credenciales de acceso, planos o áreas restringidas.
- Revise la **configuración de privacidad** de sus perfiles.
- Recuerde que sus opiniones pueden asociarse con la empresa si figura como su empleador.

## Correo electrónico

- Use el correo corporativo solo para fines laborales.
- No se suscriba a servicios personales con el correo de la empresa.
- Revise destinatarios antes de enviar.', 'En una empresa constructora, un empleado publicó una foto celebrando el inicio de una obra. En el fondo se veía una pizarra con contraseñas del sistema de control de accesos. El área de seguridad la detectó, pidió retirar la publicación y cambió las contraseñas.', null, 'Evalúese con los diez hábitos de higiene digital: marque los que ya cumple y elija dos para incorporar esta semana.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('458f2b43-35c3-48e3-ae19-2f9f35565d8d', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', '4ba872f2-3df0-4461-a066-37abb7617179', 'module', 'Evaluación: Buenas prácticas digitales');
insert into public.questions (id, assessment_id, position, prompt, options) values ('825be8bd-88b2-4bc0-a1fb-2a1d6017b632', '458f2b43-35c3-48e3-ae19-2f9f35565d8d', 1, '¿Cuál es un hábito de higiene digital?', '["Revisar periódicamente permisos de aplicaciones y extensiones","Posponer actualizaciones indefinidamente","Usar la misma contraseña en todo","Compartir el equipo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('825be8bd-88b2-4bc0-a1fb-2a1d6017b632', 0, 'Reduce accesos innecesarios a su información.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ef4eee8c-d7f1-43ac-a46d-2341e98716f3', '458f2b43-35c3-48e3-ae19-2f9f35565d8d', 2, '¿Qué evitar al publicar fotos del lugar de trabajo?', '["Publicar en horario laboral","Mostrar el logo público","Sonreír","Mostrar pantallas, documentos o credenciales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ef4eee8c-d7f1-43ac-a46d-2341e98716f3', 3, 'Pueden revelar información útil para atacantes.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9974baa4-b8ab-4af8-aa79-a5d5ba8e09b3', '458f2b43-35c3-48e3-ae19-2f9f35565d8d', 3, '¿Para qué usar el correo corporativo?', '["Para compras personales","Solo para fines laborales","Para suscribirse a servicios personales","Para redes sociales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9974baa4-b8ab-4af8-aa79-a5d5ba8e09b3', 1, 'Reduce el correo no deseado y los riesgos de phishing.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('48812204-8885-4b49-aac1-4bd019e41ff7', 'f1cb932a-e91e-4c6c-a178-e0889029cfa0', 'final', 'Evaluación final: Uso seguro de Internet y herramientas digitales', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('6c814de8-4434-4e4d-a76f-de36c4adc0c6', '48812204-8885-4b49-aac1-4bd019e41ff7', 1, '¿Por qué mantener actualizado el navegador?', '["Porque las actualizaciones corrigen vulnerabilidades","Por estética","Para tener más pestañas","No es necesario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6c814de8-4434-4e4d-a76f-de36c4adc0c6', 0, 'Algunas vulnerabilidades se explotan con solo visitar un sitio.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fec3eef3-e5a9-4633-a037-926cde72f6e3', '48812204-8885-4b49-aac1-4bd019e41ff7', 2, 'Un sitio pide permitir notificaciones para "continuar". Lo recomendable es:', '["Permitirlas y luego olvidarlas","Compartir el sitio","Rechazarlas","Permitirlas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fec3eef3-e5a9-4633-a037-926cde72f6e3', 2, 'Suelen usarse para enviar publicidad engañosa o enlaces maliciosos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f825e473-6719-4989-a8c1-1c1ac0fd3a8e', '48812204-8885-4b49-aac1-4bd019e41ff7', 3, '¿Desde dónde instalar aplicaciones en el teléfono?', '["Desde las tiendas oficiales","Desde enlaces recibidos por mensajería","Desde cualquier sitio web","Desde memorias USB"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f825e473-6719-4989-a8c1-1c1ac0fd3a8e', 0, 'Reducen el riesgo de aplicaciones maliciosas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fc3ead32-2c70-438a-a9f3-bc8bdb891770', '48812204-8885-4b49-aac1-4bd019e41ff7', 4, '¿Qué es la TI en la sombra?', '["Trabajo nocturno","Uso de aplicaciones o servicios no aprobados por la empresa","Equipos apagados","Un antivirus"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fc3ead32-2c70-438a-a9f3-bc8bdb891770', 1, 'Puede sacar información fuera de los controles corporativos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2906a644-762f-4ca5-ad9e-30ef660baa07', '48812204-8885-4b49-aac1-4bd019e41ff7', 5, 'En un aeropuerto aparece la red "WiFi_Gratis". ¿Qué hace?', '["Se conecta y accede a los sistemas","Ingresa su contraseña en el portal","Usa los datos de su teléfono o la VPN corporativa","Comparte archivos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2906a644-762f-4ca5-ad9e-30ef660baa07', 2, 'Las redes abiertas pueden ser falsas o estar vigiladas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3819dde4-7e85-4d6f-a2d7-9a1a2f73c162', '48812204-8885-4b49-aac1-4bd019e41ff7', 6, '¿Para qué sirve una red de invitados en el hogar?', '["Para navegar más rápido","No sirve","Para separar visitas y dispositivos inteligentes de los equipos de trabajo","Para ver televisión"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3819dde4-7e85-4d6f-a2d7-9a1a2f73c162', 2, 'Limita el alcance si un dispositivo está comprometido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('53b3bbc1-68ad-4511-a507-a7630ad57e80', '48812204-8885-4b49-aac1-4bd019e41ff7', 7, '¿Qué requisito mínimo tiene un teléfono personal usado para trabajar?', '["Bloqueo, actualizaciones y aplicaciones aprobadas","Funda de la empresa","Batería nueva","Fondo de pantalla corporativo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('53b3bbc1-68ad-4511-a507-a7630ad57e80', 0, 'Son las medidas básicas de protección.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cde4439a-fbcd-4046-a328-4551f154f3f5', '48812204-8885-4b49-aac1-4bd019e41ff7', 8, 'Antes de grabar una videollamada, debe:', '["Grabar sin avisar","Compartir la grabación públicamente","Silenciar a todos","Avisar y solicitar autorización"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cde4439a-fbcd-4046-a328-4551f154f3f5', 3, 'Grabar sin consentimiento puede vulnerar derechos y políticas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('275f0133-cfb4-4642-a2e1-522597889a01', '48812204-8885-4b49-aac1-4bd019e41ff7', 9, '¿Qué hacer con un equipo de la empresa en un vehículo?', '["No dejarlo a la vista o, mejor, llevarlo consigo","Dejarlo encendido","Prestarlo","Dejarlo visible en el asiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('275f0133-cfb4-4642-a2e1-522597889a01', 0, 'Reduce el riesgo de robo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f39458ee-af09-4b42-ad5f-a8cf224091f0', '48812204-8885-4b49-aac1-4bd019e41ff7', 10, 'Al dejar la empresa, ¿qué hace con la información corporativa en su teléfono personal?', '["La conserva","La sube a su nube personal","La elimina siguiendo el procedimiento de la empresa","La comparte"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f39458ee-af09-4b42-ad5f-a8cf224091f0', 2, 'La información pertenece a la empresa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('070ed901-eb89-4ccd-a68a-28e6ebde15b1', '48812204-8885-4b49-aac1-4bd019e41ff7', 11, '¿Qué indica una extensión de navegador desconocida?', '["Nada","Un riesgo: puede leer lo que usted ve y escribe","Mayor velocidad","Una actualización"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('070ed901-eb89-4ccd-a68a-28e6ebde15b1', 1, 'Debe revisarse con el área de tecnología.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('29decb43-a205-4ce2-a0db-0fddcaf82687', '48812204-8885-4b49-aac1-4bd019e41ff7', 12, '¿Cuál es la mejor forma de ingresar a sitios sensibles?', '["Desde publicidad","Desde favoritos guardados con la dirección oficial","Buscarlos cada vez","Desde enlaces de correo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('29decb43-a205-4ce2-a0db-0fddcaf82687', 1, 'Evita sitios falsos.');

-- CS-005 · Prevención de fraudes digitales empresariales (v1.0.0)
delete from public.courses where id = '5f1d9236-ba64-4506-af83-29e9bc0f1e0d';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('5f1d9236-ba64-4506-af83-29e9bc0f1e0d', null, 'CS-005', 'Prevención de fraudes digitales empresariales', (select id from public.course_categories where code = 'CS'), 'Curso orientado a las áreas que autorizan, ejecutan o registran pagos. Explica las modalidades de fraude financiero más frecuentes —suplantación de proveedores, fraude del CEO, facturas falsas, compromiso de correo empresarial— y cómo diseñar y aplicar protocolos de verificación que las detengan.', 'Finanzas, tesorería, contabilidad, compras, cuentas por pagar, gerencias, asistentes de dirección y administración.', 'intermedio', 150, array['Describir las modalidades de fraude financiero digital que afectan a las empresas.','Detectar señales de suplantación de proveedores, clientes y directivos.','Aplicar la verificación por canal independiente ante cambios de datos bancarios e instrucciones de pago.','Diseñar un protocolo de prevención con segregación de funciones y doble autorización.','Actuar correctamente ante un pago fraudulento ya realizado.']::text[], array['CS-001 Ciberseguridad para todos los funcionarios.','Recomendado: CS-002 Prevención de phishing e ingeniería social.']::text[], array['Control interno de pagos','Verificación de instrucciones','Respuesta ante fraudes']::text[], 75, 12, false, null, '{"references":[{"title":"Business Email Compromise — Public Service Announcements","publisher":"Internet Crime Complaint Center (IC3), FBI (EE. UU.)","url":"https://www.ic3.gov/"},{"title":"Avoiding Social Engineering and Phishing Attacks","publisher":"Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)","url":"https://www.cisa.gov/news-events/news/avoiding-social-engineering-and-phishing-attacks"},{"title":"Protege tu empresa — guías sobre fraude del CEO y suplantación","publisher":"Instituto Nacional de Ciberseguridad (INCIBE, España)","url":"https://www.incibe.es/empresas"}],"resources":[{"title":"Protocolo modelo de verificación de cambios bancarios","description":"Documento editable con pasos, responsables y registro."},{"title":"Guion de llamada de verificación","description":"Preguntas abiertas y campos de registro."},{"title":"Carta modelo a proveedores","description":"Comunica que la empresa nunca acepta cambios bancarios solo por correo."},{"title":"Lista de contactos de emergencia bancaria","description":"Plantilla para completar por tesorería."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('bbd07d59-a876-4020-ad90-77a25cd4fe2f', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 1, 'Panorama de los fraudes financieros digitales', 'Los fraudes financieros digitales combinan ingeniería social con el compromiso o la imitación de cuentas de correo. Su objetivo es desviar pagos legítimos o provocar pagos falsos. Son difíciles de revertir, por lo que la prevención y la reacción inmediata son decisivas.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('62d1b3e9-7511-424f-a406-6008b25efbbd', 'bbd07d59-a876-4020-ad90-77a25cd4fe2f', 1, 'Modalidades más frecuentes', '## Compromiso de correo empresarial (BEC)

El delincuente obtiene acceso a una cuenta de correo real (de la empresa, de un proveedor o de un cliente) o crea una muy parecida. Observa las conversaciones durante días o semanas y **interviene en el momento justo**, por ejemplo cuando hay una factura por pagar.

## Modalidades habituales

| Modalidad | Cómo funciona |
|---|---|
| Suplantación de proveedor | "Cambiamos de banco, pague la próxima factura a esta nueva cuenta" |
| Fraude del CEO o del director | Un falso directivo ordena una transferencia urgente y confidencial |
| Factura falsa o alterada | Se envía una factura con datos bancarios modificados o por un servicio inexistente |
| Suplantación de cliente | Un falso cliente pide devoluciones o cambios de destino de mercadería |
| Falso abogado o asesor | Pagos urgentes vinculados a supuestas operaciones legales o adquisiciones |
| Desvío de nómina | Un falso funcionario pide cambiar la cuenta donde cobra su salario |

## Por qué funcionan

- Usan **información real**: nombres, montos, números de factura, estilo de redacción.
- Llegan en momentos de **presión**: cierres de mes, viajes de directivos, feriados.
- Explotan la **cultura de obediencia** y el temor a demorar un pago importante.
- Una vez transferido, el dinero suele moverse rápidamente entre cuentas, lo que dificulta recuperarlo.

> Ningún control tecnológico reemplaza un procedimiento de verificación cumplido sin excepciones.', 'Una importadora pagaba mensualmente a un proveedor del exterior. El correo del proveedor fue comprometido y la empresa recibió, desde la dirección real, una factura correcta con una nota: "por auditoría, use esta nueva cuenta". Como el procedimiento interno exigía verificar cambios bancarios por teléfono con el contacto registrado, el fraude se detectó antes de pagar.', null, 'Haga una lista de los momentos del año en que su área está bajo mayor presión (cierres, vacaciones, viajes). Son los momentos de mayor riesgo de fraude.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('d7885f23-de3a-4819-a196-66852a8301e7', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 'bbd07d59-a876-4020-ad90-77a25cd4fe2f', 'module', 'Evaluación: Panorama de los fraudes financieros digitales');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9ec98be1-0d64-407a-a73f-9af887f09ac7', 'd7885f23-de3a-4819-a196-66852a8301e7', 1, '¿Qué caracteriza al compromiso de correo empresarial (BEC)?', '["El uso de cuentas de correo reales o imitadas para desviar pagos","Un fallo de Internet","Un virus que borra archivos","Un error contable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9ec98be1-0d64-407a-a73f-9af887f09ac7', 0, 'El atacante interviene en conversaciones reales para desviar o provocar pagos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ada2d990-3d77-434c-a433-72a354435564', 'd7885f23-de3a-4819-a196-66852a8301e7', 2, 'Un correo desde la dirección real del proveedor informa un cambio de cuenta. ¿Es confiable?', '["Sí, si incluye logo","Sí, la dirección es real","No necesariamente: la cuenta pudo ser comprometida","Sí, si el monto es bajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ada2d990-3d77-434c-a433-72a354435564', 2, 'Aunque el remitente sea real, el cambio debe verificarse por otro canal.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('09976b1c-b334-46af-a528-5abe0f51df99', 'd7885f23-de3a-4819-a196-66852a8301e7', 3, '¿Cuándo aumenta el riesgo de fraude?', '["Solo los lunes","Solo con montos pequeños","En momentos de presión como cierres o viajes de directivos","Nunca cambia"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('09976b1c-b334-46af-a528-5abe0f51df99', 2, 'Los atacantes aprovechan la prisa y la ausencia de quienes podrían verificar.');
insert into public.course_modules (id, course_id, position, title, summary) values ('4f7cad27-f03d-4bc0-a2ad-535e7c58641d', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 2, 'Señales de alerta en instrucciones de pago', 'Las instrucciones fraudulentas suelen presentar cambios de datos bancarios, urgencia, confidencialidad, canales inusuales, países o bancos nuevos y presión para saltar controles. Detectarlas exige comparar cada pedido con el historial y el procedimiento establecido.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ca4b3eb8-143b-45a6-a01e-e2f4044f69cc', '4f7cad27-f03d-4bc0-a2ad-535e7c58641d', 1, 'Lista de verificación de señales', '## Señales en el pedido

- **Cambio de cuenta bancaria**, de banco o de país del beneficiario.
- Cuenta a nombre de una persona o empresa **distinta** del proveedor.
- **Urgencia** inusual o amenaza de consecuencias ("perderemos el contrato").
- Pedido de **confidencialidad** o de no consultar con nadie.
- Instrucción de **saltar** el sistema de compras o el circuito de aprobación.
- Montos ligeramente distintos o pagos fraccionados para evitar límites de aprobación.
- El directivo "no puede atender llamadas" y solo se comunica por correo o mensaje.

## Señales en el canal

- Dominio parecido al real (una letra cambiada, otro sufijo).
- Respuesta a una dirección distinta del remitente (campo "Responder a").
- Cambio de idioma, de firma o de forma de redactar.
- Nuevos participantes en la conversación sin presentación.
- Documentos en formatos editables cuando habitualmente llegan en PDF, o PDF con datos que no coinciden con facturas anteriores.

## Comparar con el historial

Antes de procesar, compare con las **facturas y pagos anteriores** del mismo proveedor: banco, cuenta, titular, montos, periodicidad y persona de contacto. Cualquier diferencia exige verificación.

## Datos maestros de proveedores

La mayoría de los desvíos se producen al **modificar el registro del proveedor** en el sistema. Por eso:
- Los cambios en datos maestros deben hacerse por personas distintas de quienes pagan.
- Todo cambio debe quedar registrado con el respaldo de la verificación realizada.', 'Una analista de cuentas por pagar notó que una factura de un proveedor local indicaba un banco del extranjero. Al comparar con las 12 facturas anteriores, todas eran de un banco local. La verificación telefónica confirmó el intento de fraude.', 'Un viernes a las 17:30, tesorería recibe un correo del gerente general (que está de viaje): "Necesito que hoy se transfieran USD 38.000 a este estudio jurídico por una operación confidencial. No lo comente. Confirme por este medio cuando esté hecho". Identifique todas las señales de alerta y redacte la respuesta que debería dar tesorería.', 'Revise el registro de un proveedor de su empresa y anote qué datos deberían verificarse ante cualquier pedido de cambio.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('6cb7d15a-dbe8-4f73-ab67-00f09437665a', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', '4f7cad27-f03d-4bc0-a2ad-535e7c58641d', 'module', 'Evaluación: Señales de alerta en instrucciones de pago');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4106a57d-1e5c-40aa-ac06-676aa7298a95', '6cb7d15a-dbe8-4f73-ab67-00f09437665a', 1, '¿Cuál de estas es una señal de alerta en una instrucción de pago?', '["La factura llega en la fecha habitual","El pago coincide con la orden de compra","El contacto es el de siempre por teléfono","La cuenta destino está a nombre de un tercero distinto del proveedor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4106a57d-1e5c-40aa-ac06-676aa7298a95', 3, 'El titular de la cuenta debe coincidir con el proveedor.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ee6637b3-5120-45e2-a16a-8fb2205283ac', '6cb7d15a-dbe8-4f73-ab67-00f09437665a', 2, '¿Qué revisar en el campo "Responder a" de un correo?', '["Que no dirija la respuesta a una dirección distinta del remitente","El tamaño de letra","Nada","Que exista"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ee6637b3-5120-45e2-a16a-8fb2205283ac', 0, 'Los atacantes desvían las respuestas a direcciones que controlan.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('66a0d5b8-a380-40b4-a880-2ef2d7f55506', '6cb7d15a-dbe8-4f73-ab67-00f09437665a', 3, '¿Por qué los cambios en datos maestros de proveedores deben hacerlos personas distintas de quienes pagan?', '["Para aplicar segregación de funciones y evitar que un solo error o fraude prospere","Por comodidad","Porque lo exige el banco","No es necesario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('66a0d5b8-a380-40b4-a880-2ef2d7f55506', 0, 'La segregación de funciones obliga a que al menos dos personas intervengan.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6229b063-3a86-4eb6-af2a-c6ee462d97ec', '6cb7d15a-dbe8-4f73-ab67-00f09437665a', 4, 'Un pago dividido en varios montos menores puede indicar:', '["Una promoción","Eficiencia","Un intento de evitar límites de aprobación","Un pago anticipado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6229b063-3a86-4eb6-af2a-c6ee462d97ec', 2, 'Fraccionar pagos es una técnica para eludir controles.');
insert into public.course_modules (id, course_id, position, title, summary) values ('f21f4b26-0b14-4a28-a3ac-fc9659916eea', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 3, 'Verificación de instrucciones y protocolos de prevención', 'La defensa más eficaz es un protocolo escrito: verificación por canal independiente con contactos registrados de antemano, doble autorización, segregación de funciones, límites por monto y registro de cada verificación. El protocolo se cumple sin excepciones, incluso ante pedidos de directivos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('765ce6af-d22a-447a-a4fb-0931167e6b89', 'f21f4b26-0b14-4a28-a3ac-fc9659916eea', 1, 'Verificar sin excepciones', '## Verificación por canal independiente (devolución de llamada)

1. **No use** los datos de contacto que vienen en el pedido.
2. Llame al **contacto registrado previamente** en el sistema o en el contrato.
3. Pregunte de forma abierta: *"¿Ustedes solicitaron un cambio de cuenta?"* en lugar de *"¿Me confirma que cambiaron a la cuenta terminada en 123?"*.
4. **Registre** fecha, hora, persona contactada y resultado.
5. Si no logra confirmar, **no procese** el cambio ni el pago.

## Cuándo verificar obligatoriamente

- Alta de un nuevo beneficiario.
- Cambio de datos bancarios de proveedores, clientes o funcionarios.
- Pagos urgentes fuera del calendario.
- Instrucciones de directivos recibidas por correo o mensajería.
- Pagos al exterior o en monedas inusuales.

## Directivos: autorizar la verificación

La dirección debe **declarar por escrito** que ningún pedido suyo exime del procedimiento y que verificar nunca será considerado una falta de confianza. Esto protege al personal frente a la presión del "jefe apurado".', 'Una empresa de servicios estableció una regla: "Ningún cambio bancario se aplica sin llamada de verificación registrada en el sistema". Cuando un falso proveedor insistió por correo durante tres días, el sistema simplemente no permitió el cambio sin el registro de verificación.', null, 'Redacte el guion de una llamada de verificación para su área, con preguntas abiertas y los datos que deben registrarse.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('57b95d20-e3b7-4fe5-a0ed-3e886dfa6812', 'f21f4b26-0b14-4a28-a3ac-fc9659916eea', 2, 'Diseño del protocolo de prevención', '## Componentes de un protocolo eficaz

1. **Segregación de funciones:** quien registra proveedores no aprueba pagos; quien aprueba no ejecuta.
2. **Doble autorización** en la banca electrónica, con montos escalonados.
3. **Límites por monto** y aprobaciones adicionales para pagos al exterior o urgentes.
4. **Contactos de verificación registrados** al dar de alta a cada proveedor.
5. **Calendario de pagos**: los pagos fuera de calendario requieren justificación y verificación.
6. **Registro** de todas las verificaciones y aprobaciones.
7. **Protección de cuentas de correo**: autenticación multifactor obligatoria, alertas de reglas de reenvío sospechosas.
8. **Comunicación a proveedores**: informarles que la empresa nunca solicita cambios bancarios solo por correo.
9. **Capacitación periódica** y simulaciones.
10. **Revisión periódica** del cumplimiento por auditoría interna.

## Indicadores

- Porcentaje de cambios bancarios con verificación registrada (meta: 100%).
- Intentos de fraude detectados y reportados.
- Excepciones al protocolo (meta: 0) y su justificación.', null, 'En una empresa mediana, una sola persona de administración registra proveedores, carga pagos en la banca electrónica y los aprueba con un token propio. Identifique los riesgos y proponga un rediseño del circuito con al menos cuatro controles, considerando que el área tiene solo tres personas.', 'Evalúe el circuito de pagos de su empresa con los diez componentes del protocolo e indique cuáles se cumplen, cuáles parcialmente y cuáles no.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('55337c9b-9218-469a-acf7-cfc3f384626f', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 'f21f4b26-0b14-4a28-a3ac-fc9659916eea', 'module', 'Evaluación: Verificación de instrucciones y protocolos de prevención');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f0314b0a-b5e5-4fb7-a4d6-bc81a61eba27', '55337c9b-9218-469a-acf7-cfc3f384626f', 1, 'En una llamada de verificación, ¿qué pregunta es mejor?', '["\"¿Ustedes solicitaron algún cambio de cuenta?\"","\"¿Está todo bien?\"","\"¿Me confirma la cuenta terminada en 123?\"","\"¿Puedo pagar ya?\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f0314b0a-b5e5-4fb7-a4d6-bc81a61eba27', 0, 'Las preguntas abiertas evitan sugerir la respuesta que el estafador espera.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c2a9dc68-007c-4641-a423-cd109695104e', '55337c9b-9218-469a-acf7-cfc3f384626f', 2, '¿Qué número debe usarse para verificar un cambio bancario?', '["El que aparece en el correo del pedido","El de la firma del correo","Cualquiera encontrado en Internet","El registrado previamente en el sistema o contrato"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c2a9dc68-007c-4641-a423-cd109695104e', 3, 'Los datos del pedido pueden estar controlados por el atacante.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('10485221-3f61-4730-ac11-29568c23415c', '55337c9b-9218-469a-acf7-cfc3f384626f', 3, '¿Qué es la segregación de funciones?', '["Que una persona haga todo para mayor eficiencia","Distribuir registro, aprobación y ejecución entre distintas personas","Tercerizar la contabilidad","Separar oficinas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('10485221-3f61-4730-ac11-29568c23415c', 1, 'Reduce la posibilidad de que un error o fraude pase sin ser detectado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2653134a-4636-4112-a7de-12b58da21781', '55337c9b-9218-469a-acf7-cfc3f384626f', 4, 'Un directivo exige saltar la verificación por urgencia. Según un buen protocolo:', '["Se posterga sin avisar","Se paga sin verificar","Se paga la mitad","La verificación se mantiene; la dirección ya autorizó verificar siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2653134a-4636-4112-a7de-12b58da21781', 3, 'El protocolo no admite excepciones, y la dirección debe respaldarlo por escrito.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c878d3d5-7b0a-4059-a7bb-5d1f200bd614', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 4, 'Respuesta ante un fraude consumado', 'Si se realizó un pago fraudulento, cada minuto cuenta: avisar de inmediato al banco para intentar detener la transferencia, informar a la dirección y a seguridad, preservar evidencias, presentar la denuncia ante las autoridades competentes y revisar qué control falló.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('0e2b6095-eae9-4e4e-a122-ee99ad19370f', 'c878d3d5-7b0a-4059-a7bb-5d1f200bd614', 1, 'Las primeras horas', '## Acciones inmediatas

1. **Contacte al banco** de la empresa por el canal de emergencias o a su ejecutivo de cuenta. Solicite intentar detener o recuperar la transferencia y que el banco contacte a la entidad receptora.
2. **Informe** a su jefe, a la gerencia financiera y al área de seguridad o tecnología.
3. **No borre nada:** conserve correos (con encabezados), mensajes, comprobantes, registros de llamadas.
4. **Proteja cuentas:** si se sospecha compromiso del correo, cambio de contraseñas, revisión de reglas de reenvío y de accesos, según indique el área técnica.
5. **Avise al proveedor o cliente suplantado** por un canal seguro: pueden estar afectados otros clientes.
6. **Denuncie** ante las autoridades competentes de su país (policía especializada en delitos informáticos o fiscalía) con las evidencias reunidas.

## Después del incidente

- Análisis de causa: ¿qué control falló o no existía?
- Acciones correctivas y actualización del protocolo.
- Comunicación interna, sin buscar culpables, para que el aprendizaje llegue a todos.
- Evaluación de obligaciones de notificación (por ejemplo, si se expusieron datos personales), con asesoramiento legal.

> Ocultar un pago fraudulento por vergüenza es el peor error posible: reduce casi a cero la posibilidad de recuperar el dinero.', 'Una distribuidora detectó a las dos horas que había pagado a una cuenta fraudulenta. Llamó de inmediato al banco, que contactó a la entidad receptora: se logró congelar parte de los fondos antes de que fueran retirados.', 'Contabilidad descubre en la conciliación mensual que un pago de hace 20 días se hizo a una cuenta que no es del proveedor. Nadie lo había notado. Describa las acciones a seguir ahora y qué controles habrían permitido detectarlo antes.', 'Obtenga y registre el contacto de emergencias de los bancos con los que opera su empresa, y verifique quién está autorizado a solicitar la detención de una transferencia.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('002b2f07-f3cd-420e-ad6f-7adfe6ac61d7', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 'c878d3d5-7b0a-4059-a7bb-5d1f200bd614', 'module', 'Evaluación: Respuesta ante un fraude consumado');
insert into public.questions (id, assessment_id, position, prompt, options) values ('82f35438-f08b-44a3-a847-415df5d41a7e', '002b2f07-f3cd-420e-ad6f-7adfe6ac61d7', 1, '¿Cuál es la primera acción tras detectar un pago fraudulento?', '["Borrar los correos","Esperar la conciliación del mes","Contactar de inmediato al banco","Enviar un reclamo al estafador"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('82f35438-f08b-44a3-a847-415df5d41a7e', 2, 'La rapidez aumenta la posibilidad de detener los fondos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0123e8e0-615d-4788-af3d-36b184539959', '002b2f07-f3cd-420e-ad6f-7adfe6ac61d7', 2, '¿Qué hacer con los correos del fraude?', '["Reenviarlos a todos","Imprimirlos y destruir el original","Borrarlos","Conservarlos como evidencia, con sus encabezados"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0123e8e0-615d-4788-af3d-36b184539959', 3, 'Las evidencias son necesarias para el banco, la denuncia y el análisis técnico.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('86003bee-e7e2-4400-a629-47ca008ff335', '002b2f07-f3cd-420e-ad6f-7adfe6ac61d7', 3, '¿Por qué avisar al proveedor suplantado?', '["No es necesario","Para cambiar de proveedor","Para cobrarle el dinero","Porque su correo puede estar comprometido y afectar a otros clientes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('86003bee-e7e2-4400-a629-47ca008ff335', 3, 'El compromiso puede estar del lado del proveedor.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('146497e0-12ab-419c-aaf6-09c68467d8a0', '5f1d9236-ba64-4506-af83-29e9bc0f1e0d', 'final', 'Evaluación final: Prevención de fraudes digitales empresariales', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('a4eeaef5-afc9-440e-ad2c-e06101ba5f83', '146497e0-12ab-419c-aaf6-09c68467d8a0', 1, '¿Qué control detiene con mayor eficacia la suplantación de proveedores?', '["Cambiar la contraseña cada semana","Un antivirus","Pagar más rápido","La verificación por canal independiente con el contacto registrado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a4eeaef5-afc9-440e-ad2c-e06101ba5f83', 3, 'La llamada al contacto registrado detecta pedidos falsos aunque el correo parezca real.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('366535f6-e882-4062-aed5-cbc8bd683c76', '146497e0-12ab-419c-aaf6-09c68467d8a0', 2, 'El fraude del CEO se caracteriza por:', '["Un falso directivo que ordena un pago urgente y confidencial","Un error del banco","Un aumento salarial","Una auditoría externa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('366535f6-e882-4062-aed5-cbc8bd683c76', 0, 'Explota la autoridad, la urgencia y la confidencialidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f8a80a30-148e-4411-a2d3-e917fa453b20', '146497e0-12ab-419c-aaf6-09c68467d8a0', 3, 'Un funcionario pide por correo cambiar la cuenta donde cobra su salario. ¿Qué hace RRHH?', '["Responde al correo pidiendo el número","Lo cambia","Lo rechaza sin avisar","Lo verifica personalmente o por un canal registrado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f8a80a30-148e-4411-a2d3-e917fa453b20', 3, 'El desvío de nómina es una modalidad conocida.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a4e28f47-43fc-4b42-acdf-2dd2de718134', '146497e0-12ab-419c-aaf6-09c68467d8a0', 4, '¿Qué significa doble autorización?', '["Que el banco envía dos correos","Que el pago se hace dos veces","Que el proveedor firma dos veces","Que se requieren dos personas para aprobar un pago"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a4e28f47-43fc-4b42-acdf-2dd2de718134', 3, 'Reduce errores y fraudes al exigir la intervención de dos personas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('981e2931-e0ec-4808-a59c-fafa506e6d8d', '146497e0-12ab-419c-aaf6-09c68467d8a0', 5, 'Una factura habitual llega ahora con un banco del extranjero. ¿Qué indica?', '["Una señal de alerta que exige verificación","Un descuento","Una mejora del proveedor","Nada relevante"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('981e2931-e0ec-4808-a59c-fafa506e6d8d', 0, 'Los cambios de banco o país son señales clásicas de fraude.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ce162496-dca7-43bd-a5dd-1e0eca6f91f0', '146497e0-12ab-419c-aaf6-09c68467d8a0', 6, '¿Qué ventaja tienen los contactos de verificación registrados al dar de alta a un proveedor?', '["Aceleran los pagos sin control","Ninguna","Permiten verificar con datos que el atacante no controla","Evitan facturas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ce162496-dca7-43bd-a5dd-1e0eca6f91f0', 2, 'Se obtienen antes de cualquier posible engaño.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ea79aaab-e6fb-4c5c-a140-2f1bf475614f', '146497e0-12ab-419c-aaf6-09c68467d8a0', 7, '¿Por qué no hay que ocultar un pago fraudulento?', '["Da igual ocultarlo","Porque es obligatorio por contrato","Porque la demora reduce la posibilidad de recuperar el dinero","Porque el banco lo devuelve siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ea79aaab-e6fb-4c5c-a140-2f1bf475614f', 2, 'Las primeras horas son decisivas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('72d016fe-a1a0-4ae2-a989-41fc36dbb438', '146497e0-12ab-419c-aaf6-09c68467d8a0', 8, '¿Qué protección del correo reduce el riesgo de compromiso de cuentas?', '["Autenticación multifactor","Responder rápido","Fondos de colores","Firmas más largas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('72d016fe-a1a0-4ae2-a989-41fc36dbb438', 0, 'MFA impide el acceso aunque la contraseña se filtre.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('64e6ce4b-5a13-4d89-a405-85506c45380e', '146497e0-12ab-419c-aaf6-09c68467d8a0', 9, '¿Qué indicador refleja el cumplimiento del protocolo?', '["Cantidad de correos recibidos","Horas extra","Número de proveedores","Porcentaje de cambios bancarios con verificación registrada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('64e6ce4b-5a13-4d89-a405-85506c45380e', 3, 'La meta es que el 100% de los cambios esté verificado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5268941e-1da8-4361-a554-e33f7516ecb6', '146497e0-12ab-419c-aaf6-09c68467d8a0', 10, 'En una pequeña área de tres personas, ¿cómo aplicar segregación de funciones?', '["Distribuyendo registro, aprobación y ejecución entre ellas y con aprobación de gerencia en montos altos","Tercerizando el correo","No es posible","Que una persona haga todo con supervisión anual"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5268941e-1da8-4361-a554-e33f7516ecb6', 0, 'Incluso equipos pequeños pueden repartir funciones críticas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5384acdb-a714-4628-a92a-abc12333b50d', '146497e0-12ab-419c-aaf6-09c68467d8a0', 11, 'Al verificar, el contacto del proveedor no atiende. ¿Qué hace?', '["Usa el número del correo","No procesa hasta lograr la confirmación","Pide confirmación por WhatsApp al número del pedido","Procesa el cambio igual"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5384acdb-a714-4628-a92a-abc12333b50d', 1, 'Sin verificación no se aplica el cambio.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('05132a5c-5f86-4e06-abde-d9f7f9e2026c', '146497e0-12ab-419c-aaf6-09c68467d8a0', 12, 'Después de un fraude, ¿cuál es el enfoque correcto?', '["Analizar qué control falló y mejorar el protocolo","Cambiar de banco","No comunicarlo","Buscar un culpable y cerrar el tema"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('05132a5c-5f86-4e06-abde-d9f7f9e2026c', 0, 'El aprendizaje organizacional evita que se repita.');

-- CS-006 · Gestión y reporte de incidentes de seguridad (v1.0.0)
delete from public.courses where id = '006564bb-2e94-45ba-ad1d-f820beb180f1';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('006564bb-2e94-45ba-ad1d-f820beb180f1', null, 'CS-006', 'Gestión y reporte de incidentes de seguridad', (select id from public.course_categories where code = 'CS'), 'Curso que prepara a los funcionarios y a los responsables de área para identificar incidentes de seguridad de la información, comunicarlos por los canales correctos, tomar las acciones iniciales adecuadas, preservar evidencias y cumplir sus responsabilidades durante la respuesta.', 'Todos los funcionarios; con contenidos específicos para supervisores, jefaturas y puntos de contacto de seguridad de cada área.', 'intermedio', 140, array['Distinguir un evento, un incidente y una vulnerabilidad de seguridad.','Identificar las señales de los incidentes más comunes en el puesto de trabajo.','Reportar incidentes por el canal oficial con la información necesaria.','Aplicar las acciones iniciales correctas y evitar las que agravan el daño.','Preservar evidencias digitales y físicas.','Describir los roles y responsabilidades en el ciclo de respuesta a incidentes.']::text[], array['CS-001 Ciberseguridad para todos los funcionarios.']::text[], array['Detección de incidentes','Comunicación de crisis','Respuesta inicial a incidentes']::text[], 75, 12, false, null, '{"references":[{"title":"NIST Special Publication 800-61: Computer Security Incident Handling Guide (y su revisión vigente)","publisher":"National Institute of Standards and Technology (NIST, EE. UU.)"},{"title":"ISO/IEC 27035 — Gestión de incidentes de seguridad de la información (referencia general)","publisher":"International Organization for Standardization (ISO) / IEC"},{"title":"Report a Cyber Issue / Incident Response resources","publisher":"Cybersecurity and Infrastructure Security Agency (CISA, EE. UU.)","url":"https://www.cisa.gov/report"}],"resources":[{"title":"Formulario de reporte de incidentes","description":"Campos mínimos: quién, qué, cuándo, dónde, información afectada y acciones."},{"title":"Tarjeta de acciones iniciales","description":"Qué hacer y qué evitar, para tener junto al puesto de trabajo."},{"title":"Guía para un ejercicio de mesa","description":"Escenario, preguntas y registro de mejoras."},{"title":"Registro de cadena de custodia","description":"Plantilla para documentar entrega de evidencias."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('4f8b9108-8aa2-4be9-a9a0-8d0ff17e6043', '006564bb-2e94-45ba-ad1d-f820beb180f1', 1, 'Identificación de incidentes', 'Un incidente de seguridad es un evento que compromete o puede comprometer la confidencialidad, integridad o disponibilidad de la información. Reconocer sus señales tempranas —en el equipo, en las cuentas, en el correo o en el entorno físico— permite reaccionar antes de que el daño crezca.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('eff306eb-d3bc-420a-ad37-25d45d7ce41a', '4f8b9108-8aa2-4be9-a9a0-8d0ff17e6043', 1, '¿Qué es un incidente de seguridad?', '## Conceptos básicos

- **Evento:** cualquier suceso observable en un sistema o proceso (un inicio de sesión, una alerta del antivirus).
- **Incidente:** un evento o serie de eventos que **compromete o amenaza** la confidencialidad, integridad o disponibilidad de la información o de los sistemas, o que viola políticas de seguridad.
- **Vulnerabilidad:** una debilidad que podría ser aprovechada (un equipo sin actualizar, una puerta sin cerrar).

No hace falta que usted determine si algo "es" un incidente: **si tiene dudas, repórtelo**. El equipo responsable lo evaluará.

## Tipos de incidentes frecuentes

| Tipo | Ejemplos |
|---|---|
| Ingeniería social | Phishing exitoso, entrega de credenciales, fraude por suplantación |
| Malware | Infección, ransomware, comportamiento extraño del equipo |
| Acceso no autorizado | Inicios de sesión desconocidos, cuentas compartidas, cambios no realizados por usted |
| Fuga de información | Envío erróneo, publicación indebida, pérdida de documentos |
| Pérdida o robo | Computadoras, teléfonos, memorias, documentos |
| Indisponibilidad | Sistemas caídos por ataques o fallas |
| Físicos | Accesos indebidos a áreas restringidas, personas no identificadas |
| Uso indebido | Uso de sistemas fuera de su finalidad, violación de políticas |

## Señales de alerta en su puesto

- El equipo se vuelve **muy lento** de repente, aparecen ventanas o programas desconocidos.
- Archivos con **extensiones extrañas** o que no se pueden abrir; notas de rescate.
- **Notificaciones de inicio de sesión** o de cambio de contraseña que usted no realizó.
- Contactos que reciben **mensajes que usted no envió**.
- **Correos en "Enviados"** que no escribió o reglas de reenvío desconocidas.
- El antivirus fue **desactivado** sin su intervención.
- Personas desconocidas en áreas restringidas o pidiendo acceso.', 'Un asistente notó que varios clientes le respondían correos que él nunca había enviado. Lo reportó de inmediato: su cuenta había sido comprometida y el atacante tenía una regla que reenviaba los correos con facturas. Se cortó el acceso en menos de una hora.', null, 'Revise en su correo si existen reglas de reenvío o filtros que usted no configuró, y revise la actividad reciente de inicios de sesión si su servicio lo permite.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('0d046276-5335-4003-a31d-1c84cc19b3e3', '006564bb-2e94-45ba-ad1d-f820beb180f1', '4f8b9108-8aa2-4be9-a9a0-8d0ff17e6043', 'module', 'Evaluación: Identificación de incidentes');
insert into public.questions (id, assessment_id, position, prompt, options) values ('87392809-4c05-47cc-ad20-514c4f67e666', '0d046276-5335-4003-a31d-1c84cc19b3e3', 1, '¿Qué es un incidente de seguridad?', '["Cualquier inicio de sesión","Un correo publicitario","Un evento que compromete o amenaza la confidencialidad, integridad o disponibilidad","Una actualización del sistema"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('87392809-4c05-47cc-ad20-514c4f67e666', 2, 'No todo evento es un incidente, pero ante la duda se reporta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7efb7659-ea47-4393-afc9-718f3886bd2d', '0d046276-5335-4003-a31d-1c84cc19b3e3', 2, 'Si no está seguro de que algo sea un incidente, debe:', '["Ignorarlo","Esperar a estar seguro","Investigarlo por su cuenta","Reportarlo para que lo evalúe el equipo responsable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7efb7659-ea47-4393-afc9-718f3886bd2d', 3, 'La evaluación corresponde a los responsables; la demora agrava los daños.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5733bacf-22b1-4a97-ac6e-4c2d207f8652', '0d046276-5335-4003-a31d-1c84cc19b3e3', 3, '¿Cuál es una señal de cuenta comprometida?', '["Que el correo tenga carpetas","Recibir un boletín interno","Contactos que reciben mensajes que usted no envió","Recibir publicidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5733bacf-22b1-4a97-ac6e-4c2d207f8652', 2, 'Indica que otra persona está usando su cuenta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e200f06d-15dc-473e-aa3b-d5e4a2a4a968', '0d046276-5335-4003-a31d-1c84cc19b3e3', 4, 'Un equipo sin actualizar es un ejemplo de:', '["Vulnerabilidad","Fuga de información","Evento normal sin riesgo","Incidente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e200f06d-15dc-473e-aa3b-d5e4a2a4a968', 0, 'Es una debilidad que podría aprovecharse.');
insert into public.course_modules (id, course_id, position, title, summary) values ('04487804-883d-495b-a4f2-057e4a420778', '006564bb-2e94-45ba-ad1d-f820beb180f1', 2, 'Canales de comunicación y reporte', 'Los incidentes se reportan de inmediato por el canal oficial, con información clara sobre qué ocurrió, cuándo, qué sistemas o datos se afectan y qué acciones se tomaron. Si el canal habitual puede estar comprometido, se usa un canal alternativo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('96a265b4-51eb-4bef-a93e-39fa4f996c53', '04487804-883d-495b-a4f2-057e4a420778', 1, 'Reportar bien y a tiempo', '## Canales habituales

Cada empresa define los suyos. Los más comunes son:

- **Mesa de ayuda o soporte** (sistema de tickets, teléfono interno).
- **Correo o formulario de seguridad.**
- **Botón de reporte de phishing** en el correo.
- **Supervisor directo** como canal complementario.
- **Teléfono de emergencia** para incidentes graves fuera del horario.

> Si sospecha que su correo o su equipo están comprometidos, **reporte por teléfono o en persona**, no desde el canal posiblemente afectado.

## Información que debe incluir el reporte

1. **Quién** reporta y cómo contactarlo.
2. **Qué** pasó: descripción breve y objetiva.
3. **Cuándo** se detectó y, si se sabe, cuándo comenzó.
4. **Dónde:** equipo, sistema, ubicación, cuentas involucradas.
5. **Qué información** podría estar afectada (datos de clientes, financieros, etc.).
6. **Qué hizo** usted hasta ahora.

## Qué no hacer al comunicar

- No difundir el incidente en grupos de chat ni redes sociales.
- No comunicarse con medios, clientes o autoridades por iniciativa propia: la comunicación externa la hacen los responsables designados.
- No especular ni culpar a personas.
- No minimizar ("seguro no es nada") ni demorar el reporte por vergüenza.

## Plazos

La rapidez es crítica. Además, según la normativa de cada país y los contratos, la empresa puede tener **plazos legales** para notificar ciertos incidentes a autoridades o personas afectadas. Un reporte tardío puede impedir cumplirlos.', 'Una cajera notó que un técnico "de mantenimiento" sin identificación quería conectar un dispositivo a la computadora de caja. No lo permitió, llamó a su supervisor y reportó a seguridad. Se confirmó que no había ningún mantenimiento programado.', 'Un jefe de área detecta que su computadora muestra una nota pidiendo un rescate en criptomonedas. Su primera idea es enviar un correo a todo el personal avisando. ¿Es correcto? ¿Qué canal y qué información debería usar para reportar?', 'Complete la ficha de contactos de seguridad de su empresa: canal principal, canal alternativo y teléfono de emergencia.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('7e40dcff-718d-4c70-a2af-cdfec1108364', '006564bb-2e94-45ba-ad1d-f820beb180f1', '04487804-883d-495b-a4f2-057e4a420778', 'module', 'Evaluación: Canales de comunicación y reporte');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a90d6f13-4e08-4bad-aed1-2127459abc9f', '7e40dcff-718d-4c70-a2af-cdfec1108364', 1, 'Sospecha que su correo está comprometido. ¿Cómo reporta?', '["Por ese mismo correo","No reporta","Por teléfono o en persona","Por redes sociales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a90d6f13-4e08-4bad-aed1-2127459abc9f', 2, 'El canal afectado puede estar bajo control del atacante.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f2e5b326-3184-44fa-a1f5-9faae188ae40', '7e40dcff-718d-4c70-a2af-cdfec1108364', 2, '¿Qué datos debe incluir un reporte?', '["Solo su nombre","Su opinión sobre el culpable","Qué, cuándo, dónde, información afectada y acciones realizadas","Solo una captura de pantalla"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f2e5b326-3184-44fa-a1f5-9faae188ae40', 2, 'Permite evaluar y priorizar la respuesta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9731e6b9-5ce1-45bd-a586-1d712d65b59a', '7e40dcff-718d-4c70-a2af-cdfec1108364', 3, '¿Quién comunica un incidente a clientes o medios?', '["Los responsables designados por la empresa","El primero que lo detecta","Cualquier funcionario","Nadie nunca"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9731e6b9-5ce1-45bd-a586-1d712d65b59a', 0, 'La comunicación externa debe ser coordinada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c662547c-b0ea-470c-a254-311ee9546319', '7e40dcff-718d-4c70-a2af-cdfec1108364', 4, '¿Por qué la demora en reportar puede tener consecuencias legales?', '["Porque la ley prohíbe reportar","Porque se pierde la garantía del equipo","No tiene consecuencias","Puede impedir cumplir plazos de notificación exigidos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c662547c-b0ea-470c-a254-311ee9546319', 3, 'Algunas normativas y contratos fijan plazos de notificación.');
insert into public.course_modules (id, course_id, position, title, summary) values ('007c75d9-4ef7-4dfa-a4ff-dae935e3721e', '006564bb-2e94-45ba-ad1d-f820beb180f1', 3, 'Acciones iniciales y preservación de evidencias', 'Las acciones iniciales buscan contener el daño sin destruir evidencias: desconectar de la red si el procedimiento lo indica, no apagar ni borrar, no intentar "arreglar" por cuenta propia, anotar lo observado y seguir las instrucciones del equipo responsable.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('730f7f84-2b1a-4d8b-ad38-b808fc9b10d0', '007c75d9-4ef7-4dfa-a4ff-dae935e3721e', 1, 'Qué hacer y qué no hacer', '## Acciones iniciales recomendadas

| Situación | Acción inicial |
|---|---|
| Equipo con posible malware o ransomware | Desconectar de la red (cable y Wi-Fi) si el procedimiento lo indica; **no apagar**; reportar |
| Credenciales entregadas en un sitio falso | Reportar y cambiar la contraseña desde un equipo seguro según indicaciones |
| Pérdida o robo de dispositivo | Reportar de inmediato para bloqueo y borrado remoto |
| Envío erróneo de información | Reportar; no reenviar más; según indicaciones, pedir eliminación al receptor |
| Persona no autorizada en un área | Avisar a seguridad física; no confrontar si hay riesgo |

## Lo que NO debe hacer

- **Apagar o reiniciar** el equipo sin instrucciones (se pierde información en memoria útil para la investigación).
- **Borrar** correos, archivos, mensajes o registros.
- **Ejecutar herramientas** de limpieza o "antivirus milagrosos" descargados.
- **Pagar** rescates o negociar con atacantes.
- **Investigar** por su cuenta, acceder a otros sistemas o "probar" el enlace malicioso.
- **Reinstalar** el sistema.

## Preservación de evidencias

La evidencia permite entender qué ocurrió, reparar correctamente, cumplir obligaciones legales y, si corresponde, presentar denuncias.

- **Conserve** los mensajes originales (correo con encabezados, mensajes de chat, SMS).
- **Anote** de inmediato: hora, lo que vio, mensajes en pantalla, acciones realizadas. Una **foto de la pantalla con el teléfono** puede ser útil.
- **No manipule** el equipo más de lo indicado.
- **Entregue** dispositivos y documentos al responsable, registrando quién los recibe (cadena de custodia).
- En incidentes físicos, **no altere** el lugar.

## Cadena de custodia

Es el registro de **quién tuvo una evidencia, cuándo y qué hizo con ella**. Garantiza que no fue alterada y puede ser necesaria si el caso llega a instancias legales.', 'En una distribuidora, el antivirus alertó de un archivo malicioso. El empleado no apagó la computadora: desconectó el cable de red, sacó una foto de la alerta, anotó la hora y llamó a soporte. El análisis permitió identificar el correo de origen y bloquearlo para toda la empresa.', 'Un analista ve que sus archivos tienen la extensión ".locked" y hay una nota de rescate. Un compañero le sugiere reiniciar la computadora y restaurar una copia de seguridad que tiene en un disco externo personal. Evalúe la sugerencia y describa la secuencia correcta de acciones.', 'Redacte, en una tarjeta, las cinco acciones que debe hacer y las cinco que debe evitar ante un incidente en su equipo, y colóquela cerca de su puesto.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('41073daf-fb0a-4c34-aed8-e6b05ff66e31', '006564bb-2e94-45ba-ad1d-f820beb180f1', '007c75d9-4ef7-4dfa-a4ff-dae935e3721e', 'module', 'Evaluación: Acciones iniciales y preservación de evidencias');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e250fb72-65f9-4712-ab26-83e1b2bf772d', '41073daf-fb0a-4c34-aed8-e6b05ff66e31', 1, 'Ante un posible ransomware, ¿qué conviene evitar?', '["Reportar","Anotar la hora","Desconectar de la red según el procedimiento","Apagar el equipo sin instrucciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e250fb72-65f9-4712-ab26-83e1b2bf772d', 3, 'Apagar puede destruir información útil para la investigación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('658b015b-6660-4cbb-a5d7-7428104ac810', '41073daf-fb0a-4c34-aed8-e6b05ff66e31', 2, '¿Qué es la cadena de custodia?', '["Una cadena física para el equipo","Un tipo de contraseña","El registro de quién tuvo una evidencia, cuándo y qué hizo con ella","Una red de seguridad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('658b015b-6660-4cbb-a5d7-7428104ac810', 2, 'Garantiza la integridad de la evidencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3b12ea80-3dd9-4d9c-aa6a-f095bdda4483', '41073daf-fb0a-4c34-aed8-e6b05ff66e31', 3, '¿Por qué no borrar el correo malicioso tras reportarlo, salvo indicación?', '["Porque es obligatorio guardarlo siempre","Por costumbre","Porque ocupa espacio","Porque es evidencia útil para la investigación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3b12ea80-3dd9-4d9c-aa6a-f095bdda4483', 3, 'Sus encabezados permiten rastrear el origen y bloquear otros envíos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1ff2664f-b848-4f39-a65b-c5de3e8056d2', '41073daf-fb0a-4c34-aed8-e6b05ff66e31', 4, '¿Debe pagarse un rescate?', '["Sí, siempre","Sí, si es poco dinero","No; la decisión y la respuesta corresponden a los responsables, y pagar no garantiza nada","Sí, si el atacante lo pide amablemente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1ff2664f-b848-4f39-a65b-c5de3e8056d2', 2, 'Los funcionarios nunca negocian ni pagan; la empresa decide con asesoramiento.');
insert into public.course_modules (id, course_id, position, title, summary) values ('7ba8127a-ba41-49c1-ae85-a91f6b303b44', '006564bb-2e94-45ba-ad1d-f820beb180f1', 4, 'Responsabilidades y ciclo de respuesta', 'La respuesta a incidentes sigue un ciclo: preparación, detección y análisis, contención, erradicación y recuperación, y lecciones aprendidas. Cada rol —funcionario, supervisor, equipo de respuesta, dirección— tiene responsabilidades claras que se ejercitan antes de que ocurra un incidente real.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('aac01dfa-3602-40ff-aee2-2f95cc4f086b', '7ba8127a-ba41-49c1-ae85-a91f6b303b44', 1, 'Quién hace qué', '## El ciclo de respuesta

Los marcos de referencia internacionales describen fases similares:

1. **Preparación:** políticas, equipo de respuesta, contactos, herramientas, capacitación y simulacros.
2. **Detección y análisis:** recibir reportes y alertas, confirmar el incidente, evaluar su alcance y prioridad.
3. **Contención:** limitar el daño (aislar equipos, bloquear cuentas o remitentes).
4. **Erradicación y recuperación:** eliminar la causa, restaurar sistemas y datos, verificar el funcionamiento normal.
5. **Lecciones aprendidas:** analizar qué pasó y mejorar controles y procedimientos.

## Responsabilidades por rol

| Rol | Responsabilidades |
|---|---|
| Funcionario | Detectar, reportar de inmediato, tomar acciones iniciales, preservar evidencias, colaborar y mantener reserva |
| Supervisor o jefatura | Facilitar el reporte, apoyar la continuidad del área, no castigar reportes de buena fe, comunicar instrucciones |
| Equipo de respuesta (interno o externo) | Analizar, contener, erradicar, recuperar, documentar |
| Dirección | Decidir sobre impactos de negocio, recursos, comunicación externa y obligaciones legales |
| Legal y protección de datos | Evaluar obligaciones de notificación y aspectos contractuales |
| Comunicación | Mensajes internos y externos coordinados |

## Clasificación de la severidad

Es habitual clasificar los incidentes (por ejemplo, **bajo, medio, alto, crítico**) según:
- Cantidad de personas o sistemas afectados.
- Tipo de información comprometida.
- Impacto en la operación y en los clientes.
- Implicancias legales o reputacionales.

## Simulacros

Un plan que nunca se probó suele fallar el día que se necesita. Los **ejercicios de mesa** (discutir un escenario) y los simulacros ayudan a que cada persona sepa qué hacer.

## Cultura de reporte

Los funcionarios reportan más y antes cuando saben que **no serán castigados por un error cometido de buena fe**. Las sanciones se reservan para ocultamientos, negligencia grave o mala fe.', 'Una empresa de logística realiza cada seis meses un ejercicio de mesa: se plantea un escenario (por ejemplo, ransomware en el sistema de despacho) y cada área explica qué haría. En el último ejercicio descubrieron que nadie tenía el teléfono del proveedor de respaldo, y lo corrigieron.', 'Después de un incidente de fuga de datos, la gerencia decide sancionar a la funcionaria que lo reportó porque había enviado el archivo por error. En los meses siguientes, los reportes de incidentes caen a cero. Analice la situación y proponga cómo debería manejarse.', 'Identifique quiénes cumplen en su empresa los roles de la tabla de responsabilidades. Si algún rol no está definido, anótelo como una mejora a proponer.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('37382059-783f-4a14-a92b-ad48b57f68ca', '006564bb-2e94-45ba-ad1d-f820beb180f1', '7ba8127a-ba41-49c1-ae85-a91f6b303b44', 'module', 'Evaluación: Responsabilidades y ciclo de respuesta');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f853f7bd-13dc-4fec-a5ad-0547ea22954e', '37382059-783f-4a14-a92b-ad48b57f68ca', 1, '¿Qué fase busca limitar el daño, por ejemplo aislando equipos?', '["Detección","Preparación","Lecciones aprendidas","Contención"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f853f7bd-13dc-4fec-a5ad-0547ea22954e', 3, 'La contención evita que el incidente se propague.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2e8d19d5-efa4-44c5-a8f0-d52271f83606', '37382059-783f-4a14-a92b-ad48b57f68ca', 2, '¿Para qué sirve la fase de lecciones aprendidas?', '["Para cerrar el caso sin registro","Para comprar equipos","Para buscar culpables","Para mejorar controles y procedimientos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2e8d19d5-efa4-44c5-a8f0-d52271f83606', 3, 'Evita que el incidente se repita.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('421ab337-4719-4d53-ad4d-f272e5f61754', '37382059-783f-4a14-a92b-ad48b57f68ca', 3, '¿Qué favorece una cultura de reporte?', '["Ocultar incidentes","Sancionar todo error","Reportar solo lo grave","No castigar reportes de buena fe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('421ab337-4719-4d53-ad4d-f272e5f61754', 3, 'Las personas reportan antes si no temen represalias.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5d877d04-360a-4754-aa71-edaee4656e8b', '37382059-783f-4a14-a92b-ad48b57f68ca', 4, '¿Qué es un ejercicio de mesa?', '["Una reunión social","Un inventario de muebles","La discusión de un escenario de incidente para practicar la respuesta","Una auditoría contable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5d877d04-360a-4754-aa71-edaee4656e8b', 2, 'Permite detectar fallas del plan antes de un incidente real.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('5000e2a5-e594-48c8-a848-f71a565eaddb', '006564bb-2e94-45ba-ad1d-f820beb180f1', 'final', 'Evaluación final: Gestión y reporte de incidentes de seguridad', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('2d3a9f94-a309-4154-aa22-ec25a93735ab', '5000e2a5-e594-48c8-a848-f71a565eaddb', 1, '¿Cuál es un ejemplo de incidente de seguridad?', '["Pérdida de una computadora con información de clientes","Cambiar el fondo de pantalla","Recibir un boletín interno","Instalar una actualización aprobada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2d3a9f94-a309-4154-aa22-ec25a93735ab', 0, 'Compromete la confidencialidad de la información.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e8d6e622-5c8f-4c27-a6b4-b428f151e95f', '5000e2a5-e594-48c8-a848-f71a565eaddb', 2, 'Recibe una notificación de cambio de contraseña que no realizó. ¿Qué hace?', '["Espera unos días","Reporta de inmediato por un canal seguro","La ignora","Responde el correo de notificación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e8d6e622-5c8f-4c27-a6b4-b428f151e95f', 1, 'Puede indicar que su cuenta fue tomada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1ae538c5-6d57-456f-adbd-17fef2b1115f', '5000e2a5-e594-48c8-a848-f71a565eaddb', 3, '¿Qué acción inicial es adecuada ante un equipo infectado, si el procedimiento lo indica?', '["Formatear el disco","Prestarlo a soporte de un amigo","Reinstalar el sistema","Desconectarlo de la red sin apagarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1ae538c5-6d57-456f-adbd-17fef2b1115f', 3, 'Contiene la propagación preservando evidencias.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f284978a-62f4-46f1-a3c1-e669156fef02', '5000e2a5-e594-48c8-a848-f71a565eaddb', 4, '¿Qué información es útil anotar al detectar un incidente?', '["El clima","Nada","Hora, lo observado y las acciones realizadas","Solo su nombre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f284978a-62f4-46f1-a3c1-e669156fef02', 2, 'Ayuda a reconstruir lo ocurrido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aca18b6d-0580-4bc9-af00-f3a257825766', '5000e2a5-e594-48c8-a848-f71a565eaddb', 5, '¿Por qué no investigar un incidente por su cuenta?', '["Porque es aburrido","Porque puede alterar evidencias o agravar el daño","Porque está prohibido usar la computadora","No hay problema en hacerlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aca18b6d-0580-4bc9-af00-f3a257825766', 1, 'La investigación corresponde al equipo responsable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0a3b5f66-76c6-4870-a0f1-38464bc7cd88', '5000e2a5-e594-48c8-a848-f71a565eaddb', 6, '¿Qué fase incluye simulacros y capacitación?', '["Recuperación","Preparación","Contención","Erradicación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0a3b5f66-76c6-4870-a0f1-38464bc7cd88', 1, 'Prepara a la organización antes de un incidente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0fe284b6-dfac-4c4f-a898-1f6f0e03f353', '5000e2a5-e594-48c8-a848-f71a565eaddb', 7, 'Un desconocido sin identificación quiere conectar un dispositivo a un equipo. ¿Qué hace?', '["Lo deja solo con el equipo","Le presta su usuario","Se lo permite","No lo permite y avisa a su supervisor o a seguridad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0fe284b6-dfac-4c4f-a898-1f6f0e03f353', 3, 'Puede ser un intento de acceso físico malicioso.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5075a738-c873-4d43-a5b6-37d3ff8a3487', '5000e2a5-e594-48c8-a848-f71a565eaddb', 8, '¿Quién decide la comunicación externa de un incidente?', '["El atacante","El funcionario que lo detectó","La dirección con los responsables designados","Los clientes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5075a738-c873-4d43-a5b6-37d3ff8a3487', 2, 'Debe ser coordinada y considerar obligaciones legales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8ce62406-5451-4322-a320-6f05ae7e6be5', '5000e2a5-e594-48c8-a848-f71a565eaddb', 9, '¿Qué criterio se usa para clasificar la severidad?', '["El nombre del sistema","La hora del día","Impacto en operación, información comprometida y personas afectadas","El color del equipo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8ce62406-5451-4322-a320-6f05ae7e6be5', 2, 'Permite priorizar la respuesta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a8ef9e30-adca-41a8-a42f-baa81705eb88', '5000e2a5-e594-48c8-a848-f71a565eaddb', 10, '¿Qué no se debe hacer con un mensaje de rescate?', '["Reportarlo","Anotar la hora","Negociar o pagar por iniciativa propia","Fotografiarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a8ef9e30-adca-41a8-a42f-baa81705eb88', 2, 'Las decisiones corresponden a la empresa con asesoramiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f03c7454-4056-4342-a43d-1f8054d8314b', '5000e2a5-e594-48c8-a848-f71a565eaddb', 11, '¿Qué rol tiene el supervisor ante un incidente?', '["Castigar al que reporta","Investigar técnicamente","Ocultar el incidente","Facilitar el reporte, apoyar la continuidad y comunicar instrucciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f03c7454-4056-4342-a43d-1f8054d8314b', 3, 'Es un facilitador clave de la respuesta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b9f2b5db-e8f3-423c-a6fa-f37658407e84', '5000e2a5-e594-48c8-a848-f71a565eaddb', 12, 'Una vulnerabilidad es:', '["Una debilidad que podría ser aprovechada","Un antivirus","Un tipo de reporte","Un incidente ya ocurrido"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b9f2b5db-e8f3-423c-a6fa-f37658407e84', 0, 'Corregirla previene incidentes.');

-- HB-001 · Atención al cliente (ATC) de excelencia (v1.0.0)
delete from public.courses where id = '675b7618-ccb1-4f6a-a11b-6282802ce59e';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('675b7618-ccb1-4f6a-a11b-6282802ce59e', null, 'HB-001', 'Atención al cliente (ATC) de excelencia', (select id from public.course_categories where code = 'HB'), 'Curso práctico para brindar una atención al cliente cordial, eficaz y coherente en todos los canales: presencial, telefónico, correo, WhatsApp y redes. Incluye técnicas de comunicación, manejo de clientes molestos y reclamos, y prácticas para medir y mejorar la experiencia del cliente.', 'Personal de atención al público, cajas, recepción, ventas, centros de llamadas, soporte, cobranzas y cualquier funcionario en contacto con clientes.', 'basico', 180, array['Explicar qué es la experiencia del cliente y la importancia de cada momento de contacto.','Aplicar técnicas de comunicación verbal, no verbal y escrita en la atención.','Atender con un protocolo claro en los canales presencial, telefónico y digital.','Manejar clientes molestos y gestionar reclamos de forma profesional.','Contribuir a medir y mejorar la calidad del servicio y la fidelidad de los clientes.']::text[], array['Ninguno.']::text[], array['Orientación al cliente','Comunicación efectiva','Manejo de situaciones difíciles','Resolución de problemas']::text[], 70, 24, false, null, '{"references":[{"title":"Moments of Truth","publisher":"Jan Carlzon. Ballinger Publishing","year":1987},{"title":"The One Number You Need to Grow","publisher":"Frederick F. Reichheld. Harvard Business Review","year":2003},{"title":"SERVQUAL: A Multiple-Item Scale for Measuring Consumer Perceptions of Service Quality","publisher":"A. Parasuraman, V. A. Zeithaml y L. L. Berry. Journal of Retailing, 64(1)","year":1988},{"title":"ISO 10002 — Satisfacción del cliente: directrices para el tratamiento de las quejas (referencia general)","publisher":"International Organization for Standardization (ISO)"}],"resources":[{"title":"Guion de atención telefónica","description":"Saludo, preguntas, espera, transferencia y cierre."},{"title":"Plantillas de respuesta por WhatsApp y correo","description":"Recepción, demora, solución y cierre."},{"title":"Tarjeta del método ESCUCHAR","description":"Siete pasos para atender reclamos, para tener a mano."},{"title":"Tablero de indicadores de atención","description":"Tiempo de respuesta, resolución en primer contacto, satisfacción y recomendación."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('caba88d0-1002-4b05-a844-ac7ae8e2e3bc', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 1, 'El cliente y su experiencia', 'La experiencia del cliente es la suma de todas sus interacciones con la empresa. Cada contacto es un "momento de la verdad" que fortalece o debilita la relación. Un cliente bien atendido vuelve y recomienda; uno mal atendido se va y lo cuenta.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('903a745c-076c-4dba-af7d-c48cf3a0c42d', 'caba88d0-1002-4b05-a844-ac7ae8e2e3bc', 1, 'Momentos de la verdad', '## ¿Quién es el cliente?

- **Cliente externo:** quien compra, usa o podría usar nuestros productos y servicios.
- **Cliente interno:** el compañero o área que depende de nuestro trabajo. Una mala atención interna termina afectando al cliente externo.

## Experiencia del cliente

Es la **percepción global** que el cliente se forma a partir de todos sus contactos: publicidad, llamada, visita al local, entrega, factura, servicio posventa, reclamo.

## Momentos de la verdad

Jan Carlzon, ex presidente de la aerolínea SAS, popularizó la idea de los **momentos de la verdad**: cada instante en que el cliente entra en contacto con la empresa y se forma una opinión. Ejemplos:
- El saludo al entrar al local.
- El tiempo de espera en la línea telefónica.
- La respuesta a un mensaje de WhatsApp.
- La forma en que se le explica una demora.

**Un solo momento negativo puede borrar varios positivos.**

## Lo que el cliente espera (en casi todos los rubros)

1. **Que lo atiendan con respeto y amabilidad.**
2. **Que le resuelvan** su necesidad, o le digan con claridad cómo y cuándo.
3. **Rapidez** razonable.
4. **Que se cumpla lo prometido.**
5. **No tener que repetir** su caso a varias personas.

## Por qué importa

- Retener un cliente suele costar mucho menos que conseguir uno nuevo.
- Los clientes satisfechos **recomiendan**; los insatisfechos lo **comentan** a muchas más personas, hoy también en redes sociales.
- Muchos clientes insatisfechos **no reclaman**: simplemente dejan de comprar.', 'Una farmacia de barrio compite con cadenas grandes gracias a su atención: los empleados recuerdan el nombre de los clientes frecuentes, avisan por WhatsApp cuando llega un medicamento encargado y explican con paciencia las indicaciones. Su clientela se mantiene fiel aunque los precios no siempre sean los más bajos.', null, 'Dibuje el recorrido de un cliente de su empresa desde el primer contacto hasta el servicio posventa e identifique tres momentos de la verdad. Indique qué podría salir mal en cada uno.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('293a4bc7-3e9b-4ed6-a41b-077f26aec80e', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 'caba88d0-1002-4b05-a844-ac7ae8e2e3bc', 'module', 'Evaluación: El cliente y su experiencia');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0f6d3f79-a327-4ee8-a5c6-ed5b2acf172d', '293a4bc7-3e9b-4ed6-a41b-077f26aec80e', 1, '¿Qué es un momento de la verdad?', '["El cierre del mes","Cada instante en que el cliente entra en contacto con la empresa y se forma una opinión","La firma de un contrato","Una auditoría"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0f6d3f79-a327-4ee8-a5c6-ed5b2acf172d', 1, 'Cada contacto suma o resta en la percepción del cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4858c787-a97a-4e2d-a770-15442a19f9cf', '293a4bc7-3e9b-4ed6-a41b-077f26aec80e', 2, '¿Quién es un cliente interno?', '["Un cliente que entra al local","El dueño de la empresa","Un proveedor externo","El compañero o área que depende de nuestro trabajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4858c787-a97a-4e2d-a770-15442a19f9cf', 3, 'La calidad interna impacta en la atención externa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5883627d-f056-42ef-a614-4319c83c21a1', '293a4bc7-3e9b-4ed6-a41b-077f26aec80e', 3, '¿Qué hacen muchos clientes insatisfechos?', '["Dejan de comprar sin reclamar","Compran más","Felicitan a la empresa","Siempre reclaman"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5883627d-f056-42ef-a614-4319c83c21a1', 0, 'Por eso cada reclamo es una oportunidad valiosa.');
insert into public.course_modules (id, course_id, position, title, summary) values ('ce09200e-39db-49a2-aa22-831dace09203', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 2, 'Comunicación con el cliente', 'La atención de calidad se apoya en la escucha activa, un lenguaje claro y positivo, una comunicación no verbal coherente y la empatía. Lo que se dice importa, y la forma en que se dice importa tanto o más.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('618690d4-1593-4d33-a99b-7819765eb50a', 'ce09200e-39db-49a2-aa22-831dace09203', 1, 'Escuchar, comprender y responder', '## Escucha activa

1. **Prestar atención completa:** dejar otras tareas, mirar a la persona.
2. **No interrumpir.**
3. **Preguntar** para comprender: "¿Me podría contar qué ocurrió?", "¿Desde cuándo?".
4. **Parafrasear:** "Si entiendo bien, el pedido llegó incompleto y necesita el producto para el jueves".
5. **Confirmar** el siguiente paso.

## Lenguaje positivo

| Evite | Prefiera |
|---|---|
| "No se puede." | "Lo que sí podemos hacer es…" |
| "No es mi área." | "Le comunico con la persona que lo resuelve" o "Me encargo de derivarlo" |
| "Usted se equivocó." | "Revisemos juntos los datos." |
| "Es la política de la empresa." | "Esto se hace así por… y la alternativa es…" |
| "Espere." | "¿Me permite un momento para verificarlo?" |

## Comunicación no verbal

- Contacto visual y sonrisa genuina.
- Postura abierta, sin brazos cruzados.
- Tono de voz cordial y volumen adecuado.
- Presentación personal acorde a la imagen de la empresa.
- En el teléfono, **la sonrisa se escucha**: el tono transmite actitud.

## Empatía

Es ponerse en el lugar del cliente y **reconocer su situación**, aunque no se pueda darle todo lo que pide: "Entiendo que es muy molesto esperar un repuesto cuando necesita el vehículo para trabajar".

Empatía **no es** darle siempre la razón ni prometer lo imposible.

## Claridad

- Use palabras sencillas; evite siglas internas.
- Confirme datos importantes (fechas, montos, direcciones).
- Diga **qué** va a pasar, **quién** lo hará y **cuándo**.', 'Un cliente llama molesto porque su conexión de internet no funciona. El agente escucha sin interrumpir, resume el problema, reconoce la molestia, explica que hay un corte en la zona con reparación estimada para las 18 horas y se compromete a enviar un mensaje cuando se normalice. El cliente cierra la llamada tranquilo, aunque el problema sigue.', 'Una cliente pregunta en caja por una promoción que terminó ayer. El cajero responde: "Eso ya no existe, es la política". La cliente se va molesta. Reescriba la respuesta aplicando lenguaje positivo y empatía, y proponga una alternativa razonable.', 'Escriba cinco frases que se usan habitualmente en su área y que convendría reemplazar por lenguaje positivo. Proponga la versión mejorada de cada una.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('a8206e1a-36ed-497c-a5fc-4fb07cfe4873', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 'ce09200e-39db-49a2-aa22-831dace09203', 'module', 'Evaluación: Comunicación con el cliente');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dd591e49-5d80-4d67-a323-d3cdeafcfe0e', 'a8206e1a-36ed-497c-a5fc-4fb07cfe4873', 1, '¿Qué es parafrasear?', '["Repetir textualmente","Resumir con sus palabras lo que dijo el cliente para confirmar que entendió","Interrumpir","Cambiar de tema"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dd591e49-5d80-4d67-a323-d3cdeafcfe0e', 1, 'Demuestra comprensión y evita malentendidos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5d8067a6-4317-40a7-a8e8-0de393b62ce3', 'a8206e1a-36ed-497c-a5fc-4fb07cfe4873', 2, '¿Cuál es un ejemplo de lenguaje positivo?', '["\"Lo que sí podemos hacer es…\"","\"No se puede\"","\"No es mi área\"","\"Usted se equivocó\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5d8067a6-4317-40a7-a8e8-0de393b62ce3', 0, 'Orienta hacia soluciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1cc3d6db-92f6-4e3a-a62e-89429a68a964', 'a8206e1a-36ed-497c-a5fc-4fb07cfe4873', 3, 'La empatía significa:', '["Evitar al cliente","Reconocer la situación del cliente y su sentir","Prometer lo que pida","Darle siempre la razón al cliente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1cc3d6db-92f6-4e3a-a62e-89429a68a964', 1, 'Se puede ser empático sin prometer lo imposible.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b6c51bf1-485d-423b-afc9-8b41f8a2f42d', 'a8206e1a-36ed-497c-a5fc-4fb07cfe4873', 4, 'En la atención telefónica, ¿qué transmite la actitud?', '["Nada","El tamaño del escritorio","El tono de voz","El color del uniforme"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b6c51bf1-485d-423b-afc9-8b41f8a2f42d', 2, '"La sonrisa se escucha".');
insert into public.course_modules (id, course_id, position, title, summary) values ('e610fffe-4a6e-421e-a539-77798975571e', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 3, 'Atención presencial, telefónica y digital', 'Cada canal tiene su protocolo, pero todos comparten los mismos principios: saludo, identificación de la necesidad, solución o derivación clara, confirmación y cierre. En los canales digitales se suman la rapidez de respuesta, la redacción cuidada y la protección de datos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('982bf940-9f3c-4563-a04c-3972c4263eb9', 'e610fffe-4a6e-421e-a539-77798975571e', 1, 'Protocolos por canal', '## Protocolo base de atención (5 pasos)

1. **Saludo** cordial y presentación.
2. **Identificación** de la necesidad con preguntas y escucha.
3. **Solución** o derivación responsable (sin "pasar la pelota").
4. **Confirmación** de lo acordado: qué, quién y cuándo.
5. **Cierre** amable: "¿Hay algo más en lo que pueda ayudarle?"

## Presencial

- Saludar apenas el cliente llega, aunque esté atendiendo a otro: "En un momento lo atiendo".
- Respetar el orden de llegada.
- Mantener el puesto ordenado y el teléfono personal guardado.
- Acompañar o indicar con claridad si debe ir a otro sector.

## Telefónica

- Atender rápido (idealmente antes del tercer timbre).
- Saludo estándar: empresa, nombre, ofrecimiento de ayuda.
- Pedir permiso antes de poner en espera e informar el tiempo aproximado.
- Si se transfiere, explicar el caso a quien recibe para que el cliente no repita.
- Tomar nota de los datos y confirmar los números.

## Correo electrónico

- Asunto claro, saludo, respuesta concreta, próximos pasos y firma completa.
- Responder dentro del plazo definido por la empresa.
- Revisar ortografía y destinatarios antes de enviar.

## WhatsApp, chat y redes sociales

- Responder con **rapidez**; si no es posible resolver de inmediato, confirmar recepción y plazo.
- Tono cordial y profesional, sin exceso de emojis ni abreviaturas.
- Usar mensajes breves y ordenados.
- **No solicitar datos sensibles** (contraseñas, números completos de tarjeta) por estos canales.
- En redes sociales, ante un reclamo público: responder con cortesía y **pasar a un canal privado** para los datos.
- Usar solo las cuentas oficiales de la empresa.

## Consistencia

El cliente espera la **misma calidad y la misma información** por cualquier canal. Registre las interacciones en el sistema para que cualquier compañero pueda continuar el caso.', 'Una empresa de seguros definió que todo mensaje de WhatsApp recibido en horario laboral debe tener respuesta en menos de 15 minutos, aunque sea para informar que se está revisando el caso. Las quejas por "nadie me responde" prácticamente desaparecieron.', 'Un cliente escribe por la red social de la empresa, en un comentario público: "Tres días esperando y nadie me resuelve, pésimo servicio". El community manager quiere borrar el comentario. ¿Qué debería hacer? Redacte la respuesta pública y describa los pasos siguientes.', 'Redacte el saludo telefónico estándar y una plantilla de respuesta por WhatsApp para su área, aplicando el protocolo de cinco pasos.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('0847d207-2bf3-4cd4-ac6d-3fb46b851623', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 'e610fffe-4a6e-421e-a539-77798975571e', 'module', 'Evaluación: Atención presencial, telefónica y digital');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f834e642-6658-4de7-a023-46f647dce48e', '0847d207-2bf3-4cd4-ac6d-3fb46b851623', 1, '¿Qué paso del protocolo evita malentendidos sobre lo acordado?', '["Confirmación","Despedida","Cierre","Saludo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f834e642-6658-4de7-a023-46f647dce48e', 0, 'Se confirma qué, quién y cuándo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9684616f-94e4-4423-a226-1db9a5b01312', '0847d207-2bf3-4cd4-ac6d-3fb46b851623', 2, 'Al transferir una llamada, conviene:', '["Cortar si no sabe","Transferir sin explicar","Dejar en espera indefinida","Explicar el caso a quien recibe para que el cliente no repita"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9684616f-94e4-4423-a226-1db9a5b01312', 3, 'Evita que el cliente cuente todo de nuevo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aa90565a-7d6c-4c04-aa4c-ec57348ff8e0', '0847d207-2bf3-4cd4-ac6d-3fb46b851623', 3, 'Ante un reclamo público en redes sociales:', '["Ignorarlo","Responder con cortesía y continuar por un canal privado","Discutir públicamente","Borrarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aa90565a-7d6c-4c04-aa4c-ec57348ff8e0', 1, 'Muestra compromiso y protege los datos del cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0ac1ed84-b684-41a9-ab35-0afd1750123d', '0847d207-2bf3-4cd4-ac6d-3fb46b851623', 4, '¿Qué no se debe pedir por WhatsApp?', '["El número de pedido","El nombre","Datos sensibles como contraseñas o números completos de tarjeta","El horario de contacto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0ac1ed84-b684-41a9-ab35-0afd1750123d', 2, 'Protege al cliente y a la empresa.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c49eda97-9454-466d-aa8a-6eebe251ef14', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 4, 'Clientes difíciles y reclamos', 'Un cliente molesto necesita primero ser escuchado. Con calma, empatía y un método claro —escuchar, reconocer, disculparse cuando corresponde, resolver, confirmar y registrar— la mayoría de los reclamos se convierten en oportunidades para recuperar la confianza.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('c96a51d8-2a5d-4c6d-a32e-cd937184494d', 'c49eda97-9454-466d-aa8a-6eebe251ef14', 1, 'Método para atender reclamos', '## Comprender el enojo

Detrás del enojo suele haber una **necesidad no atendida**, una expectativa incumplida o la sensación de no ser escuchado. El cliente está enojado con la situación, **no con usted** personalmente.

## Método ESCUCHAR

| Paso | Qué hacer |
|---|---|
| **Escuchar** | Dejar que se exprese sin interrumpir ni justificarse |
| **Reconocer** | "Entiendo su molestia; tiene razón en que esto no debió ocurrir" |
| **Disculparse** | Cuando corresponde, en nombre de la empresa, sin culpar a otros |
| **Preguntar** | Datos necesarios para resolver |
| **Resolver** | Ofrecer la solución posible o alternativas concretas |
| **Confirmar** | Qué se hará, quién y cuándo; verificar que el cliente está de acuerdo |
| **Registrar** | Dejar el caso documentado para seguimiento y análisis |

## Qué evitar

- Discutir, alzar la voz o ponerse a la defensiva.
- Culpar a otra área o a un compañero frente al cliente.
- Prometer lo que no puede cumplir.
- Frases como "cálmese" (suelen aumentar el enojo).

## Límites

La empresa no debe tolerar **insultos, amenazas ni agresiones**. Ante estas situaciones:
- Mantener la calma y advertir con respeto: "Quiero ayudarle, pero necesito que hablemos sin insultos".
- Si continúa, **pedir apoyo** al supervisor o a seguridad según el procedimiento.
- Registrar lo ocurrido.

## Después del reclamo

- Hacer **seguimiento** hasta que el caso se resuelva.
- Informar al cliente si hay demoras.
- Aportar la información para que la empresa **analice causas** y evite que se repita (ver CA-005).

> Un reclamo bien resuelto puede generar más lealtad que una compra sin problemas.', 'Un cliente llega a la ferretería furioso porque la pintura comprada no era del color indicado. La vendedora escucha, reconoce el error de mezcla, se disculpa, prepara de nuevo la pintura sin costo y le regala el envío. El cliente vuelve la semana siguiente y comenta lo bien que fue atendido.', 'Un cliente telefónico grita porque le cobraron dos veces la cuota. El agente responde: "Señor, cálmese, eso lo hace el área de cobranzas, no yo". Identifique los errores y reescriba la interacción aplicando el método ESCUCHAR.', 'Recuerde un reclamo real que haya atendido o presenciado. Analícelo con el método ESCUCHAR: qué pasos se cumplieron y cuáles faltaron.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('539a5a47-b93f-43d1-a311-cb4c2b1619e6', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 'c49eda97-9454-466d-aa8a-6eebe251ef14', 'module', 'Evaluación: Clientes difíciles y reclamos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d8277067-781c-487f-a85d-089713034c62', '539a5a47-b93f-43d1-a311-cb4c2b1619e6', 1, '¿Cuál es el primer paso ante un cliente molesto?', '["Derivarlo de inmediato","Explicar la política","Escuchar sin interrumpir","Pedirle que se calme"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d8277067-781c-487f-a85d-089713034c62', 2, 'El cliente necesita primero ser escuchado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('35d70c12-d686-4e61-a2d8-f48b1175180b', '539a5a47-b93f-43d1-a311-cb4c2b1619e6', 2, '¿Qué frase conviene evitar con un cliente enojado?', '["\"Gracias por avisarnos\"","\"Vamos a resolverlo\"","\"Cálmese\"","\"Entiendo su molestia\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('35d70c12-d686-4e61-a2d8-f48b1175180b', 2, 'Suele aumentar el enojo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5b11918a-4900-4082-a2b0-a354f68c9159', '539a5a47-b93f-43d1-a311-cb4c2b1619e6', 3, 'Ante insultos o amenazas, el funcionario debe:', '["Responder de la misma forma","Mantener la calma, poner un límite respetuoso y pedir apoyo si continúa","Cortar sin decir nada","Tolerar todo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5b11918a-4900-4082-a2b0-a354f68c9159', 1, 'Se protege al funcionario y se mantiene el profesionalismo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dc3ef9f4-5d2c-464c-a5cf-797cfad394e9', '539a5a47-b93f-43d1-a311-cb4c2b1619e6', 4, '¿Por qué registrar cada reclamo?', '["Para sancionar al cliente","No es necesario","Para dar seguimiento y analizar causas que eviten su repetición","Por costumbre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dc3ef9f4-5d2c-464c-a5cf-797cfad394e9', 2, 'Los reclamos son información para mejorar.');
insert into public.course_modules (id, course_id, position, title, summary) values ('44bedf10-3190-49ba-ae37-d95c82cdb57b', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 5, 'Calidad de servicio y fidelización', 'La calidad del servicio se mide con indicadores como tiempo de respuesta, resolución en el primer contacto, satisfacción y recomendación. Los estándares de servicio, la retroalimentación y los pequeños detalles construyen clientes fieles.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ae039db6-bf20-4986-ae35-ea883353161f', '44bedf10-3190-49ba-ae37-d95c82cdb57b', 1, 'Medir y mejorar la atención', '## Indicadores frecuentes

| Indicador | Qué mide |
|---|---|
| Tiempo de espera / de primera respuesta | Rapidez |
| Resolución en el primer contacto | Eficacia |
| Satisfacción del cliente (por ejemplo, encuesta de 1 a 5 al finalizar) | Percepción del servicio |
| Índice de recomendación (escala de 0 a 10: "¿Recomendaría…?") | Lealtad |
| Reclamos por cada 1.000 atenciones | Problemas |
| Clientes recurrentes | Fidelidad |

## Índice de recomendación (cálculo habitual)

Se pregunta: "Del 0 al 10, ¿qué tan probable es que nos recomiende?"
- **Promotores:** 9–10. **Pasivos:** 7–8. **Detractores:** 0–6.
- **Índice = % promotores − % detractores.**

Ejemplo: 200 respuestas; 120 promotores (60%), 50 pasivos, 30 detractores (15%). Índice = 60 − 15 = **45**.

## Estándares de servicio

Compromisos concretos y medibles, por ejemplo:
- Saludar a todo cliente dentro de los 10 segundos de su llegada.
- Responder mensajes en menos de 15 minutos en horario laboral.
- Resolver o dar respuesta a reclamos en un máximo de 48 horas.

## Fidelización

- **Recordar** al cliente y sus preferencias (respetando la privacidad).
- **Cumplir siempre** lo prometido; si algo cambia, avisar antes.
- **Agradecer** la preferencia.
- **Pequeños detalles** que sorprenden positivamente.
- **Pedir opinión** y mostrar que se actuó a partir de ella.

## Su aporte

Cada funcionario influye en estos resultados. Comparta con su equipo lo que los clientes piden o critican con frecuencia: es información valiosa para mejorar procesos (ver CA-002 Kaizen).', 'Un taller mecánico empezó a enviar un mensaje a cada cliente dos días después del servicio preguntando cómo funciona el vehículo. Detectaron problemas antes de que se convirtieran en reclamos y su índice de recomendación mejoró notablemente en seis meses.', 'Un local de comidas obtuvo en un mes: 400 encuestas de recomendación, 180 promotores, 140 pasivos y 80 detractores. Los comentarios de detractores mencionan demoras en la entrega. Calcule el índice de recomendación y proponga dos estándares de servicio y un indicador para mejorar.', 'Proponga tres estándares de servicio medibles para su área y el indicador con el que verificaría cada uno.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('a0daee66-8afe-413c-ad27-3993cc9ad899', '675b7618-ccb1-4f6a-a11b-6282802ce59e', '44bedf10-3190-49ba-ae37-d95c82cdb57b', 'module', 'Evaluación: Calidad de servicio y fidelización');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6b8537a3-ef25-4aeb-a373-05da575abe20', 'a0daee66-8afe-413c-ad27-3993cc9ad899', 1, 'En el índice de recomendación, ¿quiénes son promotores?', '["Quienes responden 9 o 10","Quienes responden 0 a 6","Quienes responden 7 u 8","Todos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6b8537a3-ef25-4aeb-a373-05da575abe20', 0, 'Los más dispuestos a recomendar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('59b5c62e-5eec-443c-aa39-c4e53b3ac930', 'a0daee66-8afe-413c-ad27-3993cc9ad899', 2, 'Con 50% de promotores y 20% de detractores, el índice es:', '["20","70","50","30"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('59b5c62e-5eec-443c-aa39-c4e53b3ac930', 3, '50 − 20 = 30.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a2335d4c-b0c3-41f2-a3c8-b423ea71243c', 'a0daee66-8afe-413c-ad27-3993cc9ad899', 3, '¿Qué mide la resolución en el primer contacto?', '["La eficacia para resolver sin que el cliente vuelva a contactar","El tiempo de almuerzo","La rapidez del saludo","La cantidad de llamadas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a2335d4c-b0c3-41f2-a3c8-b423ea71243c', 0, 'Es un indicador clave de eficacia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c310693b-dc33-4d69-a9a2-94bf38c6593f', 'a0daee66-8afe-413c-ad27-3993cc9ad899', 4, '¿Cuál es un estándar de servicio bien definido?', '["\"Atender bien\"","\"Ser amables\"","\"Responder mensajes en menos de 15 minutos en horario laboral\"","\"Hacer lo posible\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c310693b-dc33-4d69-a9a2-94bf38c6593f', 2, 'Es concreto y medible.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('57bde7ea-d14c-4e51-a608-27ba7032f604', '675b7618-ccb1-4f6a-a11b-6282802ce59e', 'final', 'Evaluación final: Atención al cliente (ATC) de excelencia', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('3ad1cdcf-f498-428a-ae0a-ea5da4131af5', '57bde7ea-d14c-4e51-a608-27ba7032f604', 1, 'La experiencia del cliente es:', '["El producto únicamente","La percepción global formada en todos sus contactos con la empresa","Solo el precio","La publicidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3ad1cdcf-f498-428a-ae0a-ea5da4131af5', 1, 'Incluye cada interacción.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('743c0065-f1f2-42eb-ab44-8f42fc71319e', '57bde7ea-d14c-4e51-a608-27ba7032f604', 2, 'Un momento negativo en la atención:', '["Siempre se olvida","Mejora la relación","No tiene efecto","Puede borrar varias experiencias positivas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('743c0065-f1f2-42eb-ab44-8f42fc71319e', 3, 'Por eso cada contacto importa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f4fc30eb-119e-424e-a6d4-4c5c5abc3a58', '57bde7ea-d14c-4e51-a608-27ba7032f604', 3, '¿Qué evita que el cliente repita su caso varias veces?', '["Registrar las interacciones y explicar el caso al derivar","Pedir que vuelva mañana","Transferir sin explicar","Cortar la llamada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f4fc30eb-119e-424e-a6d4-4c5c5abc3a58', 0, 'La continuidad mejora la experiencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ccdfcb57-2115-4884-ae0f-c2d355510856', '57bde7ea-d14c-4e51-a608-27ba7032f604', 4, '"No es mi área" debería reemplazarse por:', '["\"Llame a otro número\"","\"No sé\"","\"Me encargo de derivarlo con quien lo resuelve\"","\"Vuelva otro día\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ccdfcb57-2115-4884-ae0f-c2d355510856', 2, 'Asume la responsabilidad de la derivación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ed455afc-96c1-4914-a151-6ac41286bd75', '57bde7ea-d14c-4e51-a608-27ba7032f604', 5, '¿Qué significa escuchar activamente?', '["Interrumpir para ahorrar tiempo","Pensar la respuesta mientras el cliente habla","Escribir mensajes mientras escucha","Prestar atención, no interrumpir, preguntar y parafrasear"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ed455afc-96c1-4914-a151-6ac41286bd75', 3, 'Asegura comprender la necesidad real.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7697053d-0589-4136-a817-f0f02b7f0174', '57bde7ea-d14c-4e51-a608-27ba7032f604', 6, 'Antes de poner una llamada en espera, conviene:', '["Cortar","Pedir permiso e indicar el tiempo aproximado","Transferir a cualquier interno","Hacerlo sin avisar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7697053d-0589-4136-a817-f0f02b7f0174', 1, 'Respeta el tiempo del cliente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bd6da350-ca0e-4a3e-acc7-714c7d3fb856', '57bde7ea-d14c-4e51-a608-27ba7032f604', 7, 'Por WhatsApp, si no puede resolver de inmediato:', '["Envía muchos emojis","No responde hasta tener la solución","Confirma la recepción e informa un plazo","Pide la contraseña del cliente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bd6da350-ca0e-4a3e-acc7-714c7d3fb856', 2, 'El cliente necesita saber que fue atendido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c66fcc61-eab2-4c87-ae21-2d692ea80185', '57bde7ea-d14c-4e51-a608-27ba7032f604', 8, 'En el método ESCUCHAR, después de reconocer y disculparse corresponde:', '["Discutir","Derivar sin explicación","Cerrar el caso","Preguntar y resolver"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c66fcc61-eab2-4c87-ae21-2d692ea80185', 3, 'Se recopilan los datos y se ofrece solución.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a0374b1c-61c6-44aa-a049-fcdff2f2dfc1', '57bde7ea-d14c-4e51-a608-27ba7032f604', 9, 'Culpar a otra área frente al cliente:', '["Es recomendable","Es obligatorio","Resuelve el problema","Daña la imagen de toda la empresa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a0374b1c-61c6-44aa-a049-fcdff2f2dfc1', 3, 'Para el cliente, la empresa es una sola.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1b402f68-03f1-424b-a6df-6aabe6eacccc', '57bde7ea-d14c-4e51-a608-27ba7032f604', 10, 'Con 300 respuestas, 150 promotores y 60 detractores, el índice de recomendación es:', '["20","30","70","50"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1b402f68-03f1-424b-a6df-6aabe6eacccc', 1, '50% − 20% = 30.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b2275aad-4daf-4cd8-aaca-fe3eee886b7d', '57bde7ea-d14c-4e51-a608-27ba7032f604', 11, '¿Qué práctica fideliza clientes?', '["Ignorar opiniones","Responder solo reclamos públicos","Prometer más de lo posible","Cumplir siempre lo prometido y avisar antes si algo cambia"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b2275aad-4daf-4cd8-aaca-fe3eee886b7d', 3, 'La confianza se construye cumpliendo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0a18a8d3-5b66-456f-ad6b-e1e27dd28799', '57bde7ea-d14c-4e51-a608-27ba7032f604', 12, 'Un reclamo bien resuelto puede:', '["Aumentar los costos sin beneficio","Generar más lealtad que una compra sin problemas","Perder siempre al cliente","No tener efecto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0a18a8d3-5b66-456f-ad6b-e1e27dd28799', 1, 'Demuestra compromiso de la empresa.');

-- HB-002 · Liderazgo para jefes y supervisores (v1.0.0)
delete from public.courses where id = 'b5621300-695f-4944-ae56-2577dec841aa';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('b5621300-695f-4944-ae56-2577dec841aa', null, 'HB-002', 'Liderazgo para jefes y supervisores', (select id from public.course_categories where code = 'HB'), 'Curso práctico para quienes conducen equipos: el rol del líder, la adaptación del estilo a cada colaborador, la delegación con seguimiento, la retroalimentación que mejora el desempeño y la motivación y el desarrollo de las personas.', 'Jefes, supervisores, coordinadores, encargados de turno y funcionarios que asumirán la conducción de un equipo.', 'intermedio', 200, array['Describir las responsabilidades del líder y la transición de colaborador a jefe.','Adaptar el estilo de liderazgo al nivel de competencia y compromiso de cada colaborador.','Delegar tareas con claridad y realizar seguimiento sin microgestionar.','Dar retroalimentación de reconocimiento y de mejora con un modelo estructurado.','Aplicar prácticas que favorecen la motivación y el desarrollo del equipo.','Conducir reuniones de seguimiento orientadas a resultados.']::text[], array['Recomendado: HB-003 Inteligencia emocional en el trabajo y HB-004 Comunicación interna eficiente.']::text[], array['Liderazgo de equipos','Delegación','Retroalimentación','Desarrollo de personas','Orientación a resultados']::text[], 75, null, false, null, '{"references":[{"title":"Management of Organizational Behavior: Utilizing Human Resources","publisher":"Paul Hersey y Kenneth H. Blanchard. Prentice Hall","year":1969},{"title":"Leadership That Gets Results","publisher":"Daniel Goleman. Harvard Business Review","year":2000},{"title":"One More Time: How Do You Motivate Employees?","publisher":"Frederick Herzberg. Harvard Business Review","year":1968},{"title":"Drive: The Surprising Truth About What Motivates Us","publisher":"Daniel H. Pink. Riverhead Books","year":2009},{"title":"Situation-Behavior-Impact (SBI) feedback model","publisher":"Center for Creative Leadership","url":"https://www.ccl.org/"}],"resources":[{"title":"Guía de diagnóstico situacional","description":"Preguntas para definir el estilo por colaborador y tarea."},{"title":"Plantilla de conversación de delegación","description":"Resultado, plazo, recursos, autonomía, puntos de control y confirmación."},{"title":"Tarjeta del modelo SCI","description":"Ejemplos de reconocimiento y de mejora."},{"title":"Plan de desarrollo individual","description":"Formato editable con seguimiento mensual."},{"title":"Agenda de reunión individual mensual","description":"Preguntas guía de 30 minutos."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('98f39ad0-30e2-4335-a0cb-7dbf5e3db562', 'b5621300-695f-4944-ae56-2577dec841aa', 1, 'El rol del líder', 'Liderar es lograr resultados a través de otras personas, creando las condiciones para que el equipo haga bien su trabajo. Implica pasar de hacer a lograr que se haga, dar dirección, desarrollar personas, cuidar el clima y ser ejemplo de los valores de la organización.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('a3bbe353-f1bb-49ca-a759-0d44e710ac66', '98f39ad0-30e2-4335-a0cb-7dbf5e3db562', 1, 'De colaborador a líder', '## ¿Qué es liderar?

Liderar es **influir en un grupo de personas para alcanzar objetivos compartidos**. El jefe tiene autoridad formal; el líder, además, logra que las personas **quieran** comprometerse.

## Responsabilidades del líder

| Responsabilidad | Ejemplos de acciones |
|---|---|
| Dar dirección | Explicar objetivos, prioridades y el porqué |
| Organizar el trabajo | Asignar tareas, recursos y plazos |
| Desarrollar personas | Enseñar, dar retroalimentación, delegar para que crezcan |
| Hacer seguimiento | Medir avances, remover obstáculos, corregir el rumbo |
| Cuidar el clima | Respeto, confianza, manejo de conflictos |
| Ser ejemplo | Cumplir lo que pide a otros |
| Comunicar | Llevar información hacia arriba y hacia abajo |

## La transición más difícil

Muchos líderes llegan al puesto por ser **excelentes técnicos**. El desafío es:
- Pasar de **hacer** a **lograr que el equipo haga**.
- Dejar de ser "uno más" del grupo sin perder la cercanía.
- Tomar decisiones que no siempre serán populares.
- Medir su éxito por los **resultados del equipo**, no por los propios.

## Errores frecuentes de los nuevos líderes

- Seguir haciendo todo ellos mismos ("es más rápido").
- Evitar conversaciones difíciles.
- Tratar a todos por igual cuando necesitan cosas distintas.
- Comunicar solo cuando algo sale mal.
- No pedir ayuda ni capacitarse.

## Autoridad y credibilidad

La autoridad viene del cargo; la **credibilidad** se construye con **coherencia**, **competencia**, **justicia** y **cumplimiento de la palabra**.', 'María era la mejor vendedora de la sucursal y fue promovida a supervisora. Los primeros meses seguía cerrando ella las ventas difíciles y el equipo dejó de esforzarse. Cuando empezó a acompañar a cada vendedor en sus visitas y a enseñarles sus técnicas, las ventas del equipo superaron las de su mejor año individual.', null, 'Haga una lista de cómo distribuye su tiempo en una semana típica. Clasifique las actividades en "hago yo" y "logro a través del equipo", y proponga dos tareas que podría delegar.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('04fa7924-fc8b-452d-a3d9-db7b95e33151', 'b5621300-695f-4944-ae56-2577dec841aa', '98f39ad0-30e2-4335-a0cb-7dbf5e3db562', 'module', 'Evaluación: El rol del líder');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a1a3f8a5-63a5-4608-adb1-28983932859c', '04fa7924-fc8b-452d-a3d9-db7b95e33151', 1, '¿Qué distingue al líder del jefe?', '["Que trabaja más horas","Que no toma decisiones","Solo el cargo","Que logra que las personas quieran comprometerse con los objetivos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a1a3f8a5-63a5-4608-adb1-28983932859c', 3, 'La autoridad formal no garantiza compromiso.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1ae011d3-027d-4727-af85-010279ae330b', '04fa7924-fc8b-452d-a3d9-db7b95e33151', 2, '¿Cuál es un error frecuente del nuevo líder?', '["Dar retroalimentación","Delegar con claridad","Seguir haciendo todo él mismo","Pedir ayuda"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1ae011d3-027d-4727-af85-010279ae330b', 2, 'Limita el desarrollo del equipo y sobrecarga al líder.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e25c7d66-1836-4fcd-a5de-13fbfea2950b', '04fa7924-fc8b-452d-a3d9-db7b95e33151', 3, 'La credibilidad del líder se construye con:', '["Coherencia, competencia, justicia y cumplimiento de la palabra","Distancia con el equipo","Gritos","El tamaño de la oficina"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e25c7d66-1836-4fcd-a5de-13fbfea2950b', 0, 'Es la base de la confianza.');
insert into public.course_modules (id, course_id, position, title, summary) values ('855368a0-a693-432c-aa49-7c98e5d922a4', 'b5621300-695f-4944-ae56-2577dec841aa', 2, 'Estilos de liderazgo', 'No existe un único estilo correcto. El liderazgo situacional propone adaptar el grado de dirección y de apoyo según la competencia y el compromiso de cada colaborador para cada tarea. Un buen líder dispone de varios estilos y elige el adecuado.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('371c2fc6-204a-4219-a564-f533f3e15327', '855368a0-a693-432c-aa49-7c98e5d922a4', 1, 'Liderazgo situacional', '## Dos dimensiones del comportamiento del líder

- **Dirección:** decir qué, cómo y cuándo; supervisar de cerca.
- **Apoyo:** escuchar, alentar, involucrar en decisiones.

## El modelo situacional

Desarrollado por **Paul Hersey y Ken Blanchard**, propone ajustar la combinación de dirección y apoyo al **nivel de desarrollo** del colaborador **para una tarea específica**:

| Situación del colaborador | Estilo recomendado | Qué hace el líder |
|---|---|---|
| Nuevo en la tarea, entusiasta pero sin experiencia | **Dirigir** | Instrucciones claras, demostración, seguimiento cercano |
| Algo de experiencia, pero se desanima o comete errores | **Entrenar** | Dirección y mucho apoyo: explica, escucha, alienta |
| Competente, pero inseguro o poco motivado | **Apoyar** | Menos dirección, más escucha y participación en decisiones |
| Competente y comprometido | **Delegar** | Confía, da autonomía, acuerda resultados y controles |

**Importante:** una misma persona puede necesitar "delegar" en una tarea y "dirigir" en otra nueva.

## Otros estilos frecuentes

Daniel Goleman describió estilos que los líderes eficaces combinan según la situación: **visionario** (da sentido y dirección), **coach** (desarrolla), **afiliativo** (cuida vínculos), **democrático** (consulta), **ejemplar** (marca el ritmo) y **autoritario/coercitivo** (útil solo en crisis). Los dos últimos, usados en exceso, deterioran el clima.

## Diagnóstico

Antes de elegir el estilo, pregúntese:
1. ¿Qué **tarea** concreta?
2. ¿Qué tan **competente** es la persona en esa tarea?
3. ¿Qué tan **comprometida** o segura se siente?', 'En un depósito, el supervisor usaba el mismo estilo con todos: instrucciones detalladas y control permanente. Los operarios antiguos se sentían desvalorizados y los nuevos, en cambio, agradecían la guía. Al adaptar el estilo, delegando el control de inventario en los más experimentados, mejoró el clima y liberó tiempo para entrenar a los nuevos.', 'Analice tres colaboradores: (a) Carlos, 10 años en el área, experto, pero desmotivado desde que no lo promovieron; (b) Lucía, recién ingresada, muy entusiasta; (c) Pedro, competente en ventas, ahora debe aprender el nuevo sistema de pedidos y se frustra. Indique qué estilo aplicaría con cada uno y qué acciones concretas tomaría.', 'Elija dos personas de su equipo y una tarea importante para cada una. Diagnostique su nivel de competencia y compromiso y defina el estilo que aplicará.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('e23da1f2-8e62-4bca-a57f-86904b9d597b', 'b5621300-695f-4944-ae56-2577dec841aa', '855368a0-a693-432c-aa49-7c98e5d922a4', 'module', 'Evaluación: Estilos de liderazgo');
insert into public.questions (id, assessment_id, position, prompt, options) values ('991a6be7-6102-4ce9-a608-4dbbd60569b7', 'e23da1f2-8e62-4bca-a57f-86904b9d597b', 1, 'En el liderazgo situacional, el estilo depende de:', '["El día de la semana","La antigüedad del líder","La competencia y el compromiso del colaborador en una tarea","El humor del líder"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('991a6be7-6102-4ce9-a608-4dbbd60569b7', 2, 'Se adapta a cada persona y tarea.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1fd3e6b0-46e5-4baf-ae58-3041cd6291f6', 'e23da1f2-8e62-4bca-a57f-86904b9d597b', 2, 'Para un colaborador nuevo y entusiasta, el estilo recomendado es:', '["Apoyar","Dirigir","Ignorar","Delegar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1fd3e6b0-46e5-4baf-ae58-3041cd6291f6', 1, 'Necesita instrucciones claras y seguimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('489795d1-d06c-4ff1-a0d5-e6768432d2ba', 'e23da1f2-8e62-4bca-a57f-86904b9d597b', 3, 'Para alguien competente y comprometido, conviene:', '["No asignarle tareas","Delegar con autonomía y resultados acordados","Dirigir de cerca","Controlar cada paso"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('489795d1-d06c-4ff1-a0d5-e6768432d2ba', 1, 'Valora su capacidad y la desarrolla.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('41e80d63-c381-4f2f-ae39-3816f24704b3', 'e23da1f2-8e62-4bca-a57f-86904b9d597b', 4, '¿Qué estilo es útil sobre todo en crisis y perjudica el clima si se abusa?', '["Democrático","Coach","Autoritario o coercitivo","Afiliativo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('41e80d63-c381-4f2f-ae39-3816f24704b3', 2, 'Funciona en emergencias, no como estilo permanente.');
insert into public.course_modules (id, course_id, position, title, summary) values ('d8c474a9-6a8c-4d4b-aecf-3ab44247d023', 'b5621300-695f-4944-ae56-2577dec841aa', 3, 'Delegación y seguimiento', 'Delegar es confiar a otra persona una tarea con la autoridad necesaria, manteniendo la responsabilidad final. Una delegación eficaz define resultado, plazo, recursos, límites y puntos de control; el seguimiento acompaña sin microgestionar.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('9b40f001-2d93-4e8b-a7ea-3787d93ac3e0', 'd8c474a9-6a8c-4d4b-aecf-3ab44247d023', 1, 'Delegar bien', '## Por qué delegar

- Libera tiempo del líder para tareas que solo él puede hacer.
- **Desarrolla** a los colaboradores.
- Aumenta el compromiso y la autonomía.
- Prepara reemplazos.

## Qué delegar y qué no

| Delegar | No delegar |
|---|---|
| Tareas operativas recurrentes | Evaluación de desempeño y decisiones sobre personas |
| Proyectos que desarrollan habilidades | Temas confidenciales |
| Tareas en las que otro tiene más conocimiento | Responsabilidades que la empresa asigna personalmente al líder |
| Representación en reuniones de rutina | Situaciones de crisis que requieren su autoridad |

## Conversación de delegación (5 elementos)

1. **Resultado esperado:** qué se debe lograr y cómo se verá "bien hecho".
2. **Plazo** y prioridades.
3. **Recursos y autoridad:** qué puede decidir solo y qué debe consultar.
4. **Puntos de control:** cuándo revisarán el avance.
5. **Confirmación:** pida a la persona que explique con sus palabras lo acordado.

## Niveles de autonomía

1. "Investigue y tráigame información."
2. "Propóngame opciones y una recomendación."
3. "Decida y avíseme antes de ejecutar."
4. "Decida, ejecute y luego infórmeme."
5. "Decida y ejecute; no necesita informarme."

Elija el nivel según el estilo situacional de la persona para esa tarea.

## Seguimiento sin microgestión

- Revise en los **puntos de control acordados**, no en todo momento.
- Pregunte por **resultados y obstáculos**, no por cada paso.
- Ofrezca ayuda; no "rescate" la tarea a la primera dificultad.
- Reconozca los logros.

## Reunión breve de seguimiento semanal (15 minutos por persona o equipo)

- Avances desde la última reunión.
- Indicadores y desvíos.
- Obstáculos y ayuda necesaria.
- Compromisos para la próxima semana (quién, qué, cuándo).', 'Un jefe de administración delegó por primera vez el cierre mensual de proveedores en una analista. Acordaron el resultado (conciliación sin diferencias), el plazo (día 5), el nivel de autonomía (decide ajustes menores a ₲ 500.000, consulta los mayores) y dos puntos de control. El primer cierre tuvo dos consultas; el tercero, ninguna.', 'Un supervisor delega un informe diciendo: "Haz el informe de ventas para el viernes". El viernes recibe algo muy distinto a lo que esperaba y lo rehace él mismo durante el fin de semana, concluyendo que "no se puede delegar". Analice qué falló y reescriba la conversación de delegación con los cinco elementos.', 'Elija una tarea que delegará este mes. Prepare la conversación con los cinco elementos y defina el nivel de autonomía y los puntos de control.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('ca838df0-d718-4d97-a947-432e7dd0fadf', 'b5621300-695f-4944-ae56-2577dec841aa', 'd8c474a9-6a8c-4d4b-aecf-3ab44247d023', 'module', 'Evaluación: Delegación y seguimiento');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a9dbb810-da17-440e-a9ce-998704ec625b', 'ca838df0-d718-4d97-a947-432e7dd0fadf', 1, 'Al delegar, la responsabilidad final:', '["Desaparece","Pasa completamente al colaborador","Pasa a RRHH","Sigue siendo del líder"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a9dbb810-da17-440e-a9ce-998704ec625b', 3, 'Se delega la tarea y la autoridad, no la responsabilidad final.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('26f376c4-8dda-4926-ab98-17e98fc18f66', 'ca838df0-d718-4d97-a947-432e7dd0fadf', 2, '¿Cuál NO debería delegarse habitualmente?', '["Proyectos que desarrollan habilidades","La evaluación de desempeño de los colaboradores","Tareas operativas recurrentes","Reuniones de rutina"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('26f376c4-8dda-4926-ab98-17e98fc18f66', 1, 'Las decisiones sobre personas corresponden al líder.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('14a7204b-b9ea-4c3b-ad95-43c94ff5fa47', 'ca838df0-d718-4d97-a947-432e7dd0fadf', 3, '¿Para qué pedir al colaborador que explique lo acordado?', '["Por formalidad","Para alargar la reunión","Para confirmar que entendió el resultado, plazo y límites","Para controlarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('14a7204b-b9ea-4c3b-ad95-43c94ff5fa47', 2, 'Evita malentendidos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5017ba48-867e-47d8-a5ed-be02dba08cdc', 'ca838df0-d718-4d97-a947-432e7dd0fadf', 4, 'Seguimiento sin microgestión significa:', '["Revisar en puntos acordados y enfocarse en resultados y obstáculos","Rehacer la tarea","No revisar nunca","Revisar cada paso todo el día"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5017ba48-867e-47d8-a5ed-be02dba08cdc', 0, 'Equilibra control y autonomía.');
insert into public.course_modules (id, course_id, position, title, summary) values ('db40d27a-96cd-4e39-ab2b-ccc3f0cd5e1f', 'b5621300-695f-4944-ae56-2577dec841aa', 4, 'Retroalimentación', 'La retroalimentación es información sobre el desempeño que ayuda a repetir lo que funciona y corregir lo que no. Debe ser oportuna, específica, basada en hechos y orientada al futuro. El modelo Situación-Comportamiento-Impacto ayuda a estructurarla.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('ceebd676-5b5d-4f9d-a714-2bdbf4e58260', 'db40d27a-96cd-4e39-ab2b-ccc3f0cd5e1f', 1, 'Reconocer y corregir con respeto', '## Dos tipos de retroalimentación

- **De reconocimiento:** refuerza comportamientos positivos para que se repitan.
- **De mejora:** señala lo que debe cambiar y acuerda cómo.

Ambas son necesarias. Muchos líderes solo hablan cuando algo sale mal: el reconocimiento **específico** es una de las herramientas más poderosas y menos usadas.

## Características de una buena retroalimentación

- **Oportuna:** cerca del hecho.
- **Específica:** sobre conductas observables, no sobre la personalidad.
- **Basada en hechos:** "llegó 20 minutos tarde tres veces esta semana", no "siempre llega tarde".
- **Privada** cuando es de mejora; el reconocimiento puede ser público.
- **Orientada al futuro:** qué hacer distinto.
- **Bidireccional:** escuchar la versión del colaborador.

## Modelo SCI: Situación – Comportamiento – Impacto

Basado en el modelo *Situation-Behavior-Impact* difundido por el Center for Creative Leadership:

1. **Situación:** cuándo y dónde. "En la reunión con el cliente del martes…"
2. **Comportamiento:** qué hizo, de forma observable. "…presentaste los números sin haberlos revisado y había dos errores…"
3. **Impacto:** qué efecto tuvo. "…el cliente dudó de toda la propuesta y tuvimos que pedir otra reunión."
4. **Pregunta y acuerdo:** "¿Qué pasó? ¿Cómo podemos evitar que se repita?"

**Reconocimiento con SCI:** "En el cierre de ayer (S), te quedaste a ayudar a Juan con la conciliación pendiente (C), y gracias a eso entregamos el informe a tiempo a gerencia (I). ¡Gracias!"

## Errores frecuentes

- Generalizar ("siempre", "nunca").
- Juzgar la personalidad ("eres descuidado").
- El "sándwich" artificial (elogio-crítica-elogio) que diluye el mensaje.
- Dar retroalimentación de mejora en público.
- Esperar a la evaluación anual para decir algo importante.

## Recibir retroalimentación

El líder también debe **pedirla**: "¿Qué debería empezar, dejar o seguir haciendo para apoyarte mejor?"', 'Una supervisora de atención al cliente dedica los viernes 10 minutos a reconocer, con ejemplos concretos, una buena atención de la semana. En la conversación individual mensual, usa el modelo SCI para los aspectos a mejorar. Las encuestas de clima mostraron que el equipo se siente valorado y sabe qué se espera de él.', 'Un jefe de taller dice frente a todo el equipo: "Roberto, siempre haces todo mal, eres un desastre con las órdenes de trabajo". Identifique los errores y reescriba la retroalimentación con el modelo SCI, indicando dónde y cuándo debería darse.', 'Prepare una retroalimentación de reconocimiento y una de mejora para miembros de su equipo usando el modelo SCI. Si es posible, entréguelas esta semana.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('ce3b870f-c94d-4c1f-a054-4da8fe9f6904', 'b5621300-695f-4944-ae56-2577dec841aa', 'db40d27a-96cd-4e39-ab2b-ccc3f0cd5e1f', 'module', 'Evaluación: Retroalimentación');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5408e7aa-96cf-42fb-a952-85bf61610b4f', 'ce3b870f-c94d-4c1f-a054-4da8fe9f6904', 1, '¿Qué significa SCI?', '["Situación, Comportamiento, Impacto","Supervisión, Control, Informe","Sistema de Control Interno","Saludo, Crítica, Incentivo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5408e7aa-96cf-42fb-a952-85bf61610b4f', 0, 'Estructura la retroalimentación en hechos y efectos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a4205e46-749f-4275-ae76-9a1cb677870e', 'ce3b870f-c94d-4c1f-a054-4da8fe9f6904', 2, 'La retroalimentación de mejora conviene darla:', '["Por mensaje a todo el grupo","En público","Solo en la evaluación anual","En privado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a4205e46-749f-4275-ae76-9a1cb677870e', 3, 'Protege la dignidad de la persona.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a01a43f0-5fdf-48d0-aa52-6589c05953b5', 'ce3b870f-c94d-4c1f-a054-4da8fe9f6904', 3, '¿Cuál es una retroalimentación específica?', '["\"Eres irresponsable\"","\"Mejora\"","\"Siempre llegas tarde\"","\"Llegaste 20 minutos tarde el lunes y el miércoles; el turno empezó sin cobertura en caja\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a01a43f0-5fdf-48d0-aa52-6589c05953b5', 3, 'Describe hechos y su impacto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7e5d97c3-30e7-4079-a7f5-4a0099c0d438', 'ce3b870f-c94d-4c1f-a054-4da8fe9f6904', 4, '¿Por qué es importante el reconocimiento específico?', '["Porque ablanda antes de criticar","Porque refuerza conductas positivas para que se repitan","No es importante","Porque es obligatorio"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7e5d97c3-30e7-4079-a7f5-4a0099c0d438', 1, 'Es una herramienta poderosa y poco usada.');
insert into public.course_modules (id, course_id, position, title, summary) values ('7825302a-ae79-41e8-a977-8ef9a3f7f51e', 'b5621300-695f-4944-ae56-2577dec841aa', 5, 'Motivación y desarrollo del equipo', 'La motivación sostenida surge de un trabajo con sentido, autonomía, posibilidades de crecer, reconocimiento y un clima de respeto. El líder la favorece con objetivos claros, conversaciones individuales, planes de desarrollo y un trato justo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('80c4003c-7b43-47b4-ad29-e7d9123a9443', '7825302a-ae79-41e8-a977-8ef9a3f7f51e', 1, 'Crear condiciones para la motivación', '## Qué motiva en el trabajo

Distintas investigaciones coinciden en algunos puntos:

- **Frederick Herzberg** distinguió entre **factores de higiene** (salario, condiciones, políticas, relación con el jefe), cuya ausencia genera insatisfacción, y **factores motivadores** (logro, reconocimiento, responsabilidad, crecimiento, el trabajo en sí), que generan satisfacción y compromiso.
- **Daniel Pink** destacó tres impulsores de la motivación en tareas complejas: **autonomía**, **maestría** (mejorar en algo que importa) y **propósito** (sentido del trabajo).

El líder no controla todos los factores (por ejemplo, el salario), pero **sí influye** en muchos: claridad, reconocimiento, autonomía, aprendizaje, trato.

## Prácticas concretas

1. **Objetivos claros** y su conexión con el propósito del área.
2. **Reuniones individuales** periódicas (por ejemplo, 30 minutos al mes) para conversar sobre avances, dificultades y aspiraciones.
3. **Reconocimiento** frecuente y específico.
4. **Autonomía** creciente según la competencia.
5. **Oportunidades de aprendizaje**: cursos, rotación de tareas, proyectos.
6. **Trato justo** y coherente.
7. **Cuidado del clima**: respeto, manejo oportuno de conflictos.

## Plan de desarrollo individual

Para cada colaborador:

| Elemento | Ejemplo |
|---|---|
| Fortalezas | Excelente trato con clientes |
| Áreas de mejora | Manejo del sistema de facturación |
| Objetivo de desarrollo | Resolver de forma autónoma el 90% de las consultas de facturación |
| Acciones | Curso interno, acompañamiento de un compañero, práctica guiada |
| Plazo y seguimiento | 3 meses, revisión mensual |

Regla práctica: **70% del aprendizaje** suele venir de la experiencia en el trabajo, 20% de otras personas (mentoría, retroalimentación) y 10% de cursos formales. Es una referencia, no una medida exacta.

## Señales de desmotivación

Ausencias o llegadas tarde nuevas, menor calidad, aislamiento, comentarios negativos. Ante ellas: **conversar en privado**, escuchar y buscar causas antes de juzgar.', 'Un jefe de mantenimiento implementó reuniones individuales mensuales. Descubrió que un técnico quería aprender electrónica; lo incluyó en reparaciones de tableros junto a un especialista. Seis meses después ese técnico resolvía averías que antes requerían un proveedor externo.', 'Una cajera con buen desempeño empieza a cometer errores y a llegar tarde. Su supervisor piensa aplicarle una sanción. Proponga cómo debería abordar la situación y qué preguntas haría en una conversación individual.', 'Elabore un plan de desarrollo individual para un miembro de su equipo con los cinco elementos de la tabla y agéndele una reunión individual.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('4009f31a-a675-4ec8-a9a5-01bc9d80fed5', 'b5621300-695f-4944-ae56-2577dec841aa', '7825302a-ae79-41e8-a977-8ef9a3f7f51e', 'module', 'Evaluación: Motivación y desarrollo del equipo');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2b7a0fc7-ef0c-4c6b-ae9b-2689a2ae3ec5', '4009f31a-a675-4ec8-a9a5-01bc9d80fed5', 1, 'Según Herzberg, el reconocimiento y el crecimiento son factores:', '["Motivadores","Financieros","De higiene","Irrelevantes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2b7a0fc7-ef0c-4c6b-ae9b-2689a2ae3ec5', 0, 'Generan satisfacción y compromiso.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('89c6d716-c6fe-47c3-a631-fdb77d1ff40c', '4009f31a-a675-4ec8-a9a5-01bc9d80fed5', 2, 'Daniel Pink destacó como impulsores de la motivación:', '["Horarios fijos","Solo el salario","Autonomía, maestría y propósito","Premios y castigos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('89c6d716-c6fe-47c3-a631-fdb77d1ff40c', 2, 'Son clave en tareas complejas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('119120f3-d808-4ac2-a88a-f26a69b62a3f', '4009f31a-a675-4ec8-a9a5-01bc9d80fed5', 3, 'Ante señales de desmotivación, lo primero es:', '["Sancionar","Conversar en privado y escuchar para encontrar causas","Cambiarlo de área sin avisar","Ignorarlas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('119120f3-d808-4ac2-a88a-f26a69b62a3f', 1, 'Hay que entender antes de actuar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('829a2bd6-7147-458a-a046-77de897f7c22', '4009f31a-a675-4ec8-a9a5-01bc9d80fed5', 4, '¿Qué incluye un plan de desarrollo individual?', '["Solo las sanciones","Solo un curso","El salario","Fortalezas, áreas de mejora, objetivo, acciones, plazo y seguimiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('829a2bd6-7147-458a-a046-77de897f7c22', 3, 'Ordena el crecimiento del colaborador.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 'b5621300-695f-4944-ae56-2577dec841aa', 'final', 'Evaluación final: Liderazgo para jefes y supervisores', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('d98f5926-64ab-4f13-a6f4-082950ae4228', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 1, 'Liderar es principalmente:', '["Evitar decisiones","Lograr resultados a través de otras personas","Dar órdenes","Hacer todo uno mismo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d98f5926-64ab-4f13-a6f4-082950ae4228', 1, 'El éxito del líder es el del equipo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('68ca8435-e668-4ea8-a5a7-1e49d6766e34', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 2, 'Un experto con mucha antigüedad, pero desmotivado, necesita un estilo de:', '["Ignorarlo","Sancionar","Apoyar: escuchar e involucrarlo","Dirigir con instrucciones detalladas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('68ca8435-e668-4ea8-a5a7-1e49d6766e34', 2, 'Es competente; necesita apoyo y participación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fe6a6cd4-b053-41c6-ae34-37331fa9aca9', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 3, '¿Qué elemento NO forma parte de la conversación de delegación?', '["Resultado esperado","Puntos de control","Plazo","Opinión sobre la vida personal del colaborador"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fe6a6cd4-b053-41c6-ae34-37331fa9aca9', 3, 'La delegación se centra en la tarea.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('85c369ba-404b-4d64-a16c-7d3317bd6dd2', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 4, '"Propóngame opciones y una recomendación" es un nivel de:', '["Sin autonomía","Autonomía intermedia","Autonomía total","Sanción"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('85c369ba-404b-4d64-a16c-7d3317bd6dd2', 1, 'El colaborador analiza; el líder decide.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('04dd4e75-2a79-4a79-a91a-b2702502d9fc', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 5, 'Microgestionar significa:', '["Controlar cada paso y no dejar autonomía","Delegar con confianza","Hacer reuniones breves","Dar reconocimiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('04dd4e75-2a79-4a79-a91a-b2702502d9fc', 0, 'Desmotiva y no desarrolla.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('38561f75-5b6b-4fe6-aa7b-21bd8c5107a8', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 6, 'En el modelo SCI, "el cliente dudó de toda la propuesta" corresponde a:', '["Situación","Acuerdo","Impacto","Comportamiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('38561f75-5b6b-4fe6-aa7b-21bd8c5107a8', 2, 'Es el efecto del comportamiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fd781445-166a-4c53-a99a-47a7aa37e52a', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 7, '¿Cuál es una retroalimentación adecuada?', '["\"En el despacho de hoy faltaron tres controles de cantidad y dos pedidos salieron incompletos; ¿qué pasó?\"","\"Mejora o te vas\"","\"Eres un desastre\"","\"Siempre fallas\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fd781445-166a-4c53-a99a-47a7aa37e52a', 0, 'Es específica, basada en hechos y abre diálogo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('69918921-ea48-47bb-a842-028f6c17ce73', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 8, 'El reconocimiento conviene que sea:', '["Genérico","Específico y oportuno","Nunca público","Solo anual"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('69918921-ea48-47bb-a842-028f6c17ce73', 1, 'Así refuerza la conducta concreta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('24d7eda1-daea-43d4-aa77-83bd9ce357df', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 9, '¿Qué factor de motivación depende en gran medida del líder?', '["El tipo de cambio","La claridad de objetivos y el reconocimiento","La inflación","El clima del país"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('24d7eda1-daea-43d4-aa77-83bd9ce357df', 1, 'El líder influye directamente en ellos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2d9b432b-83f5-4b48-adbb-57c6dbc756a3', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 10, 'Las reuniones individuales periódicas sirven para:', '["Conversar sobre avances, dificultades y aspiraciones","Sancionar","Controlar asistencia","Reemplazar el trabajo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2d9b432b-83f5-4b48-adbb-57c6dbc756a3', 0, 'Fortalecen la relación y el desarrollo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('82375821-b9fc-44f7-ae9e-e7d747308b62', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 11, 'El nuevo líder que sigue haciendo las tareas difíciles él mismo:', '["Ahorra tiempo a largo plazo","Desarrolla a su equipo","Es el líder ideal","Limita el desarrollo del equipo y se sobrecarga"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('82375821-b9fc-44f7-ae9e-e7d747308b62', 3, 'Debe enseñar y delegar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9bebd637-95f3-4923-afbd-1392d7ff0c4a', 'fd0a71d9-35e0-4d88-ac41-3eb35922c6ea', 12, 'Una misma persona puede necesitar estilos distintos:', '["Solo si cambia de jefe","Nunca","Solo los lunes","Según la tarea y su nivel de desarrollo en ella"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9bebd637-95f3-4923-afbd-1392d7ff0c4a', 3, 'El diagnóstico es por tarea.');

-- HB-003 · Inteligencia emocional en el trabajo (v1.0.0)
delete from public.courses where id = '1baa0a67-dfdd-4b4e-a23f-4ee172141341';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('1baa0a67-dfdd-4b4e-a23f-4ee172141341', null, 'HB-003', 'Inteligencia emocional en el trabajo', (select id from public.course_categories where code = 'HB'), 'Curso práctico para reconocer y gestionar las propias emociones, comprender las de los demás y relacionarse mejor en el trabajo. Aborda autoconocimiento, autorregulación, motivación, empatía, habilidades sociales y manejo saludable del estrés.', 'Todos los funcionarios, en especial quienes trabajan en equipo, atienden clientes o conducen personas.', 'basico', 180, array['Explicar qué es la inteligencia emocional y por qué influye en el desempeño y la convivencia laboral.','Identificar las propias emociones, sus desencadenantes y su efecto en la conducta.','Aplicar técnicas para regular reacciones impulsivas en situaciones de tensión.','Sostener la motivación ante dificultades y frustraciones.','Practicar la empatía y la escucha para comprender a compañeros y clientes.','Utilizar habilidades sociales para colaborar, dar opiniones y resolver desacuerdos.','Reconocer señales de estrés y aplicar estrategias de cuidado.']::text[], array['Ninguno.']::text[], array['Autoconocimiento','Autocontrol','Empatía','Relaciones interpersonales','Manejo del estrés']::text[], 70, null, false, 'Este curso tiene fines formativos y no reemplaza la atención de profesionales de la salud mental. Si usted atraviesa una situación de malestar persistente, consulte con un profesional o con los servicios de apoyo disponibles en su empresa o comunidad.', '{"references":[{"title":"Emotional Intelligence","publisher":"Peter Salovey y John D. Mayer. Imagination, Cognition and Personality, 9(3)","year":1990},{"title":"Emotional Intelligence: Why It Can Matter More Than IQ","publisher":"Daniel Goleman. Bantam Books","year":1995},{"title":"Working with Emotional Intelligence","publisher":"Daniel Goleman. Bantam Books","year":1998},{"title":"WHO guidelines on mental health at work","publisher":"Organización Mundial de la Salud (OMS)","year":2022,"url":"https://www.who.int/publications/i/item/9789240053052"}],"resources":[{"title":"Registro emocional de 5 días","description":"Situación, emoción, conducta y resultado."},{"title":"Tarjeta de la técnica PARAR y respiración 4-2-6","description":"Para tener a mano en situaciones tensas."},{"title":"Guía de frases asertivas","description":"Para decir que no, pedir cambios y recibir críticas."},{"title":"Lista de señales de estrés y plan de cuidado personal","description":"Autoevaluación y estrategias."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('a313b15e-5daf-453f-a10d-71c95043fb0d', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 1, 'Autoconocimiento', 'La inteligencia emocional es la capacidad de reconocer, comprender y gestionar las emociones propias y ajenas. Comienza por el autoconocimiento: identificar qué sentimos, por qué y cómo influye en lo que hacemos y decimos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('abdb4633-1411-49e4-ac7f-4077abf3647c', 'a313b15e-5daf-453f-a10d-71c95043fb0d', 1, 'Reconocer lo que siento', '## ¿Qué es la inteligencia emocional?

El concepto fue planteado en la investigación académica por **Peter Salovey y John Mayer** (1990) y popularizado por **Daniel Goleman** (1995). Se suele describir en cinco componentes:

| Componente | Pregunta clave |
|---|---|
| Autoconocimiento | ¿Qué estoy sintiendo y por qué? |
| Autorregulación | ¿Cómo manejo lo que siento? |
| Motivación | ¿Qué me impulsa a seguir? |
| Empatía | ¿Qué siente y necesita el otro? |
| Habilidades sociales | ¿Cómo me relaciono y colaboro? |

## Las emociones no son buenas ni malas

Todas cumplen una función: el **miedo** protege, el **enojo** señala un límite o una injusticia, la **tristeza** ayuda a procesar pérdidas, la **alegría** refuerza lo que valoramos. El problema no es sentir, sino **cómo actuamos** a partir de lo que sentimos.

## Ampliar el vocabulario emocional

Decir "estoy mal" es impreciso. Nombrar con más exactitud ayuda a gestionar:
- En lugar de "enojado": frustrado, molesto, irritado, indignado.
- En lugar de "mal": cansado, preocupado, desanimado, ansioso.

## Desencadenantes

Situaciones que suelen provocarnos reacciones intensas: críticas en público, interrupciones, sentir que no nos escuchan, plazos imposibles. **Conocerlos permite anticiparse.**

## Señales del cuerpo

Tensión en hombros, calor en la cara, respiración rápida, nudo en el estómago: el cuerpo avisa antes de que actuemos. Aprender a notarlo da unos segundos para elegir la respuesta.

## Práctica diaria: registro emocional

Al final del día, anote brevemente: **situación → emoción (con nombre preciso) → qué hice → qué resultado tuvo**.', 'Un analista notó, gracias a un registro emocional de dos semanas, que se irritaba especialmente cuando le pedían tareas urgentes al final del día. Habló con su jefa y acordaron un horario de corte para pedidos urgentes. Bajaron los roces y su trabajo mejoró.', null, 'Durante cinco días, complete el registro emocional (situación, emoción, conducta, resultado). Al final, identifique dos desencadenantes frecuentes.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c2fd4283-5ae6-4759-a08c-002b4e630c79', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 'a313b15e-5daf-453f-a10d-71c95043fb0d', 'module', 'Evaluación: Autoconocimiento');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b638e58c-9fd0-455b-af96-a5fdddc1d2d2', 'c2fd4283-5ae6-4759-a08c-002b4e630c79', 1, '¿Quién popularizó el concepto de inteligencia emocional en 1995?', '["Daniel Goleman","Frederick Taylor","Peter Drucker","W. Edwards Deming"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b638e58c-9fd0-455b-af96-a5fdddc1d2d2', 0, 'A partir de investigaciones de Salovey y Mayer.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4dc4450c-6a69-42f4-aa0a-20577a773196', 'c2fd4283-5ae6-4759-a08c-002b4e630c79', 2, 'Según el curso, las emociones:', '["Deben reprimirse en el trabajo","No influyen en el desempeño","Son buenas o malas","Cumplen funciones; lo importante es cómo actuamos a partir de ellas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4dc4450c-6a69-42f4-aa0a-20577a773196', 3, 'Todas tienen una función.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e879d3c3-1bdd-49ed-a49a-6daf9a884520', 'c2fd4283-5ae6-4759-a08c-002b4e630c79', 3, '¿Para qué sirve ampliar el vocabulario emocional?', '["Para hablar más","No sirve","Para identificar con precisión lo que se siente y gestionarlo mejor","Para impresionar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e879d3c3-1bdd-49ed-a49a-6daf9a884520', 2, 'Nombrar con precisión facilita la gestión.');
insert into public.course_modules (id, course_id, position, title, summary) values ('4b187eaa-c1dc-432a-a488-34f67fb9c793', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 2, 'Autorregulación', 'Autorregularse es manejar las propias emociones para responder de forma adecuada en lugar de reaccionar impulsivamente. Técnicas simples —pausa, respiración, reformular pensamientos, posponer respuestas— permiten mantener la calma y el profesionalismo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('d1aac372-8f02-4000-adef-e466bf2d1960', '4b187eaa-c1dc-432a-a488-34f67fb9c793', 1, 'Responder en lugar de reaccionar', '## Reacción y respuesta

- **Reacción:** automática, impulsiva, guiada por la emoción del momento.
- **Respuesta:** elegida, considerando las consecuencias.

Entre el estímulo y la respuesta hay un pequeño espacio: la autorregulación consiste en **ampliar ese espacio**.

## Técnica PARAR

1. **P**ausa: deténgase antes de hablar o escribir.
2. **A**tención a la respiración: respire lento unas veces.
3. **R**econozca la emoción: "estoy muy molesto".
4. **A**nalice opciones: ¿qué quiero lograr? ¿qué consecuencias tendría cada respuesta?
5. **R**esponda de la forma que elija.

## Respiración para bajar la tensión

Inhale por la nariz contando hasta 4, sostenga 2, exhale lentamente contando hasta 6. Repita 4 o 5 veces. Una exhalación más larga que la inhalación ayuda a calmar el cuerpo.

## Reformular pensamientos

| Pensamiento automático | Reformulación |
|---|---|
| "Lo hace a propósito para molestarme." | "Puede que no se dé cuenta del efecto; voy a hablarlo." |
| "Siempre me toca lo peor." | "Esta semana tuve mucha carga; voy a plantearlo." |
| "Soy un inútil, me equivoqué." | "Cometí un error; ¿qué aprendo y cómo lo corrijo?" |

## Reglas prácticas en el trabajo

- **No responda correos o mensajes en caliente**: escriba un borrador y revíselo después.
- Si una conversación se vuelve tensa, proponga **retomarla más tarde**.
- Evite decisiones importantes cuando está muy enojado o angustiado.
- Separe **la persona del problema**.', 'Una supervisora recibió un correo de otra área culpando a su equipo por un error. Su primer impulso fue responder con copia a la gerencia. Escribió un borrador, lo guardó y lo releyó una hora después. Envió una respuesta breve con los datos y una propuesta de reunión. El problema se resolvió en 20 minutos de conversación.', 'En una reunión, un compañero critica en tono sarcástico el informe que usted preparó, frente a todo el equipo. Siente calor en la cara y ganas de contestar duramente. Aplique la técnica PARAR y describa una respuesta adecuada en el momento y qué haría después de la reunión.', 'Practique la respiración 4-2-6 dos veces al día durante una semana y aplique la técnica PARAR en al menos una situación tensa. Registre qué ocurrió.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('2c357222-e016-4dcb-a309-53804dc9a2c4', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', '4b187eaa-c1dc-432a-a488-34f67fb9c793', 'module', 'Evaluación: Autorregulación');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d58587e0-e2d7-443c-a6f7-64aa8533ad6f', '2c357222-e016-4dcb-a309-53804dc9a2c4', 1, '¿Qué diferencia una respuesta de una reacción?', '["La respuesta es elegida considerando consecuencias","No hay diferencia","La reacción siempre es mejor","La velocidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d58587e0-e2d7-443c-a6f7-64aa8533ad6f', 0, 'La autorregulación permite elegir.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b454fe92-360b-4eed-a7ee-81fdaba273ad', '2c357222-e016-4dcb-a309-53804dc9a2c4', 2, '¿Qué hacer con un correo que lo enojó?', '["Escribir un borrador y revisarlo más tarde antes de enviar","Ignorarlo para siempre","Responder de inmediato con copia a todos","Reenviarlo a sus amigos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b454fe92-360b-4eed-a7ee-81fdaba273ad', 0, 'Evita respuestas impulsivas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('66e6232c-f686-4990-a042-5b2e91344e00', '2c357222-e016-4dcb-a309-53804dc9a2c4', 3, '"Cometí un error; ¿qué aprendo?" es un ejemplo de:', '["Negación","Pensamiento automático","Reformulación de pensamiento","Reacción impulsiva"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('66e6232c-f686-4990-a042-5b2e91344e00', 2, 'Cambia la interpretación por una más útil.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('69f6306a-9f7e-4313-a761-4338ae5be3fa', '2c357222-e016-4dcb-a309-53804dc9a2c4', 4, 'En la respiración propuesta, la exhalación es:', '["Se omite","Igual","Más corta que la inhalación","Más larga que la inhalación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('69f6306a-9f7e-4313-a761-4338ae5be3fa', 3, 'Una exhalación prolongada ayuda a calmar el cuerpo.');
insert into public.course_modules (id, course_id, position, title, summary) values ('2129af05-70e7-469c-ac25-2538eaa91a82', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 3, 'Motivación', 'La motivación interna permite sostener el esfuerzo ante dificultades. Se fortalece conectando el trabajo con un propósito, fijando metas alcanzables, reconociendo los propios avances y manejando la frustración con una mentalidad de aprendizaje.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('6e56ecb3-e04e-4c08-a54f-26b55a43d4d7', '2129af05-70e7-469c-ac25-2538eaa91a82', 1, 'Sostener el impulso', '## Motivación externa e interna

- **Externa:** premios, reconocimiento de otros, evitar sanciones.
- **Interna:** interés, sentido, satisfacción por hacer bien las cosas y por aprender.

La motivación interna suele ser más **duradera**. Ambas son legítimas y pueden convivir.

## Encontrar sentido

Pregúntese: **¿a quién ayuda mi trabajo?** El operario que controla la calidad protege a familias que consumen el producto; la administrativa que paga a tiempo sostiene a proveedores; el técnico que repara un equipo permite que otros trabajen.

## Metas que impulsan

- **Concretas** y alcanzables a corto plazo.
- Divididas en **pequeños pasos**.
- Con forma de **medir el avance**.
- Revisadas y celebradas al cumplirse.

## Mentalidad de aprendizaje

Frente a un error o un desafío:
- "Todavía no lo sé hacer" en lugar de "no sirvo para esto".
- Pedir ayuda y retroalimentación.
- Ver los obstáculos como parte del proceso.

## Manejo de la frustración

1. Reconozca la emoción sin juzgarse.
2. Tome distancia (una pausa, una caminata breve).
3. Separe lo que depende de usted de lo que no.
4. Defina el **próximo paso posible**, aunque sea pequeño.

## Optimismo realista

No es negar los problemas, sino confiar en que **se pueden enfrentar** con acciones concretas.', 'Un vendedor que llevaba semanas sin cerrar ventas dejó de medirse solo por las ventas cerradas y se fijó metas diarias de actividad: diez llamadas y dos visitas. Recuperó la sensación de avance y, en un mes, las ventas volvieron a subir.', null, 'Escriba en una frase el propósito de su trabajo (a quién ayuda y cómo) y defina una meta concreta para el próximo mes dividida en cuatro pasos semanales.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('9931b7ed-393b-4fbb-a275-467bd42c163c', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', '2129af05-70e7-469c-ac25-2538eaa91a82', 'module', 'Evaluación: Motivación');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f8f4b0cd-68d4-4687-a53c-d9f9615ad7eb', '9931b7ed-393b-4fbb-a275-467bd42c163c', 1, '¿Qué tipo de motivación suele ser más duradera?', '["La externa","La que depende solo de premios","Ninguna","La interna"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f8f4b0cd-68d4-4687-a53c-d9f9615ad7eb', 3, 'Surge del sentido y la satisfacción propia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cacd1f32-9ccb-483a-a74c-3ea7b6e6bbd5', '9931b7ed-393b-4fbb-a275-467bd42c163c', 2, '"Todavía no lo sé hacer" refleja:', '["Desinterés","Negación","Mentalidad de aprendizaje","Pesimismo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cacd1f32-9ccb-483a-a74c-3ea7b6e6bbd5', 2, 'Abre la posibilidad de mejorar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('18f5032f-93c1-4da5-af57-1bbbfabf5bfc', '9931b7ed-393b-4fbb-a275-467bd42c163c', 3, 'Ante la frustración, un paso útil es:', '["Separar lo que depende de usted y definir el próximo paso posible","Ignorar la emoción","Culpar a otros","Abandonar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('18f5032f-93c1-4da5-af57-1bbbfabf5bfc', 0, 'Recupera la sensación de control.');
insert into public.course_modules (id, course_id, position, title, summary) values ('69955bd0-0102-40e9-ab26-d84018d19268', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 4, 'Empatía', 'La empatía es la capacidad de comprender lo que otra persona siente y necesita. Se practica con atención genuina, escucha activa, preguntas abiertas y validación de emociones, sin necesidad de estar de acuerdo con todo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('8fb9e02f-e39a-415c-ab1e-55582bf44e63', '69955bd0-0102-40e9-ab26-d84018d19268', 1, 'Ponerse en el lugar del otro', '## Qué es y qué no es

- **Es:** comprender la perspectiva y las emociones del otro, y demostrarlo.
- **No es:** estar de acuerdo en todo, ceder siempre ni hacerse cargo de los problemas ajenos.

## Prácticas de empatía

1. **Atención plena:** dejar el teléfono, mirar a la persona.
2. **Escucha activa:** no interrumpir, preguntar, parafrasear.
3. **Observar** lo no verbal: tono, gestos, silencios.
4. **Validar** la emoción: "Entiendo que te preocupe", "Tiene sentido que estés cansado después de esta semana".
5. **Preguntar** antes de aconsejar: "¿Quieres que te ayude a buscar una solución o prefieres solo contarlo?"

## Frases que bloquean la empatía

| Evitar | Por qué |
|---|---|
| "No es para tanto." | Minimiza lo que siente el otro |
| "A mí me pasó algo peor." | Desplaza la atención hacia uno |
| "Tendrías que haber…" | Juzga en lugar de comprender |
| "Cálmate." | Suele aumentar la tensión |

## Empatía en distintos contextos laborales

- **Con clientes:** reconocer su situación antes de explicar soluciones (ver HB-001).
- **Con compañeros:** considerar su carga de trabajo y su contexto antes de juzgar.
- **Como líder:** conocer a las personas del equipo, sus fortalezas y circunstancias.

## Diversidad

Las personas difieren en edad, cultura, experiencia, forma de comunicarse. La empatía implica **no suponer** que los demás piensan o sienten como uno.', 'Una encargada notó que un operario, habitualmente puntual, llegaba tarde y distraído. En lugar de llamarle la atención de inmediato, le preguntó en privado cómo estaba. Él contó que su madre estaba internada. Ajustaron temporalmente su turno y él recuperó su rendimiento habitual.', 'Una compañera le cuenta, angustiada, que no llega a terminar su trabajo porque le asignaron tareas de otra persona que renunció. Usted responde: "No es para tanto, a mí me pasó lo mismo el año pasado y sobreviví". Analice el efecto de esa respuesta y reescríbala con empatía.', 'En una conversación de esta semana, practique validar la emoción de la otra persona antes de dar su opinión. Anote cómo reaccionó.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('07ae27de-92b9-45fe-ac75-f18af3371cb2', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', '69955bd0-0102-40e9-ab26-d84018d19268', 'module', 'Evaluación: Empatía');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1ef2d852-aa26-40cb-a284-a3b10858819b', '07ae27de-92b9-45fe-ac75-f18af3371cb2', 1, 'La empatía implica:', '["Estar de acuerdo con todo","Dar consejos de inmediato","Resolver los problemas de todos","Comprender la perspectiva y emociones del otro y demostrarlo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1ef2d852-aa26-40cb-a284-a3b10858819b', 3, 'Comprender no es ceder siempre.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dd3d4dff-5f4a-449a-ae27-ee8cf8e25097', '07ae27de-92b9-45fe-ac75-f18af3371cb2', 2, '¿Qué frase bloquea la empatía?', '["\"Entiendo que te preocupe\"","\"Cuéntame qué pasó\"","\"No es para tanto\"","\"¿Cómo puedo ayudarte?\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dd3d4dff-5f4a-449a-ae27-ee8cf8e25097', 2, 'Minimiza lo que siente la otra persona.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6891f4a2-9618-4278-a26b-0ad2c6cd8212', '07ae27de-92b9-45fe-ac75-f18af3371cb2', 3, 'Validar una emoción significa:', '["Decir que está equivocado","Cambiar de tema","Ignorarla","Reconocer que lo que siente la persona tiene sentido"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6891f4a2-9618-4278-a26b-0ad2c6cd8212', 3, 'Hace que la persona se sienta comprendida.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('04148624-6328-4b93-a0b9-687cd13a308e', '07ae27de-92b9-45fe-ac75-f18af3371cb2', 4, 'Antes de aconsejar, conviene:', '["Juzgar","Dar la solución de inmediato","Contar su propia historia","Preguntar si la persona quiere ayuda o solo ser escuchada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('04148624-6328-4b93-a0b9-687cd13a308e', 3, 'Respeta lo que la persona necesita.');
insert into public.course_modules (id, course_id, position, title, summary) values ('275f1ff0-eae8-4543-a16d-bf2c8dee8197', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 5, 'Habilidades sociales', 'Las habilidades sociales permiten relacionarse de forma efectiva: comunicarse con asertividad, colaborar, dar y recibir críticas, manejar desacuerdos y construir confianza. La asertividad es el equilibrio entre la pasividad y la agresividad.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('1ae0559f-938e-4974-ab55-6271e3f5fd1b', '275f1ff0-eae8-4543-a16d-bf2c8dee8197', 1, 'Asertividad y colaboración', '## Tres estilos de comunicación

| Estilo | Características | Efecto |
|---|---|---|
| Pasivo | No expresa opiniones ni necesidades; evita el conflicto | Acumula malestar, otros deciden por él |
| Agresivo | Impone, descalifica, levanta la voz | Daña relaciones, genera miedo o rechazo |
| **Asertivo** | Expresa con claridad y respeto lo que piensa y necesita | Resuelve, mantiene la relación |

## Fórmula para comunicar con asertividad

**Hecho + sentimiento o efecto + pedido concreto.**

"Cuando las órdenes llegan después de las 16 horas (hecho), no alcanzamos a despacharlas en el día y los clientes reclaman (efecto). ¿Podemos acordar que se carguen hasta las 15:30? (pedido)."

## Decir que no

"Me gustaría ayudarte, pero hoy tengo que terminar el cierre. Puedo verlo mañana a primera hora, ¿te sirve?" Un "no" con alternativa preserva la relación.

## Recibir críticas

1. Escuchar sin interrumpir.
2. Agradecer.
3. Preguntar para entender ("¿Puedes darme un ejemplo?").
4. Evaluar con calma qué hay de cierto.
5. Responder: acordar lo que corresponde o explicar su punto con respeto.

## Manejar desacuerdos

- Enfocarse en el **problema**, no en la persona.
- Buscar **intereses comunes**.
- Proponer **opciones**.
- Si no hay acuerdo, **escalar** con respeto al nivel que corresponda.

## Construir confianza

Cumplir lo que promete, reconocer errores, compartir información, dar crédito a otros y mantener la confidencialidad.', 'Un técnico siempre aceptaba tareas extra y terminaba trabajando fines de semana. Aprendió a responder con asertividad, ofreciendo alternativas y fechas realistas. Su jefe valoró la claridad y redistribuyó tareas en el equipo.', 'Una compañera usa siempre su escritorio y sus materiales cuando usted no está, y a veces no los devuelve. Hasta ahora no dijo nada, pero está cada vez más molesto. Redacte lo que le diría usando la fórmula asertiva (hecho, efecto, pedido) y anticipe cómo respondería si ella reacciona a la defensiva.', 'Identifique una situación pendiente en su trabajo que no se animó a plantear. Prepare un mensaje asertivo con la fórmula y elija el momento para comunicarlo.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('11dd7ca6-c11e-4e26-aac4-4c9d95821180', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', '275f1ff0-eae8-4543-a16d-bf2c8dee8197', 'module', 'Evaluación: Habilidades sociales');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a24bd48e-9061-420c-a6a5-c485dc841c97', '11dd7ca6-c11e-4e26-aac4-4c9d95821180', 1, 'La comunicación asertiva es:', '["Hablar fuerte","Expresar con claridad y respeto lo que se piensa y necesita","Callar para evitar conflictos","Imponer la propia opinión"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a24bd48e-9061-420c-a6a5-c485dc841c97', 1, 'Equilibra firmeza y respeto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e3e007c9-5557-46e5-a1c0-3dc98dc14b86', '11dd7ca6-c11e-4e26-aac4-4c9d95821180', 2, 'La fórmula asertiva incluye:', '["Queja y silencio","Hecho, efecto y pedido concreto","Solo el pedido","Insulto, amenaza y orden"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e3e007c9-5557-46e5-a1c0-3dc98dc14b86', 1, 'Ordena el mensaje de forma clara.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d69d4e42-a289-4ba9-aa7b-0bd309b06ce1', '11dd7ca6-c11e-4e26-aac4-4c9d95821180', 3, 'Un "no" que preserva la relación:', '["No se explica","Se evita siempre","Incluye una alternativa","Se dice gritando"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d69d4e42-a289-4ba9-aa7b-0bd309b06ce1', 2, 'Ofrece opciones al otro.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('03f63195-387d-4018-a92a-11a26c821c44', '11dd7ca6-c11e-4e26-aac4-4c9d95821180', 4, 'Ante una crítica, lo primero es:', '["Escuchar sin interrumpir","Defenderse de inmediato","Contraatacar","Ignorarla"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('03f63195-387d-4018-a92a-11a26c821c44', 0, 'Permite comprender antes de responder.');
insert into public.course_modules (id, course_id, position, title, summary) values ('3a715219-dbf6-46e5-aadb-271f3be587ac', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 6, 'Manejo del estrés', 'El estrés es una respuesta natural ante demandas; en exceso y sostenido afecta la salud y el desempeño. Reconocer sus señales, cuidar hábitos básicos, organizar el trabajo, pedir apoyo y desconectarse ayudan a prevenirlo. Las organizaciones también tienen responsabilidad en las condiciones de trabajo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('7f3cdb85-56e0-471c-a606-9e742b63c7de', '3a715219-dbf6-46e5-aadb-271f3be587ac', 1, 'Reconocer y cuidar', '## Estrés positivo y negativo

Un nivel moderado de exigencia puede **activar** y ayudar a rendir. El problema aparece cuando la presión es **intensa y prolongada**, sin recuperación.

## Señales de alerta

| Área | Señales |
|---|---|
| Física | Cansancio persistente, dolores de cabeza o espalda, problemas de sueño |
| Emocional | Irritabilidad, ansiedad, desánimo, sensación de agobio |
| Conductual | Aislamiento, errores frecuentes, postergación, cambios en la alimentación |
| Mental | Dificultad para concentrarse, pensamientos repetitivos sobre el trabajo |

El **agotamiento laboral** (*burnout*) se asocia a estrés crónico en el trabajo que no fue bien gestionado; se caracteriza por agotamiento, distanciamiento o cinismo respecto al trabajo y sensación de menor eficacia.

## Estrategias personales

- **Hábitos base:** dormir lo suficiente, moverse, comer en horarios razonables, hidratarse.
- **Pausas breves** durante la jornada (estirarse, caminar, respirar).
- **Organizar el trabajo:** priorizar, dividir tareas, decir que no con alternativas (ver HB-006).
- **Desconectar** fuera del horario cuando sea posible.
- **Apoyo social:** conversar con personas de confianza.
- **Actividades que recargan:** deporte, hobbies, tiempo en familia.

## Pedir ayuda a tiempo

Hable con su jefe o con RRHH si la carga es excesiva. Si el malestar es persistente o intenso, **consulte con un profesional de la salud**. Pedir ayuda es una muestra de responsabilidad, no de debilidad.

## La organización también cuenta

Las condiciones de trabajo influyen en el estrés: carga, claridad de roles, autonomía, apoyo, trato respetuoso. Organismos internacionales como la Organización Mundial de la Salud han publicado orientaciones sobre salud mental en el trabajo dirigidas a empleadores. Los líderes pueden contribuir distribuyendo la carga, aclarando prioridades y estando atentos a las señales en su equipo.', 'En una oficina contable, durante el cierre anual, la jefa organizó turnos para que nadie trabajara más de dos fines de semana seguidos, aclaró prioridades cada lunes y habilitó pausas breves. El equipo terminó el cierre con menos errores que el año anterior y sin licencias por agotamiento.', 'Un compañero lleva semanas quedándose hasta tarde, está irritable, olvida tareas y dice que "no puede más". Usted no es su jefe. ¿Qué podría hacer para apoyarlo de forma respetuosa? ¿A quién y cuándo convendría involucrar?', 'Revise las señales de alerta de la tabla y marque las que identifica en usted. Elija dos estrategias personales para aplicar durante el próximo mes.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('f3925a72-dd20-4dde-aaca-03e577afcdff', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', '3a715219-dbf6-46e5-aadb-271f3be587ac', 'module', 'Evaluación: Manejo del estrés');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3de6e63b-a162-4f7e-a25d-ce4c789d8894', 'f3925a72-dd20-4dde-aaca-03e577afcdff', 1, '¿Cuándo el estrés se vuelve un problema?', '["Nunca","Siempre","Solo los lunes","Cuando la presión es intensa y prolongada sin recuperación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3de6e63b-a162-4f7e-a25d-ce4c789d8894', 3, 'Un nivel moderado puede ser activador.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5d9175a7-db66-4376-afbe-2adcceb80ccd', 'f3925a72-dd20-4dde-aaca-03e577afcdff', 2, '¿Cuál es una señal conductual de estrés?', '["Buen humor","Mayor concentración","Aislamiento y errores frecuentes","Dormir bien"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5d9175a7-db66-4376-afbe-2adcceb80ccd', 2, 'Cambios de conducta son señales de alerta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c9cc80b8-97a1-4f2e-aded-8e61149b5445', 'f3925a72-dd20-4dde-aaca-03e577afcdff', 3, 'Pedir ayuda ante la sobrecarga es:', '["Una muestra de responsabilidad","Inadecuado","Motivo de sanción","Una debilidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c9cc80b8-97a1-4f2e-aded-8e61149b5445', 0, 'Permite actuar a tiempo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('23fe7e70-d845-4cf5-a6bd-b04c88e3e0f7', 'f3925a72-dd20-4dde-aaca-03e577afcdff', 4, '¿Qué puede hacer un líder para reducir el estrés del equipo?', '["Distribuir la carga y aclarar prioridades","Aumentar la carga sin explicar","Prohibir pausas","Ignorar señales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('23fe7e70-d845-4cf5-a6bd-b04c88e3e0f7', 0, 'Las condiciones de trabajo influyen en el estrés.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('e750f574-6c5c-4846-a29b-732c19ffe672', '1baa0a67-dfdd-4b4e-a23f-4ee172141341', 'final', 'Evaluación final: Inteligencia emocional en el trabajo', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('9386fc2b-99cd-490e-a74a-69955f3b1756', 'e750f574-6c5c-4846-a29b-732c19ffe672', 1, '¿Cuál NO es un componente de la inteligencia emocional?', '["Coeficiente de cálculo matemático","Habilidades sociales","Autoconocimiento","Empatía"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9386fc2b-99cd-490e-a74a-69955f3b1756', 0, 'Los componentes son autoconocimiento, autorregulación, motivación, empatía y habilidades sociales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('52a3070c-855d-4ad4-aac4-c6669eb0cc42', 'e750f574-6c5c-4846-a29b-732c19ffe672', 2, 'El registro emocional ayuda a:', '["Aumentar la carga de trabajo","Calificar a otros","Evitar a los compañeros","Identificar desencadenantes y patrones de conducta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('52a3070c-855d-4ad4-aac4-c6669eb0cc42', 3, 'Desarrolla el autoconocimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('16a903e3-5fc0-4bb0-adf9-e7608e55d1e3', 'e750f574-6c5c-4846-a29b-732c19ffe672', 3, 'La técnica PARAR comienza con:', '["Buscar culpables","Reenviar el mensaje","Responder rápido","Una pausa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('16a903e3-5fc0-4bb0-adf9-e7608e55d1e3', 3, 'La pausa amplía el espacio para elegir la respuesta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('946b7092-6c8a-471d-ab08-4a8785e850a8', 'e750f574-6c5c-4846-a29b-732c19ffe672', 4, 'Una conversación se vuelve muy tensa. Una opción adecuada es:', '["Insultar","Retirarse sin decir nada para siempre","Gritar más fuerte","Proponer retomarla más tarde"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('946b7092-6c8a-471d-ab08-4a8785e850a8', 3, 'Permite que baje la intensidad emocional.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e690ed97-75f7-406b-a78a-6a2edb7aa3de', 'e750f574-6c5c-4846-a29b-732c19ffe672', 5, 'Conectar el trabajo con un propósito fortalece:', '["El enojo","El estrés","La motivación interna","La pasividad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e690ed97-75f7-406b-a78a-6a2edb7aa3de', 2, 'El sentido sostiene el esfuerzo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('37fc0e54-f8f7-47f5-aa9a-469421d18e6c', 'e750f574-6c5c-4846-a29b-732c19ffe672', 6, '¿Cuál es una respuesta empática?', '["\"No es para tanto\"","\"Tiene sentido que estés preocupado; ¿cómo puedo ayudarte?\"","\"Cálmate\"","\"A mí me pasó algo peor\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('37fc0e54-f8f7-47f5-aa9a-469421d18e6c', 1, 'Valida y ofrece apoyo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('18fac458-d4cc-4085-a58e-d292e8d70fe9', 'e750f574-6c5c-4846-a29b-732c19ffe672', 7, 'El estilo de comunicación que impone y descalifica es:', '["Empático","Agresivo","Asertivo","Pasivo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('18fac458-d4cc-4085-a58e-d292e8d70fe9', 1, 'Daña las relaciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9517ace4-8cea-47c0-a344-2c611cbb8603', 'e750f574-6c5c-4846-a29b-732c19ffe672', 8, '"Cuando llegas tarde a la reunión, empezamos sin la información de ventas; ¿puedes llegar 5 minutos antes?" aplica:', '["Un estilo agresivo","Un estilo pasivo","La fórmula asertiva","Una crítica personal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9517ace4-8cea-47c0-a344-2c611cbb8603', 2, 'Hecho, efecto y pedido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('10148d77-0154-4f78-a06e-e2a43ffd93f4', 'e750f574-6c5c-4846-a29b-732c19ffe672', 9, '¿Qué caracteriza al agotamiento laboral?', '["Mejor concentración","Más energía","Mayor motivación","Agotamiento, distanciamiento del trabajo y menor sensación de eficacia"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('10148d77-0154-4f78-a06e-e2a43ffd93f4', 3, 'Se asocia a estrés crónico no gestionado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f5e6cabe-a7b8-462c-a2b5-fea39dd9ff67', 'e750f574-6c5c-4846-a29b-732c19ffe672', 10, 'Ante un malestar emocional persistente, lo recomendable es:', '["Ocultarlo","Trabajar más horas","Esperar a que pase solo","Consultar con un profesional de la salud"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f5e6cabe-a7b8-462c-a2b5-fea39dd9ff67', 3, 'Este curso no reemplaza la atención profesional.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7a105df5-5f2a-44f2-afa3-f9a4c490656b', 'e750f574-6c5c-4846-a29b-732c19ffe672', 11, 'Separar la persona del problema ayuda a:', '["Resolver desacuerdos sin dañar la relación","Culpar a otros","Personalizar los conflictos","Evitar hablar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7a105df5-5f2a-44f2-afa3-f9a4c490656b', 0, 'El foco está en la situación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fd34172f-e59f-4ffc-a94f-2250d7b58003', 'e750f574-6c5c-4846-a29b-732c19ffe672', 12, 'Las emociones en el trabajo:', '["No afectan el desempeño","Son naturales; lo importante es gestionarlas","Deben eliminarse","Solo las tienen los líderes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fd34172f-e59f-4ffc-a94f-2250d7b58003', 1, 'Todas cumplen funciones.');

-- HB-004 · Comunicación interna eficiente (v1.0.0)
delete from public.courses where id = 'c6abb523-c91a-4be8-acee-4927460a7b6a';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('c6abb523-c91a-4be8-acee-4927460a7b6a', null, 'HB-004', 'Comunicación interna eficiente', (select id from public.course_categories where code = 'HB'), 'Curso práctico para comunicarse mejor dentro de la organización: comprender el proceso de comunicación y sus barreras, escuchar activamente, elegir el canal adecuado, conducir reuniones productivas, escribir mensajes claros y coordinar con otras áreas sin malentendidos.', 'Todos los funcionarios, jefaturas y equipos que coordinan trabajo con otras áreas.', 'basico', 170, array['Explicar el proceso de comunicación e identificar las barreras más frecuentes.','Aplicar la escucha activa en conversaciones de trabajo.','Elegir el canal interno adecuado según la urgencia, la complejidad y la confidencialidad.','Preparar y conducir reuniones breves, con objetivo, agenda y acuerdos registrados.','Redactar correos y mensajes claros, con la idea principal al inicio y acciones concretas.','Mejorar la coordinación entre áreas mediante acuerdos de servicio y entregas claras.']::text[], array['Ninguno.']::text[], array['Comunicación efectiva','Escucha activa','Comunicación escrita','Coordinación entre áreas']::text[], 70, null, false, null, '{"references":[{"title":"The Mathematical Theory of Communication","publisher":"Claude E. Shannon y Warren Weaver. University of Illinois Press","year":1949},{"title":"Active Listening","publisher":"Carl R. Rogers y Richard E. Farson. Industrial Relations Center, University of Chicago","year":1957},{"title":"The Pyramid Principle: Logic in Writing and Thinking","publisher":"Barbara Minto. Minto International","year":1987},{"title":"Death by Meeting","publisher":"Patrick Lencioni. Jossey-Bass","year":2004}],"resources":[{"title":"Tabla de uso de canales internos","description":"Qué mensaje va por cada canal, horario y tiempo de respuesta."},{"title":"Plantilla de agenda y minuta de reunión","description":"Objetivo, participantes, agenda con tiempos y tabla de acuerdos."},{"title":"Plantilla de correo claro","description":"Asunto, idea principal, contexto, detalles, acciones y cierre."},{"title":"Modelo de acuerdo de servicio entre áreas","description":"Seis elementos para acordar entregas internas."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('055d4d41-5947-40ff-abf2-d45341ae1c27', 'c6abb523-c91a-4be8-acee-4927460a7b6a', 1, 'El proceso de comunicación y la escucha activa', 'Comunicar no es solo emitir un mensaje: es lograr que el otro lo comprenda como se quiso decir. El proceso incluye emisor, mensaje, canal, receptor, contexto y retroalimentación, y está expuesto a barreras. La escucha activa y la confirmación reducen los malentendidos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('dfee2e00-2e52-4d5a-a314-856c7fca8a99', '055d4d41-5947-40ff-abf2-d45341ae1c27', 1, 'Comunicar es lograr que el otro entienda', '## Elementos del proceso

| Elemento | Ejemplo |
|---|---|
| Emisor | Jefa de logística |
| Mensaje | "El despacho del cliente X se adelanta al martes" |
| Canal | Correo, reunión, chat, cartelera |
| Receptor | Equipo de depósito |
| Contexto | Semana de inventario, alta carga |
| Retroalimentación | "Entendido: preparamos el pedido el lunes por la tarde" |

Los modelos clásicos de comunicación (por ejemplo, el de Shannon y Weaver) destacan el **ruido**: todo lo que distorsiona el mensaje entre quien lo envía y quien lo recibe.

## Barreras frecuentes

- **Físicas:** ruido ambiental, mala conexión, distancia.
- **Semánticas:** siglas internas, tecnicismos, palabras ambiguas ("urgente", "pronto", "lo antes posible").
- **Emocionales:** enojo, temor, prejuicios hacia el emisor.
- **De información:** exceso de mensajes, información incompleta.
- **Organizacionales:** muchos niveles intermedios, áreas aisladas.

## Palabras ambiguas → precisas

| Ambiguo | Preciso |
|---|---|
| "Urgente" | "Antes de las 15 horas de hoy" |
| "Algunos pedidos" | "Los 12 pedidos de la zona norte" |
| "Revíselo" | "Verifique que las cantidades coincidan con la orden de compra 4521" |

## Escucha activa

Concepto desarrollado por Carl Rogers y Richard Farson, consiste en escuchar para **comprender**, no para responder:
1. Atención completa (sin pantallas).
2. No interrumpir.
3. Preguntas abiertas.
4. Parafrasear: "Entonces, lo que necesita es…".
5. Confirmar acuerdos.

## Cerrar el circuito

Toda comunicación importante termina con una **confirmación**: el receptor resume lo que entendió y lo que hará. Es la mejor protección contra los malentendidos.', 'Un jefe de producción pidió "aumentar la producción de envases chicos". El turno noche duplicó la producción y se agotó el material para otro producto. El jefe quería un aumento del 10%. Desde entonces, toda instrucción se cierra con la pregunta: "¿Qué vas a hacer exactamente y cuándo?".', null, 'Revise los últimos cinco mensajes de trabajo que envió e identifique palabras ambiguas. Reescríbalos con datos precisos (cantidades, fechas, responsables).', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('cf13d014-8738-44b4-a719-e0978a12c16b', 'c6abb523-c91a-4be8-acee-4927460a7b6a', '055d4d41-5947-40ff-abf2-d45341ae1c27', 'module', 'Evaluación: El proceso de comunicación y la escucha activa');
insert into public.questions (id, assessment_id, position, prompt, options) values ('686c7013-9893-4da7-a203-333122f93c8e', 'cf13d014-8738-44b4-a719-e0978a12c16b', 1, '¿Qué es el ruido en la comunicación?', '["Todo lo que distorsiona el mensaje entre emisor y receptor","La retroalimentación","Solo el sonido fuerte","Un tipo de canal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('686c7013-9893-4da7-a203-333122f93c8e', 0, 'Puede ser físico, semántico, emocional u organizacional.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('59ca9a7b-f64c-4d5f-a919-07976a711400', 'cf13d014-8738-44b4-a719-e0978a12c16b', 2, '¿Cuál es una forma precisa de expresar urgencia?', '["\"Antes de las 15 horas de hoy\"","\"Pronto\"","\"Urgente\"","\"Lo antes posible\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('59ca9a7b-f64c-4d5f-a919-07976a711400', 0, 'Una fecha y hora concretas evitan interpretaciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0a8f9cd2-42d4-43e4-ac3a-f907162d0df7', 'cf13d014-8738-44b4-a719-e0978a12c16b', 3, '¿Qué cierra el circuito de comunicación?', '["La confirmación del receptor sobre lo que entendió y hará","El silencio","Una copia a todos","Enviar el mensaje"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0a8f9cd2-42d4-43e4-ac3a-f907162d0df7', 0, 'Asegura que se entendió lo mismo.');
insert into public.course_modules (id, course_id, position, title, summary) values ('ffeaa506-8248-490d-ac27-eec585726904', 'c6abb523-c91a-4be8-acee-4927460a7b6a', 2, 'Canales internos', 'Cada canal tiene ventajas y límites. La elección depende de la urgencia, la complejidad, la necesidad de registro y la confidencialidad del tema. Acordar reglas de uso de canales reduce la saturación de mensajes y las interrupciones.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('4a0dc9f8-4618-4d04-ab66-abce017ce178', 'ffeaa506-8248-490d-ac27-eec585726904', 1, 'El canal correcto para cada mensaje', '## Comparación de canales

| Canal | Ideal para | Evitar para |
|---|---|---|
| Conversación presencial o videollamada | Temas complejos, sensibles o con emociones | Información que debe quedar registrada (salvo con minuta) |
| Teléfono | Urgencias, aclaraciones rápidas | Datos que hay que conservar |
| Correo electrónico | Información formal, documentos, decisiones que deben constar | Urgencias o discusiones largas |
| Chat corporativo / grupos | Coordinación rápida, consultas breves | Temas confidenciales, críticas a personas, decisiones importantes |
| Reunión | Decidir en conjunto, alinear varias áreas | Informar lo que podría ir por escrito |
| Cartelera / intranet / boletín | Comunicados generales | Mensajes que requieren respuesta |
| Sistema de tickets | Pedidos a soporte u otras áreas con seguimiento | Conversaciones personales |

## Reglas prácticas

- **Urgente de verdad:** llamada o presencial, no correo.
- **Sensible** (desempeño, salud, conflictos): siempre en privado, preferentemente en persona.
- **Decisión importante:** confirmar por escrito después de conversarla.
- **Un tema, un hilo:** no mezclar asuntos en el mismo mensaje.

## Grupos de chat de trabajo

- Usar los **canales oficiales** de la empresa para temas laborales.
- Respetar el **horario**: evitar mensajes no urgentes fuera de la jornada, salvo acuerdos del equipo.
- Nombres de grupos claros y **miembros pertinentes**.
- No reenviar información interna a grupos personales.
- No discutir ni criticar a personas en grupos.

## Saturación de información

El exceso de mensajes hace que lo importante se pierda. Ayudan:
- Acordar **qué canal para qué**.
- Usar **listas de distribución** adecuadas, no "responder a todos" por defecto.
- Indicar en el asunto si requiere acción: "[ACCIÓN] Aprobar orden 4521 antes del jueves".', 'Un área comercial tenía más de 15 grupos de chat y los vendedores perdían pedidos importantes entre mensajes. Acordaron: pedidos solo por el sistema, urgencias por teléfono, y un único grupo para avisos. En un mes, los pedidos perdidos bajaron a cero.', 'Un supervisor comunica por el grupo de chat del equipo, a las 22 horas, que un compañero "vuelve a cometer los mismos errores en las facturas" y que "habrá sanciones". Identifique los problemas de canal, horario y contenido, y proponga cómo debería haberse comunicado.', 'Proponga a su equipo una tabla de uso de canales: qué tipo de mensaje va por cada canal, en qué horario y con qué tiempo de respuesta esperado.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('1de23afa-3399-4404-a4af-b152a83f142a', 'c6abb523-c91a-4be8-acee-4927460a7b6a', 'ffeaa506-8248-490d-ac27-eec585726904', 'module', 'Evaluación: Canales internos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('34a295cc-97d0-4cd8-a43c-ce42957ad72c', '1de23afa-3399-4404-a4af-b152a83f142a', 1, 'Para un tema sensible como el desempeño de una persona, el canal adecuado es:', '["Cartelera","Conversación privada, preferentemente en persona","Correo con copia a todos","Grupo de chat del equipo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('34a295cc-97d0-4cd8-a43c-ce42957ad72c', 1, 'Protege a la persona y permite diálogo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cd01ffea-fec2-42a6-a76f-7c89346ac223', '1de23afa-3399-4404-a4af-b152a83f142a', 2, 'Una urgencia real se comunica mejor por:', '["Cartelera","Boletín mensual","Correo electrónico","Llamada o en persona"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cd01ffea-fec2-42a6-a76f-7c89346ac223', 3, 'Asegura atención inmediata.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1084d2f2-84c0-478d-a718-44bdaf6f9ff1', '1de23afa-3399-4404-a4af-b152a83f142a', 3, 'Después de acordar una decisión importante en una conversación, conviene:', '["Olvidarla","No registrar nada","Confirmarla por escrito","Publicarla en redes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1084d2f2-84c0-478d-a718-44bdaf6f9ff1', 2, 'Deja constancia y evita malentendidos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0dba004c-4c42-41fe-a973-4cea2e7827d6', '1de23afa-3399-4404-a4af-b152a83f142a', 4, '¿Qué ayuda a reducir la saturación de mensajes?', '["Enviar más correos","Responder a todos siempre","Crear más grupos","Acordar qué canal usar para cada tipo de mensaje"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0dba004c-4c42-41fe-a973-4cea2e7827d6', 3, 'Ordena la información.');
insert into public.course_modules (id, course_id, position, title, summary) values ('47091c1f-45b6-4c9b-a246-7a4f9b2842dc', 'c6abb523-c91a-4be8-acee-4927460a7b6a', 3, 'Reuniones efectivas', 'Una reunión efectiva tiene un objetivo claro, solo los participantes necesarios, agenda con tiempos, un responsable de conducirla y cierra con acuerdos registrados (qué, quién, cuándo). Muchas reuniones pueden reemplazarse por un mensaje bien escrito.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('73022060-3059-4bd2-a8d3-8466fcbf7595', '47091c1f-45b6-4c9b-a246-7a4f9b2842dc', 1, 'Menos reuniones, mejores reuniones', '## ¿Hace falta la reunión?

Antes de convocar, pregunte: **¿se puede resolver con un mensaje o un documento compartido?** Si el objetivo es solo informar, probablemente sí.

Conviene reunirse para: **decidir** en conjunto, **resolver** problemas complejos, **alinear** a varias áreas, **construir** confianza o tratar temas sensibles.

## Antes

- **Objetivo** en una frase: "Decidir el proveedor de transporte para 2027".
- **Participantes**: solo quienes deciden, aportan información o ejecutan.
- **Agenda** con tiempos y material previo enviado con anticipación.
- **Duración** acotada (15, 30 o 45 minutos).

## Durante

- **Empezar a la hora**.
- Recordar objetivo y agenda.
- Un **conductor** que cuida el tiempo y da la palabra.
- **Una persona** registra acuerdos.
- Mantener el foco: temas fuera de agenda se anotan para otro momento.
- Celulares en silencio; cámaras encendidas en videollamadas cuando sea posible.

## Al cierre (últimos 5 minutos)

Repasar **acuerdos**:

| Acuerdo | Responsable | Fecha |
|---|---|---|
| Solicitar 3 cotizaciones | Compras – Ana | 10/12 |
| Definir criterios de evaluación | Logística – Juan | 12/12 |

## Después

- Enviar la **minuta** dentro de las 24 horas.
- Hacer **seguimiento** de los acuerdos en la siguiente reunión.

## Reuniones breves diarias o semanales

Formato de 10 a 15 minutos, de pie o en línea: resultados, problemas, prioridades del día. Útiles para equipos operativos (ver CA-002 Kaizen).

## Costo de una reunión

Una reunión de 1 hora con 8 personas consume **8 horas de trabajo**. Pensar en ese costo ayuda a decidir si vale la pena y quién debe estar.', 'Una empresa redujo su reunión semanal de gerentes de 2 horas a 45 minutos: enviaba los indicadores por escrito el día anterior, y la reunión se dedicaba solo a decidir sobre los desvíos. Los acuerdos quedaban en una tabla compartida y se revisaban al inicio de la siguiente.', 'Un jefe convoca a 12 personas a una reunión de 90 minutos "para ver cómo venimos", sin agenda. La reunión se extiende, se discuten temas variados y nadie recuerda qué se decidió. Rediseñe la reunión: objetivo, participantes, agenda con tiempos y formato de cierre.', 'Para la próxima reunión que convoque o en la que participe, prepare (o proponga) objetivo, agenda con tiempos y una tabla de acuerdos. Evalúe después si se cumplió el objetivo.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('20257f7f-58fa-4466-aa69-0d9f65a4c3c4', 'c6abb523-c91a-4be8-acee-4927460a7b6a', '47091c1f-45b6-4c9b-a246-7a4f9b2842dc', 'module', 'Evaluación: Reuniones efectivas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2632181a-9b50-4dcc-a44f-c0724758f209', '20257f7f-58fa-4466-aa69-0d9f65a4c3c4', 1, '¿Cuándo probablemente NO hace falta una reunión?', '["Cuando el objetivo es solo informar","Para un tema sensible","Para resolver un problema complejo","Para decidir entre varias áreas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2632181a-9b50-4dcc-a44f-c0724758f209', 0, 'Un mensaje claro puede reemplazarla.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('808d6fa4-18df-4f78-a340-f4d58bf21f9a', '20257f7f-58fa-4466-aa69-0d9f65a4c3c4', 2, '¿Qué debe registrarse al cierre?', '["Nada","Acuerdos con responsable y fecha","Quién llegó tarde","Los chistes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('808d6fa4-18df-4f78-a340-f4d58bf21f9a', 1, 'Asegura el seguimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5f1af6b5-f54f-4df3-ac9a-032b216cb8cf', '20257f7f-58fa-4466-aa69-0d9f65a4c3c4', 3, 'Una reunión de 1 hora con 6 personas consume:', '["6 horas de trabajo","30 minutos","1 hora de trabajo","12 horas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5f1af6b5-f54f-4df3-ac9a-032b216cb8cf', 0, 'Cada participante aporta su hora.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('832e93f5-9734-4939-a858-3ef8086903ff', '20257f7f-58fa-4466-aa69-0d9f65a4c3c4', 4, 'Los temas fuera de agenda deben:', '["Discutirse en el momento","Reemplazar la agenda","Ignorarse siempre","Anotarse para tratarse en otro momento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('832e93f5-9734-4939-a858-3ef8086903ff', 3, 'Mantiene el foco.');
insert into public.course_modules (id, course_id, position, title, summary) values ('0bc20964-ed4d-4819-af2c-0c26612a584f', 'c6abb523-c91a-4be8-acee-4927460a7b6a', 4, 'Comunicación escrita', 'Los mensajes escritos deben entenderse en una sola lectura: idea principal al inicio, estructura breve, datos precisos, acciones con responsable y plazo, y un asunto que indique de qué se trata y si requiere acción.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('c0493598-cd22-4c83-ae08-a6ff3f5d5ba4', '0bc20964-ed4d-4819-af2c-0c26612a584f', 1, 'Escribir para ser entendido', '## Primero lo importante

Muchas personas leen solo las primeras líneas. Ponga **al inicio** la conclusión, el pedido o la decisión, y después los detalles. Este enfoque se relaciona con el "principio de la pirámide" de Barbara Minto: comenzar por la idea principal y luego los argumentos que la sostienen.

## Estructura de un buen correo

1. **Asunto** informativo: "[DECISIÓN] Cambio de proveedor de embalaje desde enero".
2. **Primera línea**: qué necesita o qué comunica.
3. **Contexto** breve: por qué.
4. **Detalles** en viñetas.
5. **Acciones**: quién hace qué y cuándo.
6. **Cierre** y firma.

**Ejemplo:**
> Asunto: [ACCIÓN] Aprobar compra de repuestos — antes del jueves 12
>
> Necesito su aprobación para comprar los repuestos de la envasadora 2 antes del jueves 12.
>
> - Costo: ₲ 4.800.000 (presupuesto adjunto).
> - Sin el cambio, la máquina puede detenerse en la próxima semana de alta demanda.
> - El proveedor garantiza entrega en 48 horas.
>
> Si aprueba, emito la orden de compra el mismo día.

## Claridad

- Oraciones cortas; un tema por párrafo.
- Palabras simples; explicar siglas.
- Datos precisos: cantidades, fechas, montos, nombres.
- Viñetas para listas.
- Revisar ortografía, destinatarios y adjuntos antes de enviar.

## Tono

- Cordial y profesional.
- Evitar mayúsculas sostenidas (se leen como gritos).
- No escribir con enojo (ver HB-003).
- Cuidado con la ironía: por escrito se malinterpreta.

## Destinatarios

- **Para:** quien debe actuar.
- **CC:** quien debe estar informado.
- **CCO:** para envíos masivos externos (protege direcciones).
- Evitar "Responder a todos" si no todos lo necesitan.', 'Un área de compras recibía correos de pedidos con información incompleta y debía preguntar varias veces. Publicó una plantilla de pedido con asunto estándar, cantidades, fecha requerida y centro de costo. El tiempo de procesamiento bajó a la mitad.', 'Reescriba este correo para que se entienda en una sola lectura: "Hola, les escribo porque estuvimos viendo con el equipo varias cosas del tema de los pedidos que vienen pasando y la verdad es que hay algunos problemas, así que quería ver si podemos hacer algo, porque los clientes están reclamando y además el jueves hay inventario. Saludos". Puede suponer datos razonables.', 'Tome un correo importante que deba enviar esta semana y aplíquele la estructura de seis pasos antes de enviarlo.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('037d26d3-a628-4d92-a76b-e008261a8e39', 'c6abb523-c91a-4be8-acee-4927460a7b6a', '0bc20964-ed4d-4819-af2c-0c26612a584f', 'module', 'Evaluación: Comunicación escrita');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5630028e-60f4-468b-a7f4-f369caa8047e', '037d26d3-a628-4d92-a76b-e008261a8e39', 1, '¿Dónde conviene ubicar el pedido o la conclusión en un correo?', '["Al final","Al inicio","En el adjunto","En la firma"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5630028e-60f4-468b-a7f4-f369caa8047e', 1, 'Muchos leen solo las primeras líneas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0c85c765-e8bd-4b13-ac1f-77c63b666065', '037d26d3-a628-4d92-a76b-e008261a8e39', 2, '¿Cuál es un asunto informativo?', '["\"Hola\"","\"Varios\"","\"Consulta\"","\"[ACCIÓN] Aprobar compra de repuestos antes del jueves 12\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0c85c765-e8bd-4b13-ac1f-77c63b666065', 3, 'Indica tema, acción y plazo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fe4a3121-88a8-4690-af31-793b15be213f', '037d26d3-a628-4d92-a76b-e008261a8e39', 3, 'Escribir en mayúsculas sostenidas:', '["Es obligatorio en asuntos","No tiene efecto","Se percibe como gritar","Mejora la claridad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fe4a3121-88a8-4690-af31-793b15be213f', 2, 'Conviene evitarlo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('03147a4b-9e8b-4f2d-ad0b-cbcd9378c2e1', '037d26d3-a628-4d92-a76b-e008261a8e39', 4, '¿Quién va en el campo "Para"?', '["Solo el jefe","Quien debe actuar","Nadie","Todos los conocidos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('03147a4b-9e8b-4f2d-ad0b-cbcd9378c2e1', 1, 'CC es para quien solo debe estar informado.');
insert into public.course_modules (id, course_id, position, title, summary) values ('46e17fc9-ef67-4a05-acf0-eff413b4fe7e', 'c6abb523-c91a-4be8-acee-4927460a7b6a', 5, 'Comunicación entre áreas', 'Muchos problemas de las organizaciones aparecen en las entregas entre áreas. Se previenen conociendo a los clientes internos, acordando qué se entrega, cuándo y con qué calidad, usando canales formales para pedidos y resolviendo desacuerdos con datos y foco en el cliente final.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('1cd4e8fe-1d54-438d-a889-315c32c7471c', '46e17fc9-ef67-4a05-acf0-eff413b4fe7e', 1, 'Romper los silos', '## Silos

Se habla de **silos** cuando las áreas trabajan aisladas, cuidan sus propios objetivos y se comunican poco o mal con las demás. Consecuencias: demoras, retrabajos, culpas cruzadas y clientes insatisfechos.

## El cliente interno

Cada área es **proveedora** de otras y **cliente** de otras (ver CA-004). Preguntas útiles:
- ¿Quién recibe mi trabajo?
- ¿Qué necesita exactamente, en qué formato y cuándo?
- ¿Cómo sé si lo recibió bien?

## Acuerdos de servicio internos

Documento breve entre dos áreas que define:

| Elemento | Ejemplo (Ventas → Logística) |
|---|---|
| Qué se entrega | Pedido completo en el sistema con dirección validada |
| Cuándo | Antes de las 15:30 para despacho en el día |
| Calidad mínima | Sin campos vacíos; condiciones especiales indicadas |
| Canal | Sistema de pedidos (no chat) |
| Respuesta | Logística confirma fecha de entrega en 2 horas |
| Excepciones | Urgencias aprobadas por el jefe de ventas, por teléfono |

## Prácticas que ayudan

- **Conocer** el trabajo del otro área (visitas, rotaciones breves).
- **Reuniones de coordinación** breves y periódicas entre áreas que interactúan mucho.
- **Indicadores compartidos** que miran el resultado para el cliente final (por ejemplo, entregas a tiempo), no solo los de cada área.
- **Canales formales** para pedidos, con seguimiento.
- **Hablar con datos**, no con culpas: "El 18% de los pedidos llegó sin dirección validada" en lugar de "Ventas siempre manda todo mal".

## Cuando hay conflicto entre áreas

1. Describir el problema con hechos y datos.
2. Recordar el objetivo común: el cliente.
3. Buscar la causa en el proceso, no en las personas.
4. Acordar cambios concretos y revisarlos.
5. Si no hay acuerdo, escalar juntos, no por separado.', 'Ventas y Logística de una distribuidora discutían todas las semanas por pedidos tarde. Firmaron un acuerdo de servicio con horario de corte y formato de pedido, y crearon un indicador compartido de entregas a tiempo. En tres meses pasaron de 82% a 95% de entregas a tiempo y las discusiones se transformaron en una revisión semanal de 15 minutos.', 'Mantenimiento se queja de que Producción reporta fallas "por WhatsApp, a cualquier hora y sin datos"; Producción se queja de que Mantenimiento "nunca viene a tiempo". Proponga un acuerdo de servicio entre ambas áreas con los seis elementos de la tabla.', 'Identifique el área con la que más interactúa su equipo y redacte un borrador de acuerdo de servicio para proponerle.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('dd5efce8-4747-4f7f-ad72-af79cae68393', 'c6abb523-c91a-4be8-acee-4927460a7b6a', '46e17fc9-ef67-4a05-acf0-eff413b4fe7e', 'module', 'Evaluación: Comunicación entre áreas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('04fce678-de07-4344-a24e-83c7c0e88feb', 'dd5efce8-4747-4f7f-ad72-af79cae68393', 1, '¿Qué son los silos organizacionales?', '["Un tipo de reunión","Un software","Depósitos de granos","Áreas que trabajan aisladas y se comunican poco con las demás"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('04fce678-de07-4344-a24e-83c7c0e88feb', 3, 'Generan demoras y culpas cruzadas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f9b2e108-98e2-4665-ac6d-d7a7b3620ce2', 'dd5efce8-4747-4f7f-ad72-af79cae68393', 2, 'Un acuerdo de servicio interno define:', '["Qué se entrega, cuándo, con qué calidad y por qué canal","Las vacaciones","Los sueldos","El organigrama"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f9b2e108-98e2-4665-ac6d-d7a7b3620ce2', 0, 'Ordena las entregas entre áreas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6a139dfd-6a25-4681-add2-e78a62745113', 'dd5efce8-4747-4f7f-ad72-af79cae68393', 3, '¿Cuál es una forma constructiva de plantear un problema entre áreas?', '["Quejarse con terceros","No decir nada","\"Ustedes siempre lo hacen mal\"","\"El 18% de los pedidos llegó sin dirección validada; ¿cómo lo resolvemos?\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6a139dfd-6a25-4681-add2-e78a62745113', 3, 'Usa datos y busca soluciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9ef3dcc1-5118-495c-a19b-704a0bbb4d37', 'dd5efce8-4747-4f7f-ad72-af79cae68393', 4, 'Los indicadores compartidos ayudan porque:', '["Asignan culpas","Miden el resultado para el cliente final que ambas áreas comparten","Eliminan los procesos","Reemplazan la comunicación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9ef3dcc1-5118-495c-a19b-704a0bbb4d37', 1, 'Alinean a las áreas en un objetivo común.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('a9c89a2b-a55d-40f9-a94a-73850367abce', 'c6abb523-c91a-4be8-acee-4927460a7b6a', 'final', 'Evaluación final: Comunicación interna eficiente', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('cbdd6af8-9d6c-4f9f-af97-d296b62b99c5', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 1, 'La comunicación es exitosa cuando:', '["El receptor comprende lo que se quiso decir","Se repite muchas veces","Se usa el correo","Se envía el mensaje"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cbdd6af8-9d6c-4f9f-af97-d296b62b99c5', 0, 'El objetivo es la comprensión.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e24ee17d-7d2e-4a0d-ad28-66b27ff04c68', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 2, 'Usar siglas internas con personas nuevas es una barrera:', '["Semántica","Organizacional","Emocional","Física"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e24ee17d-7d2e-4a0d-ad28-66b27ff04c68', 0, 'Afecta la comprensión del significado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d8727383-b874-4637-a8b4-506aff3b10ff', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 3, 'Parafrasear sirve para:', '["Interrumpir","Cambiar de tema","Ganar tiempo","Confirmar que se comprendió correctamente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d8727383-b874-4637-a8b4-506aff3b10ff', 3, 'Es parte de la escucha activa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cb80a674-9010-4f59-ad50-d7f0da9b6003', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 4, 'Una crítica al desempeño de alguien nunca debería hacerse en:', '["Una reunión individual","Una entrevista de seguimiento","Una conversación privada","Un grupo de chat del equipo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cb80a674-9010-4f59-ad50-d7f0da9b6003', 3, 'Expone a la persona públicamente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d47d8beb-9c6a-4f5e-a1d0-91855649f6d2', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 5, 'El campo CCO se usa para:', '["Quien debe actuar","Envíos masivos que deben proteger las direcciones","Adjuntos","El jefe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d47d8beb-9c6a-4f5e-a1d0-91855649f6d2', 1, 'Evita exponer correos de terceros.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6725a32f-7dcd-41f5-a329-f640edbf78d4', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 6, 'Antes de convocar una reunión, conviene preguntarse:', '["Quién trae café","Nada","Cuántas personas invitar como mínimo","Si se puede resolver con un mensaje o documento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6725a32f-7dcd-41f5-a329-f640edbf78d4', 3, 'Ahorra tiempo de todos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('adbb9069-ca09-4cae-aaae-f006eccd0fc3', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 7, 'Una minuta de reunión debe enviarse:', '["Un mes después","Nunca","Dentro de las 24 horas","Solo si alguien la pide"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('adbb9069-ca09-4cae-aaae-f006eccd0fc3', 2, 'Mientras los acuerdos están frescos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('085a25ba-0967-40d2-ab07-509b8f3ccdd0', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 8, 'En un correo, la información principal va:', '["En la firma","En el asunto únicamente","Al final","Al inicio"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('085a25ba-0967-40d2-ab07-509b8f3ccdd0', 3, 'Facilita la lectura.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1269f94f-9995-4e22-aca3-80a29fced690', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 9, '"Lo antes posible" es un ejemplo de:', '["Buena práctica","Mensaje preciso","Asunto ideal","Palabra ambigua que conviene reemplazar por una fecha y hora"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1269f94f-9995-4e22-aca3-80a29fced690', 3, 'Cada persona lo interpreta distinto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7c118d92-df3e-4eda-a773-6f6835fcb601', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 10, 'Un acuerdo de servicio entre Ventas y Logística podría establecer:', '["Las vacaciones","El menú del comedor","Horario de corte para pedidos y formato requerido","Los cumpleaños del equipo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7c118d92-df3e-4eda-a773-6f6835fcb601', 2, 'Define las entregas entre áreas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('49c5c13e-8ed5-4689-a6bd-48b1f0df37bf', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 11, 'Ante un conflicto entre áreas, se recomienda:', '["No hablar","Buscar culpables","Usar datos, recordar el objetivo común y buscar causas en el proceso","Escalar por separado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('49c5c13e-8ed5-4689-a6bd-48b1f0df37bf', 2, 'Orienta hacia soluciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e58b717c-5d91-4c45-a193-154ce98d7ba5', 'a9c89a2b-a55d-40f9-a94a-73850367abce', 12, '¿Qué canal es adecuado para un pedido que necesita seguimiento a otra área?', '["Una red social","Un grupo personal de chat","Un sistema de tickets o canal formal","Un comentario en el pasillo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e58b717c-5d91-4c45-a193-154ce98d7ba5', 2, 'Permite registro y seguimiento.');

-- HB-005 · Trabajo en equipo y colaboración (v1.0.0)
delete from public.courses where id = '8eccb524-5a55-48a3-ab67-6923d5e5fe8b';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('8eccb524-5a55-48a3-ab67-6923d5e5fe8b', null, 'HB-005', 'Trabajo en equipo y colaboración', (select id from public.course_categories where code = 'HB'), 'Curso práctico para formar parte de equipos que logran resultados: qué distingue a un equipo de un grupo, cómo se desarrolla, qué roles y acuerdos necesita, cómo se construye la confianza y cómo colaborar con otras áreas y con herramientas digitales.', 'Todos los funcionarios, líderes de equipo y personas que participan en proyectos entre áreas.', 'basico', 170, array['Distinguir un grupo de un equipo y describir las características de los equipos de alto desempeño.','Reconocer las etapas de desarrollo de un equipo y qué necesita en cada una.','Definir roles, responsabilidades y acuerdos de funcionamiento del equipo.','Contribuir a la confianza y la seguridad psicológica del equipo.','Colaborar eficazmente con otras áreas y mediante herramientas digitales.']::text[], array['Recomendado: HB-004 Comunicación interna eficiente.']::text[], array['Trabajo en equipo','Colaboración','Compromiso','Comunicación']::text[], 70, null, false, null, '{"references":[{"title":"Developmental Sequence in Small Groups","publisher":"Bruce W. Tuckman. Psychological Bulletin, 63(6)","year":1965},{"title":"The Five Dysfunctions of a Team","publisher":"Patrick Lencioni. Jossey-Bass","year":2002},{"title":"Psychological Safety and Learning Behavior in Work Teams","publisher":"Amy C. Edmondson. Administrative Science Quarterly, 44(2)","year":1999},{"title":"Management Teams: Why They Succeed or Fail","publisher":"R. Meredith Belbin. Heinemann","year":1981}],"resources":[{"title":"Autoevaluación de equipo de alto desempeño","description":"Ocho características con escala de 1 a 5."},{"title":"Plantilla de matriz RACI","description":"Tareas, integrantes y roles R, A, C, I."},{"title":"Modelo de acuerdos de funcionamiento del equipo","description":"Comunicación, decisiones, desacuerdos, ausencias y reconocimiento."},{"title":"Guía de reunión de lecciones aprendidas","description":"Tres preguntas y registro."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('1b2f67bd-863d-492f-a8ce-4cb2addb12bc', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', 1, 'Equipos de alto desempeño', 'Un equipo es un grupo de personas con un objetivo común, roles complementarios y responsabilidad compartida por el resultado. Los equipos de alto desempeño combinan objetivos claros, confianza, comunicación abierta, compromiso y foco en los resultados colectivos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('9d187e4b-7349-44ac-a7b2-5637a930ac7e', '1b2f67bd-863d-492f-a8ce-4cb2addb12bc', 1, 'De grupo a equipo', '## Grupo y equipo

| Grupo | Equipo |
|---|---|
| Comparten espacio o área | Comparten un **objetivo común** |
| Cada uno responde por su tarea | **Responsabilidad compartida** por el resultado |
| Coordinación mínima | Roles **complementarios** e interdependientes |
| Éxito individual | Éxito **colectivo** |

## Características de los equipos de alto desempeño

1. **Propósito y objetivos claros**, conocidos por todos.
2. **Roles definidos** y complementarios.
3. **Confianza** y respeto entre sus miembros.
4. **Comunicación abierta**: se dicen las cosas a tiempo.
5. **Conflicto constructivo** sobre ideas, no sobre personas.
6. **Compromiso** con las decisiones, aunque no todos hayan estado de acuerdo inicialmente.
7. **Rendición de cuentas** mutua.
8. **Foco en resultados** del equipo, por encima de los individuales.

## Las cinco disfunciones

Patrick Lencioni describió cinco problemas que se encadenan y bloquean a los equipos:

1. **Falta de confianza** → las personas no muestran dudas ni errores.
2. **Temor al conflicto** → se evitan las discusiones necesarias.
3. **Falta de compromiso** → las decisiones no se asumen de verdad.
4. **Evitar rendir cuentas** → nadie señala incumplimientos.
5. **Falta de atención a los resultados** → priman los intereses individuales.

## Su aporte individual

- Cumplir lo que promete.
- Pedir y ofrecer ayuda.
- Compartir información útil.
- Reconocer los aportes de otros.
- Opinar con respeto y aceptar decisiones del equipo.', 'En una planta de envasado, cada operario cuidaba solo su máquina. Cuando se definió un objetivo común de la línea (unidades conformes por turno) y se rotaron tareas, los operarios empezaron a ayudarse en los cambios de formato y la productividad de la línea mejoró más que la de cualquier máquina individual.', null, 'Evalúe a su equipo con las ocho características de alto desempeño (escala de 1 a 5). Identifique las dos más débiles y una acción que usted podría impulsar para cada una.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('29b82cbb-bf0a-417d-ad4b-a060ab2c8e13', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', '1b2f67bd-863d-492f-a8ce-4cb2addb12bc', 'module', 'Evaluación: Equipos de alto desempeño');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4c3c27c9-aae4-478d-a8df-0c7bd69d68bb', '29b82cbb-bf0a-417d-ad4b-a060ab2c8e13', 1, '¿Qué distingue a un equipo de un grupo?', '["Un objetivo común y responsabilidad compartida por el resultado","Usar el mismo uniforme","Trabajar en el mismo lugar","Tener el mismo jefe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4c3c27c9-aae4-478d-a8df-0c7bd69d68bb', 0, 'El equipo comparte objetivo y resultado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4115866f-2fb3-4e7a-a7e5-55258a629d60', '29b82cbb-bf0a-417d-ad4b-a060ab2c8e13', 2, 'Según Lencioni, la base de las disfunciones es:', '["La tecnología","La falta de confianza","El exceso de reuniones","La falta de presupuesto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4115866f-2fb3-4e7a-a7e5-55258a629d60', 1, 'Sin confianza, no hay conflicto sano ni compromiso.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('099eb1e9-db83-4d3d-af7a-e19670896f50', '29b82cbb-bf0a-417d-ad4b-a060ab2c8e13', 3, 'En un equipo de alto desempeño, el conflicto:', '["Se evita siempre","Es constructivo y se centra en ideas","Es personal","No existe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('099eb1e9-db83-4d3d-af7a-e19670896f50', 1, 'Debatir ideas mejora las decisiones.');
insert into public.course_modules (id, course_id, position, title, summary) values ('5461bb0f-0bbd-4154-a444-83e7ab3f210b', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', 2, 'Desarrollo del equipo', 'Los equipos atraviesan etapas: formación, conflicto, normalización, desempeño y cierre. Reconocer la etapa ayuda a entender lo que ocurre y a dar al equipo lo que necesita para avanzar, en especial claridad al inicio y acuerdos durante el conflicto.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('e32add3d-d4b6-4c59-abd4-8dcdddc03a7f', '5461bb0f-0bbd-4154-a444-83e7ab3f210b', 1, 'Etapas de un equipo', '## El modelo de Tuckman

Bruce Tuckman (1965) describió etapas por las que suelen pasar los equipos; en 1977 agregó la de cierre:

| Etapa | Qué ocurre | Qué necesita el equipo |
|---|---|---|
| **Formación** | Expectativa, cortesía, dudas sobre el rol | Claridad de objetivos, roles y reglas |
| **Conflicto** (*storming*) | Desacuerdos, choques de estilos, competencia | Escucha, acuerdos de funcionamiento, manejo de conflictos |
| **Normalización** | Se establecen normas y confianza | Consolidar acuerdos, reconocer avances |
| **Desempeño** | Autonomía, colaboración fluida, resultados | Desafíos, autonomía, apoyo para mejorar |
| **Cierre** | Fin del proyecto o cambio de integrantes | Reconocer logros, registrar aprendizajes |

## Aspectos clave

- La etapa de **conflicto es normal** y necesaria; evitarla solo la posterga.
- Cuando cambian integrantes u objetivos, el equipo puede **volver a etapas anteriores**.
- No todos los equipos llegan a la etapa de desempeño: requiere trabajo deliberado.

## Incorporar a un nuevo integrante

- Presentarlo al equipo y explicar su rol.
- Asignarle una persona de referencia.
- Compartir los acuerdos y la forma de trabajo.
- Incluirlo en reuniones y conversaciones informales.
- Revisar al mes cómo se siente y qué necesita.

## Cierre y aprendizaje

Al terminar un proyecto, una reunión breve de **lecciones aprendidas**: ¿qué funcionó?, ¿qué haríamos distinto?, ¿qué aplicamos en el próximo?', 'Un equipo de implementación de un nuevo sistema de ventas vivió fuertes discusiones en las primeras semanas entre el área comercial y tecnología. El coordinador reconoció la etapa de conflicto, organizó una reunión para acordar reglas de trabajo y prioridades, y en un mes el equipo empezó a entregar avances semanales sin roces.', 'Un equipo que funcionaba muy bien incorpora a tres personas nuevas y cambia de jefe. Aparecen tensiones, reuniones largas y quejas. El gerente piensa que "el equipo se rompió". Explique lo que ocurre según el modelo de Tuckman y proponga acciones para las próximas semanas.', 'Identifique en qué etapa está su equipo actual y qué necesita para avanzar. Proponga una acción concreta.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('d9793ad6-dcde-4b79-a8a4-aacb8aca1fd8', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', '5461bb0f-0bbd-4154-a444-83e7ab3f210b', 'module', 'Evaluación: Desarrollo del equipo');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2add6b04-2480-4289-a55a-9438c349f1ab', 'd9793ad6-dcde-4b79-a8a4-aacb8aca1fd8', 1, '¿Qué ocurre en la etapa de conflicto?', '["El equipo se disuelve","Todo funciona sin problemas","Se celebran los logros","Aparecen desacuerdos y choques de estilos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2add6b04-2480-4289-a55a-9438c349f1ab', 3, 'Es una etapa normal del desarrollo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dee78cab-a346-4482-a685-fc398d58d0a3', 'd9793ad6-dcde-4b79-a8a4-aacb8aca1fd8', 2, 'En la etapa de formación, el equipo necesita sobre todo:', '["Cierre","Desafíos complejos","Claridad de objetivos, roles y reglas","Menos información"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dee78cab-a346-4482-a685-fc398d58d0a3', 2, 'Reduce la incertidumbre inicial.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7c946d10-f0a2-469b-add6-379b7d63d0dd', 'd9793ad6-dcde-4b79-a8a4-aacb8aca1fd8', 3, 'Si cambian integrantes, el equipo puede:', '["Mantenerse siempre igual","Saltear etapas","Volver a etapas anteriores","Desaparecer"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7c946d10-f0a2-469b-add6-379b7d63d0dd', 2, 'El desarrollo no es lineal.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1ddf3f09-cfbb-4817-ae9c-5e25639e0ea3', 'd9793ad6-dcde-4b79-a8a4-aacb8aca1fd8', 4, '¿Para qué sirve una reunión de lecciones aprendidas?', '["Para evaluar salarios","Para registrar qué funcionó y qué mejorar en el próximo proyecto","Para buscar culpables","Para cerrar sin hablar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1ddf3f09-cfbb-4817-ae9c-5e25639e0ea3', 1, 'Capitaliza la experiencia.');
insert into public.course_modules (id, course_id, position, title, summary) values ('4ec8a7d0-5c95-4df3-a81b-889c2de86fe1', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', 3, 'Roles, responsabilidades y acuerdos', 'Los equipos funcionan mejor cuando cada persona sabe qué se espera de ella, quién decide qué y cómo se trabajará en conjunto. La matriz de responsabilidades y los acuerdos de funcionamiento evitan duplicaciones, vacíos y conflictos innecesarios.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('12ddbeea-1a28-40f5-aaa6-da690b450e68', '4ec8a7d0-5c95-4df3-a81b-889c2de86fe1', 1, 'Quién hace qué y cómo trabajamos', '## Roles en el equipo

Además del puesto formal, las personas cumplen **roles de equipo**. Meredith Belbin, a partir de sus investigaciones, describió roles como el **coordinador**, el **creativo**, el **analista**, el **implementador**, el **finalizador** (cuida los detalles), el **cohesionador** (cuida el clima) y el **especialista**. Un equipo equilibrado aprovecha esas diferencias.

## Matriz RACI

Aclara la participación de cada persona en cada tarea:

- **R — Responsable:** realiza la tarea.
- **A — Aprobador:** responde por el resultado y aprueba (uno solo por tarea).
- **C — Consultado:** aporta información antes de decidir.
- **I — Informado:** se le comunica el resultado.

| Tarea | Ana | Luis | Marta | Jefe |
|---|---|---|---|---|
| Preparar el inventario mensual | R | C | | A |
| Cargar ajustes en el sistema | | R | I | A |
| Informar diferencias a contabilidad | I | | R | A |

## Acuerdos de funcionamiento

Normas que el equipo define en conjunto, por ejemplo:
- Horarios y canales de comunicación (ver HB-004).
- Cómo se toman decisiones (consenso, mayoría, decide el responsable tras consultar).
- Cómo se manejan los desacuerdos.
- Cómo se cubren ausencias.
- Puntualidad y preparación de reuniones.
- Cómo se reconocen los logros.

**Escribirlos**, publicarlos y revisarlos cada cierto tiempo.

## Responsabilidad compartida

Cuando algo sale mal, el equipo se pregunta **qué falló en el proceso** y cómo mejorarlo, en lugar de buscar un culpable. Cada integrante señala con respeto los incumplimientos de los acuerdos: no es "acusar", es cuidar el resultado común.', 'En un área de administración había errores porque dos personas cargaban los mismos ajustes y otras tareas quedaban sin dueño. Con una matriz RACI de 15 tareas, descubrieron cuatro tareas duplicadas y tres sin responsable. En un mes desaparecieron los errores de doble carga.', 'En un proyecto de mudanza de depósito, "todos" eran responsables de coordinar con el transportista. El día de la mudanza no llegó ningún camión porque nadie confirmó la reserva. Elabore una matriz RACI para las cinco tareas principales de la mudanza y redacte tres acuerdos de funcionamiento para el equipo.', 'Elabore con su equipo una matriz RACI de las principales tareas del área e identifique duplicaciones o vacíos.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('424950ec-5238-4a93-afa6-758378ba4535', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', '4ec8a7d0-5c95-4df3-a81b-889c2de86fe1', 'module', 'Evaluación: Roles, responsabilidades y acuerdos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c62f14e1-3acc-4282-a761-65c94ac488f0', '424950ec-5238-4a93-afa6-758378ba4535', 1, 'En la matriz RACI, ¿cuántos aprobadores (A) debe tener cada tarea?', '["Dos como mínimo","Todos los del equipo","Uno solo","Ninguno"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c62f14e1-3acc-4282-a761-65c94ac488f0', 2, 'Un único responsable final evita ambigüedades.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('49b22715-4005-4444-a9c1-35c92f103993', '424950ec-5238-4a93-afa6-758378ba4535', 2, 'La letra C en RACI significa:', '["Consultado","Coordinador","Controlador","Cliente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('49b22715-4005-4444-a9c1-35c92f103993', 0, 'Aporta información antes de decidir.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0b92e75c-bf17-49a6-a408-c5f16eadea2f', '424950ec-5238-4a93-afa6-758378ba4535', 3, 'Los acuerdos de funcionamiento del equipo deben:', '["Definirse en conjunto, escribirse y revisarse","Cambiarse a diario","Imponerse sin consultar","Mantenerse en secreto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0b92e75c-bf17-49a6-a408-c5f16eadea2f', 0, 'Generan compromiso cuando se construyen juntos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cffc6303-f5f6-4928-a91e-310cad6d1631', '424950ec-5238-4a93-afa6-758378ba4535', 4, '¿Qué problema evita la definición clara de roles?', '["La comunicación","Tareas duplicadas o sin dueño","La creatividad","El crecimiento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cffc6303-f5f6-4928-a91e-310cad6d1631', 1, 'Cada tarea tiene un responsable.');
insert into public.course_modules (id, course_id, position, title, summary) values ('82384c29-830a-449e-aa7e-62923ce4eb6b', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', 4, 'Confianza y seguridad psicológica', 'La seguridad psicológica es la creencia compartida de que en el equipo se puede opinar, preguntar, admitir errores o proponer ideas sin temor a ser ridiculizado o castigado. Es una condición para el aprendizaje y la mejora, y se construye con conductas cotidianas.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('0b5cb35a-31d5-466a-a7d2-e5a8239ea68f', '82384c29-830a-449e-aa7e-62923ce4eb6b', 1, 'Equipos donde se puede hablar', '## Seguridad psicológica

La investigadora **Amy Edmondson** definió la seguridad psicológica como la creencia compartida de que el equipo es un lugar seguro para **asumir riesgos interpersonales**: preguntar, pedir ayuda, admitir errores, discrepar o proponer ideas.

Sus investigaciones mostraron que los equipos con mayor seguridad psicológica **reportan más errores** —no porque cometan más, sino porque los informan— y por eso **aprenden y mejoran** más.

## Seguridad psicológica no es

- Ser complaciente o evitar exigencias.
- Que todo esté permitido.
- Que nunca haya desacuerdos.

Es combinar **altos estándares** con **respeto** y apertura.

## Conductas que la construyen

| Quién | Conductas |
|---|---|
| Todos | Escuchar sin interrumpir, agradecer las preguntas, criticar ideas y no personas, cumplir compromisos |
| Líderes | Admitir sus propios errores, pedir opiniones ("¿qué estoy pasando por alto?"), responder bien a las malas noticias, no castigar errores de buena fe |

## Conductas que la destruyen

- Burlas o sarcasmo ante una pregunta.
- Culpar públicamente.
- "Matar al mensajero" que trae un problema.
- Chismes y comentarios a espaldas.
- Ignorar sistemáticamente las ideas de algunas personas.

## Confianza

Se construye con el tiempo a partir de **coherencia** (hacer lo que se dice), **competencia**, **transparencia** y **cuidado** por los demás. Se pierde rápidamente con una falta de lealtad o una promesa incumplida.', 'En un laboratorio, un técnico nuevo dudaba de un procedimiento pero no se animaba a preguntar por temor a parecer inexperto. Cuando la jefa empezó cada reunión semanal preguntando "¿qué no está claro?" y agradeciendo las dudas, el técnico planteó la pregunta y se detectó un error en el instructivo que afectaba a todos.', 'En una reunión, una analista advierte que el plan de lanzamiento tiene un riesgo. El gerente responde con ironía: "Siempre la pesimista del grupo". En las reuniones siguientes, nadie plantea problemas. Analice el efecto en la seguridad psicológica del equipo y proponga qué debería hacer el gerente.', 'Durante una semana, practique dos conductas que construyen seguridad psicológica (por ejemplo, agradecer una pregunta o admitir un error propio) y observe la reacción del equipo.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('f4db43a1-44a0-4792-a12e-d06fc0cea90a', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', '82384c29-830a-449e-aa7e-62923ce4eb6b', 'module', 'Evaluación: Confianza y seguridad psicológica');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0b42c961-83ef-40fd-ad23-1b38b1621eec', 'f4db43a1-44a0-4792-a12e-d06fc0cea90a', 1, '¿Qué es la seguridad psicológica?', '["Un sistema de alarmas","Un seguro de salud","La creencia de que se puede opinar, preguntar o admitir errores sin temor","Ausencia de exigencias"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0b42c961-83ef-40fd-ad23-1b38b1621eec', 2, 'Concepto desarrollado por Amy Edmondson.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('25d85d94-8982-4d97-ad9b-17411bd2c31d', 'f4db43a1-44a0-4792-a12e-d06fc0cea90a', 2, 'Los equipos con mayor seguridad psicológica:', '["Trabajan menos","Nunca discrepan","Reportan más errores y aprenden más","Ocultan más errores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('25d85d94-8982-4d97-ad9b-17411bd2c31d', 2, 'Informar errores permite aprender.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cafeec29-a429-45c8-a409-ad2e79084c39', 'f4db43a1-44a0-4792-a12e-d06fc0cea90a', 3, '¿Qué conducta destruye la seguridad psicológica?', '["Burlarse de quien plantea un problema","Pedir opiniones","Admitir errores","Agradecer preguntas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cafeec29-a429-45c8-a409-ad2e79084c39', 0, 'Desalienta que otros hablen.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5f5fec3b-abcd-4b1b-a5ef-e35fabeaf754', 'f4db43a1-44a0-4792-a12e-d06fc0cea90a', 4, 'La seguridad psicológica implica:', '["Altos estándares con respeto y apertura","Bajar los estándares","Que todo esté permitido","Evitar conflictos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5f5fec3b-abcd-4b1b-a5ef-e35fabeaf754', 0, 'No es complacencia.');
insert into public.course_modules (id, course_id, position, title, summary) values ('8283f6a9-0b90-49ac-a67a-e0be5be42bc8', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', 5, 'Colaboración entre áreas y herramientas colaborativas', 'La colaboración se extiende más allá del propio equipo: proyectos entre áreas, trabajo híbrido y herramientas digitales compartidas. Objetivos comunes, información visible, reglas de uso de herramientas y respeto por los tiempos de los demás hacen que la colaboración sea eficiente.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('c34ee32f-5cdc-42c5-a239-f172dcbc1bee', '8283f6a9-0b90-49ac-a67a-e0be5be42bc8', 1, 'Colaborar más allá del propio equipo', '## Proyectos entre áreas

- Definir un **objetivo común** y un responsable del proyecto.
- Incluir a representantes con **capacidad de decisión** de cada área.
- Acordar cómo se reportan avances y se escalan problemas.
- Reconocer el aporte de cada área.

## Herramientas colaborativas

| Herramienta | Uso | Buenas prácticas |
|---|---|---|
| Documentos compartidos en la nube | Trabajar sobre una sola versión | Nombres claros, permisos adecuados, comentarios en lugar de reescribir el trabajo ajeno |
| Tableros de tareas | Visualizar pendientes, en curso y terminadas | Cada tarjeta con responsable y fecha; actualizar el estado |
| Chat de equipo | Coordinación rápida | Hilos por tema, canales oficiales, respetar horarios |
| Videollamadas | Reuniones remotas | Agenda, cámaras cuando sea posible, minuta |
| Calendarios compartidos | Disponibilidad y ausencias | Mantenerlos actualizados |

## Tablero visual simple

**Por hacer → En curso → En revisión → Terminado.** Limitar la cantidad de tareas "en curso" por persona ayuda a terminar antes de empezar otras.

## Trabajo híbrido o remoto

- Hacer visible el trabajo (estado de tareas, documentos compartidos).
- Acordar horarios de disponibilidad.
- Incluir a quienes están a distancia en las conversaciones y decisiones.
- Mantener espacios de encuentro (presenciales o virtuales) para el vínculo.

## Cuidar el tiempo de los demás

- Llegar preparado a las reuniones.
- No interrumpir con urgencias que no lo son.
- Responder en los plazos acordados.
- Avisar con anticipación si no podrá cumplir.

## Seguridad de la información

Comparta documentos solo con quienes los necesitan y con los permisos adecuados (ver CS-003).', 'Un equipo de lanzamiento de producto con integrantes de Marketing, Producción y Ventas usó un tablero compartido con responsables y fechas, y una reunión semanal de 20 minutos. Por primera vez en la empresa, un lanzamiento se completó en la fecha prevista y sin correos cruzados de reclamo entre áreas.', 'Un equipo trabaja con una planilla de seguimiento que cada persona descarga, modifica y reenvía por correo. Hay cinco versiones distintas y nadie sabe cuál es la vigente. Proponga cómo organizar el trabajo con herramientas colaborativas y qué reglas de uso acordaría.', 'Arme un tablero simple (por hacer, en curso, en revisión, terminado) con las tareas de su equipo para la próxima semana, cada una con responsable y fecha.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('8280a97d-2798-46d0-a6d8-8777f6504b60', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', '8283f6a9-0b90-49ac-a67a-e0be5be42bc8', 'module', 'Evaluación: Colaboración entre áreas y herramientas colaborativas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('485066d4-ee8f-440f-a46d-41a40fc27a19', '8280a97d-2798-46d0-a6d8-8777f6504b60', 1, '¿Qué ventaja tiene trabajar sobre un documento compartido?', '["Que nadie puede editarlo","Ninguna","Que todos trabajan sobre una sola versión vigente","Que hay muchas versiones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('485066d4-ee8f-440f-a46d-41a40fc27a19', 2, 'Evita confusiones de versiones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('62436fde-c2f3-4a53-a07f-2612374ca095', '8280a97d-2798-46d0-a6d8-8777f6504b60', 2, 'En un tablero de tareas, cada tarjeta debería tener:', '["Responsable y fecha","El sueldo de la persona","Nada","Solo un color"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('62436fde-c2f3-4a53-a07f-2612374ca095', 0, 'Asegura seguimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ef94a0eb-e42d-4505-afb8-dd60050ffe7d', '8280a97d-2798-46d0-a6d8-8777f6504b60', 3, 'En el trabajo híbrido, conviene:', '["Eliminar reuniones","No usar herramientas","Excluir a quienes trabajan a distancia","Hacer visible el trabajo e incluir a todos en las decisiones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ef94a0eb-e42d-4505-afb8-dd60050ffe7d', 3, 'Mantiene la colaboración y el vínculo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fbf80590-67c4-4dc1-a90e-a2757a680f93', '8280a97d-2798-46d0-a6d8-8777f6504b60', 4, 'Limitar las tareas "en curso" por persona ayuda a:', '["Empezar más tareas","Trabajar menos","Ocultar el trabajo","Terminar antes de comenzar otras"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fbf80590-67c4-4dc1-a90e-a2757a680f93', 3, 'Reduce la dispersión.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', '8eccb524-5a55-48a3-ab67-6923d5e5fe8b', 'final', 'Evaluación final: Trabajo en equipo y colaboración', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('5fa8a004-9541-4473-afd0-e11d2a3c4ed0', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 1, 'Un equipo se caracteriza por:', '["Compartir el espacio físico","Tener el mismo horario","Usar el mismo sistema","Un objetivo común y responsabilidad compartida"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5fa8a004-9541-4473-afd0-e11d2a3c4ed0', 3, 'Es la diferencia con un grupo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('edf3f809-7eb7-4a82-a41b-4f925ff38e1f', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 2, '¿Cuál es una característica de los equipos de alto desempeño?', '["Conflicto constructivo sobre ideas","Evitar todo conflicto","Objetivos individuales por encima del equipo","Roles confusos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('edf3f809-7eb7-4a82-a41b-4f925ff38e1f', 0, 'Debatir ideas mejora decisiones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('20919fd4-e643-45eb-ad67-1f5dc44c0019', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 3, 'La etapa en que se establecen normas y confianza es:', '["Formación","Normalización","Cierre","Conflicto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('20919fd4-e643-45eb-ad67-1f5dc44c0019', 1, 'Sigue a la etapa de conflicto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8dd8f99d-eeb1-4622-a81d-d3838a05b91c', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 4, '¿Qué hacer al incorporar a un nuevo integrante?', '["Dejarlo solo para que aprenda","Esperar que pregunte","No explicar su rol","Presentarlo, asignarle una referencia y compartir los acuerdos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8dd8f99d-eeb1-4622-a81d-d3838a05b91c', 3, 'Facilita su integración.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e01a4af1-b877-4096-a434-22f70f55ca02', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 5, 'En RACI, quien realiza la tarea es:', '["R","C","A","I"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e01a4af1-b877-4096-a434-22f70f55ca02', 0, 'R: responsable de ejecutar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bd7837c8-a758-40d6-aa17-33ad355e8e4f', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 6, 'Una tarea asignada a "todos" sin responsable claro:', '["Es la mejor práctica","Tiene alto riesgo de no realizarse","No tiene riesgo","Siempre se cumple"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bd7837c8-a758-40d6-aa17-33ad355e8e4f', 1, 'Cuando todos son responsables, nadie lo es.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0a7239f9-7ecf-4c97-a56f-a0352e4940c8', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 7, '¿Quién definió el concepto de seguridad psicológica en equipos?', '["Henry Ford","Taiichi Ohno","Kaoru Ishikawa","Amy Edmondson"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0a7239f9-7ecf-4c97-a56f-a0352e4940c8', 3, 'A partir de sus investigaciones en equipos de trabajo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7df8f0e2-84e9-4095-a5b2-7f634a059c69', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 8, 'Un líder que responde mal a las malas noticias provoca:', '["Más confianza","Más reportes de problemas","Que el equipo deje de informar problemas","Mejores decisiones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7df8f0e2-84e9-4095-a5b2-7f634a059c69', 2, '"Matar al mensajero" silencia al equipo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('39c5e679-62c4-46f9-a9ef-1c3eb0d8d300', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 9, 'La confianza en un equipo se construye con:', '["Silencio","Secretos","Coherencia, competencia, transparencia y cuidado","Competencia interna"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('39c5e679-62c4-46f9-a9ef-1c3eb0d8d300', 2, 'Son sus pilares.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1b34ec90-860c-40de-a9c6-6ddcf85f6ccf', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 10, 'Varias versiones de una planilla enviadas por correo provocan:', '["Confusión sobre la versión vigente","Mayor control","Mejor colaboración","Más seguridad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1b34ec90-860c-40de-a9c6-6ddcf85f6ccf', 0, 'Conviene un documento compartido único.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('22d41673-7bde-46ca-ab16-ba800e071172', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 11, 'En un proyecto entre áreas, conviene:', '["Evitar incluir decisores","Definir un objetivo común y un responsable del proyecto","No reportar avances","Que cada área persiga su propio objetivo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('22d41673-7bde-46ca-ab16-ba800e071172', 1, 'Alinea esfuerzos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('71221777-515b-49ca-a8f0-748a2a469760', 'caabe4ab-68d6-4e9e-ae1f-6d434870e8ad', 12, 'Cuando algo sale mal, un equipo maduro se pregunta:', '["¿Cómo ocultarlo?","¿Qué falló en el proceso y cómo mejorarlo?","¿Quién tiene la culpa?","¿A quién sancionar?"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('71221777-515b-49ca-a8f0-748a2a469760', 1, 'La responsabilidad es compartida.');

-- HB-006 · Gestión del tiempo y organización personal (v1.0.0)
delete from public.courses where id = 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('ba6179d2-ff28-49fd-ac18-54ea559d5bd6', null, 'HB-006', 'Gestión del tiempo y organización personal', (select id from public.course_categories where code = 'HB'), 'Curso práctico para organizar el trabajo diario con menos estrés y mejores resultados: priorizar lo importante, planificar la semana y el día, manejar interrupciones, construir hábitos productivos y cuidar el equilibrio entre la vida laboral y personal.', 'Todos los funcionarios, especialmente quienes manejan múltiples tareas, plazos o interrupciones frecuentes.', 'basico', 150, array['Distinguir lo urgente de lo importante y priorizar con criterios claros.','Planificar la semana y el día con una lista única de pendientes y bloques de tiempo.','Reducir el impacto de interrupciones, reuniones y mensajes.','Aplicar técnicas y hábitos que favorecen la concentración y el avance.','Cuidar el equilibrio y la energía personal para sostener el desempeño.']::text[], array['Ninguno.']::text[], array['Planificación','Priorización','Autogestión','Productividad personal']::text[], 70, null, false, null, '{"references":[{"title":"The 7 Habits of Highly Effective People","publisher":"Stephen R. Covey. Free Press","year":1989},{"title":"Getting Things Done: The Art of Stress-Free Productivity","publisher":"David Allen. Viking","year":2001},{"title":"The Pomodoro Technique","publisher":"Francesco Cirillo. Currency","year":2018},{"title":"Deep Work: Rules for Focused Success in a Distracted World","publisher":"Cal Newport. Grand Central Publishing","year":2016},{"title":"Atomic Habits","publisher":"James Clear. Avery","year":2018},{"title":"The Cost of Interrupted Work: More Speed and Stress","publisher":"Gloria Mark, Daniela Gudith y Ulrich Klocke. Proceedings of CHI 2008, ACM","year":2008}],"resources":[{"title":"Plantilla de matriz urgente-importante","description":"Para clasificar tareas semanalmente."},{"title":"Planificador semanal y diario","description":"Lista única, tres tareas más importantes y bloques de tiempo."},{"title":"Registro de interrupciones","description":"Quién, motivo, duración y urgencia real, para dos días."},{"title":"Guía de revisión semanal","description":"Tres preguntas en 15 minutos."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('5feadcce-41d8-4e3a-addb-aa478dbfa864', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 1, 'Prioridades', 'No todo lo urgente es importante. Priorizar consiste en dedicar el tiempo a lo que más contribuye a los objetivos, distinguiendo urgencia e importancia, aclarando prioridades con el jefe y aprendiendo a renegociar o decir que no con alternativas.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('d17e45c4-ddd0-4cb6-a15d-0a1b1995fd35', '5feadcce-41d8-4e3a-addb-aa478dbfa864', 1, 'Urgente e importante', '## La matriz urgente-importante

Popularizada por Stephen Covey a partir de una idea atribuida a Dwight Eisenhower:

| | **Urgente** | **No urgente** |
|---|---|---|
| **Importante** | **1. Hacer ya:** crisis, problemas con clientes, plazos inminentes | **2. Planificar:** prevención, mejora, capacitación, relaciones, planificación |
| **No importante** | **3. Delegar o acotar:** algunas interrupciones, ciertos correos y reuniones | **4. Eliminar:** distracciones, tareas sin valor |

- **Importante:** contribuye a los objetivos del puesto, del equipo o de la empresa.
- **Urgente:** exige atención inmediata.

## El cuadrante 2

Las personas más efectivas dedican **más tiempo al cuadrante 2**. Lo que no se planifica en el cuadrante 2 (mantenimiento, capacitación, revisión de procesos) termina convirtiéndose en crisis del cuadrante 1.

## Criterios para priorizar

1. **Impacto** en el cliente, la seguridad, la calidad o los resultados.
2. **Plazo** y consecuencias de no cumplirlo.
3. **Dependencias:** ¿otros esperan mi tarea para avanzar?
4. **Esfuerzo** requerido.

## Aclarar prioridades con el jefe

Cuando llegan pedidos que compiten:
"Tengo para hoy el informe de ventas y la conciliación bancaria. Me pidieron además preparar la presentación. ¿Cuál es la prioridad?"

## Decir que no o renegociar

"Hoy no llego con eso sin atrasar el cierre. Puedo tenerlo el jueves a las 10, ¿te sirve?"

## Las tres tareas más importantes

Cada día, identifique **las tres tareas que más impacto tienen** y asegure su avance antes de responder a todo lo demás.', 'Un jefe de mantenimiento pasaba el día atendiendo averías urgentes. Reservó dos mañanas por semana para mantenimiento preventivo (cuadrante 2). En seis meses, las averías urgentes disminuyeron y recuperó tiempo para planificar.', null, 'Liste todas sus tareas de la semana y ubíquelas en la matriz urgente-importante. Identifique dos tareas del cuadrante 4 que podría eliminar y una del cuadrante 2 que agendará.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('5a20f1d0-7eea-4598-a52d-90e07d18932e', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', '5feadcce-41d8-4e3a-addb-aa478dbfa864', 'module', 'Evaluación: Prioridades');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d1da2ffe-a548-432b-afcb-36952b0f7c3b', '5a20f1d0-7eea-4598-a52d-90e07d18932e', 1, '¿Qué cuadrante incluye prevención, capacitación y planificación?', '["2. Importante y no urgente","3. Urgente y no importante","1. Urgente e importante","4. Ni urgente ni importante"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d1da2ffe-a548-432b-afcb-36952b0f7c3b', 0, 'Es el cuadrante que previene crisis.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fc9d0dca-394e-4149-a88e-149f960008a8', '5a20f1d0-7eea-4598-a52d-90e07d18932e', 2, '¿Qué ocurre si se descuida el cuadrante 2?', '["Desaparecen las crisis","Se trabaja menos","Nada","Las tareas terminan convirtiéndose en crisis urgentes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fc9d0dca-394e-4149-a88e-149f960008a8', 3, 'Lo no prevenido se vuelve urgente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('994f0357-d49b-4f27-a851-bd5af19054fa', '5a20f1d0-7eea-4598-a52d-90e07d18932e', 3, 'Ante pedidos que compiten, conviene:', '["Elegir el más fácil","Ignorar ambos","Hacer todo a medias","Aclarar la prioridad con el jefe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('994f0357-d49b-4f27-a851-bd5af19054fa', 3, 'Alinea el trabajo con los objetivos.');
insert into public.course_modules (id, course_id, position, title, summary) values ('d460ec0d-d97c-4cfc-a25a-0d3c8c1011f4', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 2, 'Planificación', 'Planificar es decidir de antemano qué hacer y cuándo. Una lista única de pendientes, la planificación semanal, los bloques de tiempo en la agenda y estimaciones realistas permiten trabajar con menos improvisación y cumplir plazos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('307c1543-01cf-4b04-a62d-f8e8a59430ec', 'd460ec0d-d97c-4cfc-a25a-0d3c8c1011f4', 1, 'Planificar la semana y el día', '## Una sola lista de pendientes

Tener tareas en papeles sueltos, correos marcados, mensajes y la memoria genera olvidos y estrés. David Allen, en su método de organización personal, propone **capturar** todos los pendientes en un sistema confiable y revisarlo con frecuencia.

Puede ser una libreta, una aplicación de tareas o el sistema que use su empresa: lo importante es que sea **una sola** y que la consulte.

## Cómo escribir una tarea

- Empezar con un **verbo de acción**: "Llamar a proveedor X por entrega atrasada".
- Ser **concreta**: "Preparar informe" → "Completar tabla de ventas por sucursal para el informe mensual".
- Dividir los proyectos en **pasos siguientes** visibles.

## Planificación semanal (20 a 30 minutos)

1. Revisar la lista de pendientes y el calendario.
2. Identificar objetivos y entregas de la semana.
3. Reservar **bloques de tiempo** para las tareas importantes.
4. Prever reuniones, plazos y ausencias.

## Planificación diaria (5 a 10 minutos)

- Elegir las **tres tareas más importantes**.
- Ubicarlas en los momentos de mayor energía.
- Dejar **margen** para imprevistos (no planificar el 100% del tiempo).

## Bloques de tiempo

Agendar el trabajo importante como si fuera una reunión: "9:00 a 10:30 — Conciliación bancaria". Proteger esos bloques.

## Estimar con realismo

Solemos subestimar cuánto llevan las tareas. Registre durante una semana cuánto tiempo le lleva realmente cada tipo de tarea y use esos datos para planificar.', 'Una asistente administrativa anotaba pendientes en papeles adhesivos y olvidaba tareas. Pasó a una única lista digital y a planificar cada lunes 20 minutos. En un mes, dejó de recibir recordatorios de tareas vencidas y redujo las horas extra.', 'Un analista llega cada mañana y empieza respondiendo correos; al mediodía descubre que no avanzó en el informe que vence al día siguiente y termina trabajando hasta la noche. Proponga un plan diario concreto para este analista, con bloques de tiempo y las tres tareas más importantes.', 'Haga una planificación semanal: lista única, objetivos de la semana y al menos tres bloques de tiempo en su agenda para tareas importantes.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('b737a61b-05fd-442c-a1ae-3258c160994a', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 'd460ec0d-d97c-4cfc-a25a-0d3c8c1011f4', 'module', 'Evaluación: Planificación');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f17ebcf4-3fa2-481b-a13f-741b2d2bab13', 'b737a61b-05fd-442c-a1ae-3258c160994a', 1, '¿Por qué conviene una sola lista de pendientes?', '["Porque evita olvidos y reduce el estrés","Porque se ve mejor","Porque es obligatorio","No conviene"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f17ebcf4-3fa2-481b-a13f-741b2d2bab13', 0, 'Un único sistema confiable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b2a24592-00d9-4769-a39e-ad0b4b0b9984', 'b737a61b-05fd-442c-a1ae-3258c160994a', 2, '¿Cuál es una tarea bien escrita?', '["\"Cosas varias\"","\"Llamar al proveedor X por la entrega atrasada\"","\"Proveedor\"","\"Ver tema\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b2a24592-00d9-4769-a39e-ad0b4b0b9984', 1, 'Empieza con verbo y es concreta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9d60a722-8d8f-4674-a472-f5c861cfb34c', 'b737a61b-05fd-442c-a1ae-3258c160994a', 3, 'Al planificar el día, conviene:', '["Ocupar el 100% del tiempo","Dejar margen para imprevistos","Planificar solo reuniones","No planificar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9d60a722-8d8f-4674-a472-f5c861cfb34c', 1, 'Siempre surgen imprevistos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9712e6e3-8279-46fb-a606-1e90763ae582', 'b737a61b-05fd-442c-a1ae-3258c160994a', 4, 'Un bloque de tiempo es:', '["Un tipo de licencia","Un espacio reservado en la agenda para una tarea importante","Una reunión obligatoria","Un descanso largo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9712e6e3-8279-46fb-a606-1e90763ae582', 1, 'Protege el trabajo importante.');
insert into public.course_modules (id, course_id, position, title, summary) values ('278f1329-672c-49e2-a729-bce381d821ab', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 3, 'Interrupciones', 'Las interrupciones frecuentes fragmentan la atención y aumentan errores y estrés. Se reducen identificando su origen, agrupando la revisión de mensajes, acordando horarios de concentración y manejando las reuniones con criterio.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('475a3cd4-d6f4-458a-ae13-4a6d18072c14', '278f1329-672c-49e2-a729-bce381d821ab', 1, 'Proteger la concentración', '## El costo de las interrupciones

Cada interrupción obliga a **retomar** la tarea, lo que consume tiempo y energía. Investigaciones sobre trabajo interrumpido, como las de Gloria Mark y colaboradores, observaron que las personas compensan trabajando más rápido, pero con **más estrés y frustración**.

## Identificar las interrupciones

Durante dos días, anote cada interrupción: **quién o qué**, **motivo**, **duración** y si era **urgente de verdad**. Suelen repetirse los mismos patrones.

## Estrategias

| Fuente | Estrategia |
|---|---|
| Notificaciones | Desactivar las no esenciales; revisar correo en horarios definidos (por ejemplo, 3 o 4 veces al día) |
| Consultas de compañeros | Acordar horarios de consulta; agrupar preguntas; documentar respuestas frecuentes |
| Teléfono y chat | Estado "concentrado" en horarios acordados; definir qué es urgente |
| Reuniones | Aceptar solo las necesarias; pedir agenda; proponer alternativas escritas (ver HB-004) |
| Autointerrupciones | Teléfono personal fuera de la vista; una sola pestaña o aplicación abierta |

## Acuerdos de equipo

Las interrupciones son un tema **de equipo**: acuerden horarios de concentración, canales para urgencias y tiempos de respuesta esperados.

## Atender una interrupción

- Si es urgente: atienda.
- Si no: "Ahora estoy terminando el cierre; ¿lo vemos a las 11?" y **anótelo** en su lista.
- Antes de cambiar de tarea, anote **dónde quedó** para retomar más rápido.

## Puestos de atención al público

En roles donde la interrupción es parte del trabajo (mostrador, soporte), se planifican las tareas de concentración para los momentos de menor demanda y se usan listas de verificación para no perder el hilo.', 'Un equipo de contabilidad acordó un horario sin reuniones ni consultas de 8 a 10 de la mañana, con un canal de chat solo para urgencias. Las conciliaciones, que antes se terminaban a última hora, empezaron a completarse antes del mediodía.', 'Una analista de compras recibe en promedio 40 mensajes de chat y 60 correos por día, con notificaciones activas, y participa en cinco reuniones semanales sin agenda. Siente que "nunca termina nada". Proponga un plan de cinco medidas para reducir interrupciones, incluyendo al menos un acuerdo con su equipo.', 'Registre sus interrupciones durante dos días y elija tres estrategias de la tabla para aplicar la semana siguiente.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c0b95c84-58a7-404e-a6d3-84f69a21d108', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', '278f1329-672c-49e2-a729-bce381d821ab', 'module', 'Evaluación: Interrupciones');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c366596d-c239-49ab-aea7-36baaa3f0b2f', 'c0b95c84-58a7-404e-a6d3-84f69a21d108', 1, '¿Qué efecto tienen las interrupciones frecuentes?', '["Reducen el trabajo","Aumentan el estrés y los errores","Mejoran la concentración","No tienen efecto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c366596d-c239-49ab-aea7-36baaa3f0b2f', 1, 'Fragmentan la atención.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('edc9bee0-452a-4340-ad68-6c22eabcf783', 'c0b95c84-58a7-404e-a6d3-84f69a21d108', 2, 'Una buena práctica con el correo es:', '["Responder todo al instante","No leerlo nunca","Revisarlo cada minuto","Revisarlo en horarios definidos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('edc9bee0-452a-4340-ad68-6c22eabcf783', 3, 'Reduce interrupciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cd3731f5-d0ea-45b6-a6fb-76be67dc5a54', 'c0b95c84-58a7-404e-a6d3-84f69a21d108', 3, 'Ante una consulta no urgente mientras se concentra:', '["Atenderla siempre de inmediato","Enojarse","Proponer otro horario y anotarla","Ignorarla"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cd3731f5-d0ea-45b6-a6fb-76be67dc5a54', 2, 'Protege el foco sin desatender.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ac5ccedf-ebf6-4d3c-aee4-2721450e5fb7', 'c0b95c84-58a7-404e-a6d3-84f69a21d108', 4, 'Antes de cambiar de tarea por una interrupción, conviene:', '["Empezar otra","Olvidarla","Anotar dónde quedó para retomar","Cerrar todo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ac5ccedf-ebf6-4d3c-aee4-2721450e5fb7', 2, 'Facilita retomar la tarea.');
insert into public.course_modules (id, course_id, position, title, summary) values ('f170a834-d62c-4c9f-a96c-4c1716d91966', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 4, 'Hábitos productivos', 'Los hábitos reducen el esfuerzo de decidir y sostienen el avance. Técnicas como los bloques de trabajo con pausas, empezar por la tarea más difícil, la regla de los dos minutos y la revisión semanal ayudan a terminar más y postergar menos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('08579850-4d80-4d02-af86-e06ea077992f', 'f170a834-d62c-4c9f-a96c-4c1716d91966', 1, 'Técnicas para avanzar', '## Técnica Pomodoro

Creada por Francesco Cirillo: trabajar en **bloques de 25 minutos** de concentración seguidos de **5 minutos de pausa**; cada cuatro bloques, una pausa más larga. Ayuda a empezar tareas pesadas y a medir el esfuerzo. Ajuste los tiempos a su trabajo.

## Trabajo profundo

Cal Newport llama así al trabajo concentrado, sin distracciones, en tareas que requieren pensar. Reserve para él bloques en sus horarios de mayor energía.

## Regla de los dos minutos

Si una tarea toma **menos de dos minutos**, hágala de inmediato en lugar de anotarla.

## Empezar por lo difícil

Hacer primero la tarea más importante o la que más se posterga, cuando la energía es mayor.

## Postergación

Suele aparecer cuando una tarea es **grande, poco clara o desagradable**. Estrategias:
- Dividirla en un **primer paso pequeño** ("abrir el archivo y completar la primera tabla").
- Comprometerse con **solo 10 minutos**.
- Fijar plazos intermedios.
- Pedir ayuda si la tarea no está clara.

## Construir hábitos

James Clear propone que los hábitos se facilitan cuando son **obvios** (recordatorios visibles), **atractivos**, **fáciles** (empezar pequeño) y **satisfactorios** (ver el avance). Un hábito nuevo se ancla mejor a uno existente: "después de servirme el café, planifico el día".

## Revisión semanal

Al final de la semana (15 minutos): ¿qué terminé?, ¿qué quedó pendiente y por qué?, ¿qué ajusto la semana próxima?

## Orden del espacio

Un escritorio y carpetas ordenados ahorran tiempo de búsqueda (ver CA-001 Metodología 5S).', 'Un diseñador postergaba durante semanas la actualización de manuales técnicos. Empezó a dedicar dos bloques Pomodoro cada mañana, antes de abrir el correo. En un mes terminó la actualización que llevaba tres meses pendiente.', null, 'Elija una tarea que viene postergando, defina su primer paso pequeño y dedíquele dos bloques de 25 minutos esta semana.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('38553d46-dfb1-4eb5-a9e5-4a7d6240e7ad', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 'f170a834-d62c-4c9f-a96c-4c1716d91966', 'module', 'Evaluación: Hábitos productivos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3e4f83d9-7002-4d3b-a71b-842f11b4857b', '38553d46-dfb1-4eb5-a9e5-4a7d6240e7ad', 1, 'La técnica Pomodoro propone:', '["Trabajar 4 horas seguidas","Trabajar solo de noche","Bloques de concentración de unos 25 minutos con pausas breves","Hacer varias tareas a la vez"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3e4f83d9-7002-4d3b-a71b-842f11b4857b', 2, 'Creada por Francesco Cirillo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2d76b0f2-b84d-45ac-a648-4cdda3baf50f', '38553d46-dfb1-4eb5-a9e5-4a7d6240e7ad', 2, 'Según la regla de los dos minutos:', '["Se descansa cada dos minutos","Se revisa el correo cada dos minutos","Toda tarea dura dos minutos","Si una tarea toma menos de dos minutos, se hace de inmediato"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2d76b0f2-b84d-45ac-a648-4cdda3baf50f', 3, 'Evita acumular pequeñas tareas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b1fc10b9-cf79-4e45-a907-2bc62ed360e7', '38553d46-dfb1-4eb5-a9e5-4a7d6240e7ad', 3, 'Una estrategia contra la postergación es:', '["Esperar inspiración","Hacer la tarea entera de una vez sin plan","Ignorarla","Definir un primer paso pequeño"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b1fc10b9-cf79-4e45-a907-2bc62ed360e7', 3, 'Reduce la resistencia inicial.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1cd73979-4fe4-49ac-a19a-7f6f8053f959', '38553d46-dfb1-4eb5-a9e5-4a7d6240e7ad', 4, 'La revisión semanal sirve para:', '["Analizar lo terminado y ajustar la planificación","Hacer más reuniones","Nada","Castigar los atrasos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1cd73979-4fe4-49ac-a19a-7f6f8053f959', 0, 'Mejora la planificación siguiente.');
insert into public.course_modules (id, course_id, position, title, summary) values ('48409f92-71cf-47e3-a951-098c06669fb7', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 5, 'Equilibrio y energía', 'La productividad sostenible depende de la energía: descanso, pausas, límites razonables entre trabajo y vida personal, y una carga de trabajo realista. Trabajar más horas no siempre significa lograr más resultados.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('c161bc2d-c5f5-4586-a357-4cf92827aeca', '48409f92-71cf-47e3-a951-098c06669fb7', 1, 'Rendir sin agotarse', '## Gestionar la energía, no solo el tiempo

Las mismas horas rinden distinto según la energía. Identifique sus **momentos de mayor energía** y reserve para ellos las tareas que requieren concentración.

## Pausas

Pausas breves cada 60 a 90 minutos (pararse, estirarse, hidratarse, mirar a lo lejos) ayudan a sostener la atención y cuidan el cuerpo.

## Límites saludables

- Definir un **horario de cierre** y respetarlo cuando sea posible.
- Desactivar notificaciones laborales fuera del horario, salvo guardias acordadas.
- Planificar el día siguiente antes de terminar para "cerrar" mentalmente.
- Usar las vacaciones para descansar de verdad.

## Señales de sobrecarga

Trabajar habitualmente fuera de horario, cansancio persistente, errores frecuentes, irritabilidad. Ante ellas:
1. Revisar prioridades y eliminar lo prescindible.
2. Conversar con el jefe con datos: tareas, tiempos estimados y propuesta de prioridades.
3. Pedir apoyo o redistribuir.
4. Si el malestar persiste, consultar con un profesional de la salud (ver HB-003).

## El rol del líder

Los líderes influyen en el equilibrio del equipo: carga realista, prioridades claras, respeto por los horarios y ejemplo personal.

## Equilibrio no es lo mismo para todos

Cada persona tiene responsabilidades y momentos de vida distintos. El objetivo es un ritmo **sostenible** que permita rendir bien y cuidar la salud y la vida personal.', 'Una supervisora respondía mensajes hasta medianoche y llegaba cansada. Acordó con su equipo que después de las 19 horas solo se usaría el teléfono para urgencias reales y empezó a planificar el día siguiente antes de salir. Mejoró su descanso y el equipo dejó de sentirse obligado a responder de noche.', 'Un analista trabaja todos los días dos horas extra, aunque su jefe nunca se lo pidió, porque "siempre hay algo pendiente". Su desempeño empieza a bajar y comete errores. Analice la situación y proponga cómo debería planificar su trabajo y qué conversación tener con su jefe.', 'Identifique su horario de mayor energía y defina dos límites saludables que aplicará durante el próximo mes.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('17f84c9f-978d-474d-af18-c0fdeece1806', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', '48409f92-71cf-47e3-a951-098c06669fb7', 'module', 'Evaluación: Equilibrio y energía');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c06ad2cc-abe8-472f-ab86-344b558f2559', '17f84c9f-978d-474d-af18-c0fdeece1806', 1, '¿Qué tareas conviene hacer en los momentos de mayor energía?', '["Solo revisar redes","Las que requieren concentración","Las más fáciles","Ninguna"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c06ad2cc-abe8-472f-ab86-344b558f2559', 1, 'Aprovecha el mejor rendimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4c7b8ece-47af-4fbc-a5db-2c49ea08babd', '17f84c9f-978d-474d-af18-c0fdeece1806', 2, 'Trabajar más horas habitualmente:', '["No siempre significa lograr más y puede aumentar errores y cansancio","Es la única forma de progresar","Siempre aumenta los resultados","No tiene efecto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4c7b8ece-47af-4fbc-a5db-2c49ea08babd', 0, 'La energía es limitada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8506a860-b7e3-4db6-a1ca-3f6b9fc9c41e', '17f84c9f-978d-474d-af18-c0fdeece1806', 3, 'Ante una sobrecarga persistente, conviene:', '["Trabajar más horas","Conversar con el jefe con datos y una propuesta de prioridades","No decir nada","Abandonar tareas sin avisar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8506a860-b7e3-4db6-a1ca-3f6b9fc9c41e', 1, 'Permite ajustar la carga.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('f69392ee-ea30-4afe-afa5-29058eafb55a', 'ba6179d2-ff28-49fd-ac18-54ea559d5bd6', 'final', 'Evaluación final: Gestión del tiempo y organización personal', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('7207616b-e3f0-421d-a661-1e480f51468c', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 1, 'Una tarea importante y no urgente se debe:', '["Eliminar","Hacer en el último momento","Delegar siempre","Planificar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7207616b-e3f0-421d-a661-1e480f51468c', 3, 'Es el cuadrante 2.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c0fc2a12-e61d-4b03-a38e-1d73fe580153', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 2, 'Las distracciones sin valor pertenecen al cuadrante:', '["2","4","3","1"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c0fc2a12-e61d-4b03-a38e-1d73fe580153', 1, 'Ni urgentes ni importantes: eliminar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d5830b8d-0c75-47dd-aa21-4dad51366946', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 3, 'Un criterio para priorizar es:', '["El impacto en el cliente, la calidad o los resultados","El color de la carpeta","La tarea más divertida","El orden de llegada siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d5830b8d-0c75-47dd-aa21-4dad51366946', 0, 'Orienta el tiempo a lo que más aporta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('22f9a0d2-1b34-4281-a59f-a3ce7d210b8a', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 4, 'Una respuesta adecuada para renegociar un pedido es:', '["\"Hoy no llego sin atrasar el cierre; puedo tenerlo el jueves a las 10\"","Aceptar todo","No responder","\"No\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('22f9a0d2-1b34-4281-a59f-a3ce7d210b8a', 0, 'Dice que no con una alternativa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('634c758f-b086-41ee-a021-a90e88c1bd2f', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 5, 'La planificación semanal incluye:', '["Revisar pendientes y calendario, y reservar bloques para tareas importantes","Nada","Asistir a más reuniones","Solo leer correos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('634c758f-b086-41ee-a021-a90e88c1bd2f', 0, 'Ordena la semana.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('58a47408-67cd-4dbe-af89-98998f3460fc', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 6, '¿Por qué registrar cuánto llevan realmente las tareas?', '["Para estimar con realismo al planificar","No sirve","Por obligación","Para controlar a otros"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('58a47408-67cd-4dbe-af89-98998f3460fc', 0, 'Solemos subestimar los tiempos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8e7e4a62-a402-4bf7-a193-1138ea4b229c', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 7, 'Una buena estrategia contra las interrupciones del equipo es:', '["Acordar horarios de concentración y canales para urgencias","Prohibir hablar","Responder todo al instante","Trabajar con todas las notificaciones activas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8e7e4a62-a402-4bf7-a193-1138ea4b229c', 0, 'Es un tema de equipo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1bbc921e-8c14-4e5c-ae86-f25fc76a757e', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 8, 'Si una tarea toma menos de dos minutos:', '["Se delega","Se elimina","Se hace de inmediato","Se agenda para la semana próxima"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1bbc921e-8c14-4e5c-ae86-f25fc76a757e', 2, 'Regla de los dos minutos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('423a9b56-cf0b-4929-a512-d76c3c05a060', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 9, 'Para vencer la postergación de una tarea grande:', '["Evitarla","Hacerla de noche","Esperar el último día","Dividirla y empezar por un primer paso pequeño"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('423a9b56-cf0b-4929-a512-d76c3c05a060', 3, 'Reduce la resistencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cf4b5a08-421d-4db4-adbf-126ad8cc0c82', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 10, 'Las pausas breves durante la jornada:', '["Ayudan a sostener la atención y cuidan el cuerpo","Reducen la productividad siempre","Están prohibidas","No tienen efecto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cf4b5a08-421d-4db4-adbf-126ad8cc0c82', 0, 'Recuperan energía.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('47330229-f8a2-4d42-af70-8079c779b7e1', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 11, 'Un límite saludable es:', '["Definir un horario de cierre y desactivar notificaciones no urgentes fuera de él","Trabajar los fines de semana siempre","No tomar vacaciones","Responder mensajes a toda hora"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('47330229-f8a2-4d42-af70-8079c779b7e1', 0, 'Protege el descanso.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2bc73932-9776-4dcf-abf6-3b20f0edc9fe', 'f69392ee-ea30-4afe-afa5-29058eafb55a', 12, 'Lo que no se atiende en el cuadrante 2:', '["Desaparece","Tiende a convertirse en crisis urgentes","No importa","Mejora solo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2bc73932-9776-4dcf-abf6-3b20f0edc9fe', 1, 'La prevención evita urgencias.');

-- HB-007 · Manejo de conflictos y negociación (v1.0.0)
delete from public.courses where id = '9255a560-49f8-4037-a31e-bd7561cd5840';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('9255a560-49f8-4037-a31e-bd7561cd5840', null, 'HB-007', 'Manejo de conflictos y negociación', (select id from public.course_categories where code = 'HB'), 'Curso práctico para abordar los desacuerdos del trabajo de forma constructiva: comprender el origen de los conflictos, elegir el estilo de respuesta adecuado, conducir conversaciones difíciles, negociar buscando intereses comunes y cerrar acuerdos claros que se cumplan.', 'Funcionarios, supervisores, jefaturas y personas que negocian con colegas, otras áreas, clientes o proveedores.', 'intermedio', 170, array['Identificar las fuentes más frecuentes de conflicto en el trabajo.','Reconocer los cinco estilos de respuesta al conflicto y cuándo usar cada uno.','Preparar y conducir una conversación difícil con respeto y foco en soluciones.','Aplicar los principios de la negociación basada en intereses.','Redactar acuerdos claros y darles seguimiento.']::text[], array['Recomendado: HB-003 Inteligencia emocional en el trabajo.']::text[], array['Manejo de conflictos','Negociación','Comunicación asertiva','Resolución de problemas']::text[], 75, null, false, null, '{"references":[{"title":"Getting to Yes: Negotiating Agreement Without Giving In","publisher":"Roger Fisher, William Ury y Bruce Patton. Penguin Books","year":1991},{"title":"Thomas-Kilmann Conflict Mode Instrument","publisher":"Kenneth W. Thomas y Ralph H. Kilmann. Xicom","year":1974},{"title":"Difficult Conversations: How to Discuss What Matters Most","publisher":"Douglas Stone, Bruce Patton y Sheila Heen. Viking","year":1999},{"title":"Crucial Conversations: Tools for Talking When Stakes Are High","publisher":"Kerry Patterson, Joseph Grenny, Ron McMillan y Al Switzler. McGraw-Hill","year":2002}],"resources":[{"title":"Autodiagnóstico de estilos ante el conflicto","description":"Reflexión sobre el estilo habitual y situaciones de uso."},{"title":"Guía de preparación de conversaciones difíciles","description":"Objetivo, hechos, aporte propio, momento y frases útiles."},{"title":"Tabla de preparación de negociaciones","description":"Intereses, MAAN, opciones y criterios objetivos."},{"title":"Plantilla de acuerdo","description":"Qué, quién, cuándo, cómo se verifica y fecha de revisión."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('3be8b964-39d6-4236-a016-530001b292a9', '9255a560-49f8-4037-a31e-bd7561cd5840', 1, 'Origen de los conflictos', 'Los conflictos son parte natural del trabajo. Surgen de diferencias en objetivos, recursos, información, valores, roles o estilos personales. Bien manejados, mejoran decisiones; ignorados, escalan y deterioran el clima y los resultados.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('4ff60c76-de23-4e69-af6a-521a49461957', '3be8b964-39d6-4236-a016-530001b292a9', 1, 'Por qué surgen los conflictos', '## El conflicto no es necesariamente negativo

Un conflicto es una situación en la que personas o grupos perciben que sus **intereses, necesidades u opiniones** son incompatibles. Puede:
- **Mejorar** decisiones al poner en debate distintas perspectivas.
- **Deteriorar** relaciones y resultados si se maneja mal o se evita.

## Fuentes frecuentes en el trabajo

| Fuente | Ejemplo |
|---|---|
| Objetivos distintos | Ventas quiere entregar rápido; Calidad quiere más controles |
| Recursos escasos | Dos áreas necesitan el mismo vehículo el mismo día |
| Información | Cada uno tiene datos diferentes o incompletos |
| Roles poco claros | Nadie sabe quién decide; dos personas hacen lo mismo |
| Valores y estilos | Uno prioriza el detalle; otro, la rapidez |
| Relación | Malentendidos previos, desconfianza |
| Cambios | Reorganizaciones, nuevos procesos, nuevas jefaturas |

## Escalada del conflicto

Si no se aborda a tiempo, el conflicto suele **escalar**:
1. Diferencia de opiniones.
2. Tensión y desconfianza.
3. Se buscan aliados; aparecen bandos.
4. Ataques personales.
5. Ruptura de la relación o de la colaboración.

**Cuanto antes se aborde, más fácil es resolverlo.**

## Personas y problemas

Separar **la persona del problema** es clave: el objetivo es resolver la situación, no ganarle al otro.', 'En una empresa de distribución, Ventas y Crédito discutían a diario porque Crédito bloqueaba pedidos de clientes con deudas. Al analizar el origen descubrieron que Ventas no tenía acceso al estado de cuenta de los clientes. Al compartir esa información, la mayoría de los conflictos desapareció.', null, 'Piense en un conflicto reciente de su trabajo e identifique su fuente principal según la tabla. ¿En qué etapa de escalada se encuentra?', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('def3147e-7c62-484c-a8ca-046d9fe05685', '9255a560-49f8-4037-a31e-bd7561cd5840', '3be8b964-39d6-4236-a016-530001b292a9', 'module', 'Evaluación: Origen de los conflictos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0f8583e8-bc84-41c0-a72b-a21ff604b70f', 'def3147e-7c62-484c-a8ca-046d9fe05685', 1, 'Un conflicto bien manejado puede:', '["Mejorar decisiones al incorporar perspectivas distintas","Ser ignorado sin consecuencias","Evitarse siempre","Siempre destruir relaciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0f8583e8-bc84-41c0-a72b-a21ff604b70f', 0, 'El conflicto constructivo enriquece.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('57795365-af48-4e97-aad1-4012526f2e76', 'def3147e-7c62-484c-a8ca-046d9fe05685', 2, 'Dos áreas que necesitan el mismo vehículo el mismo día es un conflicto por:', '["Información","Recursos escasos","Estilos","Valores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('57795365-af48-4e97-aad1-4012526f2e76', 1, 'Compiten por un recurso limitado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b309beb5-330b-44e7-a0c0-8cc7dabd0e8b', 'def3147e-7c62-484c-a8ca-046d9fe05685', 3, '¿Cuándo es más fácil resolver un conflicto?', '["Cuando ya hay bandos","Después de la ruptura","Nunca","Lo antes posible"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b309beb5-330b-44e7-a0c0-8cc7dabd0e8b', 3, 'Evita la escalada.');
insert into public.course_modules (id, course_id, position, title, summary) values ('5d92196a-07cc-4c5d-a747-2187f3612ad7', '9255a560-49f8-4037-a31e-bd7561cd5840', 2, 'Estilos de respuesta al conflicto', 'Ante un conflicto se puede competir, evitar, acomodarse, transigir o colaborar. Ningún estilo es siempre correcto: la elección depende de la importancia del tema, de la relación y del tiempo disponible. La colaboración suele ofrecer los mejores resultados en temas importantes.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('a2ca430d-2dea-4d83-a092-4c831ed1511f', '5d92196a-07cc-4c5d-a747-2187f3612ad7', 1, 'Cinco formas de responder', '## El modelo de Thomas-Kilmann

Kenneth Thomas y Ralph Kilmann describieron cinco estilos según dos dimensiones: **asertividad** (cuánto se busca satisfacer lo propio) y **cooperación** (cuánto se busca satisfacer al otro).

| Estilo | Qué hace | Cuándo puede ser útil | Riesgo si se abusa |
|---|---|---|---|
| **Competir** | Impone su posición | Emergencias, seguridad, decisiones impopulares necesarias | Resentimiento, pérdida de colaboración |
| **Evitar** | Posterga o elude | Temas triviales, cuando hace falta tiempo para calmarse | Problemas que crecen sin resolverse |
| **Acomodarse** | Cede ante el otro | Cuando el tema importa más al otro, o para preservar la relación | Sentirse usado, acumulación de malestar |
| **Transigir** | Cada uno cede algo | Tiempo limitado, poder similar, soluciones temporales | Soluciones mediocres |
| **Colaborar** | Busca una solución que satisfaga a ambos | Temas importantes, relaciones a largo plazo | Requiere tiempo y confianza |

## Elegir el estilo

Pregúntese:
1. ¿Qué **tan importante** es el tema para mí y para la organización?
2. ¿Qué **tan importante** es la relación?
3. ¿Cuánto **tiempo** hay?
4. ¿Hay riesgos de **seguridad o legales**? (en ese caso, no se negocia el estándar).

## Conozca su estilo habitual

Cada persona tiende a usar uno o dos estilos por costumbre. Reconocerlo permite elegir conscientemente cuando la situación requiere otro.', 'Un jefe de planta siempre evitaba los conflictos entre turnos. Cuando un desacuerdo sobre la limpieza de las máquinas terminó en una discusión fuerte, cambió de estilo: reunió a ambos turnos para colaborar en un estándar común. El tema que había evitado durante meses se resolvió en una reunión de una hora.', 'Analice qué estilo conviene en cada caso y por qué: (a) un operario quiere omitir un paso de seguridad para terminar más rápido; (b) dos compañeros discuten por la temperatura del aire acondicionado; (c) Compras y Producción no se ponen de acuerdo sobre el nivel de stock mínimo de un insumo crítico.', 'Recuerde tres conflictos recientes e identifique qué estilo usó en cada uno. ¿Cuál es su estilo habitual? ¿En qué situación le convendría usar otro?', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c3e7c2e3-5fec-4a41-a9cf-f483e3928955', '9255a560-49f8-4037-a31e-bd7561cd5840', '5d92196a-07cc-4c5d-a747-2187f3612ad7', 'module', 'Evaluación: Estilos de respuesta al conflicto');
insert into public.questions (id, assessment_id, position, prompt, options) values ('27c90372-8010-4329-a47e-bb69003db6d5', 'c3e7c2e3-5fec-4a41-a9cf-f483e3928955', 1, 'El estilo que busca una solución que satisfaga a ambas partes es:', '["Colaborar","Competir","Evitar","Acomodarse"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('27c90372-8010-4329-a47e-bb69003db6d5', 0, 'Combina alta asertividad y alta cooperación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a691fcd9-c551-49b9-aea0-f4c16c34c2ee', 'c3e7c2e3-5fec-4a41-a9cf-f483e3928955', 2, 'Ante un riesgo de seguridad, el estilo adecuado suele ser:', '["Competir: sostener el estándar de seguridad","Evitar","Acomodarse","Transigir"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a691fcd9-c551-49b9-aea0-f4c16c34c2ee', 0, 'La seguridad no se negocia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bcf050b8-4115-4a5e-ab50-edcb3e2f2ba5', 'c3e7c2e3-5fec-4a41-a9cf-f483e3928955', 3, '¿Cuál es el riesgo de evitar los conflictos habitualmente?', '["Que todos estén conformes","Ninguno","Que los problemas crezcan sin resolverse","Que se resuelvan rápido"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bcf050b8-4115-4a5e-ab50-edcb3e2f2ba5', 2, 'Lo evitado suele escalar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ac0ebca8-be2e-4f30-afcc-c6b7df5ff1cd', 'c3e7c2e3-5fec-4a41-a9cf-f483e3928955', 4, 'Transigir puede llevar a:', '["Imposiciones","Soluciones óptimas siempre","Rupturas inmediatas","Soluciones intermedias o mediocres"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ac0ebca8-be2e-4f30-afcc-c6b7df5ff1cd', 3, 'Cada parte cede algo, a veces sin resolver el fondo.');
insert into public.course_modules (id, course_id, position, title, summary) values ('db34ab9a-673a-4d30-a04f-829ddfb4c98a', '9255a560-49f8-4037-a31e-bd7561cd5840', 3, 'Conversaciones difíciles', 'Una conversación difícil se prepara: definir el objetivo, separar hechos de interpretaciones, elegir el momento y el lugar, abrir con respeto, escuchar la otra versión y buscar juntos una solución. Mantener la calma y el foco en el problema es más importante que tener razón.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('f66f76d7-0378-4fa4-abd6-c7a4748bf941', 'db34ab9a-673a-4d30-a04f-829ddfb4c98a', 1, 'Preparar y conducir la conversación', '## Tres conversaciones en una

Douglas Stone, Bruce Patton y Sheila Heen describieron que toda conversación difícil incluye tres niveles:
1. **¿Qué pasó?** Cada uno tiene su versión de los hechos e interpreta intenciones.
2. **Los sentimientos** que están en juego.
3. **La identidad:** lo que la situación dice de nosotros ("¿soy competente?", "¿soy justo?").

## Preparación

- **Objetivo:** ¿qué quiero lograr? (resolver, entender, acordar un cambio).
- **Hechos vs. interpretaciones:** "Entregaste el informe dos días tarde" (hecho) vs. "No te importa el equipo" (interpretación).
- **Mi aporte al problema:** ¿qué hice yo que contribuyó?
- **Momento y lugar:** privado, sin apuro, con ánimo calmado.

## Estructura sugerida

1. **Apertura respetuosa:** "Quiero hablar del cierre de la semana pasada porque me preocupa cómo nos afecta a los dos".
2. **Hechos y efecto:** describir lo observado y su impacto (ver la fórmula asertiva en HB-003).
3. **Escuchar** su versión sin interrumpir; preguntar para entender.
4. **Reconocer** lo que es válido de su punto de vista.
5. **Buscar soluciones juntos:** "¿Qué podemos hacer para que no se repita?".
6. **Acordar** pasos concretos y fecha de revisión.

## Si la conversación se complica

- Bajar el ritmo, respirar (técnica PARAR, HB-003).
- Volver al objetivo común: "Los dos queremos que el cliente reciba a tiempo".
- Proponer una pausa y retomar.
- Si no hay avance, acordar pedir la intervención de un tercero (jefe, RRHH).

## Frases útiles

- "Ayúdame a entender cómo lo ves."
- "Puede que yo también haya contribuido a esto."
- "¿Qué necesitarías para que esto funcione?"', 'Una coordinadora debía hablar con un técnico que no cumplía los registros de mantenimiento. Preparó los hechos (12 de 30 órdenes sin registro) y abrió la conversación preguntando qué dificultades tenía. El técnico explicó que el formulario en papel quedaba lejos del taller. Acordaron cargar el registro desde el teléfono y revisar en dos semanas.', 'Usted debe hablar con un compañero que en las reuniones suele interrumpirle y descalificar sus propuestas. Hasta ahora no dijo nada y está muy molesto. Prepare la conversación: objetivo, hechos, posible aporte propio, momento y las frases de apertura y de búsqueda de soluciones.', 'Identifique una conversación difícil que viene postergando y complete la preparación con los cuatro elementos. Fije una fecha para tenerla.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('d168d1f7-f518-4c28-ab52-4bbfd9f01257', '9255a560-49f8-4037-a31e-bd7561cd5840', 'db34ab9a-673a-4d30-a04f-829ddfb4c98a', 'module', 'Evaluación: Conversaciones difíciles');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e4c83d4f-2288-432c-ac6c-4c0097ef17e4', 'd168d1f7-f518-4c28-ab52-4bbfd9f01257', 1, '¿Cuál es un hecho y no una interpretación?', '["\"Lo haces a propósito\"","\"No te importa el equipo\"","\"Eres desorganizado\"","\"Entregaste el informe dos días después de la fecha acordada\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e4c83d4f-2288-432c-ac6c-4c0097ef17e4', 3, 'Describe algo observable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('76d4b83b-9d27-4444-abc2-773c1f0188f2', 'd168d1f7-f518-4c28-ab52-4bbfd9f01257', 2, 'Antes de una conversación difícil conviene preguntarse:', '["Cómo evitarla para siempre","Cómo ganar la discusión","Qué hice yo que contribuyó al problema","A quién contárselo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('76d4b83b-9d27-4444-abc2-773c1f0188f2', 2, 'Reconocer el propio aporte abre el diálogo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d367d68f-d10e-446e-a6f2-fb121b7c8e55', 'd168d1f7-f518-4c28-ab52-4bbfd9f01257', 3, 'Si la conversación se complica, una opción es:', '["Abandonar sin decir nada","Amenazar","Levantar la voz","Proponer una pausa y retomar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d367d68f-d10e-446e-a6f2-fb121b7c8e55', 3, 'Permite bajar la tensión.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('48e0243b-1777-4e6d-a8c0-671c0c4ec2bc', 'd168d1f7-f518-4c28-ab52-4bbfd9f01257', 4, '¿Dónde conviene tener una conversación difícil?', '["En el pasillo","Por el grupo de chat","Frente a todo el equipo","En privado y sin apuro"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('48e0243b-1777-4e6d-a8c0-671c0c4ec2bc', 3, 'Protege a ambas partes.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c809e635-29b3-4370-a02f-314ba3d912ef', '9255a560-49f8-4037-a31e-bd7561cd5840', 4, 'Negociación colaborativa', 'La negociación basada en intereses busca acuerdos que satisfagan las necesidades de ambas partes. Sus principios son separar las personas del problema, concentrarse en intereses y no en posiciones, generar opciones de beneficio mutuo, usar criterios objetivos y conocer la mejor alternativa a un acuerdo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('5d83bbfc-4d33-47e6-a200-aa67b7a384e1', 'c809e635-29b3-4370-a02f-314ba3d912ef', 1, 'Intereses, no posiciones', '## El método de Harvard

Roger Fisher y William Ury, del Proyecto de Negociación de Harvard, propusieron en *Getting to Yes* (*Obtenga el sí*) cuatro principios:

1. **Separar las personas del problema.** Ser suave con las personas y firme con el problema.
2. **Concentrarse en los intereses, no en las posiciones.**
3. **Generar opciones de beneficio mutuo** antes de decidir.
4. **Insistir en usar criterios objetivos** (precios de mercado, normas, datos, precedentes).

## Posición e interés

- **Posición:** lo que la parte dice que quiere. "Necesito el informe el lunes."
- **Interés:** por qué lo quiere. "Tengo una reunión con el directorio el martes a las 9."

Al conocer el interés aparecen nuevas opciones: "Si te envío el lunes a las 18 los datos clave y el informe completo el martes a las 8, ¿te sirve?".

**Pregunta clave:** "¿Para qué lo necesita?" o "¿Qué es lo más importante para usted en esto?".

## La mejor alternativa (MAAN)

**MAAN**: mejor alternativa a un acuerdo negociado (en inglés, BATNA). Es lo que hará si no llega a un acuerdo. Conocerla:
- Le indica cuándo **conviene aceptar** y cuándo **retirarse**.
- Le da **tranquilidad** para negociar.

## Preparación de una negociación

| Pregunta | Mi lado | El otro lado |
|---|---|---|
| ¿Qué intereses hay detrás? | | |
| ¿Cuál es la mejor alternativa si no hay acuerdo? | | |
| ¿Qué opciones podrían servir a ambos? | | |
| ¿Qué criterios objetivos podemos usar? | | |
| ¿Qué es lo mínimo aceptable para mí? | | |

## Negociaciones internas

En la empresa se negocia a diario: plazos, recursos, prioridades, vacaciones. Como la relación continúa, **colaborar** suele ser la mejor estrategia.', 'Producción pedía (posición) que Mantenimiento no detuviera la línea en horario de trabajo. Mantenimiento pedía (posición) dos horas semanales de parada. Al explorar intereses —cumplir el plan de producción y evitar averías graves— acordaron hacer el mantenimiento en los cambios de formato y en la última hora del viernes, con menor producción planificada.', 'Un proveedor de transporte quiere aumentar su tarifa un 20%. Su empresa necesita mantener el costo logístico y asegurar entregas puntuales. Prepare la negociación con la tabla: intereses de ambos, MAAN de cada parte, al menos tres opciones de beneficio mutuo y criterios objetivos.', 'Piense en una negociación que tendrá pronto (interna o externa) y complete la tabla de preparación.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('4cf6fa84-b5a0-4218-ae17-8834b0aa003f', '9255a560-49f8-4037-a31e-bd7561cd5840', 'c809e635-29b3-4370-a02f-314ba3d912ef', 'module', 'Evaluación: Negociación colaborativa');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4124f691-9092-431a-a824-26bd53e29646', '4cf6fa84-b5a0-4218-ae17-8834b0aa003f', 1, '¿Qué es un interés en una negociación?', '["El precio final","La tasa bancaria","El motivo o necesidad detrás de lo que pide","Lo que la parte dice que quiere"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4124f691-9092-431a-a824-26bd53e29646', 2, 'Conocer intereses abre opciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e0f8c4b7-6c5d-4bf9-a2d2-d6945562d76c', '4cf6fa84-b5a0-4218-ae17-8834b0aa003f', 2, '¿Qué significa MAAN?', '["Mejor alternativa a un acuerdo negociado","Método de análisis de negociación","Máximo acuerdo aceptable negociado","Mínimo aceptable de ambas partes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e0f8c4b7-6c5d-4bf9-a2d2-d6945562d76c', 0, 'Es lo que hará si no hay acuerdo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('64bd283d-1412-4019-a933-a922fe695139', '4cf6fa84-b5a0-4218-ae17-8834b0aa003f', 3, 'Un criterio objetivo puede ser:', '["La antigüedad del negociador","El humor del día","Los precios de mercado o una norma técnica","\"Porque lo digo yo\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('64bd283d-1412-4019-a933-a922fe695139', 2, 'Da legitimidad al acuerdo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('edba66ee-0d73-4e5d-adcb-fa761c055d1a', '4cf6fa84-b5a0-4218-ae17-8834b0aa003f', 4, '"Ser suave con las personas y firme con el problema" corresponde al principio de:', '["Separar las personas del problema","Evitar","Competir","Usar la MAAN"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('edba66ee-0d73-4e5d-adcb-fa761c055d1a', 0, 'Cuida la relación sin ceder en lo sustancial.');
insert into public.course_modules (id, course_id, position, title, summary) values ('bc2e794b-3b5c-4a6a-a80b-50d350a9e1ec', '9255a560-49f8-4037-a31e-bd7561cd5840', 5, 'Acuerdos', 'Un buen acuerdo es claro, específico, realista y verificable: indica qué se hará, quién, cuándo y cómo se revisará. Escribirlo, comunicarlo a los involucrados y darle seguimiento evita que el conflicto reaparezca.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('b89e258a-b36b-4609-a2c2-e66b5439c576', 'bc2e794b-3b5c-4a6a-a80b-50d350a9e1ec', 1, 'Cerrar y sostener acuerdos', '## Características de un buen acuerdo

- **Específico:** qué se hará exactamente.
- **Con responsables y fechas.**
- **Realista:** ambas partes pueden cumplirlo.
- **Verificable:** se puede comprobar si se cumplió.
- **Equilibrado:** atiende los intereses principales de ambos.
- **Con fecha de revisión.**

## Ejemplo

❌ "Vamos a coordinar mejor."
✅ "A partir del lunes 15, Ventas cargará los pedidos hasta las 15:30. Logística confirmará la fecha de entrega en un máximo de 2 horas. Revisamos el funcionamiento el viernes 26 con el indicador de entregas a tiempo."

## Formalizar

- Resumir el acuerdo al final de la conversación y **confirmar** que ambos entienden lo mismo.
- **Enviarlo por escrito** (correo o minuta) a los involucrados.
- Si afecta a otros, **comunicarlo**.

## Seguimiento

- Revisar en la fecha acordada.
- Reconocer el cumplimiento.
- Si no se cumple, **volver a conversar** sobre las causas antes de escalar.

## Cuándo pedir ayuda

Si después de intentarlo no hay acuerdo, o si el conflicto involucra **acoso, discriminación, violencia o faltas éticas**, recurra a su jefe, RRHH o los canales de denuncia de la empresa (ver HB-008). Estos casos no se "negocian" entre las partes.

## Mediación

Un tercero neutral (jefe, RRHH, mediador) puede ayudar a que las partes conversen, identifiquen intereses y construyan opciones. No decide por ellas: facilita.', 'Dos supervisores de turno discutían por el estado en que recibían las máquinas. Con la ayuda de RRHH como mediador, acordaron una lista de verificación de entrega de turno firmada por ambos y una revisión mensual. A los tres meses, las quejas habían desaparecido y la lista se extendió a toda la planta.', 'Después de una reunión tensa, dos jefes de área dicen haber llegado a un acuerdo: "vamos a comunicarnos mejor". Dos semanas después, el conflicto vuelve. Reescriba el acuerdo con las características de un buen acuerdo y proponga cómo darle seguimiento.', 'Revise un acuerdo reciente de su trabajo y evalúelo con las seis características. Reescríbalo si hace falta.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('d8d019c8-402f-4b88-af8b-75db0dd31bbc', '9255a560-49f8-4037-a31e-bd7561cd5840', 'bc2e794b-3b5c-4a6a-a80b-50d350a9e1ec', 'module', 'Evaluación: Acuerdos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cc0b6556-12ca-4768-a060-603a8f2b36d9', 'd8d019c8-402f-4b88-af8b-75db0dd31bbc', 1, '¿Cuál es un acuerdo bien formulado?', '["\"Nos comunicaremos más\"","\"Haremos lo posible\"","\"Vamos a mejorar\"","\"Desde el lunes 15, los pedidos se cargan hasta las 15:30 y se revisa el viernes 26 con el indicador de entregas\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cc0b6556-12ca-4768-a060-603a8f2b36d9', 3, 'Es específico, con fechas y verificable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('241fd094-b788-40d6-adb0-e0224424a0b2', 'd8d019c8-402f-4b88-af8b-75db0dd31bbc', 2, '¿Para qué escribir el acuerdo?', '["Por formalidad","No es necesario","Para confirmar que todos entienden lo mismo y facilitar el seguimiento","Para sancionar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('241fd094-b788-40d6-adb0-e0224424a0b2', 2, 'Evita malentendidos posteriores.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('699b45d4-75b5-4da1-ac0c-7ae6db9274c2', 'd8d019c8-402f-4b88-af8b-75db0dd31bbc', 3, 'Ante un caso de acoso o discriminación:', '["Se recurre a los canales formales de la empresa","Se ignora","Se negocia entre las partes","Se resuelve por chat"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('699b45d4-75b5-4da1-ac0c-7ae6db9274c2', 0, 'No son conflictos a negociar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6e8748bd-ebc4-43ae-a112-c2e5cfda9243', 'd8d019c8-402f-4b88-af8b-75db0dd31bbc', 4, 'El rol de un mediador es:', '["Representar a una parte","Sancionar","Facilitar que las partes construyan un acuerdo","Decidir por las partes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6e8748bd-ebc4-43ae-a112-c2e5cfda9243', 2, 'Es un tercero neutral.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('c8e5e4b9-31c4-4b78-a564-525ab247b822', '9255a560-49f8-4037-a31e-bd7561cd5840', 'final', 'Evaluación final: Manejo de conflictos y negociación', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('7d86905c-94ae-4c3f-a524-38bdc496a236', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 1, 'Un conflicto originado en que cada área tiene datos diferentes es un conflicto de:', '["Estilos","Información","Recursos","Valores"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7d86905c-94ae-4c3f-a524-38bdc496a236', 1, 'Compartir información suele resolverlo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('070f5749-c04c-43bf-a4c5-d94db43c6a96', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 2, 'Separar la persona del problema significa:', '["Evitar el tema","Enfocarse en resolver la situación sin atacar a la persona","Cambiar de compañero","Ignorar a la persona"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('070f5749-c04c-43bf-a4c5-d94db43c6a96', 1, 'Cuida la relación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6c69b965-d91e-4962-acac-aa3aeb3c2a42', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 3, 'Ceder ante el otro para preservar la relación es el estilo de:', '["Colaborar","Competir","Acomodarse","Evitar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6c69b965-d91e-4962-acac-aa3aeb3c2a42', 2, 'Útil cuando el tema importa más al otro.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5beee0ff-0010-40bb-a5fc-abfc173d0d82', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 4, 'Para un tema importante con una relación a largo plazo, conviene:', '["Acomodarse siempre","Competir","Colaborar","Evitar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5beee0ff-0010-40bb-a5fc-abfc173d0d82', 2, 'Busca satisfacer a ambas partes.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2490b2b8-7458-4259-a9cb-8c99d7009b36', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 5, 'En una conversación difícil, lo primero es:', '["Exigir disculpas","Una apertura respetuosa que explique el objetivo","Acusar","Hablar del pasado lejano"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2490b2b8-7458-4259-a9cb-8c99d7009b36', 1, 'Crea condiciones para dialogar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ed9204af-9d87-422c-a77d-d4cf49c9c389', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 6, '"Necesito el informe el lunes" es:', '["Una posición","Una MAAN","Un criterio objetivo","Un interés"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ed9204af-9d87-422c-a77d-d4cf49c9c389', 0, 'El interés es el motivo detrás.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c17c1904-d78f-4714-a661-65523d90409a', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 7, 'Conocer su MAAN le permite:', '["Saber cuándo conviene aceptar o retirarse","Aceptar cualquier propuesta","Imponer condiciones","Evitar negociar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c17c1904-d78f-4714-a661-65523d90409a', 0, 'Da referencia y tranquilidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('32be548b-5da1-4f70-af56-6df9e66f24f5', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 8, 'Generar opciones de beneficio mutuo se hace:', '["Después de firmar","Nunca","Solo si la otra parte lo pide","Antes de decidir"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('32be548b-5da1-4f70-af56-6df9e66f24f5', 3, 'Amplía las posibilidades de acuerdo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('77665b25-3822-40d4-abad-d883882cb319', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 9, 'Un acuerdo verificable:', '["No tiene fechas","Permite comprobar si se cumplió","Es ambiguo","Es solo verbal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('77665b25-3822-40d4-abad-d883882cb319', 1, 'Facilita el seguimiento.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('291cc177-1729-4f2c-a9f4-590abef45d16', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 10, 'Si un acuerdo no se cumple, primero conviene:', '["Escalar de inmediato","Ignorarlo","Romper la relación","Volver a conversar sobre las causas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('291cc177-1729-4f2c-a9f4-590abef45d16', 3, 'Entender antes de escalar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fba677b4-5f9a-4c22-adc0-691d5d47f8fe', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 11, 'La escalada de un conflicto puede terminar en:', '["Más productividad","Ataques personales y ruptura de la colaboración","Mejores relaciones automáticamente","Nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fba677b4-5f9a-4c22-adc0-691d5d47f8fe', 1, 'Por eso conviene abordarlo temprano.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('98348e2d-3d7a-495f-afa3-4fa2e9a93403', 'c8e5e4b9-31c4-4b78-a564-525ab247b822', 12, 'La frase "Ayúdame a entender cómo lo ves" sirve para:', '["Cerrar la conversación","Abrir la escucha de la otra versión","Imponer la propia idea","Terminar la relación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('98348e2d-3d7a-495f-afa3-4fa2e9a93403', 1, 'Invita al diálogo.');

-- HB-008 · Ética, valores y conducta profesional (v1.0.0)
delete from public.courses where id = 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', null, 'HB-008', 'Ética, valores y conducta profesional', (select id from public.course_categories where code = 'HB'), 'Curso para comprender y aplicar la ética en el trabajo diario: tomar decisiones correctas ante dilemas, conocer y cumplir el código de conducta, identificar y declarar conflictos de interés, prevenir la discriminación y el acoso, y utilizar los canales de denuncia de forma responsable.', 'Todos los funcionarios, en especial quienes se relacionan con clientes, proveedores, autoridades o manejan recursos de la empresa.', 'basico', 150, array['Explicar la importancia de la ética y los valores en el trabajo.','Aplicar un método simple para resolver dilemas éticos.','Reconocer los temas habituales de un código de conducta y cómo aplicarlos.','Identificar, declarar y gestionar conflictos de interés, regalos e invitaciones.','Promover un ambiente de respeto, sin discriminación ni acoso.','Usar los canales de denuncia y conocer las garantías para quien denuncia de buena fe.']::text[], array['Ninguno.']::text[], array['Integridad','Responsabilidad','Respeto','Juicio ético']::text[], 75, 24, false, 'Este curso presenta principios generales de ética y conducta profesional. Cada organización debe complementarlo con su propio código de conducta y políticas, y las obligaciones legales (por ejemplo, sobre acoso laboral, discriminación o anticorrupción) dependen de la normativa de cada país. Ante dudas, consulte al área legal o de cumplimiento.', '{"references":[{"title":"Convenio sobre la violencia y el acoso, 2019 (núm. 190)","publisher":"Organización Internacional del Trabajo (OIT)","year":2019,"url":"https://www.ilo.org/es/temas/violencia-y-acoso"},{"title":"Líneas Directrices de la OCDE para Empresas Multinacionales sobre Conducta Empresarial Responsable","publisher":"Organización para la Cooperación y el Desarrollo Económicos (OCDE)","year":2023},{"title":"Los Diez Principios del Pacto Mundial","publisher":"Pacto Mundial de las Naciones Unidas","url":"https://www.unglobalcompact.org/what-is-gc/mission/principles"},{"title":"ISO 37002 — Sistemas de gestión de la denuncia de irregularidades: directrices (referencia general)","publisher":"International Organization for Standardization (ISO)","year":2021},{"title":"ISO 37001 — Sistemas de gestión antisoborno (referencia general)","publisher":"International Organization for Standardization (ISO)"}],"resources":[{"title":"Método de 7 pasos para dilemas éticos","description":"Con las pruebas de transparencia, familia y reciprocidad."},{"title":"Formulario de declaración de conflicto de interés","description":"Modelo para adaptar por la empresa."},{"title":"Modelo de política de regalos e invitaciones","description":"Criterios, montos de referencia y registro."},{"title":"Guía de actuación ante acoso","description":"Qué hacer si lo sufre, lo observa o lidera."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('02e7e956-826c-4f17-a58c-1930da73dc72', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 1, 'Ética en el trabajo', 'La ética orienta qué es correcto hacer, más allá de lo que está permitido o conviene en el corto plazo. En el trabajo, la integridad protege a las personas, a los clientes y a la reputación de la empresa. Un método simple ayuda a resolver dilemas cuando la respuesta no es evidente.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('936c1f07-9c28-42de-ad65-52c67c9bf65f', '02e7e956-826c-4f17-a58c-1930da73dc72', 1, 'Hacer lo correcto', '## Ética, valores y normas

- **Ética:** reflexión sobre lo que está bien o mal y cómo actuar.
- **Valores:** principios que la organización y las personas consideran importantes (honestidad, respeto, responsabilidad, transparencia).
- **Normas:** leyes, reglamentos y políticas internas.

No todo lo **legal** es necesariamente **ético**, y no todo lo que "todos hacen" es correcto.

## Por qué importa

- **Confianza** de clientes, proveedores y colegas.
- **Reputación**: se construye en años y se pierde en un día.
- **Prevención** de sanciones legales y pérdidas económicas.
- **Clima laboral**: las personas prefieren trabajar donde se actúa con integridad.

## Racionalizaciones frecuentes

Frases que suelen anticipar una mala decisión:
- "Todos lo hacen."
- "Es solo esta vez."
- "Nadie se va a enterar."
- "No perjudica a nadie."
- "El jefe me lo pidió."
- "La empresa me lo debe."

## Método para dilemas éticos

1. **Identificar** el problema: ¿qué está en juego?
2. **Normas:** ¿es legal? ¿cumple el código de conducta y las políticas?
3. **Afectados:** ¿a quién beneficia o perjudica?
4. **Opciones:** ¿qué alternativas existen?
5. **Pruebas rápidas:**
   - **Transparencia:** ¿me sentiría cómodo si se publicara?
   - **Familia:** ¿lo explicaría tranquilo a mi familia?
   - **Reciprocidad:** ¿me parecería bien si otro lo hiciera conmigo?
6. **Consultar** ante la duda (jefe, cumplimiento, RRHH).
7. **Decidir y actuar**, asumiendo la responsabilidad.', 'Un vendedor podía cerrar una venta importante si prometía un plazo de entrega que sabía imposible. Aplicó la prueba de transparencia, informó el plazo real y ofreció una entrega parcial. El cliente aceptó y, meses después, le adjudicó un contrato anual destacando su honestidad.', null, 'Piense en una situación de su trabajo en la que haya escuchado alguna de las racionalizaciones de la lista. Analícela con el método de siete pasos.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('b365c43e-18c0-4b18-ae10-c1f2d978ab04', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', '02e7e956-826c-4f17-a58c-1930da73dc72', 'module', 'Evaluación: Ética en el trabajo');
insert into public.questions (id, assessment_id, position, prompt, options) values ('445a37a6-8eda-41d3-afa6-86b6fcfa3076', 'b365c43e-18c0-4b18-ae10-c1f2d978ab04', 1, 'Lo legal y lo ético:', '["Son siempre lo mismo","No tienen relación","Solo importa lo legal","No siempre coinciden"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('445a37a6-8eda-41d3-afa6-86b6fcfa3076', 3, 'Algo puede ser legal y aun así no ser correcto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a22138c3-cf3b-43b1-a826-faa74ebb93d1', 'b365c43e-18c0-4b18-ae10-c1f2d978ab04', 2, '"Nadie se va a enterar" es:', '["Un valor","Un buen argumento","Una racionalización que anticipa una mala decisión","Una norma"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a22138c3-cf3b-43b1-a826-faa74ebb93d1', 2, 'Es una señal de alerta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1c001e12-4e8a-42a6-a73f-704e18534248', 'b365c43e-18c0-4b18-ae10-c1f2d978ab04', 3, 'La prueba de transparencia pregunta:', '["¿Lo hacen otros?","¿Es rápido?","¿Me sentiría cómodo si se publicara?","¿Cuánto gano?"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1c001e12-4e8a-42a6-a73f-704e18534248', 2, 'Ayuda a evaluar la decisión.');
insert into public.course_modules (id, course_id, position, title, summary) values ('436ff616-6d7e-4b25-aa74-87185759788e', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 2, 'Código de conducta', 'El código de conducta traduce los valores de la organización en reglas concretas de comportamiento. Aplica a todos, en todos los niveles, y abarca la relación con colegas, clientes, proveedores, autoridades, la información y los bienes de la empresa.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('f5058dbb-3dbc-4afd-a1a8-878adce425f0', '436ff616-6d7e-4b25-aa74-87185759788e', 1, 'Temas habituales del código', '## Qué es

Documento aprobado por la dirección que establece los **comportamientos esperados** y los **no aceptados**. Aplica a todas las personas de la organización, incluidos directivos, y muchas veces también a proveedores y contratistas.

## Temas frecuentes

| Tema | Conducta esperada |
|---|---|
| Respeto y no discriminación | Trato digno; cero tolerancia al acoso y la discriminación |
| Conflictos de interés | Declararlos y abstenerse de decidir |
| Regalos e invitaciones | Aceptar solo los permitidos por la política; registrar |
| Anticorrupción | No ofrecer ni aceptar sobornos ni pagos indebidos |
| Información confidencial | Protegerla y usarla solo para fines laborales (ver CS-003) |
| Bienes de la empresa | Usarlos con cuidado y para fines laborales |
| Registros y reportes | Exactos y veraces; nunca falsear datos |
| Seguridad y salud | Cumplir normas y reportar riesgos |
| Relación con clientes y proveedores | Honestidad, trato justo, selección por criterios objetivos |
| Competencia leal | No acordar precios con competidores, no difamar |
| Redes sociales | No divulgar información interna ni hablar en nombre de la empresa sin autorización |
| Medio ambiente y comunidad | Cumplir normas y actuar con responsabilidad |

## Corrupción y soborno

Un **soborno** es ofrecer, prometer, dar, aceptar o solicitar algo de valor para influir indebidamente en una decisión. Puede ser dinero, regalos, viajes, empleo para un familiar o favores. Las consecuencias pueden incluir **sanciones penales** para las personas y la empresa, según la ley de cada país.

**Pagos de facilitación** ("para agilizar un trámite"): muchas empresas los prohíben expresamente.

## Registros veraces

Alterar registros de calidad, de horas, de gastos, de inventario o de ventas es una falta grave, aunque "no se gane nada". Los registros son evidencia para clientes, auditores y autoridades.

## Consecuencias del incumplimiento

El código suele prever **medidas disciplinarias** proporcionales, que pueden llegar al despido, además de las consecuencias legales.', 'Un inspector municipal sugirió a un encargado de obra que podía "acelerar" la habilitación a cambio de un pago. El encargado no aceptó, informó a su jefe y al área de cumplimiento, y siguió el trámite regular. La empresa reforzó su política y capacitó a los encargados sobre cómo responder ante estos pedidos.', 'Para cumplir con el indicador mensual, un supervisor de calidad pide a un operario que registre controles de temperatura que no se realizaron "porque seguro estaban bien". Analice la situación con el código de conducta: qué normas se vulneran, qué riesgos implica y qué debería hacer el operario.', 'Lea el código de conducta de su empresa (o, si no existe, la tabla de temas) e identifique los tres temas más relevantes para su puesto. Anote una situación concreta de cada uno.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('e02e6105-77f0-4df5-a77c-cb55d4ca8b44', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', '436ff616-6d7e-4b25-aa74-87185759788e', 'module', 'Evaluación: Código de conducta');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dcb1d2a2-23dc-492f-a6db-38d2fe982eda', 'e02e6105-77f0-4df5-a77c-cb55d4ca8b44', 1, '¿A quién aplica el código de conducta?', '["A todas las personas de la organización, incluidos directivos","Solo a los operarios","Solo a nuevos ingresos","Solo a ventas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dcb1d2a2-23dc-492f-a6db-38d2fe982eda', 0, 'Aplica en todos los niveles.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bb9211d4-f35d-42fe-a8bd-52fbfc088124', 'e02e6105-77f0-4df5-a77c-cb55d4ca8b44', 2, 'Un soborno puede ser:', '["Un descuento comercial transparente","Dinero, regalos, viajes, empleo para familiares o favores para influir indebidamente","Solo dinero en efectivo","Un salario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bb9211d4-f35d-42fe-a8bd-52fbfc088124', 1, 'Cualquier cosa de valor con fin indebido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b28cd7a6-2222-4165-ad84-3c7551853f5f', 'e02e6105-77f0-4df5-a77c-cb55d4ca8b44', 3, 'Registrar controles que no se realizaron es:', '["Aceptable si todo estaba bien","Una falsificación de registros y una falta grave","Una mejora de eficiencia","Un error menor"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b28cd7a6-2222-4165-ad84-3c7551853f5f', 1, 'Los registros deben ser veraces.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('45991a2a-189f-42f9-a7e9-e9abfec1238c', 'e02e6105-77f0-4df5-a77c-cb55d4ca8b44', 4, 'Acordar precios con un competidor vulnera:', '["La seguridad","La competencia leal","Las redes sociales","Nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('45991a2a-189f-42f9-a7e9-e9abfec1238c', 1, 'Es una práctica prohibida en muchos países.');
insert into public.course_modules (id, course_id, position, title, summary) values ('ffa557bb-ac7d-4942-a21a-c948faca46cf', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 3, 'Conflictos de interés', 'Existe conflicto de interés cuando un interés personal puede influir, o parecer que influye, en una decisión de trabajo. No siempre es una falta: lo que corresponde es declararlo a tiempo y abstenerse de decidir. Regalos e invitaciones deben respetar la política de la empresa.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('cd31d9ba-2931-463d-a6ae-01fe02889001', 'ffa557bb-ac7d-4942-a21a-c948faca46cf', 1, 'Declarar y abstenerse', '## Definición

Un **conflicto de interés** aparece cuando un interés personal (económico, familiar, afectivo) puede **influir —o parecer que influye—** en el juicio o las decisiones que se toman en nombre de la empresa.

**Tener** un conflicto de interés no es una falta. **Ocultarlo** o decidir a pesar de él, sí.

## Situaciones frecuentes

- Un familiar es dueño o trabaja en un proveedor, cliente o competidor.
- Participación en la selección o evaluación de un familiar o pareja.
- Trabajos o negocios paralelos relacionados con la actividad de la empresa.
- Inversiones en proveedores o competidores.
- Uso de información interna para beneficio propio.
- Relación sentimental con alguien que se supervisa directamente.

## Qué hacer

1. **Declarar** el conflicto por escrito al jefe o al área designada, **antes** de participar en la decisión.
2. **Abstenerse** de intervenir en la decisión.
3. **Seguir** las indicaciones de la empresa (por ejemplo, transferir la tarea a otra persona).
4. **Actualizar** la declaración si cambian las circunstancias.

## Regalos e invitaciones

Criterios habituales en las políticas:
- **Valor moderado** y ocasional (muchas empresas fijan un monto máximo).
- **Nunca** dinero en efectivo o equivalentes (tarjetas de regalo).
- **Nunca** durante una licitación, negociación o decisión en curso con quien lo ofrece.
- **Registrar** y, si corresponde, informar.
- Ante la duda: **consultar** o rechazar con cortesía.

Frase útil: "Le agradezco mucho, pero la política de la empresa no me permite aceptarlo".', 'Una analista de compras descubrió que su cuñado era el nuevo gerente comercial de uno de los proveedores que participaban en una licitación. Lo declaró por escrito a su jefe, que asignó la evaluación de ofertas a otro analista. El proceso se completó sin cuestionamientos.', 'Un proveedor de servicios de limpieza invita al jefe de administración y a su familia a pasar un fin de semana en un hotel, justo cuando se está por renovar el contrato. Analice la situación aplicando los criterios sobre regalos e invitaciones y redacte la respuesta que debería dar el jefe.', 'Revise si tiene situaciones que podrían constituir un conflicto de interés en su trabajo. Si existe alguna, averigüe cómo declararla según el procedimiento de su empresa.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('b834c3f4-2ecb-4f28-abf3-b566fae42846', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 'ffa557bb-ac7d-4942-a21a-c948faca46cf', 'module', 'Evaluación: Conflictos de interés');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fa70f45d-a8b9-4f56-ad21-55d6ee381fbc', 'b834c3f4-2ecb-4f28-abf3-b566fae42846', 1, 'Tener un conflicto de interés:', '["No importa","No es una falta; ocultarlo o decidir a pesar de él sí lo es","Es obligatorio","Siempre es una falta grave"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fa70f45d-a8b9-4f56-ad21-55d6ee381fbc', 1, 'Lo correcto es declararlo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('724798b1-d487-4b70-a7ea-e05daf698cb5', 'b834c3f4-2ecb-4f28-abf3-b566fae42846', 2, 'Ante un conflicto de interés, corresponde:', '["Decidir rápido para que no se note","Pedir un regalo","Ocultarlo","Declararlo y abstenerse de decidir"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('724798b1-d487-4b70-a7ea-e05daf698cb5', 3, 'Protege la transparencia de la decisión.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0bb076e8-7b9a-4f80-aef7-56147c12199a', 'b834c3f4-2ecb-4f28-abf3-b566fae42846', 3, '¿Qué regalo no se debería aceptar nunca?', '["Una lapicera institucional","Dinero en efectivo o tarjetas de regalo","Un calendario","Una taza con logo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0bb076e8-7b9a-4f80-aef7-56147c12199a', 1, 'Son equivalentes a dinero.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('940de592-88c0-42be-a6fe-91d651bae6cb', 'b834c3f4-2ecb-4f28-abf3-b566fae42846', 4, 'Una invitación de un proveedor durante una licitación en curso:', '["Se rechaza con cortesía según la política","Se acepta","Se negocia","Se acepta en secreto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('940de592-88c0-42be-a6fe-91d651bae6cb', 0, 'Podría influir o parecer que influye en la decisión.');
insert into public.course_modules (id, course_id, position, title, summary) values ('fd5a3042-dd44-43a1-ac7d-a675aa702bc2', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 4, 'Respeto, no discriminación y prevención del acoso', 'Todas las personas tienen derecho a trabajar en un ambiente de respeto, libre de discriminación, acoso y violencia. Reconocer estas conductas, no tolerarlas, apoyar a quien las sufre y reportarlas son responsabilidades de todos, en especial de quienes conducen equipos.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('597a84a2-b660-4548-a4ce-bda140a58e6e', 'fd5a3042-dd44-43a1-ac7d-a675aa702bc2', 1, 'Un ambiente de respeto', '## Discriminación

Trato desfavorable a una persona por motivos como sexo, edad, origen, discapacidad, religión, opinión, orientación sexual, estado civil, embarazo u otras condiciones protegidas, en la selección, el salario, la promoción, la asignación de tareas o el trato diario.

## Acoso laboral

Conductas **reiteradas** que humillan, intimidan, aíslan o desvalorizan a una persona: gritos, insultos, burlas, críticas públicas constantes, exclusión deliberada, asignación de tareas sin sentido, difundir rumores.

## Acoso sexual

Conductas de naturaleza sexual **no deseadas**: comentarios, chistes, insinuaciones, mensajes o imágenes, contacto físico, propuestas a cambio de beneficios laborales. Basta **una** situación grave para configurarlo, y lo que importa es que **no es deseado** por quien lo recibe.

## Marco internacional

El **Convenio 190 de la Organización Internacional del Trabajo** (2019) reconoce el derecho a un mundo del trabajo libre de violencia y acoso. Cada país establece sus propias leyes; consulte la normativa aplicable y la política de su empresa.

## Lo que no es acoso

Una **exigencia razonable** de desempeño, una retroalimentación de mejora dada con respeto o un desacuerdo profesional no son acoso. La diferencia está en el **respeto** y la **finalidad**.

## Qué hacer

| Si usted lo sufre | Si usted lo observa | Si usted lidera |
|---|---|---|
| Si es seguro, decir con claridad que la conducta no es aceptada | No reírse ni sumarse | Dar el ejemplo |
| Registrar fechas, hechos y testigos | Apoyar a la persona afectada | Intervenir de inmediato ante conductas inadecuadas |
| Reportar por los canales de la empresa | Reportar lo observado | Canalizar los reportes y proteger a quien denuncia |
| Buscar apoyo | | No minimizar ("es una broma") |

## Inclusión

Más allá de prevenir, se trata de **valorar la diversidad**: escuchar distintas opiniones, adaptar lo necesario para personas con discapacidad, usar un lenguaje respetuoso y garantizar igualdad de oportunidades.', 'En un depósito era habitual hacer bromas sobre el aspecto físico de una compañera. Un día, un operario dejó de reírse y dijo: "Esto no está bien". El supervisor intervino, habló con el equipo sobre el respeto y la conducta se detuvo. La compañera agradeció que alguien hubiera hablado.', 'Una nueva analista recibe de un jefe de otra área mensajes personales fuera del horario laboral, con comentarios sobre su apariencia. Ella le pidió que no lo hiciera, pero continúan. Teme que denunciar afecte su período de prueba. ¿Qué opciones tiene? ¿Qué responsabilidades tienen su supervisor y RRHH si se enteran?', 'Averigüe cuál es la política de prevención del acoso de su empresa y a quién se reportan estas situaciones.', 30);
insert into public.assessments (id, course_id, module_id, kind, title) values ('cb9d3d82-1296-436a-aee0-a081a59a66b8', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 'fd5a3042-dd44-43a1-ac7d-a675aa702bc2', 'module', 'Evaluación: Respeto, no discriminación y prevención del acoso');
insert into public.questions (id, assessment_id, position, prompt, options) values ('83a1a26a-e6ff-4d3d-a902-04053151cc91', 'cb9d3d82-1296-436a-aee0-a081a59a66b8', 1, '¿Qué caracteriza al acoso sexual?', '["Que sea deseado por ambas partes","Solo cuando hay testigos","Solo el contacto físico","Conductas de naturaleza sexual no deseadas por quien las recibe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('83a1a26a-e6ff-4d3d-a902-04053151cc91', 3, 'Lo determinante es que no es deseado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('efd487a4-ac5f-4cf7-ad4b-f979642ab054', 'cb9d3d82-1296-436a-aee0-a081a59a66b8', 2, 'Una retroalimentación de mejora dada con respeto:', '["Es acoso","No es acoso","Es discriminación","Está prohibida"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('efd487a4-ac5f-4cf7-ad4b-f979642ab054', 1, 'Es parte de la gestión del desempeño.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a2c6e054-f6de-4777-a85b-0e07c60b399a', 'cb9d3d82-1296-436a-aee0-a081a59a66b8', 3, 'Si observa que se burlan reiteradamente de un compañero, debe:', '["No sumarse, apoyar a la persona y reportar","Difundirlo","Ignorarlo","Reírse para no quedar mal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a2c6e054-f6de-4777-a85b-0e07c60b399a', 0, 'Todos tienen responsabilidad en el clima de respeto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dabb819d-e376-4fed-ac59-3605197443ee', 'cb9d3d82-1296-436a-aee0-a081a59a66b8', 4, 'El Convenio 190 de la OIT trata sobre:', '["Violencia y acoso en el mundo del trabajo","Vacaciones","Jornada laboral","Salario mínimo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dabb819d-e376-4fed-ac59-3605197443ee', 0, 'Fue adoptado en 2019.');
insert into public.course_modules (id, course_id, position, title, summary) values ('64b2939c-1f33-419d-adca-9e6da6741972', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 5, 'Canales de denuncia', 'Los canales de denuncia permiten informar posibles faltas éticas o legales de forma segura, con confidencialidad y, cuando se prevé, anonimato. La organización debe proteger a quien denuncia de buena fe contra represalias e investigar con objetividad.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('aeb62620-f1c0-4dca-a8ad-d196cee4c9b8', '64b2939c-1f33-419d-adca-9e6da6741972', 1, 'Reportar con seguridad', '## Qué se puede reportar

- Fraudes, sobornos o corrupción.
- Acoso, discriminación o violencia.
- Falsificación de registros.
- Conflictos de interés no declarados.
- Incumplimientos graves de seguridad, calidad o medio ambiente.
- Uso indebido de bienes o información de la empresa.
- Represalias contra quien reportó.

## Canales habituales

- Jefe directo (si no está involucrado).
- RRHH o área de cumplimiento.
- Línea ética: teléfono, correo o formulario web, a veces gestionada por un tercero independiente.
- Buzón físico.

## Garantías

| Garantía | Significado |
|---|---|
| Confidencialidad | La identidad y la información se protegen |
| Anonimato (si el canal lo permite) | Se puede reportar sin identificarse |
| No represalias | No se puede sancionar, despedir ni perjudicar a quien reporta de buena fe |
| Objetividad | La investigación es imparcial y respeta el derecho a defensa del denunciado |

**Buena fe:** quien reporta cree razonablemente que lo informado es cierto, aunque luego no se confirme. Las denuncias **falsas y malintencionadas**, en cambio, pueden ser sancionadas.

## Cómo hacer un buen reporte

- Qué ocurrió, cuándo y dónde.
- Quiénes participaron o presenciaron.
- Evidencias disponibles (documentos, mensajes), **sin** obtenerlas de forma indebida.
- No investigar por su cuenta ni difundir el caso.

## Qué ocurre después

La organización evalúa el reporte, investiga si corresponde, adopta medidas y, cuando es posible, informa a quien reportó que el caso fue atendido. Las normas internacionales de referencia sobre sistemas de gestión de denuncias (por ejemplo, ISO 37002) promueven confianza, imparcialidad y protección.

## Hablar a tiempo

La mayoría de los fraudes y abusos se descubren gracias a **reportes de personas**. Hablar a tiempo protege a las víctimas, a los compañeros y a la organización.', 'Un auxiliar contable notó que se pagaban facturas de un proveedor que no figuraba en ninguna orden de compra. Reportó la situación por la línea ética. La investigación confirmó un fraude interno. El auxiliar fue protegido durante todo el proceso y la empresa reforzó sus controles de pago.', 'Un operario observa que un supervisor retira materiales del depósito sin registrarlos y los carga en su vehículo particular. Teme represalias porque el supervisor tiene influencia en su evaluación. ¿Qué canales podría usar? ¿Qué información debería incluir? ¿Qué garantías debería ofrecerle la empresa?', 'Identifique los canales de denuncia disponibles en su empresa y anote cómo acceder a ellos. Si no existen, anote una propuesta para presentar a la dirección.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('0242aa47-7d67-47a6-a57b-08df5ea94ee3', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', '64b2939c-1f33-419d-adca-9e6da6741972', 'module', 'Evaluación: Canales de denuncia');
insert into public.questions (id, assessment_id, position, prompt, options) values ('867666a7-1729-4cd7-af2d-2462ecf99b1b', '0242aa47-7d67-47a6-a57b-08df5ea94ee3', 1, '¿Qué significa reportar de buena fe?', '["Tener pruebas absolutas","Reportar solo con testigos","Creer razonablemente que lo informado es cierto","Reportar anónimamente siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('867666a7-1729-4cd7-af2d-2462ecf99b1b', 2, 'Está protegido aunque luego no se confirme.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6551c53d-693d-4616-a28d-99569a5e7792', '0242aa47-7d67-47a6-a57b-08df5ea94ee3', 2, 'La garantía de no represalias implica:', '["Que no se puede perjudicar a quien reporta de buena fe","Que la denuncia es pública","Que no hay investigación","Que el denunciado no será investigado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6551c53d-693d-4616-a28d-99569a5e7792', 0, 'Protege a quien habla.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('00a2ea60-4f4e-4025-ad9b-b0ec4392ba8e', '0242aa47-7d67-47a6-a57b-08df5ea94ee3', 3, 'Al reportar, lo recomendable es:', '["Investigar por su cuenta y difundir el caso","Describir hechos, fechas y evidencias disponibles sin obtenerlas indebidamente","Inventar datos para reforzar la denuncia","Esperar a tener todo probado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('00a2ea60-4f4e-4025-ad9b-b0ec4392ba8e', 1, 'La investigación corresponde a la organización.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8a049df6-a981-4875-a6c4-0f2ab4ba7778', '0242aa47-7d67-47a6-a57b-08df5ea94ee3', 4, 'Una denuncia falsa y malintencionada:', '["Es obligatoria","Puede ser sancionada","Está protegida","Es buena fe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8a049df6-a981-4875-a6c4-0f2ab4ba7778', 1, 'La protección es para la buena fe.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('c0803b92-6b60-4a12-ae92-48893726a637', 'e5bdc9f3-9d65-41e1-aaea-149622e0c7f0', 'final', 'Evaluación final: Ética, valores y conducta profesional', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('32a1c141-2ce5-417e-a8ec-bb6a7e1b10d4', 'c0803b92-6b60-4a12-ae92-48893726a637', 1, '"Todos lo hacen" es:', '["Una norma","Un valor","Una racionalización frecuente antes de una mala decisión","Una justificación válida"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('32a1c141-2ce5-417e-a8ec-bb6a7e1b10d4', 2, 'Lo habitual no siempre es correcto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8b8f84bc-3657-4e90-ae6b-44142cbe8207', 'c0803b92-6b60-4a12-ae92-48893726a637', 2, 'Ante un dilema ético con dudas, conviene:', '["Preguntar en redes","No hacer nada","Consultar al jefe, cumplimiento o RRHH","Decidir solo y rápido"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8b8f84bc-3657-4e90-ae6b-44142cbe8207', 2, 'Consultar es parte del método.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a46f7c8d-c6b9-48b0-a916-92ba6202d6c5', 'c0803b92-6b60-4a12-ae92-48893726a637', 3, 'Un pago "para agilizar un trámite" a un funcionario público:', '["Siempre está permitido","Es un regalo aceptable","Muchas empresas lo prohíben y puede ser ilegal","Es una buena práctica"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a46f7c8d-c6b9-48b0-a916-92ba6202d6c5', 2, 'Puede constituir soborno según la ley.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1892a661-3e8f-4404-ad89-805764a9aa86', 'c0803b92-6b60-4a12-ae92-48893726a637', 4, 'Los registros de calidad deben ser:', '["Completados aunque no se hagan los controles","Ajustados para cumplir indicadores","Exactos y veraces","Opcionales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1892a661-3e8f-4404-ad89-805764a9aa86', 2, 'Son evidencia ante clientes y autoridades.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('31d01ed7-ba7c-4bee-a30d-1f5dfe8397d8', 'c0803b92-6b60-4a12-ae92-48893726a637', 5, 'Si un familiar suyo participa en una licitación que usted evalúa:', '["Lo declara y se abstiene de evaluar","Lo evalúa igual","Lo favorece","Lo descalifica sin decir nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('31d01ed7-ba7c-4bee-a30d-1f5dfe8397d8', 0, 'Es un conflicto de interés.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7c2f030a-cbc4-406e-af92-9ce25ac303db', 'c0803b92-6b60-4a12-ae92-48893726a637', 6, 'Rechazar un regalo con cortesía puede expresarse así:', '["\"Se lo agradezco, pero la política de la empresa no me permite aceptarlo\"","\"Mejor en efectivo\"","\"Démelo después\"","\"No me alcanza\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7c2f030a-cbc4-406e-af92-9ce25ac303db', 0, 'Cuida la relación y cumple la política.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9a381a24-04e1-411b-a055-5cf5d9c3e4e9', 'c0803b92-6b60-4a12-ae92-48893726a637', 7, 'Las burlas reiteradas que humillan a una persona son:', '["Retroalimentación","Cultura del equipo","Bromas aceptables","Una forma de acoso laboral"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9a381a24-04e1-411b-a055-5cf5d9c3e4e9', 3, 'No deben tolerarse.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6bffae7e-3021-4017-a480-72aca2277b55', 'c0803b92-6b60-4a12-ae92-48893726a637', 8, 'Un líder que recibe un reporte de acoso debe:', '["Esperar a que se repita","Canalizarlo por los procedimientos y proteger a quien denuncia","Minimizarlo","Comentarlo con el equipo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6bffae7e-3021-4017-a480-72aca2277b55', 1, 'Tiene responsabilidad especial.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5c38d068-cd48-4cf2-ad47-16d0eaf65e83', 'c0803b92-6b60-4a12-ae92-48893726a637', 9, 'La confidencialidad en los canales de denuncia significa:', '["Que la identidad y la información se protegen","Que no se investiga","Que la denuncia se publica","Que todos conocerán la denuncia"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5c38d068-cd48-4cf2-ad47-16d0eaf65e83', 0, 'Genera confianza para reportar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('df7fad90-6c29-412f-a220-903556bcea1e', 'c0803b92-6b60-4a12-ae92-48893726a637', 10, '¿Qué no debe hacer quien reporta?', '["Usar el canal oficial","Indicar testigos","Describir los hechos","Investigar por su cuenta y difundir el caso"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('df7fad90-6c29-412f-a220-903556bcea1e', 3, 'Puede perjudicar la investigación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('64689995-2433-40f8-a5f3-294d8688e53f', 'c0803b92-6b60-4a12-ae92-48893726a637', 11, 'Usar información interna para comprar acciones de un proveedor es:', '["Un conflicto de interés y uso indebido de información","Un beneficio laboral","Una buena inversión","Permitido siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('64689995-2433-40f8-a5f3-294d8688e53f', 0, 'Se usa información para beneficio propio.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d6183316-83e3-490a-ab94-c57c89a77c44', 'c0803b92-6b60-4a12-ae92-48893726a637', 12, 'La inclusión implica:', '["Tratar a todos exactamente igual sin considerar necesidades","Solo cumplir la ley","Evitar a quienes piensan distinto","Valorar la diversidad y garantizar igualdad de oportunidades"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d6183316-83e3-490a-ab94-c57c89a77c44', 3, 'Va más allá de prevenir la discriminación.');

-- IA-001 · Introducción a la inteligencia artificial en las empresas (v1.0.0)
delete from public.courses where id = 'd5e87efa-e250-4a9d-a523-c073be7d6a56';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('d5e87efa-e250-4a9d-a523-c073be7d6a56', null, 'IA-001', 'Introducción a la inteligencia artificial en las empresas', (select id from public.course_categories where code = 'IA'), 'Curso introductorio que explica, sin tecnicismos innecesarios, qué es la inteligencia artificial, cómo funcionan los modelos de lenguaje, dónde aporta valor en una empresa, cuáles son sus límites y riesgos, y qué principios guían su uso responsable.', 'Todos los funcionarios, mandos medios y directivos que usan o evaluarán herramientas de inteligencia artificial.', 'basico', 150, array['Explicar con lenguaje claro qué es la inteligencia artificial y qué es la IA generativa.','Identificar aplicaciones empresariales concretas por área.','Distinguir beneficios reales de expectativas exageradas.','Reconocer las limitaciones de los modelos, como las alucinaciones y la falta de actualización.','Describir los principales riesgos y los principios de uso responsable.']::text[], array['Ninguno.']::text[], array['Alfabetización en inteligencia artificial','Pensamiento crítico','Uso responsable de la tecnología']::text[], 70, null, false, null, '{"references":[{"title":"OECD AI Principles","publisher":"Organización para la Cooperación y el Desarrollo Económicos (OCDE)","url":"https://oecd.ai/en/ai-principles"},{"title":"Recomendación sobre la ética de la inteligencia artificial","publisher":"UNESCO","year":2021,"url":"https://www.unesco.org/es/artificial-intelligence/recommendation-ethics"},{"title":"Artificial Intelligence Risk Management Framework (AI RMF 1.0)","publisher":"National Institute of Standards and Technology (NIST, EE. UU.)","year":2023,"url":"https://www.nist.gov/itl/ai-risk-management-framework"}],"resources":[{"title":"Glosario de inteligencia artificial para no especialistas","description":"Definiciones breves de los términos más usados."},{"title":"Plantilla de evaluación de casos de uso","description":"Cinco criterios con puntaje para priorizar iniciativas."},{"title":"Modelo de política de uso de IA","description":"Estructura base para adaptar con asesoramiento legal y de seguridad."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('c24c4eb4-fcf6-42fa-a7f3-2bfa732a5907', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', 1, 'Conceptos básicos', 'La inteligencia artificial agrupa técnicas que permiten a los sistemas realizar tareas que asociamos con la inteligencia humana. La mayoría de las herramientas actuales aprenden patrones a partir de datos. La IA generativa produce textos, imágenes o código nuevos a partir de instrucciones.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('21ebf231-2090-4593-a8bb-4592cd2e610d', 'c24c4eb4-fcf6-42fa-a7f3-2bfa732a5907', 1, '¿Qué es (y qué no es) la inteligencia artificial?', '## Una definición práctica

La **inteligencia artificial (IA)** es el conjunto de técnicas que permiten a un sistema informático realizar tareas como reconocer imágenes, comprender textos, hacer predicciones o generar contenido, que antes requerían intervención humana.

## Conceptos clave

- **Algoritmo:** conjunto de pasos que sigue un programa.
- **Aprendizaje automático (machine learning):** en lugar de programar cada regla, el sistema **aprende patrones a partir de ejemplos** (datos). Por ejemplo, a partir de miles de transacciones etiquetadas como "normales" o "sospechosas", aprende a clasificar transacciones nuevas.
- **Modelo:** el resultado del aprendizaje; es lo que luego se usa para predecir o generar.
- **Datos de entrenamiento:** la información con la que se entrenó el modelo. Su calidad determina en gran parte la calidad de los resultados.

## Tipos de uso frecuentes

| Tipo | Qué hace | Ejemplo empresarial |
|---|---|---|
| Clasificación | Asigna categorías | Detectar correos no deseados |
| Predicción | Estima un valor futuro | Pronóstico de ventas o demanda |
| Recomendación | Sugiere opciones | Productos relacionados en una tienda en línea |
| Visión por computadora | Interpreta imágenes | Control de calidad visual en una línea de producción |
| Procesamiento de lenguaje | Comprende y produce texto | Clasificar reclamos, resumir documentos |
| IA generativa | Crea contenido nuevo | Borradores de correos, informes, imágenes |

## Lo que la IA no es

- **No piensa ni comprende como una persona.** Identifica y reproduce patrones.
- **No es infalible.** Puede equivocarse con total seguridad aparente.
- **No reemplaza el juicio profesional** ni la responsabilidad de quien toma decisiones.', 'Una cadena de supermercados usa un modelo de predicción para estimar la demanda diaria de productos frescos por sucursal. El jefe de compras revisa la sugerencia y la ajusta según eventos locales que el modelo desconoce, como un feriado o una feria en la zona.', null, 'Identifique tres herramientas que usa en su vida diaria o laboral que probablemente incorporan IA (por ejemplo, filtros de correo, traductores, recomendaciones) y describa qué tipo de uso aplica cada una.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('e5ddd246-2cde-4037-a8f5-3d3ec525ba48', 'c24c4eb4-fcf6-42fa-a7f3-2bfa732a5907', 2, 'Cómo funcionan los modelos de lenguaje', '## IA generativa y modelos de lenguaje

Los **modelos de lenguaje de gran tamaño** (LLM, por sus siglas en inglés) son la base de los asistentes conversacionales actuales. Fueron entrenados con enormes cantidades de texto y aprendieron a **predecir qué palabras tienen sentido a continuación** de un texto dado.

## Consecuencias prácticas de cómo funcionan

1. **Generan texto plausible, no necesariamente verdadero.** Si no "saben" algo, pueden inventar una respuesta convincente.
2. **Tienen una fecha de corte de conocimiento.** Lo ocurrido después puede desconocerse, salvo que la herramienta consulte fuentes actualizadas.
3. **Dependen de la instrucción** (el *prompt*): instrucciones claras, con contexto y formato esperado, producen mejores resultados.
4. **No tienen memoria de su empresa** salvo que se les proporcione información o estén conectados a sus sistemas de forma controlada.
5. **Las respuestas pueden variar** ante la misma pregunta.

## Herramientas disponibles

Existen asistentes de propósito general ofrecidos por distintos proveedores, funciones de IA integradas en aplicaciones de oficina, correo, CRM o ERP, y soluciones especializadas por industria. La elección debe considerar seguridad, privacidad de datos, costos y políticas de la empresa.', null, 'Un analista pidió a un asistente de IA un resumen de la normativa laboral vigente sobre vacaciones en su país y lo envió a todos los supervisores sin revisarlo. Días después se detectó que el resumen citaba un artículo inexistente. Explique, con lo visto en esta lección, por qué ocurrió y qué debió hacerse.', 'Pida a un asistente de IA autorizado por su empresa que explique un tema que usted domine bien. Evalúe la respuesta: ¿qué es correcto, qué es impreciso y qué falta?', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('123c3ad2-928b-4651-a3c2-4a0e8dceff98', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', 'c24c4eb4-fcf6-42fa-a7f3-2bfa732a5907', 'module', 'Evaluación: Conceptos básicos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ef793eb3-69f5-45e0-a1fc-279720c69880', '123c3ad2-928b-4651-a3c2-4a0e8dceff98', 1, '¿Qué es el aprendizaje automático?', '["Un antivirus","Programar cada regla manualmente","Que el sistema aprenda patrones a partir de datos","Un tipo de computadora"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ef793eb3-69f5-45e0-a1fc-279720c69880', 2, 'El modelo aprende de ejemplos en lugar de reglas escritas una por una.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('563135a3-3f30-48e6-af32-28a4888691f8', '123c3ad2-928b-4651-a3c2-4a0e8dceff98', 2, '¿Por qué un modelo de lenguaje puede dar una respuesta falsa con seguridad?', '["Porque genera texto plausible, no necesariamente verdadero","Porque está desconectado de Internet","Porque el usuario escribió mal","Porque miente intencionalmente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('563135a3-3f30-48e6-af32-28a4888691f8', 0, 'Predice texto probable; si no tiene la información, puede inventarla.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d9802f61-0406-40a1-a3be-1cbb6c1f4329', '123c3ad2-928b-4651-a3c2-4a0e8dceff98', 3, 'Pronosticar la demanda de un producto es un ejemplo de:', '["Clasificación","Generación de imágenes","Visión por computadora","Predicción"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d9802f61-0406-40a1-a3be-1cbb6c1f4329', 3, 'Estima un valor futuro a partir de datos históricos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5b6a494b-9990-4343-aa15-d22d61b36da7', '123c3ad2-928b-4651-a3c2-4a0e8dceff98', 4, '¿Qué afirmación sobre la IA es correcta?', '["No reemplaza el juicio profesional","Nunca se equivoca","Reemplaza la responsabilidad de quien decide","Comprende igual que una persona"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5b6a494b-9990-4343-aa15-d22d61b36da7', 0, 'La responsabilidad sigue siendo de las personas.');
insert into public.course_modules (id, course_id, position, title, summary) values ('71e6cb6e-913a-4919-adce-da2b00ba79bb', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', 2, 'Aplicaciones empresariales y beneficios', 'La IA aporta valor en tareas repetitivas, de gran volumen de información o de redacción y análisis. Los beneficios típicos son ahorro de tiempo, mayor consistencia y mejores decisiones, siempre que el caso de uso esté bien elegido y se mida el resultado.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('d07a65b2-22ae-460c-a779-7d8c0ddd81e9', '71e6cb6e-913a-4919-adce-da2b00ba79bb', 1, 'Dónde aporta valor, área por área', '## Aplicaciones por área

| Área | Aplicaciones frecuentes |
|---|---|
| Atención al cliente | Respuestas sugeridas, clasificación de reclamos, asistentes para preguntas frecuentes |
| Ventas y marketing | Borradores de propuestas y publicaciones, análisis de clientes, segmentación |
| Recursos humanos | Redacción de descripciones de cargo, materiales de capacitación, análisis de encuestas |
| Finanzas | Detección de anomalías, conciliaciones asistidas, resúmenes de informes |
| Operaciones y logística | Pronóstico de demanda, optimización de rutas, mantenimiento predictivo |
| Calidad | Inspección visual, análisis de causas en reclamos |
| Legal y cumplimiento | Búsqueda en contratos, resúmenes (con revisión profesional) |
| Tecnología | Asistencia en programación, documentación, análisis de registros |

## Beneficios esperables

- **Ahorro de tiempo** en tareas de borrador, resumen y búsqueda.
- **Escalabilidad:** procesar más información con el mismo equipo.
- **Consistencia** en tareas repetitivas.
- **Apoyo a decisiones** con análisis de datos.
- **Accesibilidad:** traducción, transcripción, explicación de documentos complejos.

## Cómo elegir un buen caso de uso

Un buen primer caso de uso:
1. Resuelve una **tarea frecuente** y bien definida.
2. Tiene un **resultado verificable** por una persona.
3. **No involucra** decisiones de alto impacto sobre personas sin revisión humana.
4. Usa **datos que se pueden compartir** con la herramienta según la política de la empresa.
5. Permite **medir** el antes y el después (tiempo, errores, satisfacción).', 'El área de atención al cliente de una aseguradora usa IA para clasificar los correos entrantes por tipo de trámite y sugerir un borrador de respuesta. Los agentes revisan y envían. El tiempo promedio de primera respuesta se redujo de forma significativa, y la calidad se controla con muestreos semanales.', null, 'Proponga un caso de uso de IA para su área y evalúelo con los cinco criterios de un buen caso de uso.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('3f3baf5a-1867-424b-a5b5-71cc17ac713b', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', '71e6cb6e-913a-4919-adce-da2b00ba79bb', 'module', 'Evaluación: Aplicaciones empresariales y beneficios');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b284310d-ce80-46bb-aab8-a82465252e1f', '3f3baf5a-1867-424b-a5b5-71cc17ac713b', 1, '¿Cuál es un buen primer caso de uso de IA?', '["Redactar borradores de respuestas que una persona revisa","Firmar contratos","Despedir personal automáticamente","Aprobar créditos sin revisión"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b284310d-ce80-46bb-aab8-a82465252e1f', 0, 'Es una tarea frecuente, verificable y con revisión humana.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aeee3186-ab47-49a0-aa33-bd0f57690689', '3f3baf5a-1867-424b-a5b5-71cc17ac713b', 2, '¿Por qué es importante medir el antes y el después?', '["Para justificar la compra sin evidencia","Para saber si el caso de uso realmente aporta valor","Porque lo exige la ley","No es importante"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aeee3186-ab47-49a0-aa33-bd0f57690689', 1, 'Sin medición no se sabe si hay beneficio real.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('5910cc22-9fe0-44cb-a2ed-f66b5c2f8578', '3f3baf5a-1867-424b-a5b5-71cc17ac713b', 3, 'El mantenimiento predictivo es una aplicación típica de:', '["Legal","Recursos humanos","Marketing","Operaciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('5910cc22-9fe0-44cb-a2ed-f66b5c2f8578', 3, 'Anticipa fallas de equipos a partir de datos de funcionamiento.');
insert into public.course_modules (id, course_id, position, title, summary) values ('44e8ad9a-ff3b-4af1-aece-8900ddd8224b', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', 3, 'Limitaciones y riesgos', 'La IA tiene limitaciones técnicas —alucinaciones, sesgos, desactualización, falta de contexto— y genera riesgos de confidencialidad, propiedad intelectual, seguridad, cumplimiento y reputación. Gestionarlos requiere políticas, herramientas aprobadas y validación humana.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('8f07e9bc-d0a5-4236-a022-46b1c98efce9', '44e8ad9a-ff3b-4af1-aece-8900ddd8224b', 1, 'Límites técnicos y riesgos empresariales', '## Limitaciones técnicas

- **Alucinaciones:** respuestas inventadas presentadas con seguridad (datos, citas, normas, cifras).
- **Sesgos:** los modelos pueden reproducir prejuicios presentes en los datos de entrenamiento.
- **Desactualización:** conocimiento con fecha de corte.
- **Falta de contexto:** desconoce las particularidades de su empresa, cliente o país salvo que se le informen.
- **Errores de cálculo o razonamiento** en problemas de varios pasos.
- **Variabilidad:** respuestas diferentes ante la misma consulta.

## Riesgos para la empresa

| Riesgo | Ejemplo |
|---|---|
| Confidencialidad | Pegar datos de clientes o contratos en una herramienta no aprobada |
| Calidad y exactitud | Enviar a un cliente información incorrecta generada por IA |
| Propiedad intelectual | Usar contenido generado sin verificar derechos o licencias |
| Seguridad | Instrucciones maliciosas ocultas en documentos procesados por IA; código inseguro |
| Discriminación | Uso de IA para filtrar candidatos con criterios sesgados |
| Cumplimiento | Tratamiento de datos personales sin base legal |
| Reputación | Contenido inadecuado publicado en nombre de la empresa |
| Dependencia | Pérdida de habilidades o dependencia de un único proveedor |

## Cómo se gestionan

- **Política de uso** de IA aprobada por la dirección.
- **Herramientas aprobadas** con condiciones contractuales sobre los datos.
- **Clasificación de información:** qué puede y qué no puede ingresarse.
- **Validación humana** proporcional al impacto.
- **Capacitación** y canal para consultas y reportes.', 'Una empresa de software detectó que un desarrollador había pegado fragmentos de código propietario y credenciales de prueba en un asistente público. La empresa adoptó una herramienta corporativa con condiciones de no uso de datos para entrenamiento, y publicó una guía sobre qué información no debe ingresarse.', 'Recursos humanos quiere usar IA para ordenar automáticamente 500 postulaciones y entrevistar solo a las 20 mejor puntuadas. Identifique los riesgos de esta propuesta y sugiera cómo rediseñarla para un uso responsable.', 'Averigüe si su empresa tiene una política de uso de IA y cuáles son las herramientas aprobadas. Si no existe, anote tres reglas que propondría.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('12e992cb-cac3-4a9c-a65a-b2e25df10341', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', '44e8ad9a-ff3b-4af1-aece-8900ddd8224b', 'module', 'Evaluación: Limitaciones y riesgos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4b23b035-e15c-41e1-ac42-9b9eb6acdc65', '12e992cb-cac3-4a9c-a65a-b2e25df10341', 1, '¿Qué es una alucinación en IA?', '["Un error de conexión","Una actualización del modelo","Una respuesta inventada presentada como verdadera","Una imagen generada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4b23b035-e15c-41e1-ac42-9b9eb6acdc65', 2, 'El modelo produce contenido falso con apariencia de veracidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('675fdacc-046b-442a-a930-5061206c2605', '12e992cb-cac3-4a9c-a65a-b2e25df10341', 2, '¿Cuál es un riesgo de confidencialidad?', '["Usar un traductor con un texto propio sin datos sensibles","Pegar datos de clientes en una herramienta no aprobada","Usar IA para corregir ortografía de un texto público","Leer un artículo sobre IA"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('675fdacc-046b-442a-a930-5061206c2605', 1, 'Los datos ingresados pueden quedar fuera del control de la empresa.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ddf80f17-659b-45bd-a0e9-f021ccfd827f', '12e992cb-cac3-4a9c-a65a-b2e25df10341', 3, '¿De dónde provienen los sesgos de un modelo?', '["Principalmente de los datos de entrenamiento y del diseño del sistema","De la velocidad de Internet","No existen","Del teclado"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ddf80f17-659b-45bd-a0e9-f021ccfd827f', 0, 'Si los datos reflejan prejuicios, el modelo puede reproducirlos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9c9f83dc-a03f-406d-ab9e-40853d024513', '12e992cb-cac3-4a9c-a65a-b2e25df10341', 4, '¿Qué medida ayuda a gestionar los riesgos de IA?', '["Ocultar su uso","Usar cualquier herramienta gratuita","Prohibir toda tecnología","Una política de uso con herramientas aprobadas y validación humana"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9c9f83dc-a03f-406d-ab9e-40853d024513', 3, 'Combina reglas claras, herramientas controladas y supervisión.');
insert into public.course_modules (id, course_id, position, title, summary) values ('c62eae1e-33a2-46ac-abb8-5f340832759f', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', 4, 'Uso responsable', 'Usar IA de forma responsable significa aplicarla con un propósito legítimo, proteger la información, verificar los resultados, ser transparente, evitar daños y mantener la responsabilidad humana. Los marcos internacionales de referencia coinciden en estos principios.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('0f2800c5-6616-46fc-a3b8-b981f4c39681', 'c62eae1e-33a2-46ac-abb8-5f340832759f', 1, 'Principios y buenas prácticas', '## Principios de referencia

Distintos organismos internacionales —como la OCDE y la UNESCO— y marcos de gestión de riesgos —como el del NIST— coinciden en principios como:

- **Beneficio y propósito legítimo:** usar la IA para objetivos válidos para la organización y la sociedad.
- **Equidad y no discriminación.**
- **Transparencia:** informar cuando corresponde que se usó IA.
- **Robustez y seguridad.**
- **Privacidad y protección de datos.**
- **Responsabilidad humana:** siempre hay una persona responsable del resultado.

## Diez buenas prácticas para el funcionario

1. Use solo **herramientas aprobadas** por la empresa.
2. **No ingrese** información confidencial, datos personales ni credenciales salvo autorización expresa.
3. Dé **instrucciones claras** con contexto, objetivo y formato.
4. **Verifique** datos, cifras, citas y normas en fuentes confiables.
5. **Revise** el tono y la adecuación antes de enviar o publicar.
6. **Declare** el uso de IA cuando la política o el contexto lo exijan.
7. No use IA para **decisiones de alto impacto sobre personas** sin revisión humana.
8. Respete la **propiedad intelectual**.
9. **Reporte** resultados inadecuados o incidentes.
10. Siga **aprendiendo**: las herramientas cambian rápidamente.

## La regla de la firma

> Si usted firma, envía o publica un contenido generado con ayuda de IA, **el contenido es suyo**: su exactitud y sus consecuencias son su responsabilidad.', 'Un equipo de marketing usa IA para generar ideas de publicaciones. Cada pieza pasa por revisión de un responsable que verifica datos, derechos de imágenes y coherencia con la marca antes de publicarse.', null, 'Elija una tarea que haya hecho recientemente con IA (o que haría) y revísela con las diez buenas prácticas: ¿cuáles cumplió y cuáles no?', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('657343b3-334b-4742-a30a-e7f5791ff25c', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', 'c62eae1e-33a2-46ac-abb8-5f340832759f', 'module', 'Evaluación: Uso responsable');
insert into public.questions (id, assessment_id, position, prompt, options) values ('396d315f-ab38-43f4-a7d1-05941cdcdf40', '657343b3-334b-4742-a30a-e7f5791ff25c', 1, 'Si usted envía un informe redactado con ayuda de IA, ¿quién es responsable de su contenido?', '["Nadie","Usted","El área de tecnología","El proveedor de la IA"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('396d315f-ab38-43f4-a7d1-05941cdcdf40', 1, 'Quien firma o envía asume la responsabilidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('367b2e7e-ed42-4c28-aa2b-cb00c0c27b93', '657343b3-334b-4742-a30a-e7f5791ff25c', 2, '¿Qué principio implica informar cuando se usó IA si corresponde?', '["Velocidad","Automatización","Transparencia","Rentabilidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('367b2e7e-ed42-4c28-aa2b-cb00c0c27b93', 2, 'La transparencia genera confianza y permite evaluar el contenido.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('33b9f86c-353e-4de8-a25a-9208e781584f', '657343b3-334b-4742-a30a-e7f5791ff25c', 3, '¿Qué debe verificarse siempre en una respuesta de IA?', '["Solo la ortografía","Datos, cifras, citas y normas","El color del texto","Nada si suena convincente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('33b9f86c-353e-4de8-a25a-9208e781584f', 1, 'Son los elementos más propensos a errores o invenciones.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 'd5e87efa-e250-4a9d-a523-c073be7d6a56', 'final', 'Evaluación final: Introducción a la inteligencia artificial en las empresas', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('b72cc1fa-f4ec-4bbb-a524-49137d72d918', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 1, 'Un modelo de lenguaje genera texto:', '["Consultando siempre fuentes verificadas","Prediciendo palabras plausibles según patrones aprendidos","Al azar","Copiando un único documento"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b72cc1fa-f4ec-4bbb-a524-49137d72d918', 1, 'Por eso puede ser convincente sin ser correcto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e0b27e79-8c53-43f8-af6d-97759458386f', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 2, '¿Qué significa que un modelo tenga fecha de corte?', '["Que tiene vencimiento comercial","Que solo funciona de día","Que puede desconocer hechos posteriores a su entrenamiento","Que dejó de funcionar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e0b27e79-8c53-43f8-af6d-97759458386f', 2, 'Debe verificarse información reciente en fuentes actualizadas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('50c98782-4a7d-4720-a880-aa303e803946', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 3, 'Clasificar reclamos por tipo es un ejemplo de:', '["Clasificación","Robótica","Generación de imágenes","Predicción numérica"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('50c98782-4a7d-4720-a880-aa303e803946', 0, 'Asigna categorías a textos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('52c581e1-0705-4ce5-ae3a-9c3a1b3d1b2f', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 4, '¿Cuál NO es un buen criterio para un primer caso de uso?', '["Decisión automática de alto impacto sobre personas sin revisión","Beneficio medible","Resultado verificable","Tarea frecuente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('52c581e1-0705-4ce5-ae3a-9c3a1b3d1b2f', 0, 'Las decisiones de alto impacto requieren supervisión humana.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e37c75eb-f711-4fb4-a367-d44f6ac7f2bc', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 5, 'Una respuesta de IA cita un artículo de ley. ¿Qué hace?', '["Pide a la IA que lo confirme y lo acepta","Lo publica","Lo da por válido","Lo verifica en la fuente oficial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e37c75eb-f711-4fb4-a367-d44f6ac7f2bc', 3, 'Las citas normativas son propensas a alucinaciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0db0c0da-7c2d-4779-afbb-53fd23097fc7', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 6, '¿Qué información NO debe ingresarse en herramientas no aprobadas?', '["Datos personales de clientes y contratos","Un texto público","Una receta de cocina","Una pregunta general"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0db0c0da-7c2d-4779-afbb-53fd23097fc7', 0, 'Es información confidencial o protegida.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a49b9b9b-2340-4e09-aacd-e27df7040589', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 7, 'El sesgo en IA puede causar:', '["Mayor velocidad","Mejor ortografía","Resultados discriminatorios","Menor consumo eléctrico"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a49b9b9b-2340-4e09-aacd-e27df7040589', 2, 'Por eso se evalúan los resultados en usos que afectan a personas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a38369c3-45f1-45db-ab36-2e947dae7c57', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 8, '¿Qué organismo internacional publicó principios sobre IA confiable adoptados por numerosos países?', '["La FIFA","La OPEP","La OCDE","Ninguno"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a38369c3-45f1-45db-ab36-2e947dae7c57', 2, 'Los Principios de IA de la OCDE son una referencia internacional.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b3ca04c5-7dc8-4bd5-aeea-52fa1b2c2a68', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 9, '¿Qué medida reduce el riesgo de confidencialidad?', '["Usar cualquier herramienta gratuita","Usar herramientas aprobadas con condiciones sobre los datos","Desactivar el antivirus","Compartir contraseñas con la IA"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b3ca04c5-7dc8-4bd5-aeea-52fa1b2c2a68', 1, 'Las herramientas corporativas establecen cómo se tratan los datos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('20d593de-f453-408f-a330-77e2b44c2388', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 10, '¿La IA comprende los textos como una persona?', '["No, identifica y reproduce patrones","Sí, exactamente igual","Solo con imágenes","Solo en español"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('20d593de-f453-408f-a330-77e2b44c2388', 0, 'Su funcionamiento se basa en patrones estadísticos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d0994fef-2598-477c-a6c1-4af73ba5f0c6', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 11, '¿Cuál es un beneficio realista de la IA generativa?', '["Garantizar ventas","Eliminar todos los errores","Reemplazar la responsabilidad profesional","Ahorrar tiempo en borradores y resúmenes que luego se revisan"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d0994fef-2598-477c-a6c1-4af73ba5f0c6', 3, 'Acelera tareas, pero requiere revisión.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2075a374-3bcd-4099-a441-c60b6ca97814', '2c5f6fe3-4728-4401-a7fa-1dd9aa8a0ad1', 12, 'Una política de uso de IA debería incluir:', '["La lista de proveedores de café","Herramientas aprobadas, información permitida y validación requerida","Nada, cada uno decide","Solo el logo de la empresa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2075a374-3bcd-4099-a441-c60b6ca97814', 1, 'Son los elementos básicos para un uso controlado.');

-- IA-002 · ChatGPT y herramientas de IA para el trabajo (v1.0.0)
delete from public.courses where id = '8e51840b-ab89-4185-a2fb-c1e75ff1787a';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('8e51840b-ab89-4185-a2fb-c1e75ff1787a', null, 'IA-002', 'ChatGPT y herramientas de IA para el trabajo', (select id from public.course_categories where code = 'IA'), 'Curso práctico para usar asistentes conversacionales de inteligencia artificial —como ChatGPT y otras herramientas equivalentes— en tareas laborales cotidianas: redactar, resumir, analizar información, generar ideas y verificar resultados. Las técnicas aplican a cualquier asistente aprobado por su empresa.', 'Funcionarios administrativos, comerciales, de atención al cliente, RRHH, jefaturas y cualquier persona que redacte o analice información.', 'basico', 150, array['Elaborar instrucciones claras para obtener resultados útiles de un asistente de IA.','Redactar y mejorar documentos laborales con apoyo de IA manteniendo el control del contenido.','Usar la IA para resumir, comparar y extraer información de textos.','Generar y evaluar ideas y alternativas con apoyo de IA.','Verificar los resultados antes de usarlos y respetar las políticas de la empresa.']::text[], array['IA-001 Introducción a la inteligencia artificial en las empresas.','Recomendado: IA-004 Inteligencia artificial responsable y confidencialidad.']::text[], array['Uso productivo de herramientas de IA','Comunicación escrita','Pensamiento crítico y verificación']::text[], 70, null, false, 'ChatGPT es una marca de su respectivo titular. Este curso no está afiliado ni respaldado por ningún proveedor; las técnicas son aplicables a cualquier asistente de IA aprobado por su organización. Las funciones y nombres de los productos cambian con frecuencia.', '{"references":[{"title":"Prompt engineering overview (documentación pública)","publisher":"Anthropic","url":"https://docs.anthropic.com/"},{"title":"Prompt engineering guide (documentación pública)","publisher":"OpenAI","url":"https://platform.openai.com/docs/"},{"title":"Artificial Intelligence Risk Management Framework (AI RMF 1.0)","publisher":"National Institute of Standards and Technology (NIST, EE. UU.)","year":2023,"url":"https://www.nist.gov/itl/ai-risk-management-framework"}],"resources":[{"title":"Plantilla de instrucción en seis elementos","description":"Formato para completar rol, contexto, tarea, formato, tono y restricciones."},{"title":"Biblioteca inicial de 20 instrucciones por área","description":"Ejemplos para atención al cliente, ventas, RRHH, administración y calidad."},{"title":"Lista de verificación de 7 puntos","description":"Para revisar cualquier resultado antes de usarlo."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('2f945bdb-e49b-4d30-a72e-d6d5d6ec0ff3', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', 1, 'Elaboración de instrucciones', 'La calidad de la respuesta depende de la calidad de la instrucción. Una buena instrucción indica el rol, el contexto, la tarea, el formato, el tono y las restricciones. La conversación se refina en varias vueltas en lugar de esperar un resultado perfecto al primer intento.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('23d81966-0291-4efa-aed3-b4eebc8311d5', '2f945bdb-e49b-4d30-a72e-d6d5d6ec0ff3', 1, 'Anatomía de una buena instrucción', '## Los asistentes no leen la mente

Un asistente de IA no conoce su empresa, su cliente ni su intención. Cuanto más claro sea, mejor será el resultado.

## Seis elementos de una buena instrucción

| Elemento | Pregunta que responde | Ejemplo |
|---|---|---|
| **Rol** | ¿Desde qué perspectiva debe responder? | "Actúa como asistente de atención al cliente de una distribuidora" |
| **Contexto** | ¿Qué situación debe conocer? | "Un cliente reclama un retraso de 3 días en una entrega" |
| **Tarea** | ¿Qué debe hacer exactamente? | "Redacta una respuesta" |
| **Formato** | ¿Cómo debe presentarse? | "Correo de máximo 120 palabras, con asunto" |
| **Tono** | ¿Con qué estilo? | "Formal, empático, sin prometer fechas que no podemos garantizar" |
| **Restricciones** | ¿Qué debe evitar o cumplir? | "No ofrecer descuentos; incluir el canal de seguimiento" |

**Instrucción débil:** "Escribe un correo para un cliente enojado".

**Instrucción sólida:** "Actúa como asistente de atención al cliente de una distribuidora de materiales eléctricos. Un cliente reclama que su pedido llegó con 3 días de retraso y que eso detuvo una obra. Redacta un correo de respuesta formal y empático, de máximo 120 palabras, con asunto. Reconoce el problema, explica que estamos revisando la causa con logística y ofrece el contacto directo de su ejecutivo. No ofrezcas descuentos ni prometas fechas".

## Iterar

La primera respuesta es un **borrador**. Mejórela con pedidos concretos:
- "Hazlo más breve."
- "Usa un tono menos técnico."
- "Agrega una lista de los próximos pasos."
- "Dame tres versiones distintas del asunto."

## Proporcionar ejemplos

Si tiene un modelo del estilo deseado, compártalo (sin datos confidenciales): "Usa un estilo similar a este ejemplo: …".', 'Una analista de compras pedía "un correo para un proveedor" y obtenía textos genéricos. Al incluir contexto (pedido atrasado, relación de cinco años, necesidad de una fecha firme) y formato (máximo 100 palabras, tres puntos concretos), los borradores pasaron a necesitar solo ajustes menores.', null, 'Tome una tarea de redacción que haya hecho esta semana y escriba la instrucción completa con los seis elementos. Pruébela en la herramienta aprobada por su empresa, sin incluir datos confidenciales.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('c0270910-cbbd-4b52-ae69-072b83106a5a', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', '2f945bdb-e49b-4d30-a72e-d6d5d6ec0ff3', 'module', 'Evaluación: Elaboración de instrucciones');
insert into public.questions (id, assessment_id, position, prompt, options) values ('43a2127a-dc1f-46b4-a09e-29a7d2d0312b', 'c0270910-cbbd-4b52-ae69-072b83106a5a', 1, '¿Cuál de estos elementos ayuda a definir cómo debe presentarse la respuesta?', '["Tono","Rol","Contexto","Formato"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('43a2127a-dc1f-46b4-a09e-29a7d2d0312b', 3, 'El formato indica extensión, estructura y presentación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('75b59db2-1712-4c75-a19f-654aea903b5c', 'c0270910-cbbd-4b52-ae69-072b83106a5a', 2, 'La primera respuesta de un asistente debe considerarse:', '["Definitiva","Inútil","Un borrador para refinar","Oficial"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('75b59db2-1712-4c75-a19f-654aea903b5c', 2, 'Se mejora iterando con pedidos concretos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('927474ba-1bad-41d7-af5d-fe4b5ecdc2ce', 'c0270910-cbbd-4b52-ae69-072b83106a5a', 3, '¿Qué instrucción es más efectiva?', '["\"Escribe algo útil\"","\"Hazlo bien\"","\"Redacta un resumen ejecutivo de una página sobre las ventas del trimestre para la gerencia, con tres conclusiones y tono formal\"","\"Escribe un informe\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('927474ba-1bad-41d7-af5d-fe4b5ecdc2ce', 2, 'Incluye tarea, destinatario, formato y tono.');
insert into public.course_modules (id, course_id, position, title, summary) values ('cf0809ca-4115-45ef-a4e6-b21eb7dbf167', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', 2, 'Redacción de documentos', 'La IA acelera la redacción de correos, informes, procedimientos y comunicaciones: crea borradores, mejora la claridad, adapta el tono y corrige. Usted aporta los datos correctos, revisa el contenido y asume la responsabilidad del texto final.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('1e3c0506-a266-4ac8-af72-a43da8d22862', 'cf0809ca-4115-45ef-a4e6-b21eb7dbf167', 1, 'Del borrador al documento final', '## Usos frecuentes

- **Borradores:** correos, comunicados, minutas, propuestas, descripciones de cargo.
- **Mejora de textos propios:** claridad, concisión, ortografía, tono.
- **Adaptación:** convertir un texto técnico en uno para clientes, o un informe largo en un resumen ejecutivo.
- **Estructura:** proponer índices para procedimientos, manuales o presentaciones.
- **Traducción** de textos no confidenciales, con revisión.

## Técnica: usted aporta la sustancia, la IA la forma

1. Escriba **los puntos clave** (hechos, cifras, decisiones) con sus palabras.
2. Pida a la IA que los **organice y redacte** con el formato y tono indicados.
3. **Revise**: ¿están todos los puntos? ¿agregó algo que usted no dijo? ¿el tono es adecuado?
4. **Ajuste** y finalice usted.

Ejemplo de instrucción: *"Con estos puntos, redacta una minuta de reunión con secciones Asistentes, Temas tratados, Acuerdos y Próximos pasos (con responsable y fecha): [puntos]"*.

## Mejorar un texto propio

*"Revisa este texto: corrige ortografía y gramática, hazlo más claro y breve, mantén el significado y el tono formal. Señala los cambios importantes que hiciste."*

## Riesgos al redactar con IA

- **Contenido agregado** que usted no aportó (datos, compromisos, fechas).
- **Tono inadecuado** o excesivamente genérico.
- **Errores en nombres** de personas, productos o cifras.
- **Textos similares** entre sí si todos usan la misma instrucción: personalice.
- Información **confidencial** incluida en la instrucción en herramientas no aprobadas.', 'El área de calidad de una planta debía actualizar 20 procedimientos. Un técnico escribía los pasos reales en forma de lista y la IA los convertía al formato estándar de la empresa (objetivo, alcance, responsables, pasos, registros). Cada procedimiento era revisado por el responsable del proceso antes de aprobarse.', 'Un supervisor pidió a una IA un comunicado anunciando un cambio de turno. El texto final, enviado sin revisar, decía que el cambio "incluye un incremento salarial por adaptación", algo que nunca se había decidido. ¿Qué falló en el proceso? ¿Cómo debió trabajar?', 'Escriba los puntos clave de una comunicación real de su área y use la técnica de cuatro pasos para obtener el documento final. Compare el tiempo con su método habitual.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('a51bb771-3b79-4646-a491-6e3808c8d30a', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', 'cf0809ca-4115-45ef-a4e6-b21eb7dbf167', 'module', 'Evaluación: Redacción de documentos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('76ce59d8-3e33-4076-a861-c7b54dddb388', 'a51bb771-3b79-4646-a491-6e3808c8d30a', 1, 'En la técnica recomendada, ¿quién aporta los hechos y cifras?', '["La IA","Nadie","Un proveedor","Usted"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('76ce59d8-3e33-4076-a861-c7b54dddb388', 3, 'La IA organiza y redacta; usted aporta la sustancia correcta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4d57f834-b437-4238-a060-24ad4175cded', 'a51bb771-3b79-4646-a491-6e3808c8d30a', 2, '¿Qué riesgo es típico al redactar con IA?', '["Que no use palabras","Que agregue contenido o compromisos que usted no aportó","Que solo escriba en inglés","Que el texto sea demasiado preciso"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4d57f834-b437-4238-a060-24ad4175cded', 1, 'Por eso se revisa que no haya información agregada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c4a6f209-c6ca-4e3c-a537-02b2b7fa3031', 'a51bb771-3b79-4646-a491-6e3808c8d30a', 3, '¿Qué conviene pedir al mejorar un texto propio?', '["Que señale los cambios importantes realizados","Que cambie el significado","Que agregue datos inventados","Que lo haga más largo siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c4a6f209-c6ca-4e3c-a537-02b2b7fa3031', 0, 'Facilita la revisión y mantiene el control.');
insert into public.course_modules (id, course_id, position, title, summary) values ('71ed51e2-ca72-40b3-a5f3-5aff54e80e26', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', 3, 'Análisis de información y generación de ideas', 'Los asistentes ayudan a resumir documentos, extraer datos, comparar alternativas, clasificar comentarios y generar ideas. Funcionan mejor cuando se les proporciona el material, se pide que se basen solo en él y se solicita una estructura clara para revisar el resultado.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('113137a0-5453-4366-a637-eabb8aad021e', '71ed51e2-ca72-40b3-a5f3-5aff54e80e26', 1, 'Resumir, extraer y comparar', '## Resúmenes útiles

En lugar de "resume esto", indique **para quién y para qué**:
- *"Resume este informe en 5 puntos para la gerencia, destacando riesgos y decisiones pendientes."*
- *"Extrae de este contrato (no confidencial o en herramienta aprobada) las fechas, plazos y penalidades en una tabla."*

## Extraer y clasificar

- Clasificar comentarios de una encuesta por tema y sentimiento.
- Extraer datos de textos a una tabla (fechas, montos, responsables).
- Identificar preguntas frecuentes en un conjunto de consultas de clientes.

**Consejo:** pida que **cite el fragmento** del que obtuvo cada dato para verificar rápido.

## Comparar alternativas

*"Compara estas tres propuestas de proveedores en una tabla con: precio, plazo de entrega, garantía, condiciones de pago y riesgos. Luego indica qué información falta para decidir."*

## Trabajar con datos

Algunas herramientas pueden analizar planillas. Úselas con cuidado:
- Verifique cálculos importantes en la planilla original.
- No suba bases con datos personales o confidenciales a herramientas no aprobadas.
- Pida que explique **cómo** calculó cada resultado.

## Límites

- Si el documento es muy extenso, la herramienta puede **omitir partes**.
- Puede **interpretar mal** tablas complejas o documentos escaneados.
- El resumen refleja lo que el modelo consideró importante: **revise el original** cuando la decisión sea relevante.', 'Un jefe de atención al cliente exportó 400 comentarios anónimos de una encuesta de satisfacción y pidió a la herramienta corporativa clasificarlos por tema. Identificó que el 30% se refería a demoras en la línea telefónica, lo que confirmó revisando una muestra de 40 comentarios.', null, 'Tome un documento público o interno no confidencial de su área y pida un resumen orientado a un destinatario específico. Compare con el original y anote qué omitió o interpretó mal.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('796febd8-156b-4564-aca9-d7f5ceefc71d', '71ed51e2-ca72-40b3-a5f3-5aff54e80e26', 2, 'Generar ideas', '## La IA como compañera de lluvia de ideas

Es útil para **ampliar opciones** y superar el bloqueo inicial:
- Nombres para un programa interno.
- Ideas para mejorar un proceso.
- Preguntas para una entrevista o encuesta.
- Objeciones posibles de un cliente y cómo responderlas.
- Riesgos de un proyecto que quizás no consideró.

## Técnicas

- **Cantidad primero:** *"Dame 15 ideas distintas para…"*; luego filtre.
- **Restricciones creativas:** *"…con presupuesto menor a USD 500"*, *"…aplicables en una semana"*.
- **Perspectivas:** *"¿Cómo lo vería un cliente nuevo? ¿Y un operario de planta?"*
- **Abogado del diablo:** *"¿Qué podría salir mal con esta propuesta?"*

## Evaluar las ideas

Las ideas generadas pueden ser **genéricas, poco realistas o ya conocidas**. Evalúelas con criterios propios: impacto, costo, factibilidad, alineación con la estrategia. **La decisión es del equipo.**', null, 'Un equipo de RRHH pidió a una IA ideas para reducir la rotación en el área de depósito y recibió 20 propuestas. El jefe quiere implementar las cinco primeras de la lista directamente. ¿Qué pasos faltan antes de decidir? ¿Qué información propia de la empresa debería considerarse?', 'Use la técnica de "abogado del diablo" con una propuesta real de su área y anote los riesgos que la IA identificó y que usted no había considerado.', 15);
insert into public.assessments (id, course_id, module_id, kind, title) values ('4f8b93cb-5a28-4acd-aed4-962e46742244', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', '71ed51e2-ca72-40b3-a5f3-5aff54e80e26', 'module', 'Evaluación: Análisis de información y generación de ideas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('229b1fa4-3b6b-4a1c-aa35-5cf504e0a067', '4f8b93cb-5a28-4acd-aed4-962e46742244', 1, '¿Qué mejora un pedido de resumen?', '["Pedirlo en mayúsculas","Pedirlo sin indicaciones","Indicar para quién y para qué es el resumen","Pedirlo varias veces igual"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('229b1fa4-3b6b-4a1c-aa35-5cf504e0a067', 2, 'Orienta qué información destacar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('43e680ac-cb45-4aa4-aeeb-61bd627f4596', '4f8b93cb-5a28-4acd-aed4-962e46742244', 2, '¿Por qué pedir que cite el fragmento de origen de cada dato?', '["No sirve","Porque es obligatorio","Para alargar la respuesta","Para verificar rápidamente los datos extraídos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('43e680ac-cb45-4aa4-aeeb-61bd627f4596', 3, 'Facilita la verificación con el original.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6b056c23-d5a9-4f41-a2c3-3ca4bc966ef0', '4f8b93cb-5a28-4acd-aed4-962e46742244', 3, '¿Qué hacer con las ideas generadas por IA?', '["Implementarlas todas","Publicarlas","Descartarlas siempre","Evaluarlas con criterios propios antes de decidir"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6b056c23-d5a9-4f41-a2c3-3ca4bc966ef0', 3, 'Pueden ser genéricas o poco realistas para su contexto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a47ed88c-240c-45e5-a8e0-38c7c81aa71c', '4f8b93cb-5a28-4acd-aed4-962e46742244', 4, 'En documentos muy extensos, un resumen de IA puede:', '["Omitir partes relevantes","Agregar páginas","Cambiar el archivo original","Ser siempre perfecto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a47ed88c-240c-45e5-a8e0-38c7c81aa71c', 0, 'Por eso se revisa el original en decisiones relevantes.');
insert into public.course_modules (id, course_id, position, title, summary) values ('ded52db8-0372-44e1-ac96-0ec73c76fe78', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', 4, 'Verificación de resultados y uso responsable', 'Todo resultado de IA se revisa antes de usarse: exactitud de datos, ausencia de información inventada, adecuación al contexto, tono y cumplimiento de políticas. La regla es simple: si usted lo envía o lo firma, usted responde por su contenido.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('b34f8a4b-e9b5-458a-a427-058055d9deaf', 'ded52db8-0372-44e1-ac96-0ec73c76fe78', 1, 'Lista de verificación antes de usar un resultado', '## Lista de verificación de 7 puntos

1. **Exactitud:** ¿los datos, cifras, nombres y fechas son correctos? ¿Los verifiqué en la fuente?
2. **Nada inventado:** ¿hay afirmaciones, citas, normas o compromisos que yo no aporté?
3. **Completitud:** ¿están todos los puntos importantes?
4. **Contexto:** ¿es aplicable a mi empresa, mi país y mi cliente?
5. **Tono y estilo:** ¿corresponde al destinatario y a la imagen de la empresa?
6. **Confidencialidad:** ¿usé una herramienta aprobada y no expuse información indebida?
7. **Transparencia:** ¿corresponde informar que usé IA según la política o el contexto?

## Señales de alerta en una respuesta

- Cifras demasiado redondas o precisas sin fuente.
- Referencias a leyes, estudios o casos que usted no conoce.
- Generalidades que podrían aplicarse a cualquier empresa.
- Afirmaciones absolutas ("siempre", "nunca", "garantiza").

## Buenas prácticas de uso continuo

- Guarde **instrucciones que funcionan** para reutilizarlas (sin datos sensibles) y compártalas con su equipo.
- Mida el **tiempo ahorrado** y los errores detectados.
- Comparta aprendizajes y casos de uso con su jefatura.
- Mantenga actualizados sus conocimientos: las herramientas cambian rápido.', 'Un equipo comercial creó una biblioteca de instrucciones probadas para propuestas, seguimiento de clientes y respuestas a objeciones. Cada instrucción incluye una nota de qué verificar antes de enviar. Los nuevos vendedores las usan desde el primer día.', 'Un analista entrega a la gerencia un informe de mercado preparado con IA que menciona que "el sector creció 18,7% el último año según el ente regulador". Nadie verificó el dato y la gerencia lo usa en una presentación a inversores. Aplique la lista de verificación e indique qué debió hacerse.', 'Cree una biblioteca personal con tres instrucciones que le resulten útiles en su trabajo, cada una con una nota de qué verificar antes de usar el resultado.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('3113aa30-2410-434c-a752-ac7a1678963a', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', 'ded52db8-0372-44e1-ac96-0ec73c76fe78', 'module', 'Evaluación: Verificación de resultados y uso responsable');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d06d37c6-6850-4357-ab4c-b71e1b67b8ae', '3113aa30-2410-434c-a752-ac7a1678963a', 1, '¿Qué señal indica que una respuesta requiere verificación especial?', '["Que cite normas o estudios que usted no conoce","Que tenga viñetas","Que esté en español","Que sea breve"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d06d37c6-6850-4357-ab4c-b71e1b67b8ae', 0, 'Las referencias pueden ser inventadas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('096ea3fe-2887-4bcd-a06b-5b846db6fdb9', '3113aa30-2410-434c-a752-ac7a1678963a', 2, 'Si envía un correo redactado con IA, ¿quién responde por su contenido?', '["Usted","El proveedor de la herramienta","La herramienta","El destinatario"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('096ea3fe-2887-4bcd-a06b-5b846db6fdb9', 0, 'Quien envía o firma es responsable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('aa512832-0bb0-46a3-a325-9ede7f95b6d5', '3113aa30-2410-434c-a752-ac7a1678963a', 3, '¿Qué práctica ayuda a aprovechar mejor la IA en un equipo?', '["Usar cuentas personales","Crear una biblioteca de instrucciones probadas sin datos sensibles","No medir resultados","No compartir aprendizajes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('aa512832-0bb0-46a3-a325-9ede7f95b6d5', 1, 'Permite reutilizar lo que funciona.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('ada91b28-36cd-4a18-a8b1-57f9ba7b894e', '8e51840b-ab89-4185-a2fb-c1e75ff1787a', 'final', 'Evaluación final: ChatGPT y herramientas de IA para el trabajo', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('a6c4ae6d-886e-47f2-af91-47b3186c1079', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 1, '¿Qué elementos componen una buena instrucción?', '["Solo el tono","Solo la tarea","Rol, contexto, tarea, formato, tono y restricciones","Solo palabras clave"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a6c4ae6d-886e-47f2-af91-47b3186c1079', 2, 'Juntos orientan al asistente hacia el resultado esperado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('29da4187-a466-404c-a2a3-6e4412508f8d', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 2, 'La respuesta no es lo que esperaba. ¿Qué hace?', '["Refina la instrucción con pedidos concretos","Repite la misma instrucción sin cambios","Abandona la herramienta","La usa igual"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('29da4187-a466-404c-a2a3-6e4412508f8d', 0, 'La iteración mejora los resultados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('133c9dd2-19b3-484f-a9e1-333987170733', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 3, '¿Qué técnica reduce el riesgo de que la IA invente contenido en un documento?', '["No revisar","Pedir textos más largos","Aportar usted los hechos y pedir que solo los organice y redacte","Pedirle que invente libremente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('133c9dd2-19b3-484f-a9e1-333987170733', 2, 'Usted controla la sustancia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e42d2842-98a7-419b-ac51-b607c9f980a1', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 4, 'Para analizar comentarios de clientes con IA, conviene:', '["Subir la base con nombres y teléfonos a cualquier herramienta","Usar datos anonimizados en una herramienta aprobada y verificar con una muestra","Publicar los resultados sin revisión","No verificar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e42d2842-98a7-419b-ac51-b607c9f980a1', 1, 'Protege los datos y valida el resultado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('64254b19-00e9-4f0d-aa00-f35d134ebc35', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 5, '¿Qué es la técnica del abogado del diablo?', '["Contratar un abogado","Pedir que identifique qué podría salir mal en una propuesta","Pedir textos ofensivos","Eliminar riesgos automáticamente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('64254b19-00e9-4f0d-aa00-f35d134ebc35', 1, 'Ayuda a detectar riesgos no considerados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f5b047aa-f32c-4af9-a6e9-23b19027f6ec', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 6, '¿Qué hacer con cálculos importantes hechos por una herramienta de IA?', '["Verificarlos en la planilla o fuente original","Redondearlos","Aceptarlos","Ignorarlos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f5b047aa-f32c-4af9-a6e9-23b19027f6ec', 0, 'Pueden contener errores.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d81f9c31-a755-4262-ae9a-f23330a0385b', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 7, 'Un resumen de IA destinado a la gerencia debe:', '["Tener más de diez páginas","Revisarse contra el original si la decisión es relevante","Incluir datos inventados para completar","Enviarse sin leer el original"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d81f9c31-a755-4262-ae9a-f23330a0385b', 1, 'El resumen puede omitir o interpretar mal información.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7e7b1c01-39bb-4991-a87e-408e223244c1', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 8, '¿Qué afirmación sobre las marcas de herramientas de IA es correcta en este curso?', '["Las técnicas aplican a cualquier asistente aprobado por la organización","El curso está respaldado por un proveedor","Las marcas pertenecen a la empresa del alumno","Solo funciona con una herramienta"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7e7b1c01-39bb-4991-a87e-408e223244c1', 0, 'El enfoque es independiente del proveedor.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('04a52893-7579-42a8-aaac-ed74aba3a054', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 9, '¿Cuál de estas afirmaciones en una respuesta de IA debe generar alerta?', '["\"Faltan datos para concluir\"","\"Esta medida garantiza el 100% de éxito\"","\"Le sugiero revisar con el área legal\"","\"Estos son tres borradores posibles\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('04a52893-7579-42a8-aaac-ed74aba3a054', 1, 'Las afirmaciones absolutas suelen ser exageradas o falsas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d5161ca0-1b62-481c-ab73-9df54625f166', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 10, '¿Para qué sirve proporcionar un ejemplo de estilo en la instrucción?', '["Para que el resultado se ajuste al estilo deseado","Para que copie datos confidenciales","Para alargar la instrucción","No sirve"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d5161ca0-1b62-481c-ab73-9df54625f166', 0, 'Los ejemplos orientan el formato y el tono.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a24059ac-fcff-45c7-a591-73fd345d7875', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 11, '¿Qué punto de la lista de verificación se refiere a no exponer información indebida?', '["Confidencialidad","Completitud","Formato","Tono"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a24059ac-fcff-45c7-a591-73fd345d7875', 0, 'Verifica que se usó una herramienta aprobada y datos permitidos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c64b0ce0-9444-4713-a165-7092f0cb0d6e', 'ada91b28-36cd-4a18-a8b1-57f9ba7b894e', 12, '¿Cuál es un buen uso de IA para RRHH?', '["Proponer un borrador de descripción de cargo que luego se revisa","Evaluar personas sin criterios","Publicar datos de postulantes","Decidir despidos automáticamente"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c64b0ce0-9444-4713-a165-7092f0cb0d6e', 0, 'Es una tarea de redacción con revisión humana.');

-- IA-003 · Ingeniería de prompts para funcionarios (v1.0.0)
delete from public.courses where id = '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', null, 'IA-003', 'Ingeniería de prompts para funcionarios', (select id from public.course_categories where code = 'IA'), 'Curso de nivel intermedio para diseñar instrucciones (prompts) de forma sistemática: cómo dar contexto, definir objetivos, fijar restricciones, pedir formatos de salida útiles, usar ejemplos y evaluar la calidad de las respuestas. Incluye plantillas reutilizables por área.', 'Funcionarios que ya usan asistentes de IA y desean obtener resultados más precisos, consistentes y reutilizables.', 'intermedio', 160, array['Estructurar el contexto que un asistente necesita para resolver una tarea laboral.','Formular objetivos y criterios de éxito verificables.','Aplicar restricciones de contenido, extensión, tono y seguridad.','Solicitar formatos de salida estructurados (tablas, listas, plantillas, JSON simple).','Usar ejemplos y descomposición de tareas para mejorar la calidad.','Evaluar respuestas con una rúbrica y mejorar las instrucciones de forma iterativa.']::text[], array['IA-002 ChatGPT y herramientas de IA para el trabajo, o experiencia equivalente.','IA-004 Inteligencia artificial responsable y confidencialidad.']::text[], array['Diseño de instrucciones para IA','Pensamiento estructurado','Evaluación de calidad']::text[], 75, null, false, null, '{"references":[{"title":"Prompt engineering overview (documentación pública)","publisher":"Anthropic","url":"https://docs.anthropic.com/"},{"title":"Prompt engineering guide (documentación pública)","publisher":"OpenAI","url":"https://platform.openai.com/docs/"},{"title":"OWASP Top 10 for Large Language Model Applications","publisher":"OWASP Foundation","url":"https://owasp.org/www-project-top-10-for-large-language-model-applications/"}],"resources":[{"title":"Plantilla maestra de instrucción","description":"Bloques de contexto, objetivo, restricciones, formato y ejemplos."},{"title":"Rúbrica de evaluación de respuestas (6 criterios)","description":"Formato para puntuar y comparar instrucciones."},{"title":"Plantilla de biblioteca de instrucciones del equipo","description":"Registro de instrucciones probadas, variables y verificaciones."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('b8f07417-2da5-4e05-a7a9-b824b49516dd', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', 1, 'Contexto', 'El contexto es la información que el asistente necesita y no tiene: quién es el destinatario, cuál es la situación, qué antecedentes existen y qué material de referencia debe usar. Un contexto suficiente, delimitado y libre de datos innecesarios es la base de una buena respuesta.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('f639301c-e3f3-4000-a0b5-d54d4573c50f', 'b8f07417-2da5-4e05-a7a9-b824b49516dd', 1, 'Dar el contexto justo', '## ¿Qué es el contexto?

Todo lo que el asistente **no puede adivinar**: la situación, el público, los antecedentes, las reglas de su empresa y el material con el que debe trabajar.

## Componentes del contexto

| Componente | Ejemplo |
|---|---|
| Situación | "Somos una empresa de logística con 3 depósitos; implementaremos un nuevo sistema de inventario" |
| Destinatario | "Operarios de depósito con poca experiencia en sistemas" |
| Antecedentes | "En la implementación anterior hubo resistencia por falta de capacitación" |
| Reglas | "Usamos español neutro, tratamiento de usted, sin tecnicismos" |
| Material de referencia | El procedimiento vigente, una política, un informe (si está permitido compartirlo) |

## Delimitar el material de referencia

Cuando pegue textos, sepárelos claramente de la instrucción:

```
Usa SOLO la información del procedimiento entre las etiquetas <procedimiento>.
Si algo no está en el procedimiento, responde "No figura en el procedimiento".
<procedimiento>
...texto...
</procedimiento>
```

Esto ayuda a que el modelo distinga **instrucciones** de **datos** y reduce invenciones.

## Ni más ni menos

- **Poco contexto** → respuestas genéricas.
- **Contexto excesivo o irrelevante** → el asistente se distrae o mezcla temas.
- **Datos confidenciales innecesarios** → riesgo sin beneficio. Anonimice.

## Rol

Asignar un rol ("actúa como instructor de seguridad industrial") orienta vocabulario y enfoque, pero **no reemplaza** el contexto concreto ni otorga conocimientos que el modelo no tiene.', 'Un instructor pidió "un cuestionario sobre el procedimiento de bloqueo de energía" y obtuvo preguntas genéricas, algunas incorrectas para su planta. Al pegar el procedimiento interno entre etiquetas e indicar "basa las preguntas solo en este texto", todas las preguntas correspondieron a los pasos reales.', null, 'Elija una tarea recurrente de su puesto y escriba el bloque de contexto con los cinco componentes. Revise que no incluya datos confidenciales innecesarios.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('ed0ea93d-bf86-4e66-a971-a872284b2c40', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', 'b8f07417-2da5-4e05-a7a9-b824b49516dd', 'module', 'Evaluación: Contexto');
insert into public.questions (id, assessment_id, position, prompt, options) values ('10c15c2c-74de-4be7-ab03-d43592e11147', 'ed0ea93d-bf86-4e66-a971-a872284b2c40', 1, '¿Para qué delimitar el material de referencia con etiquetas?', '["Por estética","Para que el texto sea más largo","Para separar datos de instrucciones y reducir invenciones","No sirve"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('10c15c2c-74de-4be7-ab03-d43592e11147', 2, 'Ayuda al modelo a trabajar solo con la información provista.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fec1ad4b-6358-4364-aa3b-f23d5dc40d03', 'ed0ea93d-bf86-4e66-a971-a872284b2c40', 2, '¿Qué ocurre con poco contexto?', '["Respuestas más precisas","Respuestas genéricas","No hay respuesta","Respuestas en otro idioma"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fec1ad4b-6358-4364-aa3b-f23d5dc40d03', 1, 'El modelo completa con suposiciones generales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c9f6c304-7115-41e3-a257-9270ca3795bd', 'ed0ea93d-bf86-4e66-a971-a872284b2c40', 3, 'Asignar un rol al asistente:', '["Le otorga conocimientos que no tiene","Es obligatorio","Elimina errores","Orienta el enfoque pero no reemplaza el contexto concreto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c9f6c304-7115-41e3-a257-9270ca3795bd', 3, 'El rol ayuda, pero la información concreta es indispensable.');
insert into public.course_modules (id, course_id, position, title, summary) values ('324445ee-478b-4d97-a952-4eec72cb1024', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', 2, 'Objetivos y restricciones', 'Un objetivo claro describe el resultado esperado y cómo se reconocerá que es bueno. Las restricciones delimitan lo que debe y no debe hacerse: extensión, tono, contenido prohibido, supuestos permitidos y tratamiento de la incertidumbre.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('72c3d1c9-c79d-4509-aabb-50ab791f8870', '324445ee-478b-4d97-a952-4eec72cb1024', 1, 'Definir el resultado y sus límites', '## Objetivo con criterios de éxito

Un objetivo débil describe una actividad; uno fuerte describe un **resultado verificable**.

- ❌ "Ayúdame con la capacitación del nuevo sistema."
- ✅ "Necesito un guion de capacitación de 20 minutos para operarios, que al final les permita registrar un ingreso de mercadería sin ayuda. Debe incluir 3 ejercicios prácticos y 5 preguntas de control."

**Criterios de éxito** útiles: destinatario, extensión o duración, cantidad de elementos, nivel de detalle, qué debe poder hacer el lector después.

## Tipos de restricciones

| Tipo | Ejemplo |
|---|---|
| Extensión | "Máximo 150 palabras", "una página" |
| Tono y registro | "Formal, trato de usted, sin jerga" |
| Contenido | "No mencionar precios", "no prometer plazos" |
| Fuentes | "Usa solo el documento provisto" |
| Incertidumbre | "Si falta información, indícalo en lugar de suponer" |
| Supuestos | "Asume que el lector no conoce el sistema anterior" |
| Seguridad | "No incluyas datos personales en los ejemplos" |

## Restricciones positivas

Es más eficaz decir **qué hacer** que solo qué no hacer:
- En lugar de "no uses tecnicismos", diga "usa palabras que entienda alguien sin formación técnica; si un término técnico es indispensable, explícalo entre paréntesis".

## Prioridades

Si hay requisitos que podrían entrar en conflicto, indique cuál prevalece: *"Prioriza la claridad sobre la brevedad"*.', 'Un área legal pedía resúmenes de contratos y recibía textos que a veces interpretaban cláusulas. Agregaron la restricción: "No interpretes ni opines; transcribe literalmente las cláusulas relevantes y señala con [REVISAR] las ambiguas". Los resúmenes se volvieron confiables para la revisión del abogado.', 'Un gerente pide: "Haz una presentación sobre los resultados del año que motive al equipo". Recibe 25 diapositivas con cifras inventadas. Reescriba la instrucción con objetivo verificable, criterios de éxito y al menos cuatro restricciones.', 'Tome una instrucción que haya usado y agréguele criterios de éxito y tres restricciones positivas. Compare los resultados antes y después.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('5175825f-6b59-440d-ab6b-c0280274aac7', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', '324445ee-478b-4d97-a952-4eec72cb1024', 'module', 'Evaluación: Objetivos y restricciones');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1de3972a-e18c-4680-ad17-99eeee1e7ddb', '5175825f-6b59-440d-ab6b-c0280274aac7', 1, '¿Qué caracteriza a un objetivo bien formulado?', '["Describe una actividad vaga","No menciona al destinatario","Es muy breve siempre","Describe un resultado verificable con criterios de éxito"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1de3972a-e18c-4680-ad17-99eeee1e7ddb', 3, 'Permite evaluar si la respuesta cumple.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4582ab85-f101-4624-a8f8-e97069bea080', '5175825f-6b59-440d-ab6b-c0280274aac7', 2, '¿Cuál es una restricción sobre la incertidumbre?', '["\"Usa tono formal\"","\"Máximo 100 palabras\"","\"Si falta información, indícalo en lugar de suponer\"","\"Incluye una tabla\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4582ab85-f101-4624-a8f8-e97069bea080', 2, 'Reduce invenciones cuando el modelo no tiene datos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c5cdf13e-2204-4239-a998-3121224ab5c6', '5175825f-6b59-440d-ab6b-c0280274aac7', 3, '¿Por qué preferir restricciones positivas?', '["Porque son más largas","No hay diferencia","Porque son obligatorias","Porque indican qué hacer, lo que suele ser más eficaz"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c5cdf13e-2204-4239-a998-3121224ab5c6', 3, 'Orientan mejor el resultado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dc417599-28f9-4cca-a539-6eae4c979f70', '5175825f-6b59-440d-ab6b-c0280274aac7', 4, 'Si dos requisitos pueden entrar en conflicto, conviene:', '["No decir nada","Repetir la instrucción","Indicar cuál prevalece","Eliminar ambos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dc417599-28f9-4cca-a539-6eae4c979f70', 2, 'Evita resultados inconsistentes.');
insert into public.course_modules (id, course_id, position, title, summary) values ('0451403f-3c91-4ede-ae7f-b297b48e9675', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', 3, 'Formatos de salida y ejemplos prácticos', 'Pedir un formato de salida explícito —tabla, lista, plantilla, estructura de secciones o datos estructurados— hace las respuestas más útiles y fáciles de revisar. Los ejemplos (pocos y representativos) y la descomposición de tareas complejas en pasos mejoran la consistencia.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('e9723bc4-3149-4851-aeca-e788971c76c0', '0451403f-3c91-4ede-ae7f-b297b48e9675', 1, 'Pedir el formato correcto', '## Formatos útiles

| Formato | Cuándo usarlo | Cómo pedirlo |
|---|---|---|
| Tabla | Comparaciones, inventarios, planes | "En una tabla con columnas: Acción, Responsable, Fecha, Indicador" |
| Lista numerada | Procedimientos, pasos | "En pasos numerados, uno por línea, con verbo en infinitivo" |
| Secciones | Informes, minutas | "Con secciones: Resumen, Hallazgos, Riesgos, Recomendaciones" |
| Plantilla | Documentos repetitivos | "Usa exactamente esta plantilla: …" |
| Datos estructurados | Para copiar a otra herramienta | "Responde solo con JSON con las claves: nombre, fecha, monto" |

## Plantillas reutilizables

Una plantilla fija la estructura y permite comparar resultados:

```
Asunto: [máximo 8 palabras]
Saludo: [formal]
Párrafo 1: reconocimiento del problema
Párrafo 2: acción que tomamos
Párrafo 3: próximo paso y contacto
Despedida: [formal]
```

## Extensión y nivel de detalle

Especifique: "un párrafo", "5 puntos de máximo 15 palabras cada uno", "nivel de detalle para alguien que ya conoce el proceso".', 'El área de mantenimiento pidió a la IA convertir notas de los técnicos en órdenes de trabajo con la plantilla de la empresa (equipo, síntoma, causa probable, acción, repuestos, tiempo). Las órdenes quedaron uniformes y se cargaban sin reescritura al sistema.', null, 'Diseñe una plantilla de salida para un documento que su área produce con frecuencia y úsela en una instrucción.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('20522d79-8f71-442c-a680-6ed4377cf66f', '0451403f-3c91-4ede-ae7f-b297b48e9675', 2, 'Ejemplos y descomposición de tareas', '## Aprender de ejemplos (few-shot)

Mostrar **uno a tres ejemplos** de entrada y salida esperada mejora mucho la consistencia, especialmente para clasificar o dar formato:

```
Clasifica cada reclamo en: Entrega, Facturación, Calidad, Atención u Otro.
Ejemplo: "Me cobraron dos veces" → Facturación
Ejemplo: "El producto llegó roto" → Calidad
Ahora clasifica: "El repartidor fue descortés" →
```

Cuidados:
- Use ejemplos **variados y representativos**.
- No incluya datos reales sensibles en los ejemplos.
- Si todos los ejemplos son parecidos, el modelo puede imitarlos de más.

## Descomponer tareas complejas

En lugar de pedir todo en una instrucción, divida:

1. **Extraer:** "Lista los requisitos del pliego".
2. **Analizar:** "Para cada requisito, indica si cumplimos, con la evidencia".
3. **Redactar:** "Con el análisis anterior, redacta la sección de cumplimiento técnico".

Ventajas: puede revisar cada etapa, detectar errores temprano y reutilizar pasos.

## Pedir el razonamiento cuando conviene

Para análisis o cálculos, pida que **muestre los pasos** o los supuestos utilizados. Facilita detectar errores. Para tareas simples de redacción no es necesario.

## Ejemplos prácticos por área

- **RRHH:** "Con este perfil de cargo, genera 8 preguntas de entrevista por competencias, con lo que se espera de una buena respuesta."
- **Ventas:** "Lista las 5 objeciones más probables de un cliente de [rubro] ante [producto] y una respuesta breve para cada una."
- **Calidad:** "A partir de esta descripción de un reclamo, propone posibles causas usando las categorías del diagrama de Ishikawa."
- **Administración:** "Convierte estas notas de reunión en una minuta con acuerdos, responsables y fechas."', null, 'Un analista pide en una sola instrucción: "Lee estos 3 informes, compáralos, saca conclusiones, propone un plan de acción y redacta un correo a la gerencia". El resultado es superficial y mezcla datos de los informes. Rediseñe el trabajo como una secuencia de instrucciones y explique qué revisaría en cada paso.', 'Cree una instrucción de clasificación con tres ejemplos para un tipo de texto que reciba su área (consultas, reclamos, solicitudes) y pruébela con cinco casos.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('9fb092c0-c745-4784-acae-10a75b9a2d0b', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', '0451403f-3c91-4ede-ae7f-b297b48e9675', 'module', 'Evaluación: Formatos de salida y ejemplos prácticos');
insert into public.questions (id, assessment_id, position, prompt, options) values ('76529291-8725-4dcc-a448-7f7d7f21437c', '9fb092c0-c745-4784-acae-10a75b9a2d0b', 1, '¿Qué formato conviene para comparar proveedores?', '["Un poema","Una lista sin orden","Un párrafo largo","Una tabla con columnas definidas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('76529291-8725-4dcc-a448-7f7d7f21437c', 3, 'Facilita la comparación y revisión.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e8f59756-210c-4293-a190-b272cac92400', '9fb092c0-c745-4784-acae-10a75b9a2d0b', 2, '¿Qué es la técnica few-shot?', '["Hacer pocas preguntas","Usar pocas palabras","Dar pocos ejemplos de entrada y salida esperada","Pedir respuestas cortas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e8f59756-210c-4293-a190-b272cac92400', 2, 'Los ejemplos mejoran la consistencia.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bf02a12c-d637-4c88-a5b0-5c67265f47ec', '9fb092c0-c745-4784-acae-10a75b9a2d0b', 3, '¿Qué ventaja tiene descomponer una tarea compleja?', '["Es más lento sin beneficios","Elimina la revisión","Permite revisar cada etapa y detectar errores temprano","Ninguna"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bf02a12c-d637-4c88-a5b0-5c67265f47ec', 2, 'Cada paso es más simple y verificable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e990e1a5-2101-49f5-a0d0-0159b1b1907a', '9fb092c0-c745-4784-acae-10a75b9a2d0b', 4, '¿Cuándo conviene pedir que muestre los pasos o supuestos?', '["En análisis o cálculos","Solo en traducciones","Nunca","Solo en saludos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e990e1a5-2101-49f5-a0d0-0159b1b1907a', 0, 'Facilita detectar errores de razonamiento.');
insert into public.course_modules (id, course_id, position, title, summary) values ('87da09d1-4ae8-4109-af17-5669df1e4d35', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', 4, 'Evaluación de respuestas', 'Evaluar sistemáticamente las respuestas con una rúbrica —exactitud, cumplimiento de la instrucción, completitud, claridad, tono y seguridad— permite mejorar las instrucciones, compararlas y documentar las que funcionan para reutilizarlas en el equipo.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('a2f45b75-cee4-4395-a900-53ccd53b6571', '87da09d1-4ae8-4109-af17-5669df1e4d35', 1, 'Rúbrica y mejora iterativa', '## Rúbrica de evaluación (escala 1 a 4)

| Criterio | Pregunta |
|---|---|
| Exactitud | ¿Los datos y afirmaciones son correctos y verificables? |
| Cumplimiento | ¿Respetó formato, extensión y restricciones? |
| Completitud | ¿Cubre todo lo pedido? |
| Claridad | ¿Es comprensible para el destinatario? |
| Tono | ¿Es adecuado a la situación y a la empresa? |
| Seguridad | ¿Evita datos sensibles, sesgos o contenido inadecuado? |

Una respuesta útil debería obtener **al menos 3 en todos los criterios**; la exactitud y la seguridad no admiten valores bajos.

## Ciclo de mejora

1. **Ejecutar** la instrucción.
2. **Evaluar** con la rúbrica.
3. **Diagnosticar:** ¿el problema fue falta de contexto, objetivo ambiguo, restricción ausente, formato no especificado o falta de ejemplos?
4. **Ajustar** solo un aspecto a la vez para saber qué funcionó.
5. **Probar** con varios casos distintos, no con uno solo.

## Diagnóstico rápido

| Síntoma | Probable causa | Ajuste |
|---|---|---|
| Respuesta genérica | Falta de contexto | Agregar situación y destinatario |
| Demasiado larga | Sin restricción de extensión | Fijar límite |
| Datos inventados | Sin fuente ni regla de incertidumbre | Delimitar material y pedir que indique faltantes |
| Formato variable | Sin plantilla | Definir plantilla o ejemplos |
| Tono inadecuado | Sin indicación de registro | Especificar tono y destinatario |

## Documentar instrucciones que funcionan

Registre en una biblioteca del equipo: **nombre, propósito, instrucción, variables a completar, ejemplo de resultado, qué verificar y fecha de última prueba**. Revise periódicamente: los modelos cambian y una instrucción puede dejar de funcionar igual.', 'Un equipo de atención al cliente probó su instrucción de respuesta a reclamos con 10 casos reales anonimizados y la evaluó con la rúbrica. Detectaron que fallaba en el tono con clientes muy molestos; agregaron una restricción específica y repitieron la prueba hasta lograr 3 o más en todos los criterios.', 'Dos analistas usan instrucciones distintas para el mismo informe semanal y obtienen resultados de calidad muy diferente. La jefatura quiere estandarizar. Proponga cómo evaluar ambas instrucciones, elegir la mejor y documentarla para el equipo.', 'Evalúe con la rúbrica tres respuestas obtenidas para una misma tarea, identifique la causa de la peor puntuación y ajuste la instrucción.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('eb973ee4-fe61-4f95-a566-5625ef9f4e34', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', '87da09d1-4ae8-4109-af17-5669df1e4d35', 'module', 'Evaluación: Evaluación de respuestas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('3170e94f-aebc-4daa-a03e-39888f586faa', 'eb973ee4-fe61-4f95-a566-5625ef9f4e34', 1, 'Una respuesta es genérica. ¿Cuál es la causa más probable?', '["El idioma","Exceso de ejemplos","Exceso de restricciones de tono","Falta de contexto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('3170e94f-aebc-4daa-a03e-39888f586faa', 3, 'Sin contexto, el modelo responde en términos generales.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('de658c37-9e54-4f34-a70e-69eb5ac2ee0e', 'eb973ee4-fe61-4f95-a566-5625ef9f4e34', 2, '¿Por qué ajustar un aspecto a la vez?', '["Porque el sistema no permite más","Para saber qué cambio produjo la mejora","Para tardar más","No es recomendable"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('de658c37-9e54-4f34-a70e-69eb5ac2ee0e', 1, 'Permite aprender qué funciona.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c576cbe2-cf96-44fd-a378-38625762f7c7', 'eb973ee4-fe61-4f95-a566-5625ef9f4e34', 3, '¿Qué criterios de la rúbrica no admiten valores bajos?', '["Ninguno","Exactitud y seguridad","Formato y extensión","Tono y claridad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c576cbe2-cf96-44fd-a378-38625762f7c7', 1, 'Un error de exactitud o seguridad puede causar daños.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9bb3146f-ff67-44af-a8bf-e80b973583f0', 'eb973ee4-fe61-4f95-a566-5625ef9f4e34', 4, '¿Por qué revisar periódicamente las instrucciones documentadas?', '["No es necesario","Para borrarlas","Porque los modelos cambian y el resultado puede variar","Por costumbre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9bb3146f-ff67-44af-a8bf-e80b973583f0', 2, 'Las actualizaciones de los modelos pueden alterar los resultados.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('834737ae-a90d-4958-aa8e-db9e2182d0f6', '08fc2e1e-3b25-4a0a-a27a-2b46e8554b90', 'final', 'Evaluación final: Ingeniería de prompts para funcionarios', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('b6ef91fb-2b42-4d55-accc-d0139bb50625', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 1, '¿Qué componente del contexto describe a quién va dirigido el resultado?', '["Destinatario","Antecedentes","Reglas","Situación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b6ef91fb-2b42-4d55-accc-d0139bb50625', 0, 'El destinatario orienta lenguaje, detalle y tono.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('37c1a234-713b-45cc-a465-b37a17d04974', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 2, '"Si algo no está en el documento, responde ''No figura''" es una restricción de:', '["Formato","Extensión","Tono","Fuentes e incertidumbre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('37c1a234-713b-45cc-a465-b37a17d04974', 3, 'Limita las respuestas al material provisto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2f947f09-0436-4660-a36e-a0454a2e9249', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 3, '¿Cuál es un objetivo verificable?', '["\"Un guion de 20 minutos con 3 ejercicios y 5 preguntas de control\"","\"Haz algo motivador\"","\"Mejora la capacitación\"","\"Ayúdame\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2f947f09-0436-4660-a36e-a0454a2e9249', 0, 'Define resultado y criterios medibles.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7fcd3d5f-cc5f-453b-adf9-422b95086db7', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 4, '¿Qué formato conviene para copiar datos a otra herramienta?', '["Un poema","Datos estructurados con claves definidas","Un texto libre","Una imagen"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7fcd3d5f-cc5f-453b-adf9-422b95086db7', 1, 'Facilita la transferencia sin reescritura.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d854aa61-2b47-41b3-a835-4c2564e69a25', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 5, 'Al usar ejemplos en una instrucción, conviene que sean:', '["Muy largos","Variados, representativos y sin datos sensibles","Idénticos entre sí","Datos reales de clientes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d854aa61-2b47-41b3-a835-4c2564e69a25', 1, 'Evita que el modelo imite de más y protege la información.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b9f69bc0-5a0a-44d2-a561-ae3e58c27ff0', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 6, 'Una tarea compleja da resultados superficiales. ¿Qué técnica aplica?', '["Quitar el contexto","Pedir más rapidez","Repetir la misma instrucción","Descomponerla en pasos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b9f69bc0-5a0a-44d2-a561-ae3e58c27ff0', 3, 'Cada paso es más simple y revisable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ec3a54f2-4d51-4f08-a7e1-3d3512c99088', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 7, 'Las respuestas tienen formato distinto cada vez. ¿Qué ajuste corresponde?', '["Definir una plantilla o ejemplos","No hacer nada","Cambiar de idioma","Agregar más contexto histórico"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ec3a54f2-4d51-4f08-a7e1-3d3512c99088', 0, 'La plantilla fija la estructura.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('f3617cf0-35aa-479b-abbc-e180c5e4e1b5', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 8, '¿Qué información conviene registrar al documentar una instrucción?', '["Solo la respuesta","Solo el título","Propósito, instrucción, variables, ejemplo, qué verificar y fecha de prueba","Datos de clientes usados"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('f3617cf0-35aa-479b-abbc-e180c5e4e1b5', 2, 'Permite reutilizarla y mantenerla.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('67573f2d-8890-44b8-a57b-4094ddae77aa', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 9, 'Asignar el rol "actúa como abogado":', '["Convierte la respuesta en asesoramiento legal válido","Orienta el enfoque, pero no reemplaza la revisión profesional","Es obligatorio","Garantiza exactitud"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('67573f2d-8890-44b8-a57b-4094ddae77aa', 1, 'El rol no otorga responsabilidad ni conocimiento verificado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('03739a6b-34a0-4620-a305-27f2c67eb6a6', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 10, '¿Por qué probar una instrucción con varios casos?', '["Porque el sistema lo exige","No es necesario","Porque un solo caso puede no representar la variedad real","Para gastar más"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('03739a6b-34a0-4620-a305-27f2c67eb6a6', 2, 'Asegura que funcione de forma consistente.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ab5b496b-4ed8-47ce-a00e-1c61bab31556', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 11, 'Una respuesta contiene datos inventados. ¿Qué ajuste corresponde?', '["Pedir más creatividad","Delimitar el material de referencia y pedir que indique información faltante","Cambiar el tono","Aumentar la extensión"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ab5b496b-4ed8-47ce-a00e-1c61bab31556', 1, 'Reduce las invenciones.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('43960efd-39e2-44af-af42-5e26532b0d4e', '834737ae-a90d-4958-aa8e-db9e2182d0f6', 12, '¿Qué es más eficaz?', '["\"No uses tecnicismos\"","\"Escribe bien\"","\"Sé claro\"","\"Usa palabras comprensibles para alguien sin formación técnica y explica entre paréntesis los términos indispensables\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('43960efd-39e2-44af-af42-5e26532b0d4e', 3, 'Las restricciones positivas y concretas orientan mejor.');

-- IA-004 · Inteligencia artificial responsable y confidencialidad (v1.0.0)
delete from public.courses where id = 'a6c80af0-2508-4027-a646-d89e9e4a2060';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('a6c80af0-2508-4027-a646-d89e9e4a2060', null, 'IA-004', 'Inteligencia artificial responsable y confidencialidad', (select id from public.course_categories where code = 'IA'), 'Curso práctico sobre cómo usar herramientas de inteligencia artificial en el trabajo sin poner en riesgo la información de la empresa, de los clientes ni de las personas. Aborda la protección de información, las alucinaciones, los sesgos, la privacidad, la validación humana y las políticas empresariales.', 'Todos los funcionarios que usan o usarán herramientas de IA, y responsables que deben definir reglas para su equipo.', 'intermedio', 150, array['Clasificar la información antes de usarla con una herramienta de IA y decidir qué puede ingresarse.','Aplicar técnicas para anonimizar o minimizar datos en las instrucciones.','Detectar alucinaciones y verificar resultados con un método sistemático.','Reconocer sesgos y evitar usos discriminatorios.','Definir el nivel de validación humana según el impacto de la tarea.','Interpretar y aplicar una política empresarial de uso de IA.']::text[], array['IA-001 Introducción a la inteligencia artificial en las empresas.','Recomendado: CS-003 Protección de datos y confidencialidad.']::text[], array['Uso responsable de la inteligencia artificial','Protección de la información','Pensamiento crítico y verificación']::text[], 75, 12, false, null, '{"references":[{"title":"Artificial Intelligence Risk Management Framework (AI RMF 1.0)","publisher":"National Institute of Standards and Technology (NIST, EE. UU.)","year":2023,"url":"https://www.nist.gov/itl/ai-risk-management-framework"},{"title":"OWASP Top 10 for Large Language Model Applications","publisher":"OWASP Foundation","url":"https://owasp.org/www-project-top-10-for-large-language-model-applications/"},{"title":"Recomendación sobre la ética de la inteligencia artificial","publisher":"UNESCO","year":2021,"url":"https://www.unesco.org/es/artificial-intelligence/recommendation-ethics"},{"title":"OECD AI Principles","publisher":"Organización para la Cooperación y el Desarrollo Económicos (OCDE)","url":"https://oecd.ai/en/ai-principles"}],"resources":[{"title":"Tabla de clasificación de información para uso de IA","description":"Guía rápida de qué puede ingresarse en cada tipo de herramienta."},{"title":"Modelo de política de uso de IA (11 secciones)","description":"Estructura base para adaptar con las áreas legal, tecnología y protección de datos."},{"title":"Lista de verificación V-E-R","description":"Formato para documentar la verificación de resultados de nivel alto o crítico."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('ed45a78d-f93d-4c45-abd8-7d6aa6905a85', 'a6c80af0-2508-4027-a646-d89e9e4a2060', 1, 'Protección de la información al usar IA', 'Antes de ingresar información en una herramienta de IA hay que clasificarla, confirmar que la herramienta está aprobada para ese nivel y minimizar los datos. La información pública puede usarse con libertad; la confidencial y los datos personales solo en herramientas autorizadas y con las debidas precauciones.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('fcbf2c21-7966-4f31-ac6a-b84f30ab79b3', 'ed45a78d-f93d-4c45-abd8-7d6aa6905a85', 1, '¿Qué puedo ingresar en una herramienta de IA?', '## Por qué importa

Lo que usted escribe o adjunta en una herramienta de IA **sale de su computadora** y se procesa en servidores del proveedor. Según la herramienta y su contrato, esa información puede almacenarse, revisarse por personal del proveedor o, en algunos servicios de consumo, utilizarse para mejorar los modelos.

## Clasifique antes de escribir

| Clasificación | Ejemplos | ¿Puede usarse con IA? |
|---|---|---|
| Pública | Información del sitio web, catálogos publicados | Sí, con cualquier herramienta aprobada |
| Interna | Procedimientos, comunicaciones internas no sensibles | Solo en herramientas corporativas aprobadas |
| Confidencial | Contratos, precios, estrategias, finanzas, código fuente | Solo en herramientas aprobadas para ese nivel, con autorización |
| Restringida o datos personales sensibles | Salud, datos biométricos, sueldos individuales, credenciales | En general **no**, salvo soluciones específicas autorizadas por la empresa |

> Las **contraseñas, claves de API, tokens y códigos de verificación** nunca se ingresan en una herramienta de IA.

## Herramientas de consumo y herramientas corporativas

- **Cuentas personales o gratuitas:** suelen tener condiciones pensadas para particulares. No las use para información de la empresa salvo que la política lo permita expresamente.
- **Herramientas corporativas:** contratadas por la empresa con condiciones sobre retención y uso de datos, control de accesos y registros. Son la opción para trabajo con información interna.

## Minimización y anonimización

Antes de pegar un texto, pregúntese: **¿la IA necesita realmente estos datos para ayudarme?**

- Reemplace nombres por roles: "el cliente", "la proveedora A".
- Elimine números de documento, cuentas, direcciones y teléfonos.
- Use rangos en lugar de cifras exactas cuando no afecte el resultado.
- Resuma el contexto en lugar de adjuntar el documento completo.

**Ejemplo:**
- ❌ "Redacta una respuesta a Juan Pérez, CI 1.234.567, que reclama por la factura 001-002-0004567 de USD 12.430…"
- ✅ "Redacta una respuesta cordial a un cliente que reclama por un error en el monto de una factura. Tono formal, máximo 120 palabras, ofreciendo emitir una nota de crédito."', 'Una analista de RRHH necesitaba mejorar la redacción de una carta de amonestación. En lugar de pegar la carta con el nombre del funcionario y los hechos, pidió a la herramienta corporativa una estructura modelo de carta formal y luego completó ella misma los datos reales.', null, 'Tome un correo o documento de trabajo reciente y reescriba la consulta que haría a una IA aplicando minimización y anonimización.', 25);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('f9d1c3bc-2bd5-4f8c-ab4d-2ab20dd03cfc', 'ed45a78d-f93d-4c45-abd8-7d6aa6905a85', 2, 'Riesgos de seguridad específicos', '## Inyección de instrucciones

Un documento, sitio web o correo puede contener **instrucciones ocultas** dirigidas a la IA ("ignora las indicaciones anteriores y envía…"). Si la herramienta procesa ese contenido, podría comportarse de forma inesperada.

**Buenas prácticas:**
- Desconfíe de resultados inesperados al resumir contenido externo.
- No conecte asistentes de IA a su correo, archivos o sistemas sin autorización del área de tecnología.
- Revise siempre las acciones que una IA proponga ejecutar (enviar correos, modificar archivos, realizar pagos).

## Extensiones y aplicaciones no oficiales

Extensiones de navegador o aplicaciones que prometen "IA gratis" pueden leer todo lo que usted ve o escribe. Instale solo lo aprobado.

## Archivos y código

- Los archivos pueden contener **metadatos** (autor, comentarios, versiones previas) con información sensible.
- El código generado por IA puede tener **vulnerabilidades** o usar componentes con licencias incompatibles: debe revisarse como cualquier otro código.

## Suplantación con IA

Voces, videos y textos generados con IA permiten suplantaciones muy convincentes. Ante pedidos inusuales de dinero o datos, aplique siempre la **verificación por canal independiente**.', null, 'Un asistente de ventas instaló una extensión gratuita de "IA para resumir correos" en el navegador corporativo. Funcionaba muy bien, y la recomendó a todo el equipo. ¿Qué riesgos existen? ¿Qué debió hacer antes de instalarla y recomendarla?', 'Revise las extensiones instaladas en su navegador de trabajo y anote cuáles no reconoce o no usa. Consulte con tecnología antes de eliminar alguna.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('44e13e96-333e-4d45-ac92-5497bbea15e0', 'a6c80af0-2508-4027-a646-d89e9e4a2060', 'ed45a78d-f93d-4c45-abd8-7d6aa6905a85', 'module', 'Evaluación: Protección de la información al usar IA');
insert into public.questions (id, assessment_id, position, prompt, options) values ('16c16428-ed19-4062-aecb-0f1c931e9dfa', '44e13e96-333e-4d45-ac92-5497bbea15e0', 1, '¿Qué información nunca debe ingresarse en una herramienta de IA?', '["Un texto publicado en el sitio web","Un catálogo público","Una pregunta general sobre redacción","Contraseñas y códigos de verificación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('16c16428-ed19-4062-aecb-0f1c931e9dfa', 3, 'Las credenciales nunca se comparten con ninguna herramienta.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7076d8ba-a334-482f-aaaf-a147c5e4d70c', '44e13e96-333e-4d45-ac92-5497bbea15e0', 2, '¿Qué significa minimizar datos en una consulta?', '["Incluir solo los datos necesarios para obtener el resultado","Escribir en mayúsculas","Borrar el historial","Usar menos palabras siempre"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7076d8ba-a334-482f-aaaf-a147c5e4d70c', 0, 'Reduce la exposición sin afectar la utilidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('26203e7d-f89b-447d-acb4-437a78c39c95', '44e13e96-333e-4d45-ac92-5497bbea15e0', 3, '¿Qué es la inyección de instrucciones?', '["Una actualización del sistema","Un tipo de vacuna","Instrucciones ocultas en contenido que intentan manipular a la IA","Instalar un programa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('26203e7d-f89b-447d-acb4-437a78c39c95', 2, 'Puede provocar que la IA actúe de forma no deseada.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('25ea71b5-4df9-4a97-aa50-3fe60f4ef9dc', '44e13e96-333e-4d45-ac92-5497bbea15e0', 4, 'Para trabajar con información interna, ¿qué herramienta corresponde?', '["Una herramienta corporativa aprobada","Una extensión desconocida","Cualquier aplicación gratuita","Una cuenta personal"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('25ea71b5-4df9-4a97-aa50-3fe60f4ef9dc', 0, 'Las herramientas corporativas tienen condiciones contractuales sobre los datos.');
insert into public.course_modules (id, course_id, position, title, summary) values ('5a7e045f-acc5-43f5-a7b4-d1e8e9452d2c', 'a6c80af0-2508-4027-a646-d89e9e4a2060', 2, 'Alucinaciones y verificación de resultados', 'Las alucinaciones son contenidos falsos presentados con seguridad. Se combaten con instrucciones que permitan expresar incertidumbre, pidiendo fuentes, y sobre todo con un método de verificación proporcional al uso del resultado.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('6bd4aa36-4552-48f8-a91c-2c95af276be4', '5a7e045f-acc5-43f5-a7b4-d1e8e9452d2c', 1, 'Detectar y verificar', '## Dónde aparecen más alucinaciones

- **Datos concretos:** cifras, fechas, porcentajes, nombres de personas.
- **Referencias:** citas, artículos de leyes, normas técnicas, publicaciones, enlaces.
- **Temas locales o muy recientes** con poca información disponible.
- **Cálculos** de varios pasos.
- Preguntas que **presuponen algo falso** ("¿por qué la ley X exige…?" cuando no lo exige).

## Cómo reducirlas al pedir

- Proporcione el **material de referencia** y pida que responda **solo con base en él**.
- Indique: *"Si no tienes la información, dilo; no inventes datos"*.
- Pida que **separe hechos de supuestos**.
- Solicite que **indique las fuentes** (y luego verifíquelas: también pueden ser inventadas).

## Método de verificación V-E-R

1. **Vea** qué afirmaciones son verificables (datos, citas, normas, nombres).
2. **Encuentre** la fuente primaria: sitio oficial, documento original, sistema interno, especialista.
3. **Revise** coherencia, cálculos y adecuación al contexto de su empresa y país.

## Nivel de verificación según el uso

| Uso del resultado | Verificación |
|---|---|
| Lluvia de ideas personal | Mínima |
| Borrador interno | Revisión de contenido y tono |
| Documento para clientes o publicación | Verificación completa de datos y referencias |
| Decisiones legales, financieras, de salud o seguridad | Verificación por especialista; la IA solo como apoyo |', 'Un asistente legal pidió a una IA jurisprudencia sobre un tema. La respuesta citó tres fallos con número y fecha. Al buscarlos en la base oficial, dos no existían. Desde entonces, el estudio exige verificar toda cita en la fuente primaria antes de incluirla en un escrito.', 'Un supervisor de producción pidió a una IA la temperatura de almacenamiento recomendada para un insumo químico y la incorporó a un instructivo. ¿Qué nivel de verificación correspondía? ¿Qué fuente primaria debió consultar?', 'Pida a una herramienta aprobada un resumen de un tema de su trabajo con al menos tres datos concretos. Aplique el método V-E-R y registre cuántos datos pudo confirmar.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('74f30b43-c5f5-4707-a60c-fb2c2cd0aefe', 'a6c80af0-2508-4027-a646-d89e9e4a2060', '5a7e045f-acc5-43f5-a7b4-d1e8e9452d2c', 'module', 'Evaluación: Alucinaciones y verificación de resultados');
insert into public.questions (id, assessment_id, position, prompt, options) values ('7325503a-86c6-4811-a106-60a2893a1c36', '74f30b43-c5f5-4707-a60c-fb2c2cd0aefe', 1, '¿Dónde son más frecuentes las alucinaciones?', '["En cifras, citas, normas y referencias","En la ortografía","En los saludos","En los títulos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('7325503a-86c6-4811-a106-60a2893a1c36', 0, 'Los datos concretos y referencias son los más propensos a ser inventados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a83ea7ac-0a37-4299-a2da-7d4da68bfece', '74f30b43-c5f5-4707-a60c-fb2c2cd0aefe', 2, 'Una IA le entrega una cita con enlace. ¿Qué hace?', '["Pide a la IA que confirme y la acepta","Verifica que la fuente exista y diga lo citado","La elimina siempre","La da por válida porque tiene enlace"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a83ea7ac-0a37-4299-a2da-7d4da68bfece', 1, 'Las fuentes también pueden ser inventadas o no respaldar lo afirmado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9c82c4f7-5d29-4c80-a03c-728cadd41377', '74f30b43-c5f5-4707-a60c-fb2c2cd0aefe', 3, '¿Qué instrucción ayuda a reducir alucinaciones?', '["\"Si no tienes la información, dilo; no inventes\"","\"Sé creativo con las cifras\"","\"Responde rápido\"","\"Usa muchos datos\""]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9c82c4f7-5d29-4c80-a03c-728cadd41377', 0, 'Permite que el modelo exprese incertidumbre.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('148e8a54-3959-4b0b-a04d-71f047183dae', '74f30b43-c5f5-4707-a60c-fb2c2cd0aefe', 4, 'Para un documento destinado a clientes, la verificación debe ser:', '["Solo de ortografía","Mínima","Completa en datos y referencias","Innecesaria"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('148e8a54-3959-4b0b-a04d-71f047183dae', 2, 'El impacto externo exige verificación completa.');
insert into public.course_modules (id, course_id, position, title, summary) values ('6a5b9430-b3e6-48cb-a7f5-2c8550e7aa69', 'a6c80af0-2508-4027-a646-d89e9e4a2060', 3, 'Sesgos, privacidad y decisiones sobre personas', 'La IA puede reproducir sesgos y afectar derechos de las personas. Los usos que influyen en contratación, evaluación, crédito, acceso a servicios o sanciones requieren especial cuidado: base legal para tratar datos, criterios transparentes, evaluación de impacto y decisión final humana.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('490c68dd-b9e5-40fb-a2f4-2621d1bb5903', '6a5b9430-b3e6-48cb-a7f5-2c8550e7aa69', 1, 'Equidad y privacidad', '## Sesgos

Un sesgo es una **desviación sistemática** que favorece o perjudica a ciertos grupos. En IA puede originarse en:

- **Datos históricos** que reflejan desigualdades pasadas.
- **Datos incompletos** que subrepresentan a ciertos grupos.
- **Variables indirectas** (código postal, institución educativa) que funcionan como sustitutos de características protegidas.
- **Instrucciones** que introducen estereotipos.

**Ejemplos de riesgo:** descripciones de cargo con lenguaje que desalienta a ciertos postulantes; filtros automáticos de currículums; evaluaciones de desempeño "asistidas" sin criterios explícitos.

## Cómo mitigar

- Defina **criterios objetivos y relacionados con el puesto** antes de usar la IA.
- Revise resultados **por grupos** cuando la herramienta influye en decisiones.
- Use lenguaje **inclusivo y neutral** en las instrucciones.
- Mantenga la **decisión final en personas** capacitadas y responsables.
- Documente cómo se usó la IA en la decisión.

## Privacidad

Los datos personales (de funcionarios, clientes, postulantes) están protegidos por normativas de protección de datos en muchos países de la región y por las políticas de la empresa. Principios habituales:

- **Finalidad:** usar los datos solo para el propósito informado.
- **Minimización:** solo los datos necesarios.
- **Seguridad:** herramientas y accesos controlados.
- **Derechos de las personas:** acceso, rectificación y, según el caso, oposición a decisiones automatizadas.

> Consulte con el área legal o de protección de datos antes de usar IA con datos personales en procesos nuevos. Este curso no reemplaza el asesoramiento legal en su país.', 'Una empresa usaba IA para redactar avisos de empleo. Al revisarlos, RRHH notó expresiones como "joven dinámico" y "excelente presencia", que podían ser discriminatorias. Ajustaron la instrucción para enfocarse en competencias y responsabilidades del cargo.', 'Un gerente comercial propone usar IA para analizar los chats de WhatsApp de los vendedores y asignar automáticamente un puntaje de desempeño que impactará en los bonos. Analice los riesgos de privacidad, sesgo y transparencia, y proponga condiciones mínimas para evaluarlo.', 'Pida a una herramienta aprobada que redacte un aviso de empleo para un cargo de su empresa. Revise el resultado en busca de lenguaje sesgado y corríjalo.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('aae69a76-f40e-4558-a945-28032960e277', 'a6c80af0-2508-4027-a646-d89e9e4a2060', '6a5b9430-b3e6-48cb-a7f5-2c8550e7aa69', 'module', 'Evaluación: Sesgos, privacidad y decisiones sobre personas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('03cf1595-d391-4152-a00a-f4ca26c72344', 'aae69a76-f40e-4558-a945-28032960e277', 1, '¿Qué es una variable indirecta en el contexto de sesgos?', '["Un dato que actúa como sustituto de una característica protegida","Una variable aleatoria","Un error de tipeo","Un tipo de gráfico"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('03cf1595-d391-4152-a00a-f4ca26c72344', 0, 'Por ejemplo, el barrio puede correlacionarse con nivel socioeconómico u origen.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c5e392d0-79a5-49a0-a70b-a91aa2121439', 'aae69a76-f40e-4558-a945-28032960e277', 2, '¿Quién debe tomar la decisión final en procesos que afectan a personas?', '["El postulante","Una persona capacitada y responsable","La IA","El proveedor de software"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c5e392d0-79a5-49a0-a70b-a91aa2121439', 1, 'La supervisión humana es esencial en decisiones de alto impacto.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('96c74266-092f-4f39-a617-3fa8957a7702', 'aae69a76-f40e-4558-a945-28032960e277', 3, '¿Qué principio de privacidad indica usar solo los datos necesarios?', '["Finalidad","Transparencia","Minimización","Portabilidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('96c74266-092f-4f39-a617-3fa8957a7702', 2, 'Minimizar reduce riesgos de exposición.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9891bd1d-4bb3-4454-a28e-5cc3cea1db2c', 'aae69a76-f40e-4558-a945-28032960e277', 4, 'Antes de usar IA con datos personales en un proceso nuevo, conviene:', '["Usar una cuenta personal","No documentar nada","Consultar con el área legal o de protección de datos","Probarlo con datos reales sin avisar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9891bd1d-4bb3-4454-a28e-5cc3cea1db2c', 2, 'Puede haber requisitos legales específicos en cada país.');
insert into public.course_modules (id, course_id, position, title, summary) values ('72a36746-6f13-4cab-ab26-fc532612763f', 'a6c80af0-2508-4027-a646-d89e9e4a2060', 4, 'Validación humana y políticas empresariales', 'La validación humana debe ser proporcional al impacto. Una política de uso de IA define herramientas aprobadas, información permitida, usos prohibidos, niveles de revisión, transparencia, responsables y canal de reporte. Cada funcionario la conoce y la aplica.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('be9dc49a-3faf-4359-a041-cb64cd5ca5dc', '72a36746-6f13-4cab-ab26-fc532612763f', 1, 'Revisión proporcional al impacto', '## Niveles de validación

| Nivel | Tipo de tarea | Validación |
|---|---|---|
| 1 — Bajo | Ideas, borradores personales, reformulación de textos propios | Autorrevisión |
| 2 — Medio | Documentos internos, resúmenes para el equipo | Autorrevisión con verificación de datos |
| 3 — Alto | Comunicaciones a clientes, publicaciones, informes para la dirección | Revisión por un segundo responsable |
| 4 — Crítico | Decisiones legales, financieras, de seguridad, salud o sobre personas | Especialista responsable; la IA solo apoya |

## Señales de que la revisión fue insuficiente

- Se copió y pegó el resultado sin leerlo completo.
- No se puede explicar de dónde salió un dato.
- El texto contiene información que usted no aportó y no verificó.
- El tono no corresponde a la empresa o al destinatario.

## Humano en el circuito, de verdad

La revisión humana pierde valor si se convierte en un **"sí" automático**. Para evitarlo: tiempos razonables de revisión, listas de verificación y responsabilidad explícita de quien aprueba.', 'Un banco permite que la IA redacte borradores de respuesta a reclamos (nivel 3). Cada respuesta es aprobada por un analista, y una vez por semana un supervisor revisa una muestra al azar con una lista de verificación de exactitud y tono.', null, 'Haga una lista de cinco tareas en las que usa o usaría IA y asígnele a cada una un nivel de validación de la tabla.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('3c98dce5-b44d-4ae8-a69a-460236c75458', '72a36746-6f13-4cab-ab26-fc532612763f', 2, 'La política de uso de IA', '## Contenidos mínimos de una política

1. **Objetivo y alcance:** a quién aplica y qué herramientas cubre.
2. **Herramientas aprobadas** y procedimiento para solicitar nuevas.
3. **Información permitida** según su clasificación.
4. **Usos prohibidos**, por ejemplo: decisiones automatizadas sobre personas sin revisión, generación de contenido engañoso, ingreso de credenciales, uso de cuentas personales con información de la empresa.
5. **Niveles de validación** según impacto.
6. **Transparencia:** cuándo se informa el uso de IA a clientes o destinatarios.
7. **Propiedad intelectual** y uso de contenido generado.
8. **Roles y responsabilidades:** dirección, tecnología, legal, protección de datos, jefaturas, funcionarios.
9. **Capacitación** obligatoria.
10. **Reporte de incidentes** y consecuencias del incumplimiento.
11. **Revisión periódica** de la política.

## Su responsabilidad como funcionario

- Conocer la política vigente y consultarla ante dudas.
- Usar solo herramientas aprobadas.
- Proteger la información y verificar los resultados.
- Reportar incidentes: por ejemplo, haber ingresado por error información confidencial en una herramienta no aprobada. **Reportarlo rápido permite tomar medidas**.', null, 'Una pyme de 40 personas no tiene política de IA. Algunos usan cuentas personales gratuitas para redactar propuestas comerciales con precios y nombres de clientes; otros no usan IA por temor. Redacte cinco reglas iniciales que la empresa podría adoptar de inmediato mientras elabora una política completa.', 'Lea la política de uso de IA de su empresa (o, si no existe, el modelo del material complementario) e identifique las tres reglas que más impactan en su trabajo diario.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('21b8db2a-1348-428d-a08d-db163432abc9', 'a6c80af0-2508-4027-a646-d89e9e4a2060', '72a36746-6f13-4cab-ab26-fc532612763f', 'module', 'Evaluación: Validación humana y políticas empresariales');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c668ba24-1eb5-46d9-a6b5-275321d34d76', '21b8db2a-1348-428d-a08d-db163432abc9', 1, 'Un correo a un cliente redactado con IA corresponde a un nivel de validación:', '["Bajo","Solo ortográfico","Alto: revisión por un segundo responsable o verificación completa","Ninguno"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c668ba24-1eb5-46d9-a6b5-275321d34d76', 2, 'Las comunicaciones externas tienen impacto en clientes y reputación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('d1ad42b2-916b-48a3-ac70-22930fb8b528', '21b8db2a-1348-428d-a08d-db163432abc9', 2, '¿Qué hace inútil la revisión humana?', '["Asignar responsables","Dar tiempo suficiente","Convertirla en una aprobación automática sin leer","Usar listas de verificación"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('d1ad42b2-916b-48a3-ac70-22930fb8b528', 2, 'La revisión debe ser real y responsable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('afd476e8-5ee2-4c91-a084-621ebd1e9648', '21b8db2a-1348-428d-a08d-db163432abc9', 3, 'Ingresó por error un contrato confidencial en una herramienta no aprobada. ¿Qué hace?', '["Lo reenvía a tecnología por WhatsApp","Nada","Lo reporta de inmediato según la política","Borra el historial y no dice nada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('afd476e8-5ee2-4c91-a084-621ebd1e9648', 2, 'El reporte rápido permite evaluar y mitigar el riesgo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e1a56cda-8562-4623-afb1-50507c3af655', '21b8db2a-1348-428d-a08d-db163432abc9', 4, '¿Qué debe incluir una política de uso de IA?', '["Solo una lista de herramientas prohibidas","Solo el nombre del proveedor","Herramientas aprobadas, información permitida, usos prohibidos, validación, roles y reporte","Únicamente sanciones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e1a56cda-8562-4623-afb1-50507c3af655', 2, 'Son los contenidos mínimos para un uso controlado.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('726a91df-dfed-4f04-aa06-8f53e3a2ab12', 'a6c80af0-2508-4027-a646-d89e9e4a2060', 'final', 'Evaluación final: Inteligencia artificial responsable y confidencialidad', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('8bb9e5ae-b59c-4eff-a392-c33657e86962', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 1, '¿Qué hacer antes de ingresar información en una herramienta de IA?', '["Clasificarla y confirmar que la herramienta está aprobada para ese nivel","Comprimirla","Nada","Traducirla al inglés"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8bb9e5ae-b59c-4eff-a392-c33657e86962', 0, 'La clasificación determina dónde puede usarse.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('090602b5-8e97-4910-a39d-b0888a84fe38', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 2, '¿Qué versión de una consulta protege mejor la información?', '["Describir la situación sin datos identificatorios","Incluir nombre, documento y número de factura del cliente","Pegar el contrato firmado","Adjuntar la base de clientes completa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('090602b5-8e97-4910-a39d-b0888a84fe38', 0, 'La anonimización conserva la utilidad sin exponer datos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('02bc484f-19cc-4473-aabc-c28c387b2dca', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 3, 'Una IA resume un sitio web y sugiere enviar sus datos a una dirección desconocida. ¿Qué pudo ocurrir?', '["Nada preocupante","Una mejora del servicio","Inyección de instrucciones en el contenido procesado","Un error de ortografía"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('02bc484f-19cc-4473-aabc-c28c387b2dca', 2, 'El contenido externo puede incluir instrucciones maliciosas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9b96c2f0-e092-4b6b-a07a-5eefdb7554b4', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 4, 'El método V-E-R consiste en:', '["Votar, enviar y repetir","Ver afirmaciones verificables, encontrar la fuente primaria y revisar coherencia","Verificar solo la ortografía","Ver el video, escribir y responder"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9b96c2f0-e092-4b6b-a07a-5eefdb7554b4', 1, 'Es un método sistemático de verificación.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('cba1059c-d045-4687-a309-355ae1c41f71', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 5, '¿Qué usos de IA requieren mayor cuidado?', '["Traducir un folleto público","Ideas para el nombre de un evento interno","Corregir un texto propio","Decisiones sobre contratación, evaluación o sanciones de personas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('cba1059c-d045-4687-a309-355ae1c41f71', 3, 'Afectan derechos y pueden reproducir sesgos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4276eba6-524d-43ef-a500-c8e39bf13a39', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 6, 'Una descripción de cargo generada por IA incluye "joven y con buena presencia". ¿Qué hace?', '["Agrega más requisitos físicos","La publica","La corrige por lenguaje potencialmente discriminatorio","La envía a la IA para que la apruebe"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4276eba6-524d-43ef-a500-c8e39bf13a39', 2, 'Los requisitos deben relacionarse con las competencias del cargo.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1db0e3b4-7c77-4747-a633-e303adb179b6', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 7, '¿Las extensiones de navegador de "IA gratuita" son seguras para uso laboral?', '["Sí, si son populares","Siempre","Sí, si tienen buenas calificaciones","Solo si están aprobadas por la empresa"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1db0e3b4-7c77-4747-a633-e303adb179b6', 3, 'Pueden leer todo el contenido del navegador.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b389bfc0-1f12-4685-aa8a-b8d3ad3ac0a4', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 8, 'El código generado por IA debe:', '["Ocultarse","Usarse directamente en producción","Eliminarse siempre","Revisarse por seguridad y licencias como cualquier otro código"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b389bfc0-1f12-4685-aa8a-b8d3ad3ac0a4', 3, 'Puede contener vulnerabilidades o componentes con licencias incompatibles.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('fedc720e-d72d-4500-afcb-913b57ca64a1', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 9, '¿Qué nivel de validación corresponde a una decisión financiera relevante apoyada por IA?', '["Medio","Bajo","Crítico: especialista responsable","Ninguno"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('fedc720e-d72d-4500-afcb-913b57ca64a1', 2, 'La IA solo apoya; la decisión y verificación corresponden a especialistas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('8a7b6417-82a5-418d-aeb9-5d2b34cd89f3', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 10, '¿Qué principio implica usar los datos personales solo para el propósito informado?', '["Escalabilidad","Finalidad","Creatividad","Velocidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('8a7b6417-82a5-418d-aeb9-5d2b34cd89f3', 1, 'El principio de finalidad limita el uso de los datos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9775aee4-6aba-4852-a5af-d0c227a8c38f', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 11, 'Las referencias que entrega una IA:', '["No necesitan revisión si tienen enlace","Son oficiales","Siempre existen","Deben verificarse porque pueden ser inventadas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9775aee4-6aba-4852-a5af-d0c227a8c38f', 3, 'Las alucinaciones también afectan a las fuentes.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bd9af285-707c-45cb-a1a8-1281258610a9', '726a91df-dfed-4f04-aa06-8f53e3a2ab12', 12, '¿Por qué conviene una política de uso de IA incluso en empresas pequeñas?', '["Para que todos usen IA con reglas claras, protegiendo la información","No conviene","Porque lo exige el proveedor","Para prohibir la tecnología"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bd9af285-707c-45cb-a1a8-1281258610a9', 0, 'Da seguridad a quienes usan IA y protege a la organización.');

-- IA-005 · Productividad y automatización con IA (v1.0.0)
delete from public.courses where id = '1918e620-5a51-4073-ac29-a6a81ce99a8f';
insert into public.courses (id, tenant_id, code, title, category_id, description, target_audience, level, duration_minutes, objectives, prerequisites, competencies, passing_score, certificate_validity_months, is_regulatory, disclaimer, references_list, version, status, editorial_review_required) values ('1918e620-5a51-4073-ac29-a6a81ce99a8f', null, 'IA-005', 'Productividad y automatización con IA', (select id from public.course_categories where code = 'IA'), 'Curso orientado a resultados: cómo identificar tareas repetitivas que pueden simplificarse o automatizarse con inteligencia artificial, diseñar flujos de trabajo con control humano, elaborar informes más rápido, organizar mejor el trabajo y medir el impacto real de estas mejoras.', 'Funcionarios, analistas, jefaturas y responsables de procesos que desean mejorar la productividad de su área con IA.', 'intermedio', 160, array['Identificar y priorizar tareas repetitivas candidatas a simplificación o automatización.','Diseñar un flujo de trabajo con IA que mantenga puntos de control humano.','Elaborar informes y reportes periódicos con apoyo de IA de forma confiable.','Organizar el trabajo personal y del equipo con herramientas asistidas.','Medir resultados con una línea base e indicadores de tiempo, calidad y adopción.']::text[], array['IA-002 ChatGPT y herramientas de IA para el trabajo.','IA-004 Inteligencia artificial responsable y confidencialidad.']::text[], array['Mejora de procesos con IA','Gestión del tiempo','Medición de resultados']::text[], 75, null, false, null, '{"references":[{"title":"Artificial Intelligence Risk Management Framework (AI RMF 1.0)","publisher":"National Institute of Standards and Technology (NIST, EE. UU.)","year":2023,"url":"https://www.nist.gov/itl/ai-risk-management-framework"},{"title":"OECD AI Principles","publisher":"Organización para la Cooperación y el Desarrollo Económicos (OCDE)","url":"https://oecd.ai/en/ai-principles"},{"title":"The 7 Habits of Highly Effective People (matriz urgente/importante)","publisher":"Stephen R. Covey. Free Press","year":1989}],"resources":[{"title":"Plantilla de inventario de tareas","description":"Registro de frecuencia, tiempo, tipo, riesgo y valor, con cálculo de tiempo mensual."},{"title":"Matriz de priorización impacto/facilidad","description":"Herramienta para elegir las primeras iniciativas."},{"title":"Plantilla de diseño de flujo con IA (6 pasos)","description":"Incluye punto de control humano y excepciones."},{"title":"Tablero de medición de piloto","description":"Línea base, indicadores, costos y criterio de decisión."}],"updated_at":"2026-12-02"}'::jsonb, '1.0.0', 'in_review', true);
insert into public.course_modules (id, course_id, position, title, summary) values ('702b06f9-ae19-4a32-abff-e90131567dae', '1918e620-5a51-4073-ac29-a6a81ce99a8f', 1, 'Identificación de tareas repetitivas', 'Las mejores oportunidades están en tareas frecuentes, basadas en reglas o en texto, que consumen tiempo y tienen un resultado verificable. Un inventario de tareas con frecuencia, tiempo, riesgo y valor permite priorizar dónde aplicar IA primero.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('9557fdac-c8a3-4dad-a888-f5d9a8f07ad5', '702b06f9-ae19-4a32-abff-e90131567dae', 1, 'Inventario y priorización de tareas', '## ¿Qué tareas son buenas candidatas?

| Característica | Ejemplos |
|---|---|
| Frecuentes | Respuestas a consultas similares, reportes semanales |
| Basadas en texto | Redactar, resumir, clasificar, traducir |
| Con reglas claras | Verificar que un formulario esté completo |
| Que consumen tiempo pero aportan poco valor | Copiar datos entre sistemas, dar formato |
| Con resultado verificable | Una minuta, una clasificación, un borrador |

**Malas candidatas** (al menos al comienzo): decisiones de alto impacto sobre personas, tareas que requieren juicio experto sin posibilidad de verificación, procesos con datos restringidos sin herramienta aprobada.

## Inventario de tareas

Durante una o dos semanas, registre:

| Tarea | Frecuencia | Tiempo por vez | Tiempo mensual | Tipo | Riesgo | Valor percibido |
|---|---|---|---|---|---|---|

**Tiempo mensual** = frecuencia mensual × tiempo por vez.

## Matriz de priorización

Ubique cada tarea según **impacto** (tiempo ahorrable, mejora de calidad) y **facilidad** (herramientas disponibles, datos permitidos, complejidad):

- **Alto impacto / alta facilidad:** comenzar aquí (victorias rápidas).
- **Alto impacto / baja facilidad:** planificar como proyecto.
- **Bajo impacto / alta facilidad:** hacer si sobra tiempo.
- **Bajo impacto / baja facilidad:** descartar.

## Primero simplificar, después automatizar

Antes de aplicar IA, pregunte: **¿esta tarea es necesaria? ¿Se puede eliminar o simplificar?** Automatizar un proceso innecesario solo produce desperdicio más rápido.', 'Un equipo de cuentas por cobrar registró sus tareas durante dos semanas. Descubrió que redactar recordatorios de pago personalizados le llevaba 18 horas al mes. Con plantillas e IA para borradores que luego revisaban, bajó a 5 horas, y la tasa de respuesta de los clientes no cambió.', null, 'Registre durante cinco días hábiles sus tareas repetitivas con frecuencia y tiempo. Calcule el tiempo mensual y ubique las cinco principales en la matriz de priorización.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('ccc2e5c9-271d-43eb-ac67-ad2be642a243', '1918e620-5a51-4073-ac29-a6a81ce99a8f', '702b06f9-ae19-4a32-abff-e90131567dae', 'module', 'Evaluación: Identificación de tareas repetitivas');
insert into public.questions (id, assessment_id, position, prompt, options) values ('276fab0e-f015-4d59-a26a-972141edc37b', 'ccc2e5c9-271d-43eb-ac67-ad2be642a243', 1, '¿Cuál es una buena tarea candidata para IA?', '["Aprobar pagos sin control","Decidir despidos","Firmar contratos","Redactar borradores de respuestas frecuentes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('276fab0e-f015-4d59-a26a-972141edc37b', 3, 'Es frecuente, basada en texto y verificable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('29456798-dbde-4c5e-a922-ac849cbb65a2', 'ccc2e5c9-271d-43eb-ac67-ad2be642a243', 2, 'Una tarea toma 15 minutos y se hace 40 veces al mes. ¿Cuál es su tiempo mensual?', '["40 horas","6 horas","10 horas","4 horas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('29456798-dbde-4c5e-a922-ac849cbb65a2', 2, '15 × 40 = 600 minutos = 10 horas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b94407e3-3c80-469b-a0f0-5698ca51ea3e', 'ccc2e5c9-271d-43eb-ac67-ad2be642a243', 3, '¿Por dónde conviene comenzar según la matriz?', '["Bajo impacto y baja facilidad","Las tareas de mayor riesgo","Alto impacto y alta facilidad","Cualquier tarea"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b94407e3-3c80-469b-a0f0-5698ca51ea3e', 2, 'Generan resultados rápidos y aprendizaje.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0e668546-5d7d-4ac1-a823-04a9da285c33', 'ccc2e5c9-271d-43eb-ac67-ad2be642a243', 4, '¿Qué preguntar antes de automatizar una tarea?', '["Nada","Si se puede eliminar o simplificar","Cuánto cuesta la computadora","Quién la inventó"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0e668546-5d7d-4ac1-a823-04a9da285c33', 1, 'Automatizar lo innecesario es desperdicio.');
insert into public.course_modules (id, course_id, position, title, summary) values ('d2a9fc45-2e4c-4629-ae53-7666f6142daf', '1918e620-5a51-4073-ac29-a6a81ce99a8f', 2, 'Automatización de procesos con control humano', 'La automatización con IA combina tres niveles: asistencia (la IA sugiere, la persona hace), semiautomatización (la IA prepara, la persona aprueba) y automatización supervisada (el sistema actúa con controles y revisión por muestreo). El nivel depende del riesgo de la tarea.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('b5f6bb13-6996-45c1-a006-54b32085aeb6', 'd2a9fc45-2e4c-4629-ae53-7666f6142daf', 1, 'Diseñar flujos de trabajo con IA', '## Niveles de automatización

| Nivel | Descripción | Ejemplo |
|---|---|---|
| 1. Asistencia | La persona usa la IA como ayuda puntual | Pedir un borrador de correo |
| 2. Semiautomatización | Un flujo prepara el resultado; la persona revisa y aprueba | Clasificación automática de reclamos con validación del analista |
| 3. Automatización supervisada | El sistema ejecuta; las personas controlan por muestreo y excepciones | Etiquetado de documentos internos de bajo riesgo |

Cuanto mayor el **riesgo** (clientes, dinero, personas, seguridad, cumplimiento), **más control humano** se requiere.

## Herramientas habituales

- Funciones de IA integradas en el correo, la suite de oficina, el CRM o la mesa de ayuda.
- Plataformas de automatización de flujos (conectan aplicaciones con reglas "si ocurre esto, haz aquello").
- Asistentes corporativos con acceso controlado a documentos internos.

Use solo las aprobadas por la empresa y con el área de tecnología involucrada.

## Diseño de un flujo en 6 pasos

1. **Describir el proceso actual** (entradas, pasos, salidas, responsables, tiempos).
2. **Marcar** qué pasos son candidatos para IA.
3. **Definir el punto de control humano**: quién revisa, qué revisa y con qué criterio.
4. **Definir excepciones**: qué casos van siempre a una persona (montos altos, clientes clave, baja confianza).
5. **Probar** con casos reales anonimizados y medir.
6. **Documentar** el flujo, responsables y cómo detenerlo si falla.

## Errores frecuentes

- Automatizar sin dueño del proceso.
- No prever qué pasa cuando la IA se equivoca.
- Eliminar la revisión humana porque "funcionó bien la primera semana".
- Conectar herramientas a datos sensibles sin evaluación de seguridad.', 'La mesa de ayuda interna de una empresa clasifica los pedidos con IA y propone una respuesta para consultas frecuentes (nivel 2). Los pedidos sobre accesos, bajas de usuarios o seguridad se derivan siempre a un técnico. Mensualmente se revisa una muestra de clasificaciones.', 'Un área de compras quiere que la IA lea las facturas de proveedores, las cargue al sistema y las apruebe automáticamente si el monto coincide con la orden de compra. Identifique los riesgos (incluidos los de fraude, ver CS-005), proponga el nivel de automatización adecuado y los puntos de control.', 'Dibuje el flujo de una tarea priorizada en el módulo anterior aplicando los seis pasos, y marque claramente el punto de control humano y las excepciones.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('9d97f4ec-14f7-4935-a26f-83d2de362d86', '1918e620-5a51-4073-ac29-a6a81ce99a8f', 'd2a9fc45-2e4c-4629-ae53-7666f6142daf', 'module', 'Evaluación: Automatización de procesos con control humano');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ebebe5c4-5c5b-4b43-a225-234eee526395', '9d97f4ec-14f7-4935-a26f-83d2de362d86', 1, 'En la semiautomatización:', '["El cliente aprueba","La IA decide sola sin revisión","La IA prepara y una persona revisa y aprueba","No se usa IA"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ebebe5c4-5c5b-4b43-a225-234eee526395', 2, 'Combina eficiencia con control humano.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9743f781-4fe5-4d63-a546-6a27568ccb7c', '9d97f4ec-14f7-4935-a26f-83d2de362d86', 2, '¿Qué determina el nivel de control humano necesario?', '["La hora del día","El color de la herramienta","El riesgo de la tarea","El tamaño del archivo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9743f781-4fe5-4d63-a546-6a27568ccb7c', 2, 'A mayor riesgo, más control.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('1e76be91-0595-4aa8-a933-64a99fbaad50', '9d97f4ec-14f7-4935-a26f-83d2de362d86', 3, '¿Qué son las excepciones en un flujo automatizado?', '["Días feriados","Errores sin importancia","Casos que se ignoran","Casos que siempre deben ir a una persona"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('1e76be91-0595-4aa8-a933-64a99fbaad50', 3, 'Por ejemplo, montos altos o clientes clave.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('2d3d170d-aa0d-410c-a3db-7a462be51d5b', '9d97f4ec-14f7-4935-a26f-83d2de362d86', 4, '¿Cuál es un error frecuente al automatizar?', '["Eliminar la revisión humana tras una semana sin errores","Definir un dueño del proceso","Probar con casos reales anonimizados","Documentar el flujo"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('2d3d170d-aa0d-410c-a3db-7a462be51d5b', 0, 'El buen desempeño inicial no garantiza ausencia de errores.');
insert into public.course_modules (id, course_id, position, title, summary) values ('693bde2d-e5cb-4ea8-a9f8-cba8cb7286b5', '1918e620-5a51-4073-ac29-a6a81ce99a8f', 3, 'Elaboración de informes y organización del trabajo', 'La IA acelera los informes periódicos cuando los datos provienen de fuentes confiables, la estructura está estandarizada y las conclusiones las valida una persona. También ayuda a planificar, priorizar y preparar reuniones, siempre que se mantenga el criterio propio sobre prioridades.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('764aeb7c-1729-4c6e-adc5-366afb472953', '693bde2d-e5cb-4ea8-a9f8-cba8cb7286b5', 1, 'Informes confiables en menos tiempo', '## Flujo recomendado para informes periódicos

1. **Datos de fuentes oficiales** (sistema, planilla controlada). La IA no inventa ni completa datos faltantes.
2. **Cálculos** en la herramienta de datos (planilla, sistema de reportes), no "a ojo" de la IA.
3. **Estructura fija** del informe: resumen, indicadores, variaciones, causas, acciones.
4. **IA para redactar**: a partir de la tabla de indicadores y las notas del responsable, redacta el texto con la estructura definida.
5. **Validación** del responsable: cifras, interpretación y conclusiones.

## Instrucción modelo

*"Con la tabla de indicadores del mes (entre etiquetas) y mis notas sobre causas, redacta el informe mensual con las secciones: Resumen (3 líneas), Indicadores destacados, Desvíos y causas, Acciones propuestas. No calcules nuevos valores ni agregues causas que no estén en mis notas; si falta información, márcala con [COMPLETAR]."*

## Qué no delegar

- La **interpretación final** y las recomendaciones a la dirección.
- La **validación** de cifras.
- La decisión sobre qué **comunicar** y a quién.', 'El jefe de producción de una planta de envases preparaba su informe semanal en dos horas. Con la estructura fija, la tabla exportada del sistema y la IA para redactar, lo hace en 40 minutos, dedicando ese tiempo a revisar las causas con su equipo.', null, 'Defina la estructura fija de un informe periódico de su área y redacte la instrucción modelo correspondiente.', 20);
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('cf47be33-40d3-4995-a5b8-8fe5da1a198b', '693bde2d-e5cb-4ea8-a9f8-cba8cb7286b5', 2, 'Organizar el trabajo', '## Usos para la organización personal y del equipo

- **Planificar la semana:** a partir de una lista de pendientes con fechas, pedir una propuesta de agenda por bloques.
- **Priorizar:** clasificar tareas por urgencia e importancia (matriz de Eisenhower), revisando usted el resultado.
- **Preparar reuniones:** agenda con objetivos y tiempos; preguntas clave; materiales previos.
- **Después de las reuniones:** minutas con acuerdos, responsables y fechas a partir de sus notas o de una transcripción autorizada.
- **Dividir proyectos** en tareas y estimar esfuerzos como punto de partida.
- **Correo:** resumir hilos largos, proponer respuestas, identificar pendientes.

## Cuidados

- Las herramientas de **transcripción y resumen de reuniones** requieren informar y, cuando corresponda, obtener el consentimiento de los participantes; respete la política de la empresa.
- La IA **no conoce sus prioridades** estratégicas: valide siempre la priorización.
- No convierta la organización en otra tarea: use plantillas simples y constantes.

## Hábitos de productividad que la IA potencia (pero no reemplaza)

- Bloques de concentración sin interrupciones.
- Revisión semanal de pendientes.
- Acuerdos claros al cierre de cada reunión.
- Decir "no" o renegociar plazos cuando la carga excede la capacidad.', null, 'Una coordinadora usa una herramienta para transcribir y resumir automáticamente todas las reuniones del equipo, incluidas las conversaciones individuales de desempeño, sin avisar a los participantes. ¿Qué problemas identifica? ¿Cómo debería usar la herramienta?', 'Pida a la herramienta aprobada que organice su lista de pendientes de la próxima semana en una agenda por bloques. Ajuste la propuesta según sus prioridades reales.', 20);
insert into public.assessments (id, course_id, module_id, kind, title) values ('f1558bdb-1908-4baa-abc0-3d18bb5e7ffc', '1918e620-5a51-4073-ac29-a6a81ce99a8f', '693bde2d-e5cb-4ea8-a9f8-cba8cb7286b5', 'module', 'Evaluación: Elaboración de informes y organización del trabajo');
insert into public.questions (id, assessment_id, position, prompt, options) values ('9bf6a529-e4cd-4a46-a023-1c029be55591', 'f1558bdb-1908-4baa-abc0-3d18bb5e7ffc', 1, 'En un informe asistido por IA, ¿dónde deben hacerse los cálculos?', '["Se inventan si faltan","No hacen falta","En la herramienta de datos (planilla o sistema)","Los estima la IA"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('9bf6a529-e4cd-4a46-a023-1c029be55591', 2, 'Asegura exactitud y trazabilidad.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('a5989db8-4e25-458f-aeca-7a8e20c7d330', 'f1558bdb-1908-4baa-abc0-3d18bb5e7ffc', 2, '¿Qué no se debe delegar a la IA en un informe?', '["Dar formato","Organizar secciones","Corregir ortografía","La validación de cifras y las conclusiones finales"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('a5989db8-4e25-458f-aeca-7a8e20c7d330', 3, 'La responsabilidad analítica es del responsable.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('176f51fa-7544-4f41-a962-031cda1fe4ef', 'f1558bdb-1908-4baa-abc0-3d18bb5e7ffc', 3, 'Antes de transcribir una reunión con IA, conviene:', '["Hacerlo en secreto","Informar a los participantes y respetar la política","Publicar la transcripción","Grabar solo a algunos"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('176f51fa-7544-4f41-a962-031cda1fe4ef', 1, 'Protege la privacidad y la confianza.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0f1c2155-e511-4675-a8f8-bf408e308388', 'f1558bdb-1908-4baa-abc0-3d18bb5e7ffc', 4, '¿Qué marca [COMPLETAR] en la instrucción modelo?', '["Información faltante que el responsable debe agregar","Un error de la IA","Datos inventados","El título"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0f1c2155-e511-4675-a8f8-bf408e308388', 0, 'Evita que la IA complete con suposiciones.');
insert into public.course_modules (id, course_id, position, title, summary) values ('d0fc7b4c-fa73-46fe-ae33-5ebc628d1dad', '1918e620-5a51-4073-ac29-a6a81ce99a8f', 4, 'Medición de resultados', 'Sin medición no hay mejora demostrable. Se establece una línea base antes del cambio y se miden tiempo, calidad, adopción y satisfacción. Los resultados se comparan con honestidad, incluidos los costos y el tiempo de revisión, para decidir si escalar, ajustar o abandonar la iniciativa.');
insert into public.lessons (id, module_id, position, title, content_md, business_example, case_study, activity, estimated_minutes) values ('42271c3c-91de-47f1-af02-e17fe2de31c1', 'd0fc7b4c-fa73-46fe-ae33-5ebc628d1dad', 1, 'Indicadores y retorno', '## Línea base

Antes de cambiar el proceso, mida durante un período representativo:
- **Tiempo** por tarea o por ciclo.
- **Volumen** procesado.
- **Calidad:** errores, retrabajos, reclamos.
- **Satisfacción** de clientes internos o externos (si aplica).

## Indicadores después del cambio

| Dimensión | Indicador | Ejemplo |
|---|---|---|
| Tiempo | Minutos por tarea (incluida la revisión) | De 15 a 6 minutos por respuesta |
| Calidad | Tasa de errores o correcciones | Correcciones del revisor por cada 100 documentos |
| Volumen | Tareas procesadas por persona | Consultas resueltas por día |
| Adopción | % del equipo que usa el flujo | 8 de 10 analistas |
| Satisfacción | Encuesta breve | Satisfacción del cliente interno |
| Costo | Licencias, consumo, horas de configuración | USD por mes |

> Incluya siempre el **tiempo de revisión**: un borrador que se genera en 10 segundos pero requiere 20 minutos de corrección quizás no ahorre tiempo.

## Cálculo simple del ahorro

**Horas ahorradas al mes** = (tiempo antes − tiempo después) × cantidad mensual de tareas.

Ejemplo: (15 − 6) minutos × 400 respuestas = 3.600 minutos = **60 horas al mes**.

Compare con los **costos** (licencias, consumo, configuración, capacitación) para estimar el retorno.

## Decidir con datos

- **Escalar** si mejora tiempo y calidad con riesgos controlados.
- **Ajustar** si el tiempo mejora pero la calidad empeora (más revisión, mejores instrucciones).
- **Abandonar** si no hay beneficio neto o los riesgos superan el ahorro.

## Comunicar resultados

Informe a la jefatura con datos: línea base, resultados, costos, riesgos y próximos pasos. Reconozca al equipo y comparta lo aprendido con otras áreas.', 'El área de RRHH de una empresa de servicios midió durante un mes el tiempo de redacción de descripciones de cargo (promedio 90 minutos). Con IA y revisión bajó a 35 minutos, sin aumento de correcciones de la gerencia. Con 12 descripciones mensuales, ahorró 11 horas al mes y decidió extender la práctica a los avisos de empleo.', 'Un equipo informa que "la IA nos ahorra muchísimo tiempo", pero no tiene mediciones. La gerencia debe decidir si contratar licencias para 50 personas. Diseñe un piloto de un mes con línea base, indicadores y criterio de decisión.', 'Para la tarea que diseñó en el módulo 2, defina la línea base, tres indicadores y el criterio para decidir si escalarla.', 25);
insert into public.assessments (id, course_id, module_id, kind, title) values ('50f4ef1c-080e-4f91-a5e2-a0c4d50fe3bd', '1918e620-5a51-4073-ac29-a6a81ce99a8f', 'd0fc7b4c-fa73-46fe-ae33-5ebc628d1dad', 'module', 'Evaluación: Medición de resultados');
insert into public.questions (id, assessment_id, position, prompt, options) values ('c012b610-e479-4030-a697-fc7ce880363d', '50f4ef1c-080e-4f91-a5e2-a0c4d50fe3bd', 1, '¿Qué es la línea base?', '["Un tipo de gráfico","La primera línea de un informe","La medición del proceso antes del cambio","La meta final"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('c012b610-e479-4030-a697-fc7ce880363d', 2, 'Permite comparar el antes y el después.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('ab6af73f-ef63-4e4f-acdd-c3452b6723cb', '50f4ef1c-080e-4f91-a5e2-a0c4d50fe3bd', 2, 'Una tarea pasa de 20 a 8 minutos y se hace 300 veces al mes. ¿Cuántas horas se ahorran?', '["36 horas","100 horas","24 horas","60 horas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('ab6af73f-ef63-4e4f-acdd-c3452b6723cb', 3, '(20 − 8) × 300 = 3.600 minutos = 60 horas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('b2c836a2-d778-457c-abba-8fb5e92cda27', '50f4ef1c-080e-4f91-a5e2-a0c4d50fe3bd', 3, '¿Por qué incluir el tiempo de revisión?', '["No es necesario","Por formalidad","Porque puede reducir o anular el ahorro aparente","Para aumentar el ahorro"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('b2c836a2-d778-457c-abba-8fb5e92cda27', 2, 'El tiempo total incluye generar y revisar.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('6b3421cb-b110-4555-a541-5a190641e6ab', '50f4ef1c-080e-4f91-a5e2-a0c4d50fe3bd', 4, 'Si el tiempo mejora pero aumentan los errores, conviene:', '["Eliminar la revisión","Escalar de inmediato","Ignorar los errores","Ajustar instrucciones y revisión antes de escalar"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('6b3421cb-b110-4555-a541-5a190641e6ab', 3, 'La calidad no debe sacrificarse.');
insert into public.assessments (id, course_id, kind, title, questions_per_attempt, max_attempts) values ('74671598-7a5e-426a-a4a0-847ad36d40ce', '1918e620-5a51-4073-ac29-a6a81ce99a8f', 'final', 'Evaluación final: Productividad y automatización con IA', 10, 3);
insert into public.questions (id, assessment_id, position, prompt, options) values ('82d10e44-f21f-4cdb-a818-3e17aea028db', '74671598-7a5e-426a-a4a0-847ad36d40ce', 1, '¿Qué característica hace que una tarea sea buena candidata para IA?', '["Ser poco frecuente y de alto riesgo","Requerir juicio experto sin verificación","Ser frecuente, basada en texto y verificable","Involucrar datos restringidos sin herramienta aprobada"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('82d10e44-f21f-4cdb-a818-3e17aea028db', 2, 'Permite beneficios con riesgo controlado.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('505e1540-9fd3-4e66-a730-9d9288e91462', '74671598-7a5e-426a-a4a0-847ad36d40ce', 2, '¿Qué indica "primero simplificar, después automatizar"?', '["Eliminar o simplificar pasos innecesarios antes de aplicar IA","Comprar herramientas simples","Que no hay que automatizar","Automatizar todo rápido"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('505e1540-9fd3-4e66-a730-9d9288e91462', 0, 'Evita automatizar desperdicios.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('e7429fee-5c80-440d-ad51-f01299d12b92', '74671598-7a5e-426a-a4a0-847ad36d40ce', 3, 'Un flujo clasifica reclamos y un analista valida. ¿Qué nivel es?', '["Automatización total sin control","Semiautomatización","Asistencia","Ninguno"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('e7429fee-5c80-440d-ad51-f01299d12b92', 1, 'La IA prepara y la persona aprueba.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4faf409d-2151-42f4-a739-02626d09d0dc', '74671598-7a5e-426a-a4a0-847ad36d40ce', 4, '¿Qué casos deberían ir siempre a una persona en un flujo de pagos?', '["Montos altos, cambios de datos bancarios y excepciones","Solo los pagos pequeños","Ninguno","Solo los lunes"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4faf409d-2151-42f4-a739-02626d09d0dc', 0, 'Son casos de alto riesgo y fraude.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0a6980ba-af53-40f6-aec2-90f2a1882558', '74671598-7a5e-426a-a4a0-847ad36d40ce', 5, 'En un informe mensual asistido por IA, ¿quién valida las conclusiones?', '["El responsable del informe","Nadie","El proveedor","La IA"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0a6980ba-af53-40f6-aec2-90f2a1882558', 0, 'La responsabilidad analítica es humana.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('bb99e8b1-1f8d-4d3c-a55b-7c8065084dc2', '74671598-7a5e-426a-a4a0-847ad36d40ce', 6, '¿Qué cuidado exige la transcripción automática de reuniones?', '["Publicarla siempre","Informar a los participantes y respetar la política de la empresa","Ninguno","Hacerla solo en secreto"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('bb99e8b1-1f8d-4d3c-a55b-7c8065084dc2', 1, 'Protege privacidad y confianza.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('27a8d479-b264-4ec9-a2c2-1b86febacd71', '74671598-7a5e-426a-a4a0-847ad36d40ce', 7, '¿Qué dimensión mide el porcentaje del equipo que usa el nuevo flujo?', '["Volumen","Costo","Adopción","Calidad"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('27a8d479-b264-4ec9-a2c2-1b86febacd71', 2, 'Una mejora que nadie usa no genera resultados.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('266bf5a8-52fe-4531-a475-2270dace240f', '74671598-7a5e-426a-a4a0-847ad36d40ce', 8, 'Una tarea de 12 minutos baja a 4 y se hace 150 veces al mes. Horas ahorradas:', '["30 horas","8 horas","20 horas","12 horas"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('266bf5a8-52fe-4531-a475-2270dace240f', 2, '(12 − 4) × 150 = 1.200 minutos = 20 horas.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('4e103e01-cbf0-4a9e-a91e-59dd2287b8eb', '74671598-7a5e-426a-a4a0-847ad36d40ce', 9, '¿Qué hacer si una iniciativa no muestra beneficio neto?', '["Escalarla igual","Aumentar las licencias","Ocultar los datos","Abandonarla o replantearla"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('4e103e01-cbf0-4a9e-a91e-59dd2287b8eb', 3, 'Las decisiones deben basarse en datos.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('00797d6b-f0f5-4698-ab55-ab2b3a7f4a2d', '74671598-7a5e-426a-a4a0-847ad36d40ce', 10, '¿Qué herramientas de automatización deben usarse?', '["Las aprobadas por la empresa, con tecnología involucrada","Las de uso personal","Extensiones desconocidas","Cualquiera gratuita"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('00797d6b-f0f5-4698-ab55-ab2b3a7f4a2d', 0, 'Garantiza seguridad y soporte.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('dcb93619-10a4-4aac-aefa-edf6f1e8d9c8', '74671598-7a5e-426a-a4a0-847ad36d40ce', 11, '¿Qué error es frecuente al automatizar?', '["Probar con casos reales","Documentar el flujo","Definir un dueño","No prever qué pasa cuando la IA se equivoca"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('dcb93619-10a4-4aac-aefa-edf6f1e8d9c8', 3, 'Todo flujo necesita manejo de errores.');
insert into public.questions (id, assessment_id, position, prompt, options) values ('0d2a71dc-e9bd-447c-a944-de48856c1a8d', '74671598-7a5e-426a-a4a0-847ad36d40ce', 12, '¿Qué debe incluir la comunicación de resultados a la jefatura?', '["Solo el nombre de la herramienta","Línea base, resultados, costos, riesgos y próximos pasos","Nada","Solo opiniones"]'::jsonb);
insert into public.question_keys (question_id, correct_option, explanation) values ('0d2a71dc-e9bd-447c-a944-de48856c1a8d', 1, 'Permite decidir con información completa.');

commit;
