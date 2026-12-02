-- =============================================================================
-- Migración 0003: funciones de autorización y Row Level Security.
--
-- Principios:
--  * Toda tabla con datos de una empresa lleva tenant_id y RLS habilitado.
--  * Las funciones de autorización son SECURITY DEFINER con search_path fijo
--    para evitar recursión de políticas y secuestro de search_path.
--  * El superadministrador NO lee datos privados de clientes salvo con un
--    acceso de soporte vigente, justificado y auditado.
--  * Los alumnos no escriben directamente: usan RPC que validan reglas.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Funciones de autorización
-- -----------------------------------------------------------------------------
create or replace function app.is_platform_admin() returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select exists (select 1 from public.platform_admins where user_id = auth.uid());
$$;

create or replace function app.has_role(t uuid, roles app.tenant_role[]) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select exists (
    select 1 from public.memberships m
     where m.tenant_id = t and m.user_id = auth.uid() and m.is_active and m.role = any(roles)
  );
$$;

create or replace function app.is_member(t uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select exists (
    select 1 from public.memberships m
     where m.tenant_id = t and m.user_id = auth.uid() and m.is_active
  );
$$;

-- Acceso excepcional de soporte vigente (superadmin con justificación registrada).
create or replace function app.has_support_access(t uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select app.is_platform_admin() and exists (
    select 1 from public.support_access_grants g
     where g.tenant_id = t and g.admin_user_id = auth.uid() and g.expires_at > now()
  );
$$;

-- La empresa puede operar (escrituras) según su suscripción.
create or replace function app.tenant_writable(t uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select exists (
    select 1 from public.tenants x
     where x.id = t
       and (x.subscription_status in ('active', 'past_due')
            or (x.subscription_status = 'trial' and (x.trial_ends_at is null or x.trial_ends_at > now())))
  );
$$;

create or replace function app.can_write(t uuid, roles app.tenant_role[]) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select app.has_role(t, roles) and app.tenant_writable(t);
$$;

-- Gestión (lectura amplia) de la empresa: administración, RRHH, auditor, o soporte.
create or replace function app.can_read_tenant_admin(t uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select app.has_role(t, array['company_admin','hr_manager','auditor']::app.tenant_role[])
      or app.has_support_access(t);
$$;

create or replace function app.my_employee_id(t uuid) returns uuid
language sql stable security definer set search_path = public, pg_temp as $$
  select e.id from public.employees e where e.tenant_id = t and e.user_id = auth.uid() limit 1;
$$;

-- ¿El usuario actual supervisa (directa o indirectamente) al funcionario?
create or replace function app.is_supervisor_of(emp uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  with recursive chain as (
    select e.id, e.supervisor_id, 1 as depth from public.employees e where e.id = emp
    union all
    select e.id, e.supervisor_id, c.depth + 1
      from public.employees e join chain c on e.id = c.supervisor_id
     where c.depth < 20
  )
  select exists (
    select 1 from chain c
      join public.employees s on s.id = c.supervisor_id
     where s.user_id = auth.uid()
       and app.has_role(s.tenant_id, array['supervisor']::app.tenant_role[])
  );
$$;

create or replace function app.can_view_employee(emp uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select exists (
    select 1 from public.employees e
     where e.id = emp
       and (app.can_read_tenant_admin(e.tenant_id)
            or e.user_id = auth.uid()
            or app.is_supervisor_of(e.id))
  );
$$;

-- Visibilidad de cursos. La variante por fila evita releer la tabla (necesario en
-- INSERT ... RETURNING, donde la fila nueva aún no es visible para funciones STABLE).
create or replace function app.can_view_course_row(p_tenant uuid, p_status app.course_status) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select app.is_platform_admin()
      or (p_tenant is null and p_status = 'published' and auth.uid() is not null)
      or (p_tenant is not null and (
            app.has_role(p_tenant, array['company_admin','hr_manager','instructor','auditor']::app.tenant_role[])
            or (p_status = 'published' and app.is_member(p_tenant))
            or app.has_support_access(p_tenant)));
$$;

create or replace function app.can_view_course(c uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select exists (
    select 1 from public.courses co
     where co.id = c
       and (
         app.is_platform_admin()
         or (co.tenant_id is null and co.status = 'published' and auth.uid() is not null)
         or (co.tenant_id is not null and (
               app.has_role(co.tenant_id, array['company_admin','hr_manager','instructor','auditor']::app.tenant_role[])
               or (co.status = 'published' and app.is_member(co.tenant_id))
               or app.has_support_access(co.tenant_id)))
       )
  );
$$;

create or replace function app.can_manage_course(c uuid) returns boolean
language sql stable security definer set search_path = public, pg_temp as $$
  select exists (
    select 1 from public.courses co
     where co.id = c
       and ((co.tenant_id is null and app.is_platform_admin())
            or (co.tenant_id is not null
                and app.can_write(co.tenant_id, array['company_admin','instructor']::app.tenant_role[])))
  );
$$;

create or replace function app.course_of_module(m uuid) returns uuid
language sql stable security definer set search_path = public, pg_temp as $$
  select course_id from public.course_modules where id = m;
$$;
create or replace function app.course_of_assessment(a uuid) returns uuid
language sql stable security definer set search_path = public, pg_temp as $$
  select course_id from public.assessments where id = a;
$$;
create or replace function app.course_of_question(q uuid) returns uuid
language sql stable security definer set search_path = public, pg_temp as $$
  select a.course_id from public.questions q2 join public.assessments a on a.id = q2.assessment_id where q2.id = q;
$$;

-- Registro de auditoría (única vía de escritura)
create or replace function app.audit(p_tenant uuid, p_action text, p_entity text, p_entity_id text,
                                     p_data jsonb default '{}'::jsonb, p_justification text default null)
returns void language sql security definer set search_path = public, pg_temp as $$
  insert into public.audit_log(tenant_id, actor_id, action, entity, entity_id, data, justification)
  values (p_tenant, auth.uid(), p_action, p_entity, p_entity_id, coalesce(p_data, '{}'::jsonb), p_justification);
$$;

-- -----------------------------------------------------------------------------
-- Protección de columnas comerciales de tenants
-- -----------------------------------------------------------------------------
create or replace function app.tenants_guard() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
begin
  if app.is_platform_admin() or auth.uid() is null then
    return new;  -- superadmin o proceso de servicio (service_role)
  end if;
  if new.slug is distinct from old.slug
     or new.plan_id is distinct from old.plan_id
     or new.subscription_status is distinct from old.subscription_status
     or new.trial_ends_at is distinct from old.trial_ends_at
     or new.current_period_end is distinct from old.current_period_end
     or new.billing_cycle is distinct from old.billing_cycle
     or new.custom_domain is distinct from old.custom_domain
     or new.max_users_override is distinct from old.max_users_override
     or new.max_storage_mb_override is distinct from old.max_storage_mb_override
     or new.max_ai_tokens_override is distinct from old.max_ai_tokens_override then
    raise exception 'Solo Fusión Profesional puede modificar datos comerciales de la suscripción'
      using errcode = '42501';
  end if;
  return new;
end $$;
create trigger tenants_guard before update on public.tenants
  for each row execute function app.tenants_guard();

-- Flujo editorial: solo administración publica cursos propios; solo superadmin publica globales.
create or replace function app.courses_publish_guard() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
begin
  if auth.uid() is null or app.is_platform_admin() then
    return new;
  end if;
  if new.tenant_id is distinct from coalesce(old.tenant_id, new.tenant_id) then
    raise exception 'No se puede mover un curso entre empresas' using errcode = '42501';
  end if;
  if new.status = 'published' and (tg_op = 'INSERT' or old.status <> 'published')
     and not app.has_role(new.tenant_id, array['company_admin']::app.tenant_role[]) then
    raise exception 'Solo el administrador de la empresa puede publicar cursos' using errcode = '42501';
  end if;
  return new;
end $$;
create trigger courses_publish_guard before insert or update on public.courses
  for each row execute function app.courses_publish_guard();

-- Límite de usuarios del plan (funcionarios activos).
create or replace function app.tenant_user_limit(t uuid) returns integer
language sql stable security definer set search_path = public, pg_temp as $$
  select coalesce(x.max_users_override, p.max_users)
    from public.tenants x join public.plans p on p.id = x.plan_id where x.id = t;
$$;

create or replace function app.employees_limit_guard() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
declare
  active_count integer;
begin
  if new.status <> 'active' then return new; end if;
  if tg_op = 'UPDATE' and old.status = 'active' then return new; end if;
  select count(*) into active_count from public.employees
   where tenant_id = new.tenant_id and status = 'active' and id <> new.id;
  if active_count >= app.tenant_user_limit(new.tenant_id) then
    raise exception 'Se alcanzó el límite de usuarios del plan contratado (%)', app.tenant_user_limit(new.tenant_id)
      using errcode = 'P0001', hint = 'PLAN_USER_LIMIT';
  end if;
  return new;
end $$;
create trigger employees_limit_guard before insert or update of status on public.employees
  for each row execute function app.employees_limit_guard();

-- -----------------------------------------------------------------------------
-- Habilitar RLS en todas las tablas públicas
-- -----------------------------------------------------------------------------
do $$
declare r record;
begin
  for r in select tablename from pg_tables where schemaname = 'public' loop
    execute format('alter table public.%I enable row level security', r.tablename);
    execute format('alter table public.%I force row level security', r.tablename);
    execute format('revoke all on public.%I from anon', r.tablename);
  end loop;
end $$;

-- -----------------------------------------------------------------------------
-- Políticas
-- -----------------------------------------------------------------------------

-- plans: lectura pública para autenticados (catálogo de precios), escritura superadmin
create policy plans_read on public.plans for select to authenticated using (is_active or app.is_platform_admin());
create policy plans_admin on public.plans for all to authenticated
  using (app.is_platform_admin()) with check (app.is_platform_admin());

-- platform_admins
create policy platform_admins_read on public.platform_admins for select to authenticated
  using (user_id = auth.uid() or app.is_platform_admin());

-- profiles
create policy profiles_self on public.profiles for select to authenticated
  using (id = auth.uid() or app.is_platform_admin()
         or exists (select 1 from public.memberships m
                     where m.user_id = profiles.id
                       and app.has_role(m.tenant_id, array['company_admin','hr_manager']::app.tenant_role[])));
create policy profiles_update_self on public.profiles for update to authenticated
  using (id = auth.uid()) with check (id = auth.uid());

-- tenants
create policy tenants_read on public.tenants for select to authenticated
  using (app.is_member(id) or app.is_platform_admin());
create policy tenants_update_admin on public.tenants for update to authenticated
  using (app.has_role(id, array['company_admin']::app.tenant_role[]) or app.is_platform_admin())
  with check (app.has_role(id, array['company_admin']::app.tenant_role[]) or app.is_platform_admin());
create policy tenants_insert_platform on public.tenants for insert to authenticated
  with check (app.is_platform_admin());
create policy tenants_delete_platform on public.tenants for delete to authenticated
  using (app.is_platform_admin());

-- memberships
create policy memberships_read on public.memberships for select to authenticated
  using (user_id = auth.uid() or app.can_read_tenant_admin(tenant_id) or app.is_platform_admin());
create policy memberships_write on public.memberships for all to authenticated
  using (app.can_write(tenant_id, array['company_admin']::app.tenant_role[]) or app.is_platform_admin())
  with check (app.can_write(tenant_id, array['company_admin']::app.tenant_role[]) or app.is_platform_admin());

-- Estructura organizativa: lectura para miembros; escritura admin/RRHH.
do $$
declare t text;
begin
  foreach t in array array['branches','departments','sectors','positions','competencies'] loop
    execute format($f$
      create policy %1$s_read on public.%1$I for select to authenticated
        using (app.is_member(tenant_id) or app.has_support_access(tenant_id));
      create policy %1$s_write on public.%1$I for all to authenticated
        using (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
        with check (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));
    $f$, t);
  end loop;
end $$;

create policy position_competencies_read on public.position_competencies for select to authenticated
  using (app.is_member(tenant_id));
create policy position_competencies_write on public.position_competencies for all to authenticated
  using (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
  with check (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));

create policy employee_competencies_read on public.employee_competencies for select to authenticated
  using (app.can_view_employee(employee_id));
create policy employee_competencies_write on public.employee_competencies for all to authenticated
  using (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
  with check (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));

-- employees
create policy employees_read on public.employees for select to authenticated
  using (app.can_read_tenant_admin(tenant_id) or user_id = auth.uid() or app.is_supervisor_of(id));
create policy employees_write on public.employees for all to authenticated
  using (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
  with check (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));

create policy employee_history_read on public.employee_history for select to authenticated
  using (app.can_read_tenant_admin(tenant_id));

-- Catálogo
create policy categories_read on public.course_categories for select to authenticated using (true);
create policy categories_admin on public.course_categories for all to authenticated
  using (app.is_platform_admin()) with check (app.is_platform_admin());

create policy courses_read on public.courses for select to authenticated using (app.can_view_course_row(tenant_id, status));
create policy courses_insert on public.courses for insert to authenticated
  with check ((tenant_id is null and app.is_platform_admin())
              or (tenant_id is not null and app.can_write(tenant_id, array['company_admin','instructor']::app.tenant_role[])));
create policy courses_update on public.courses for update to authenticated
  using (app.can_manage_course(id)) with check (app.can_manage_course(id));
create policy courses_delete on public.courses for delete to authenticated
  using (app.can_manage_course(id) and status <> 'published');

create policy modules_read on public.course_modules for select to authenticated using (app.can_view_course(course_id));
create policy modules_write on public.course_modules for all to authenticated
  using (app.can_manage_course(course_id)) with check (app.can_manage_course(course_id));

create policy lessons_read on public.lessons for select to authenticated
  using (app.can_view_course(app.course_of_module(module_id)));
create policy lessons_write on public.lessons for all to authenticated
  using (app.can_manage_course(app.course_of_module(module_id)))
  with check (app.can_manage_course(app.course_of_module(module_id)));

create policy assessments_read on public.assessments for select to authenticated using (app.can_view_course(course_id));
create policy assessments_write on public.assessments for all to authenticated
  using (app.can_manage_course(course_id)) with check (app.can_manage_course(course_id));

create policy questions_read on public.questions for select to authenticated
  using (app.can_view_course(app.course_of_assessment(assessment_id)));
create policy questions_write on public.questions for all to authenticated
  using (app.can_manage_course(app.course_of_assessment(assessment_id)))
  with check (app.can_manage_course(app.course_of_assessment(assessment_id)));

-- Clave de respuestas: solo quien gestiona el curso.
create policy question_keys_manage on public.question_keys for all to authenticated
  using (app.can_manage_course(app.course_of_question(question_id)))
  with check (app.can_manage_course(app.course_of_question(question_id)));

create policy tenant_courses_read on public.tenant_courses for select to authenticated
  using (app.is_member(tenant_id));
create policy tenant_courses_write on public.tenant_courses for all to authenticated
  using (app.can_write(tenant_id, array['company_admin']::app.tenant_role[]))
  with check (app.can_write(tenant_id, array['company_admin']::app.tenant_role[]));

create policy rules_read on public.assignment_rules for select to authenticated
  using (app.can_read_tenant_admin(tenant_id));
create policy rules_write on public.assignment_rules for all to authenticated
  using (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
  with check (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));

-- Inscripciones y resultados
create policy enrollments_read on public.enrollments for select to authenticated
  using (app.can_view_employee(employee_id));
create policy enrollments_write on public.enrollments for all to authenticated
  using (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
  with check (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[])
              and exists (select 1 from public.employees e where e.id = employee_id and e.tenant_id = enrollments.tenant_id)
              and exists (select 1 from public.courses c where c.id = course_id
                           and (c.tenant_id = enrollments.tenant_id
                                or (c.tenant_id is null and exists (select 1 from public.tenant_courses tc
                                     where tc.tenant_id = enrollments.tenant_id and tc.course_id = c.id)))));

create policy lesson_progress_read on public.lesson_progress for select to authenticated
  using (exists (select 1 from public.enrollments en where en.id = enrollment_id and app.can_view_employee(en.employee_id)));

create policy attempts_read on public.assessment_attempts for select to authenticated
  using (exists (select 1 from public.enrollments en where en.id = enrollment_id and app.can_view_employee(en.employee_id)));

create policy certificates_read on public.certificates for select to authenticated
  using (app.can_view_employee(employee_id));
create policy certificates_revoke on public.certificates for update to authenticated
  using (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
  with check (app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));

create policy notifications_own on public.notifications for select to authenticated using (user_id = auth.uid());
create policy notifications_mark_read on public.notifications for update to authenticated
  using (user_id = auth.uid()) with check (user_id = auth.uid());

create policy ai_usage_read on public.ai_usage for select to authenticated
  using (app.is_platform_admin() or (tenant_id is not null and app.has_role(tenant_id, array['company_admin']::app.tenant_role[])));

create policy audit_read on public.audit_log for select to authenticated
  using (app.is_platform_admin()
         or (tenant_id is not null and app.has_role(tenant_id, array['company_admin','auditor']::app.tenant_role[])));

create policy support_grants_read on public.support_access_grants for select to authenticated
  using (app.is_platform_admin() or app.has_role(tenant_id, array['company_admin','auditor']::app.tenant_role[]));

-- jobs: sin políticas → solo service_role.

-- -----------------------------------------------------------------------------
-- Privilegios
-- -----------------------------------------------------------------------------
grant usage on schema app to authenticated, anon;
grant select, insert, update, delete on all tables in schema public to authenticated;
-- Tablas append-only o solo servidor:
revoke insert, update, delete on public.audit_log, public.employee_history, public.ai_usage,
  public.assessment_attempts, public.lesson_progress, public.jobs, public.support_access_grants
  from authenticated;
revoke select on public.jobs from authenticated;
revoke insert, delete on public.certificates, public.notifications from authenticated;
grant usage on all sequences in schema public to authenticated;
