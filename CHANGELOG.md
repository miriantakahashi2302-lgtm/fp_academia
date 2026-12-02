# Historial de cambios

Formato basado en [Keep a Changelog](https://keepachangelog.com/es-ES/1.1.0/); versionado semántico.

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
