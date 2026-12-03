-- =============================================================================
-- Migración 0005: almacenamiento privado de archivos (Supabase Storage).
-- Estructura de rutas: <tenant_id>/<categoria>/<archivo>
--   tenant-assets  : logos y portadas (lectura para miembros; escritura admin)
--   course-content : materiales de cursos propios (lectura miembros; escritura instructor/admin)
--   global-content : materiales de la biblioteca global (lectura autenticados; escritura superadmin)
-- Se omite si el esquema storage no existe (PostgreSQL local de pruebas).
-- =============================================================================
do $outer$
begin
  if not exists (select 1 from pg_namespace where nspname = 'storage') then
    raise notice 'Esquema storage inexistente: se omite la configuración de Storage';
    return;
  end if;
  -- El servicio de Storage crea sus columnas y funciones al iniciar; si aún no lo hizo, se omite.
  if not exists (select 1 from information_schema.columns
                  where table_schema = 'storage' and table_name = 'buckets' and column_name = 'allowed_mime_types')
     or to_regproc('storage.foldername') is null then
    raise notice 'Storage no inicializado: vuelva a ejecutar esta migración cuando el servicio de Storage esté activo';
    return;
  end if;

  insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types) values
    ('tenant-assets', 'tenant-assets', false, 5242880, array['image/png','image/jpeg','image/webp','image/svg+xml']),
    ('course-content', 'course-content', false, 52428800, array['application/pdf','image/png','image/jpeg','image/webp','video/mp4','audio/mpeg',
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document','application/vnd.openxmlformats-officedocument.presentationml.presentation',
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet']),
    ('global-content', 'global-content', false, 52428800, null)
  on conflict (id) do nothing;

  execute $p$
    create policy "tenant assets read" on storage.objects for select to authenticated
      using (bucket_id = 'tenant-assets' and app.is_member(((storage.foldername(name))[1])::uuid));
    create policy "tenant assets write" on storage.objects for all to authenticated
      using (bucket_id = 'tenant-assets' and app.can_write(((storage.foldername(name))[1])::uuid, array['company_admin']::app.tenant_role[]))
      with check (bucket_id = 'tenant-assets' and app.can_write(((storage.foldername(name))[1])::uuid, array['company_admin']::app.tenant_role[]));
    create policy "course content read" on storage.objects for select to authenticated
      using (bucket_id = 'course-content' and app.is_member(((storage.foldername(name))[1])::uuid));
    create policy "course content write" on storage.objects for all to authenticated
      using (bucket_id = 'course-content' and app.can_write(((storage.foldername(name))[1])::uuid, array['company_admin','instructor']::app.tenant_role[]))
      with check (bucket_id = 'course-content' and app.can_write(((storage.foldername(name))[1])::uuid, array['company_admin','instructor']::app.tenant_role[]));
    create policy "global content read" on storage.objects for select to authenticated
      using (bucket_id = 'global-content');
    create policy "global content write" on storage.objects for all to authenticated
      using (bucket_id = 'global-content' and app.is_platform_admin())
      with check (bucket_id = 'global-content' and app.is_platform_admin());
  $p$;
end
$outer$;

-- Uso de almacenamiento por empresa (para controlar el límite del plan).
create or replace function public.tenant_storage_used_mb(p_tenant uuid) returns numeric
language plpgsql stable security definer set search_path = public, pg_temp as $$
declare used numeric := 0;
begin
  if not (app.is_member(p_tenant) or app.is_platform_admin()) then
    raise exception 'No autorizado' using errcode = '42501';
  end if;
  if exists (select 1 from pg_namespace where nspname = 'storage') then
    execute $q$ select coalesce(sum((metadata->>'size')::bigint), 0) / 1048576.0 from storage.objects
                 where bucket_id in ('tenant-assets','course-content') and (storage.foldername(name))[1] = $1::text $q$
      into used using p_tenant;
  end if;
  return round(used, 2);
end $$;
grant execute on function public.tenant_storage_used_mb(uuid) to authenticated;
