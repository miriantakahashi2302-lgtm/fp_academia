#!/usr/bin/env bash
# Recorrido de punta a punta contra Supabase local con datos de demostración.
# Requiere: scripts/supabase-local/up.sh, npm run demo:seed y la app compilada (npm run build).
set -euo pipefail
cd "$(dirname "$0")/.."
OUT=${SHOTS_DIR:-docs/capturas/e2e}; mkdir -p "$OUT"
KEYS=$(mktemp)
PGPASSWORD=postgres psql -h 127.0.0.1 -p 54322 -U supabase_admin -d postgres -tAc "select json_object_agg(question_id, correct_option) from question_keys" > "$KEYS"
PGPASSWORD=postgres psql -h 127.0.0.1 -p 54322 -U supabase_admin -d postgres -qc "delete from auth.users where id in (select user_id from employees where document_id='7777777'); delete from employees where document_id='7777777';"
# Caché de datos limpio: podría contener respuestas de otra instalación de Supabase.
rm -rf .next/cache/fetch-cache
# Liberar el puerto: un servidor viejo podría tener claves de otra instalación.
(lsof -ti tcp:3100 | xargs -r kill) 2>/dev/null || true; sleep 1
(PORT=3100 npx next start -p 3100 > /tmp/fpac-next.log 2>&1 &)
for i in $(seq 1 30); do curl -sf -o /dev/null localhost:3100/api/health && break; sleep 1; done
BASE_URL=http://localhost:3100 KEYS_JSON="$KEYS" SHOTS_DIR="$OUT" node tests/e2e/recorrido.e2e.mjs; STATUS=$?
rm -f "$KEYS"; (lsof -ti tcp:3100 | xargs -r kill) 2>/dev/null || true
exit $STATUS
