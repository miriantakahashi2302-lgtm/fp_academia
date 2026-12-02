# Arquitectura y decisiones (ADR)

## Vista general
```
Navegador ──► Next.js (Vercel)
               ├─ Server Components / Server Actions  ──► Supabase (cliente con sesión → RLS)
               ├─ Rutas API (PDF, CSV, cron, salud)    ──► Supabase service_role (solo tras autorizar)
               ├─ Capa IA (src/lib/ai) ──► Anthropic | OpenAI-compatible | mock
               └─ Correo (src/lib/email) ──► Resend
Supabase: PostgreSQL (RLS + RPC) · Auth · Storage privado
```

La autorización tiene **dos capas**: (1) la app verifica capacidades por rol para no mostrar ni ejecutar acciones indebidas; (2) **la base de datos es la autoridad final** mediante RLS. Aunque la capa 1 fallara, la 2 impide el acceso entre empresas.

## ADR-001 — Multi-tenant con base compartida y RLS
**Decisión:** una sola base con `tenant_id` en cada tabla y RLS forzado. **Motivo:** alta de clientes sin instalaciones ni código, bajo costo operativo, migraciones únicas. **Alternativas:** base o esquema por cliente (más aislamiento físico, mucho más costo y operación). **Mitigación:** pruebas automáticas de aislamiento en CI; integridad referencial entre empresas validada por triggers.

## ADR-002 — Supabase como proveedor, PostgreSQL estándar como contrato
Toda la lógica crítica vive en SQL estándar (migraciones, RLS, funciones). Dependencias específicas de Supabase: `auth.uid()`, `auth.users`, Storage. Para migrar a otro proveedor basta con proveer equivalentes (ver `supabase/tests/local_shim.sql`, que ya emula lo mínimo y permite correr todo en PostgreSQL puro).

## ADR-003 — Lógica sensible en RPC `SECURITY DEFINER`
Calificación, progreso, emisión de certificados, verificación pública y accesos de soporte se implementan como funciones en la base. El alumno no puede escribir intentos, certificados ni progreso directamente, ni leer la clave de respuestas.

## ADR-004 — Contenido de la biblioteca como código
Los cursos se escriben en TypeScript tipado (`/content`), se validan con reglas editoriales (`content/validate.ts`) y se compilan a `supabase/seed.sql` con IDs deterministas. Ventajas: revisión por pull request, historial de versiones, despliegues reproducibles. Las opciones se mezclan de forma determinista para evitar patrones en la respuesta correcta.

## ADR-005 — IA desacoplada del proveedor
Interfaz `AiProvider` con implementaciones Anthropic, OpenAI-compatible y mock. Selección por variable de entorno. Las salidas se validan con zod, se tratan como borrador y requieren revisión humana. Consumo registrado en `ai_usage` y limitado por la cuota del plan.

## ADR-006 — Funcionarios sin correo
Cuenta de Supabase Auth con correo técnico no entregable (dominio reservado `.invalid`, derivado por hash de empresa+documento) y código de acceso como contraseña. Se aprovechan hash de contraseñas, sesiones y limitación de intentos de Supabase sin construir autenticación propia.

## ADR-007 — Tareas en segundo plano
Para minimizar costos: Vercel Cron diario invoca `/api/cron/recordatorios` (protegido por `CRON_SECRET`). La tabla `jobs` queda preparada para una cola si el volumen lo exige (p. ej. importaciones de decenas de miles de filas, envíos masivos).

## ADR-008 — URL por empresa
`/empresa/<slug>` en todos los planes. Planes superiores: `tenants.custom_domain` preparado para resolver la empresa por host en el middleware (pendiente, ver roadmap).

## Costos mensuales estimados de infraestructura (referenciales, verificar precios vigentes)
Supabase Pro + Vercel Pro + Resend con plan inicial: orden de magnitud de decenas de USD/mes para los primeros clientes; IA variable según uso y acotada por cuotas de plan.
