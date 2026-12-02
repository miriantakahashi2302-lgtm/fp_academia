#!/usr/bin/env bash
# Registra un curso, valida, exporta HTML, regenera la semilla y actualiza la página de estado.
# Uso: bash scripts/add-course.sh CA-002 CA-002-kaizen-mejora-continua
set -euo pipefail
python3 scripts/register-course.py "$1" "$2"
npx vitest run tests/unit 2>&1 | grep -E "Tests |×|\+   " || true
npx vitest run tests/unit >/dev/null 2>&1 || { echo "FALLAN PRUEBAS"; exit 1; }
npx tsx scripts/export-courses.ts
npx tsx scripts/build-seed.ts
UNIT=$(npx vitest run tests/unit 2>&1 | grep -oE "Tests +[0-9]+ passed" | grep -oE "[0-9]+")
npx tsx scripts/update-status.ts $((UNIT + 26))
