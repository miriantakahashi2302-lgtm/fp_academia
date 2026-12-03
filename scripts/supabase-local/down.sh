#!/usr/bin/env bash
# Detiene y elimina el Supabase local de desarrollo (los datos se pierden).
docker rm -f fpac-db fpac-auth fpac-rest >/dev/null 2>&1 || true
pkill -f supabase-local/gateway.cjs 2>/dev/null || true
echo "Supabase local detenido."
