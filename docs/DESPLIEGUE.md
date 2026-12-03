# Despliegue

> **Guía rápida sin instalar nada: [PUBLICAR.md](PUBLICAR.md).** Para desarrollo y pruebas sin un proyecto en la nube, use el Supabase local con Docker: ver [PRUEBAS.md](PRUEBAS.md).

## 1. Supabase
1. Cree un proyecto (región cercana a sus clientes, p. ej. São Paulo).
2. Instale Supabase CLI y vincule: `supabase link --project-ref <ref>`.
3. Aplique migraciones: `supabase db push` (usa `supabase/migrations`).
4. Cargue la semilla: ejecute `supabase/seed.sql` en el editor SQL o con `psql`.
5. Auth → Providers: correo habilitado; desactive el registro abierto (los usuarios se crean por invitación).
6. Auth → URL Configuration: `Site URL` = URL de producción; agregue `https://<dominio>/**` a redirecciones.
7. Auth → Email templates: tradúzcalas al español.
8. Cree el primer superadministrador: invite su correo desde Auth y ejecute
   `insert into platform_admins(user_id) select id from auth.users where email = 'su-correo';`

## 2. Vercel
1. Importe el repositorio de GitHub.
2. Configure las variables de `.env.example` (Production y Preview).
3. Despliegue. La tarea `vercel.json` ejecuta los recordatorios diariamente; Vercel envía `Authorization: Bearer $CRON_SECRET`.
4. Verifique `GET /api/health`.

## 3. Correo
Cree una cuenta en Resend, verifique su dominio (SPF/DKIM) y configure `RESEND_API_KEY` y `EMAIL_FROM`. Configure también el SMTP de Supabase Auth con el mismo proveedor para invitaciones.

## 4. Inteligencia artificial
`AI_PROVIDER=anthropic` + `ANTHROPIC_API_KEY`, o `openai` + `OPENAI_API_KEY` (opcional `OPENAI_BASE_URL`). Con `mock` la plataforma funciona sin costo.

## 5. Planes, precios y cobros
Ajuste los planes y precios (guaraníes por defecto) en `/admin/planes`. Registre los pagos desde la ficha de cada cliente en `/admin`; la tarea diaria pasa a "pago pendiente" las suscripciones vencidas y las suspende tras los días de gracia del plan.

## 6. Publicar la biblioteca
Los cursos se cargan “en revisión”. Tras la revisión editorial y técnica, publíquelos desde `/admin`.

## Migración de proveedor
Las migraciones son PostgreSQL estándar. Para otro proveedor se requiere: un `auth.uid()` que lea el usuario del JWT, la tabla `auth.users` (o equivalente) y un servicio de objetos compatible para Storage.
