-- GENERADO AUTOMÁTICAMENTE por scripts/build-seed.ts — no editar a mano.
begin;

-- Planes comerciales iniciales (precios de referencia, editables por el superadministrador)
insert into public.plans (code, name, description, price_monthly_usd, price_yearly_usd, max_users, max_storage_mb, max_ai_tokens_month, allows_custom_subdomain, features) values
  ('trial', 'Prueba gratuita', 'Prueba de 14 días con biblioteca global', 0, 0, 25, 500, 50000, false, '{"trial_days":14}'),
  ('esencial', 'Esencial', 'Pymes que inician su programa de capacitación', 49, 490, 50, 2048, 200000, false, '{}'),
  ('profesional', 'Profesional', 'Empresas en crecimiento con contenidos propios', 149, 1490, 250, 10240, 1000000, false, '{"advanced_reports":true}'),
  ('corporativo', 'Corporativo', 'Organizaciones con varias sucursales', 399, 3990, 1000, 51200, 5000000, true, '{"advanced_reports":true,"custom_domain":true,"priority_support":true}')
on conflict (code) do nothing;

-- Academias
insert into public.course_categories (id, code, name, sort_order) values ('38fdb0bd-8283-4e69-ac0f-e977ae7ebe37', 'CS', 'Ciberseguridad y Cultura Digital', 1) on conflict (code) do update set name = excluded.name;
insert into public.course_categories (id, code, name, sort_order) values ('d27c4343-1cfc-44c7-ae03-d919b463b595', 'IA', 'Inteligencia Artificial y Productividad', 2) on conflict (code) do update set name = excluded.name;
insert into public.course_categories (id, code, name, sort_order) values ('e32fe501-023b-4a03-abab-53ee8393a87e', 'CA', 'Calidad y Mejora Continua', 3) on conflict (code) do update set name = excluded.name;
insert into public.course_categories (id, code, name, sort_order) values ('28329946-8960-40ca-aeb7-ade7927ef578', 'BM', 'Buenas Prácticas de Manufactura e Inocuidad', 4) on conflict (code) do update set name = excluded.name;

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

commit;
