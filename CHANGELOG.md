# Historial de cambios

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/); versionado semántico.

## [0.3.1] — 2026-12-03
### Agregado
- Supabase local con Docker (`npm run supabase:up`), datos de demostración (`npm run demo:seed`) y prueba de punta a punta con navegador (`npm run test:e2e`, 15 pasos).
### Corregido
- Permisos de `service_role` sobre el esquema `app` (migración 0007).
- Migración de Storage tolerante a un servicio de archivos no inicializado.
- Formulario de suscripción con vigencia desactualizada tras registrar un pago.
- Portada: un error de la base ya no deja la página en caché sin precios.
- Auditoría del cliente con descripciones en español.

## [0.3.0] — 2026-12-03
### Agregado
- Biblioteca completa: 33 cursos en 5 academias (183 lecciones, 1.017 preguntas).
- Habilidades y Desarrollo Profesional: HB-005 a HB-008.
- Calidad: CA-006 ISO 9001 (recuperado de otra sesión) y CA-008 Lean.
- Buenas Prácticas de Manufactura e Inocuidad: BM-001 a BM-006 (regulatorios, con advertencia de alcance).
- Código respaldado en GitHub (repositorio privado fp_academia).

## [0.2.0] — 2026-12-02
### Agregado
- Panel de indicadores por empresa: funcionarios y alumnos activos, cumplimiento general y a tiempo, ranking de cursos con puntaje promedio, cumplimiento por sector y por colaborador (alto/medio/bajo), tendencia mensual, certificados por vencer. El supervisor ve solo a su equipo.
- Solicitudes de cursos con apoyos de colegas y respuesta de administración/RRHH.
- Consola de Fusión Profesional: clientes con vigencia y uso de licencias, ficha de cliente (suscripción, límites especiales, pagos e historial), planes y precios administrables.
- Moneda por plan (guaraníes por defecto); la portada lee los planes desde la base.
- Vigencia automática de suscripciones con días de gracia por plan.
- Academia 5 Habilidades y Desarrollo Profesional (HB-001 a HB-008 en catálogo).
- Cursos: CS-002 a CS-006, IA-001 a IA-005, CA-002 a CA-005, CA-007, HB-001 a HB-004 (21 completos).
- Bloques de código en el contenido de lecciones; exportación HTML de cursos para revisión editorial.

## [0.1.0] — 2026-12-02
### Agregado
- Esquema multiempresa en PostgreSQL con RLS forzado en todas las tablas, roles por empresa y superadministrador.
- Acceso excepcional de soporte justificado, temporal (≤ 24 h) y auditado.
- Límites de plan (usuarios, IA, almacenamiento) y bloqueo de escrituras por suscripción inactiva.
- Funcionarios: alta individual, importación CSV con validación previa, historial de cambios, acceso sin correo (documento + código).
- Cursos globales y propios, módulos, lecciones, evaluaciones por módulo y final con banco de preguntas y muestreo.
- Calificación en servidor, intentos máximos, retroalimentación sin revelar respuestas mientras queden intentos.
- Certificados PDF con QR y página pública de verificación; vencimientos.
- Reglas de asignación automática por sector/cargo (inducción).
- Informes de cumplimiento con gráfico y exportación CSV; vista de supervisor.
- Autoría de cursos propios con flujo borrador → revisión → publicación y generación de preguntas asistida por IA.
- Consola del superadministrador: empresas, suscripciones, biblioteca global, estadísticas y auditoría.
- Recordatorios diarios por notificación y correo.
- Biblioteca: CS-001 y CA-001 completos; catálogo de 25 cursos.
- 49 pruebas automatizadas (26 de base de datos/RLS).
