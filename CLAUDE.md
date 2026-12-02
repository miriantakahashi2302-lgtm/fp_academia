# CLAUDE.md — guía para agentes de código

Proyecto: **FP Academia Corporativa** (`fp-academia-corporativa`), SaaS B2B multiempresa de capacitación. Idioma del producto, contenido, mensajes de error, commits y documentación: **español profesional neutro (usted)**.

## Comandos
- `npm run lint && npm run typecheck && npm test && npm run test:db && npm run build` antes de cada commit.
- `npm run test:db` necesita PostgreSQL ≥ 15 en `TEST_DATABASE_URL` (crea y borra bases efímeras).
- Tras editar `/content`, ejecutar `npm run seed:build` y commitear `supabase/seed.sql`.

## Reglas no negociables
1. **Aislamiento multiempresa en la base de datos.** Toda tabla con datos de clientes lleva `tenant_id`, RLS habilitado y forzado, y políticas basadas en `app.*`. Nunca confiar en filtros del frontend.
2. **Toda tabla nueva** necesita políticas RLS y pruebas en `tests/db/` que verifiquen que otra empresa no puede leer ni escribir.
3. `createAdminClient()` (service_role) omite RLS: usarlo solo en servidor y **después** de `requireCapability`/`requirePlatformAdmin`, acotando siempre por `tenant_id`.
4. Los alumnos no escriben tablas directamente: usan RPC (`complete_lesson`, `submit_assessment`). La clave de respuestas (`question_keys`) nunca se expone a alumnos.
5. Funciones `SECURITY DEFINER` siempre con `set search_path = public, pg_temp`. Revocar `execute` a `public` en funciones con efectos.
6. Migraciones nuevas: archivos nuevos con timestamp; nunca editar migraciones ya desplegadas.
7. No almacenar secretos en el repositorio. Variables documentadas en `.env.example`.
8. Contenido de cursos: original, sin copiar cursos comerciales, sin inventar normas ni referencias. Cursos regulatorios con `isRegulatory` y advertencia. Cargar como `in_review`; publicar solo tras revisión.
9. Salida de IA = borrador con revisión humana; validar con zod; delimitar el texto del usuario; registrar consumo en `ai_usage` y respetar la cuota.
10. Markdown de lecciones solo vía `renderMarkdown` (escapa HTML).

## Mapa rápido
- Autorización app: `src/lib/auth/session.ts`, `src/lib/auth/permissions.ts`.
- SQL: `supabase/migrations/*` (0003 = RLS, 0004 = RPC).
- Rutas de empresa: `src/app/empresa/[slug]/(app)/…` (layout exige membresía).
