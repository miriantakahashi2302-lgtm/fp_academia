#!/usr/bin/env bash
# Crea una base PostgreSQL local con shim de Supabase + migraciones + semilla, para
# desarrollo de SQL y pruebas sin Supabase. Para la app completa use Supabase CLI.
set -euo pipefail
DB="${1:-fpac_dev}"
URL="${TEST_DATABASE_URL:-postgres://postgres:postgres@localhost:5432/postgres}"
psql "$URL" -v ON_ERROR_STOP=1 -qc "drop database if exists $DB with (force)" -c "create database $DB"
TARGET="${URL%/*}/$DB"
cat supabase/tests/local_shim.sql supabase/migrations/*.sql supabase/seed.sql | psql "$TARGET" -v ON_ERROR_STOP=1 -q
echo "Base $DB lista: $TARGET"
