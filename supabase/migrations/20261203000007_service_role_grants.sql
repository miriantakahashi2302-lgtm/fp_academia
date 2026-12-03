-- =============================================================================
-- Migración 0007: permisos del rol de servicio de Supabase sobre el esquema app.
-- service_role omite RLS, pero necesita USAGE sobre el esquema para usar sus tipos
-- (enums de estado) y ejecutar sus funciones desde triggers y RPC. Detectado al
-- probar contra una instancia real de Supabase.
-- =============================================================================
grant usage on schema app to service_role;
grant execute on all functions in schema app to service_role;
grant select, insert, update, delete on all tables in schema public to service_role;
grant usage, select on all sequences in schema public to service_role;
grant execute on function public.refresh_subscription_states() to service_role;
