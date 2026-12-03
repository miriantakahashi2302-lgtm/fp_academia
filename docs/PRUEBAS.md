# Pruebas

| Nivel | Comando | Qué verifica | Requiere |
|---|---|---|---|
| Unitarias | `npm test` | Importación CSV, Markdown seguro, permisos, IA, certificado PDF, reglas editoriales de los 33 cursos | Nada |
| Base de datos | `npm run test:db` | Aislamiento entre empresas, roles, RLS, flujo de aprendizaje, panel, pagos, vigencia, rol de servicio (38 pruebas) | PostgreSQL ≥ 15 (`TEST_DATABASE_URL`) |
| De punta a punta | `npm run test:e2e` | La aplicación real con Supabase: 15 pasos con navegador | Docker y Chromium/Playwright |

## Prueba de punta a punta (Supabase local)

```bash
npm run supabase:up      # Postgres + GoTrue + PostgREST en Docker, migraciones, semilla y .env.local
npm run demo:seed        # Empresas, usuarios y asignaciones de demostración
npm run build
npm run test:e2e         # Recorrido con navegador; capturas en docs/capturas/e2e
npm run supabase:down    # Apaga y elimina los contenedores
```

Usuarios de demostración (contraseña `Demo-2026!` o `DEMO_PASSWORD`):

| Usuario | Rol | Acceso |
|---|---|---|
| superadmin@fusion.demo | Superadministrador | `/login` → `/admin` |
| admin@industrias.demo | Administrador de Industrias Demo | `/empresa/industrias-demo/acceso` |
| rrhh@industrias.demo | RRHH | ídem |
| supervisor@industrias.demo | Supervisora (equipo: Pedro y Ana) | ídem |
| pedro@industrias.demo | Funcionario con correo | ídem |
| Documento 3333333 + código `ROSA2026CODE` | Funcionaria sin correo | ídem, opción "documento y código" |
| admin@comercial.demo | Administrador de otra empresa (Comercial Ejemplo) | `/empresa/comercial-ejemplo/acceso` |

### Pasos del recorrido

1. Portada con planes en guaraníes leídos de la base.
2. Administrador: panel de indicadores (cumplimiento, ranking, colaboradores, solicitudes).
3. Alta de funcionario sin correo y generación de código de acceso.
4. Asignación por sector con regla automática de inducción.
5. Informe de cumplimiento y exportación CSV.
6. Ingreso del funcionario nuevo con documento y código.
7. Lecciones completas del curso asignado automáticamente.
8. Intento fallido: no se revelan las respuestas correctas.
9. Aprobación de las evaluaciones de módulo.
10. Aprobación de la evaluación final y emisión del certificado.
11. Descarga del certificado en PDF.
12. Verificación pública del certificado.
13. La supervisora ve solo a su equipo.
14. El administrador de otra empresa recibe 404 en Industrias Demo.
15. Superadministrador: clientes, registro de pago (la vigencia del formulario se actualiza) y edición de un plan.

### Hallazgos corregidos gracias a estas pruebas (v0.3.1)

- `service_role` no tenía permiso sobre el esquema `app` (migración 0007).
- La migración de Storage fallaba si el servicio de archivos aún no estaba inicializado.
- La ficha del cliente mostraba la vigencia anterior en el formulario después de registrar un pago (riesgo de acortar la vigencia al guardar).
- La portada podía quedar en caché sin precios si la base no respondía al regenerarse.
- Auditoría del cliente mostrada con códigos internos en lugar de texto en español.

### Limitaciones del entorno local

No incluye Storage (carga de archivos), envío real de correos ni proveedor real de IA (se usa el proveedor simulado).
