# Publicar la plataforma en internet (Supabase + Vercel)

Guía paso a paso sin instalar nada en su computadora. Tiempo estimado: 30 minutos.
**Nunca pegue claves ni contraseñas en chats ni en archivos del repositorio**: solo en los formularios de Supabase, GitHub y Vercel.

## 1. Crear el proyecto en Supabase
1. Entre a https://supabase.com → *Start your project* → inicie sesión con GitHub.
2. *New project*: nombre `fp-academia`, una **contraseña de base de datos** fuerte (guárdela en su gestor de contraseñas) y región **South America (São Paulo)**.
3. Espere a que el proyecto quede listo (1–2 minutos).

## 2. Copiar los datos de conexión
- Botón **Connect** (arriba) → pestaña *Connection string* → **Session pooler** → copie la cadena `postgresql://postgres.xxxx:[YOUR-PASSWORD]@aws-...pooler.supabase.com:5432/postgres` y reemplace `[YOUR-PASSWORD]` por su contraseña. (No use la *Direct connection*: GitHub no puede alcanzarla.)
- **Project Settings → API**: copie *Project URL*, la clave **anon / publishable** y la clave **service_role / secret**.

## 3. Cargar los secretos en GitHub
Repositorio `fp_academia` → **Settings → Secrets and variables → Actions → New repository secret**:

| Nombre | Valor |
|---|---|
| `SUPABASE_DB_URL` | La cadena *Session pooler* con su contraseña |
| `NEXT_PUBLIC_SUPABASE_URL` | Project URL (`https://xxxx.supabase.co`) |
| `SUPABASE_SERVICE_ROLE_KEY` | Clave service_role |
| `DEMO_PASSWORD` | Una contraseña nueva para los usuarios de demostración |

## 4. Instalar la base de datos
Repositorio → **Actions** → *Instalar base de datos en Supabase* → **Run workflow**. Marque *Cargar planes y biblioteca* y, para pruebas, *Cargar empresas y usuarios de DEMOSTRACIÓN*. Espere el visto verde (unos 2 minutos).

> Vuelva a ejecutarlo solo para aplicar migraciones nuevas, **desmarcando** la biblioteca: recargarla vuelve a crear los cursos globales.

## 5. Publicar en Vercel
1. https://vercel.com → inicie sesión con GitHub → **Add New → Project** → importe `fp_academia`.
2. En *Environment Variables* agregue:

| Nombre | Valor |
|---|---|
| `NEXT_PUBLIC_SUPABASE_URL` | Project URL |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Clave anon / publishable |
| `SUPABASE_SERVICE_ROLE_KEY` | Clave service_role |
| `NEXT_PUBLIC_APP_URL` | `https://fp-academia.vercel.app` (ajústelo al dominio que le asigne Vercel) |
| `CRON_SECRET` | Una cadena aleatoria larga (40+ caracteres) |
| `AI_PROVIDER` | `mock` |

3. **Deploy**. Al terminar, si el dominio asignado es distinto, corrija `NEXT_PUBLIC_APP_URL` (*Settings → Environment Variables*) y vuelva a desplegar (*Deployments → ⋯ → Redeploy*).
4. Compruebe `https://<su-dominio>/api/health`.

## 6. Ajustar la autenticación en Supabase
**Authentication → URL Configuration**: *Site URL* = su dominio de Vercel; en *Redirect URLs* agregue `https://<su-dominio>/**`.
**Authentication → Sign In / Providers**: desactive *Allow new users to sign up* (los usuarios los crea la plataforma).

## 7. Probar
- Superadministrador: `https://<su-dominio>/login` → `superadmin@fusion.demo` + su `DEMO_PASSWORD`.
- Administrador de empresa: `https://<su-dominio>/empresa/industrias-demo/acceso` → `admin@industrias.demo`.
- Demás usuarios: ver [PRUEBAS.md](PRUEBAS.md).

## Antes de usarla con clientes reales
- Cree su propio superadministrador y elimine los usuarios de demostración (Authentication → Users).
- Configure el correo (Resend) y, si desea, un proveedor de IA real: ver [DESPLIEGUE.md](DESPLIEGUE.md).
