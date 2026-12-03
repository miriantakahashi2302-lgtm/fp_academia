# FP Academia Corporativa

**Transformamos el conocimiento en resultados.** · *Capacitar. Evaluar. Medir. Mejorar.*

Plataforma SaaS B2B multiempresa de capacitación corporativa — una solución tecnológica de **Fusión Profesional**.

Permite a cada organización gestionar a sus funcionarios, asignar cursos de una biblioteca profesional o propios, evaluar en línea, emitir certificados verificables por QR y medir el cumplimiento de sus programas de formación, en un entorno privado y aislado del resto de clientes.

## Stack

| Capa | Tecnología |
|---|---|
| Frontend y backend | Next.js 15 (App Router, Server Actions) + TypeScript |
| Estilos / UI | Tailwind CSS 4 + componentes estilo shadcn/ui |
| Base de datos, autenticación, archivos | Supabase (PostgreSQL 15+, Auth, Storage) |
| Seguridad de datos | Row Level Security + funciones `SECURITY DEFINER` |
| Gráficos | Recharts |
| PDF / QR | pdf-lib + qrcode |
| IA | Capa de abstracción (Anthropic, OpenAI-compatible, mock) |
| Correo | Resend (HTTP) |
| Pruebas | Vitest (unitarias + RLS contra PostgreSQL real) |
| Despliegue | Vercel (o cualquier host Node.js) + Vercel Cron |

## Inicio rápido

```bash
npm ci
cp .env.example .env.local      # complete las variables
npm test                         # pruebas unitarias
npm run test:db                  # pruebas RLS (requiere PostgreSQL, ver TEST_DATABASE_URL)
npm run dev
```

Base de datos en Supabase: ver [docs/DESPLIEGUE.md](docs/DESPLIEGUE.md).

## Scripts

| Script | Descripción |
|---|---|
| `npm run dev` / `build` / `start` | Desarrollo, compilación y producción |
| `npm run lint` / `typecheck` | Calidad de código |
| `npm test` | Pruebas unitarias |
| `npm run test:db` | Aislamiento multiempresa, roles y flujo de aprendizaje sobre PostgreSQL |
| `npm run seed:build` | Regenera `supabase/seed.sql` desde `/content` (valida reglas editoriales) |
| `npm run db:local` | Crea una base local con migraciones + semilla (sin Supabase) |
| `npm run supabase:up` / `supabase:down` | Supabase local en Docker para desarrollo y pruebas |
| `npm run demo:seed` | Datos de demostración (empresas, usuarios, asignaciones) |
| `npm run test:e2e` | Recorrido de punta a punta con navegador (ver [docs/PRUEBAS.md](docs/PRUEBAS.md)) |

## Estructura

```
content/            Cursos de la biblioteca global (fuente en TypeScript) y catálogo
docs/               Documentación funcional, técnica, seguridad, manuales, roadmap
scripts/            Generador de semilla y utilidades
src/app/            Rutas (landing, acceso, /empresa/[slug]/…, /admin, /verificar, API)
src/lib/            Autorización, Supabase, IA, certificados, importación, correo
supabase/migrations Esquema, RLS, RPC y Storage
supabase/seed.sql   Planes, academias y cursos (generado)
tests/              Unitarias y de base de datos
```

## Documentación

- [Funcional](docs/FUNCIONAL.md) · [Arquitectura y decisiones](docs/ARQUITECTURA.md) · [Modelo de datos](docs/MODELO_DATOS.md)
- [Seguridad](docs/SEGURIDAD.md) · [Despliegue](docs/DESPLIEGUE.md)
- [Manual del administrador](docs/MANUAL_ADMINISTRADOR.md) · [Manual del usuario](docs/MANUAL_USUARIO.md)
- [Roadmap](docs/ROADMAP.md) · [Historial de cambios](CHANGELOG.md)

© Fusión Profesional. Todos los derechos reservados.
