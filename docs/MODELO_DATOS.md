# Modelo de datos

Esquema `public` (datos) y `app` (tipos y funciones de autorización). Todas las tablas tienen RLS forzado.

## Plataforma
- **plans**: planes comerciales (precios, `max_users`, `max_storage_mb`, `max_ai_tokens_month`, subdominio propio).
- **platform_admins**: usuarios de Fusión Profesional.
- **profiles**: perfil 1:1 con `auth.users` (creado por trigger).
- **support_access_grants**: accesos excepcionales a datos de un cliente (justificación ≥ 20 caracteres, máximo 24 h).
- **audit_log**: registro append-only.
- **ai_usage**: consumo de IA por empresa/usuario/función.
- **jobs**: cola de trabajos en segundo plano (solo service_role).

## Empresa
- **tenants**: identificación, razón social, RUC, país, contacto, marca (logo, portada, colores), plan, estado de suscripción, sobrescrituras de límites, configuración de certificados y notificaciones, dominio propio.
- **memberships**: (empresa, usuario, rol). Roles: `company_admin`, `hr_manager`, `instructor`, `supervisor`, `learner`, `auditor`.
- **branches, departments, sectors, positions**: estructura organizativa.
- **employees**: funcionarios (código, nombres, documento, correo opcional, foto, ingreso/egreso, estructura, supervisor, estado, vínculo con usuario, `login_without_email`).
- **employee_history**: cambios campo a campo (trigger).
- **competencies, position_competencies, employee_competencies**: competencias requeridas por cargo y nivel alcanzado.

## Aprendizaje
- **course_categories**: academias (CS, IA, CA, BM).
- **courses**: `tenant_id` nulo = biblioteca global. Objetivos, requisitos, competencias, nota mínima, vigencia del certificado, regulatorio + advertencia, referencias, versión, estado editorial.
- **course_modules → lessons**: contenido Markdown, ejemplo, caso práctico, actividad, recursos, minutos.
- **assessments**: por módulo o final; nota mínima propia, muestra por intento, intentos máximos.
- **questions** (visible) y **question_keys** (respuesta correcta y explicación; no visible para alumnos).
- **tenant_courses**: cursos globales activados por empresa.
- **assignment_rules**: asignación automática por sector/cargo.
- **enrollments**: asignación, estado, avance, plazo, nota final. Única vigente por funcionario+curso.
- **lesson_progress**, **assessment_attempts**: escritos solo por RPC.
- **certificates**: código de verificación, vencimiento, revocación e instantánea de datos.
- **notifications**: avisos en plataforma.

## Funciones principales
`complete_lesson`, `get_assessment_questions`, `submit_assessment`, `verify_certificate` (anónima), `tenant_public_info` (anónima), `grant_support_access`, `tenant_compliance`, `ai_quota`, `platform_stats`, `tenant_storage_used_mb`; internas `app.apply_assignment_rules`, `app.audit`.

## Suscripción, pagos y solicitudes (migración 0006)
- **payments**: pagos de suscripción (monto, moneda, período cubierto, método, referencia). Solo el superadministrador registra; la empresa ve su historial.
- **plans.currency / price_monthly / price_yearly / grace_days**: precios en la moneda del plan (PYG por defecto) y días de gracia tras el vencimiento.
- **course_requests / course_request_votes**: cursos sugeridos por los funcionarios y apoyos de colegas.
- Funciones: `record_payment` (extiende vigencia y reactiva), `refresh_subscription_states` (tarea diaria), `platform_tenants_overview` (consola), `tenant_dashboard` (panel de indicadores), `public_plans` (portada).
