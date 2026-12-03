# Roadmap

## Estado actual (v0.1.0)
Núcleo multiempresa, seguridad, ciclo completo de aprendizaje y certificación, autoría con IA, consola de superadmin. Biblioteca: **33 cursos completos en 5 academias** (pendientes de revisión editorial y técnica; 8 regulatorios requieren además revisión de especialistas). Vista de lectura en `docs/cursos/` (`npm run content:export`).

## Biblioteca — plan editorial
Cada curso: 4–8 módulos, lecciones desarrolladas, ejemplos, casos, actividades, evaluación por módulo, final ≥ 10 preguntas, referencias verificables. Validación automática en `content/validate.ts`.

| Prioridad | Cursos |
|---|---|
| 1 | ✅ CS-002 · ✅ CS-005 · ✅ IA-001 · ✅ IA-004 |
| 2 | ✅ CS-003 · ✅ CS-004 · ✅ CS-006 · ✅ IA-002 · ✅ IA-003 · ✅ IA-005 |
| 3 | ✅ CA-002 · ✅ CA-003 · ✅ CA-004 · ✅ CA-005 · ✅ CA-007 · ✅ CA-008 |
| 4 (regulatorios, revisión por especialistas) | ✅ CA-006 · ✅ BM-001 a BM-006 — redactados; pendiente revisión de especialistas |

> BM-006 (Gestión de alérgenos): la especificación recibida estaba incompleta; completar el temario. La especificación original también se interrumpe ahí, por lo que puede haber academias o requisitos adicionales no recibidos.

## Producto
- Pantalla de usuarios y roles de la empresa (asignar RRHH, instructor, supervisor, auditor).
- Carga de logo/portada y materiales a Storage desde la interfaz; control del límite de almacenamiento.
- Revocación de certificados desde la interfaz y recertificación automática al vencer.
- Gestión de competencias por cargo con brechas por funcionario.
- Centro de notificaciones en la interfaz.
- Cobro automatizado con pasarela de pago local (Paraguay) y facturación electrónica; autoservicio de alta con prueba gratuita.
- Subdominios y dominios propios (resolución por host en middleware).
- Importación de Excel (.xlsx) además de CSV; procesamiento en cola para archivos grandes.
- Panel de superadmin: planes, promociones, incidencias, consumo de IA por empresa.
- Pruebas E2E (Playwright) contra un Supabase local en CI.
- Generación asistida por IA de lecciones completas (siempre con revisión).
- Accesibilidad WCAG 2.1 AA y PWA para uso en planta.
