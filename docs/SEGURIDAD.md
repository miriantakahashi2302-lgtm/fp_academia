# Seguridad

## Controles implementados
| Riesgo | Control |
|---|---|
| Acceso entre empresas | RLS forzado en todas las tablas; triggers que impiden referencias cruzadas; 404 en lugar de 403 para no revelar existencia; pruebas automáticas |
| Escalamiento de privilegios | Matriz de capacidades + RLS; el admin de empresa no puede cambiar plan, estado ni límites (trigger); el instructor no publica |
| Acceso del proveedor a datos de clientes | El superadmin no lee datos privados salvo acceso de soporte justificado, temporal y auditado |
| Fraude en evaluaciones | Calificación en servidor; clave de respuestas inaccesible para alumnos; intentos máximos; total de preguntas no reducible omitiendo respuestas; sin revelar respuestas mientras queden intentos; muestreo aleatorio |
| Falsificación de certificados | Código aleatorio de 64 bits, verificación pública por QR, instantánea inmutable, revocación |
| XSS | Markdown propio que escapa todo HTML; solo enlaces http/https; React escapa por defecto |
| Inyección CSV | Neutralización de fórmulas al importar y exportar |
| Inyección SQL | Consultas parametrizadas (PostgREST / pg); `search_path` fijo en funciones `SECURITY DEFINER` |
| Inyección de instrucciones en IA | Contenido delimitado, salida validada con esquema, revisión humana obligatoria |
| Abuso de IA / costos | Cuota mensual por plan verificada antes de cada llamada y consumo registrado |
| Secretos | Solo en variables de entorno; `service_role` solo en servidor; `.env*` en `.gitignore` |
| Enumeración de cuentas | Mensaje genérico de error de acceso; rate limiting de Supabase Auth |
| Clickjacking y otros | `X-Frame-Options: DENY`, `nosniff`, `Referrer-Policy`, `Permissions-Policy` |
| Redirección abierta | `next` validado (solo rutas relativas) |
| Cron | `CRON_SECRET` con comparación en tiempo constante |

## Recomendaciones de operación
- Activar MFA para superadministradores y administradores de empresa (Supabase Auth).
- Configurar en Supabase: confirmación de correo, política de contraseñas (≥ 12), limitación de intentos y plantillas de correo en español.
- Rotar `SUPABASE_SERVICE_ROLE_KEY` y `CRON_SECRET` ante cualquier sospecha.
- Habilitar copias de seguridad diarias y PITR en Supabase (plan Pro).
- Revisar `audit_log` y `support_access_grants` mensualmente.
- Agregar CSP estricta tras definir los dominios definitivos.
- Realizar una prueba de penetración externa antes del lanzamiento comercial.

## Protección de datos personales
La plataforma trata datos personales de funcionarios (nombre, documento, contacto, resultados). Cada empresa cliente es responsable del tratamiento y Fusión Profesional actúa como encargado. Antes de comercializar: contrato de encargo de tratamiento, política de privacidad, plazos de conservación y procedimiento de supresión, conforme a la normativa de cada país donde se opere (revisión legal pendiente).

## Reporte de vulnerabilidades
Escribir al contacto de seguridad de Fusión Profesional (definir antes del lanzamiento).
