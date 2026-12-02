# Documentación funcional

## Propósito
FP Academia Corporativa permite a cada empresa gestionar integralmente la capacitación de sus funcionarios: inducción, cursos, evaluaciones, certificados, competencias e informes de cumplimiento, con mínima intervención de Fusión Profesional.

## Actores y capacidades

| Rol | Puede |
|---|---|
| Superadministrador (Fusión Profesional) | Alta de empresas, planes y suscripciones, biblioteca global, estadísticas comerciales, auditoría, acceso de soporte justificado |
| Administrador de empresa | Imagen institucional, funcionarios, usuarios, cursos propios (y publicarlos), activar biblioteca, asignar, certificados, informes, IA |
| Responsable de RRHH | Funcionarios, estructura, asignaciones e inducciones, certificados, informes |
| Instructor | Crear cursos, módulos, lecciones y preguntas (con IA); enviar a aprobación. No publica |
| Supervisor | Consultar capacitaciones y resultados de su equipo (directo e indirecto) |
| Funcionario | Cursos asignados, lecciones, evaluaciones, progreso, certificados, historial |
| Auditor | Solo lectura de funcionarios, resultados, certificados y auditoría de su empresa |

Un usuario puede tener varios roles y pertenecer a varias empresas.

## Flujos principales
1. **Alta de cliente** (superadmin): crea la empresa, elige plan y días de prueba, invita al administrador por correo.
2. **Configuración** (admin): colores, datos y firma de certificados.
3. **Funcionarios** (admin/RRHH): alta individual o importación CSV en dos pasos (validar → importar). Con correo reciben invitación; sin correo se genera un código de acceso que se muestra una sola vez.
4. **Biblioteca**: el admin activa cursos globales publicados.
5. **Asignación**: a funcionario, sector, cargo o a todos, con plazo. Para sector/cargo puede crearse una regla automática: los futuros ingresos o cambios de puesto reciben el curso (inducción).
6. **Aprendizaje**: el funcionario recorre lecciones (contenido, ejemplo empresarial, caso práctico, actividad), aprueba la evaluación de cada módulo y luego la final.
7. **Certificación**: al aprobar la final se emite el certificado con instantánea de datos, código y QR; vigencia configurable por curso o empresa.
8. **Seguimiento**: panel e informes por curso, exportación CSV, vista de supervisor, recordatorios automáticos antes del vencimiento y semanales si está vencido.

## Reglas de negocio
- Nota mínima por curso (o por evaluación). Intentos máximos por evaluación (por defecto 3). Al agotar intentos de la final sin aprobar, la inscripción queda “No aprobado” y puede reasignarse.
- La evaluación final exige aprobar antes todas las evaluaciones de módulo.
- Mientras queden intentos, solo se informa acierto/error; las respuestas correctas y explicaciones se muestran al aprobar o al agotar intentos.
- La final puede tomar una muestra aleatoria del banco (p. ej. 10 de 15).
- Límite de funcionarios activos por plan; las empresas suspendidas o canceladas quedan en solo lectura.
- Instructores no publican; el administrador aprueba. Los cursos globales se cargan “en revisión” y solo el superadmin los publica.
- Funcionarios desactivados pierden el acceso; su historial se conserva.
