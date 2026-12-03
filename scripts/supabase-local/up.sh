#!/usr/bin/env bash
# Levanta un Supabase mínimo en Docker (Postgres + GoTrue + PostgREST + enrutador) para desarrollo
# y pruebas de punta a punta, aplica migraciones y semilla, y escribe .env.local con claves locales.
# Requiere Docker. Imágenes de Docker Hub. No usar en producción.
set -euo pipefail
cd "$(dirname "$0")/../.."
NET=fpac; DBPORT=54322; PASS=postgres
docker network inspect $NET >/dev/null 2>&1 || docker network create $NET >/dev/null
docker rm -f fpac-db fpac-auth fpac-rest >/dev/null 2>&1 || true

echo "→ Base de datos"
docker run -d --name fpac-db --network $NET -p $DBPORT:5432 -e POSTGRES_PASSWORD=$PASS supabase/postgres:15.8.1.085 >/dev/null
until PGPASSWORD=$PASS psql -h 127.0.0.1 -p $DBPORT -U supabase_admin -d postgres -qc "select 1" >/dev/null 2>&1; do sleep 2; done
PGPASSWORD=$PASS psql -h 127.0.0.1 -p $DBPORT -U supabase_admin -d postgres -qc "alter user authenticator with password '$PASS'; alter user supabase_auth_admin with password '$PASS';"

eval "$(node -e '
const c=require("crypto");const s=c.randomBytes(32).toString("hex");
const b=o=>Buffer.from(JSON.stringify(o)).toString("base64url");
const t=r=>{const n=Math.floor(Date.now()/1000);const h=b({alg:"HS256",typ:"JWT"}),p=b({role:r,iss:"supabase-local",iat:n,exp:n+86400*365});return h+"."+p+"."+c.createHmac("sha256",s).update(h+"."+p).digest("base64url")};
console.log(`JWT_SECRET=${s}; ANON_KEY=${t("anon")}; SERVICE_KEY=${t("service_role")}`);')"

echo "→ Autenticación (GoTrue)"
docker run -d --name fpac-auth --network $NET -p 9999:9999 \
  -e GOTRUE_API_HOST=0.0.0.0 -e GOTRUE_API_PORT=9999 -e API_EXTERNAL_URL=http://localhost:54321 \
  -e GOTRUE_DB_DRIVER=postgres -e GOTRUE_DB_DATABASE_URL="postgres://supabase_auth_admin:$PASS@fpac-db:5432/postgres" \
  -e GOTRUE_SITE_URL=http://localhost:3100 -e GOTRUE_URI_ALLOW_LIST="http://localhost:3100/**" \
  -e GOTRUE_JWT_SECRET=$JWT_SECRET -e GOTRUE_JWT_EXP=3600 -e GOTRUE_JWT_AUD=authenticated -e GOTRUE_JWT_ADMIN_ROLES=service_role -e GOTRUE_JWT_DEFAULT_GROUP_NAME=authenticated \
  -e GOTRUE_EXTERNAL_EMAIL_ENABLED=true -e GOTRUE_MAILER_AUTOCONFIRM=true -e GOTRUE_SMTP_ADMIN_EMAIL=admin@localhost \
  supabase/gotrue:v2.177.0 >/dev/null
until curl -sf localhost:9999/health >/dev/null; do sleep 2; done

echo "→ Migraciones y semilla"
for f in supabase/migrations/*.sql supabase/seed.sql; do
  PGPASSWORD=$PASS psql -h 127.0.0.1 -p $DBPORT -U supabase_admin -d postgres -v ON_ERROR_STOP=1 -q -f "$f" 2>&1 | grep -v NOTICE || true
done

echo "→ API (PostgREST)"
docker run -d --name fpac-rest --network $NET -p 3001:3000 \
  -e PGRST_DB_URI="postgres://authenticator:$PASS@fpac-db:5432/postgres" -e PGRST_DB_SCHEMAS=public -e PGRST_DB_ANON_ROLE=anon \
  -e PGRST_JWT_SECRET=$JWT_SECRET postgrest/postgrest:v12.2.12 >/dev/null

echo "→ Enrutador en :54321"
pkill -f supabase-local/gateway.cjs 2>/dev/null || true
nohup node scripts/supabase-local/gateway.cjs > /tmp/fpac-gateway.log 2>&1 &
sleep 2

cat > .env.local <<ENV
# Supabase LOCAL (scripts/supabase-local/up.sh). No subir a Git.
NEXT_PUBLIC_SUPABASE_URL=http://localhost:54321
NEXT_PUBLIC_SUPABASE_ANON_KEY=$ANON_KEY
SUPABASE_SERVICE_ROLE_KEY=$SERVICE_KEY
NEXT_PUBLIC_APP_URL=http://localhost:3100
AI_PROVIDER=mock
CRON_SECRET=$(node -e 'console.log(require("crypto").randomBytes(24).toString("hex"))')
ENV
chmod 600 .env.local
echo "✓ Supabase local listo en http://localhost:54321 (.env.local escrito). Siguiente: npm run demo:seed"
