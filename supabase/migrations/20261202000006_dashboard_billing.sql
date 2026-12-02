-- =============================================================================
-- Migración 0006: solicitudes de cursos, pagos y vigencia de suscripciones,
-- panel de indicadores por empresa y vista de clientes para el superadministrador.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Solicitudes de cursos (sugerencias de los funcionarios)
-- -----------------------------------------------------------------------------
create table public.course_requests (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  requested_by uuid not null references auth.users(id) on delete cascade,
  course_id uuid references public.courses(id) on delete set null,   -- curso del catálogo, si existe
  title text not null check (length(trim(title)) between 3 and 200),
  reason text check (length(reason) <= 1000),
  status text not null default 'pending' check (status in ('pending', 'approved', 'planned', 'rejected', 'done')),
  response text check (length(response) <= 1000),
  responded_by uuid,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index course_requests_tenant_idx on public.course_requests(tenant_id, status);
create trigger course_requests_touch before update on public.course_requests
  for each row execute function app.touch_updated_at();

create table public.course_request_votes (
  request_id uuid not null references public.course_requests(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (request_id, user_id)
);

-- Solo administración/RRHH cambian estado y respuesta; el autor solo puede editar título y motivo mientras esté pendiente.
create or replace function app.course_requests_guard() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
begin
  if auth.uid() is null or app.is_platform_admin()
     or app.has_role(new.tenant_id, array['company_admin','hr_manager']::app.tenant_role[]) then
    if tg_op = 'UPDATE' and new.status is distinct from old.status then
      new.responded_by := auth.uid();
    end if;
    return new;
  end if;
  if tg_op = 'INSERT' then
    if new.status <> 'pending' or new.response is not null then
      raise exception 'Una solicitud nueva debe quedar pendiente' using errcode = '42501';
    end if;
    return new;
  end if;
  if old.status <> 'pending' or new.status is distinct from old.status or new.response is distinct from old.response
     or new.tenant_id is distinct from old.tenant_id or new.requested_by is distinct from old.requested_by then
    raise exception 'Solo administración o RRHH pueden gestionar solicitudes' using errcode = '42501';
  end if;
  return new;
end $$;
create trigger course_requests_guard before insert or update on public.course_requests
  for each row execute function app.course_requests_guard();

-- El voto debe pertenecer a la misma empresa que la solicitud.
create or replace function app.course_request_votes_tenant() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
begin
  if not exists (select 1 from public.course_requests r where r.id = new.request_id and r.tenant_id = new.tenant_id) then
    raise exception 'La solicitud no pertenece a la empresa' using errcode = '23514';
  end if;
  return new;
end $$;
create trigger course_request_votes_tenant before insert on public.course_request_votes
  for each row execute function app.course_request_votes_tenant();

-- -----------------------------------------------------------------------------
-- Pagos de suscripción
-- -----------------------------------------------------------------------------
create table public.payments (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  plan_id uuid references public.plans(id),
  amount numeric(14,2) not null check (amount >= 0),
  currency char(3) not null default 'PYG',
  period_start date not null,
  period_end date not null check (period_end > period_start),
  method text not null check (method in ('transferencia', 'tarjeta', 'efectivo', 'pasarela', 'otro')),
  reference text,
  status text not null default 'paid' check (status in ('paid', 'pending', 'failed', 'refunded')),
  paid_at timestamptz,
  notes text,
  recorded_by uuid,
  created_at timestamptz not null default now()
);
create index payments_tenant_idx on public.payments(tenant_id, period_end desc);

-- Período de gracia por defecto tras el vencimiento (días) antes de suspender.
alter table public.plans add column if not exists grace_days smallint not null default 10 check (grace_days between 0 and 60);

-- -----------------------------------------------------------------------------
-- RLS
-- -----------------------------------------------------------------------------
alter table public.course_requests enable row level security;
alter table public.course_requests force row level security;
alter table public.course_request_votes enable row level security;
alter table public.course_request_votes force row level security;
alter table public.payments enable row level security;
alter table public.payments force row level security;
revoke all on public.course_requests, public.course_request_votes, public.payments from anon;

create policy course_requests_read on public.course_requests for select to authenticated
  using (app.is_member(tenant_id) or app.has_support_access(tenant_id));
create policy course_requests_insert on public.course_requests for insert to authenticated
  with check (requested_by = auth.uid() and app.is_member(tenant_id) and app.tenant_writable(tenant_id));
create policy course_requests_update on public.course_requests for update to authenticated
  using ((requested_by = auth.uid() and app.is_member(tenant_id))
         or app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]))
  with check ((requested_by = auth.uid() and app.is_member(tenant_id))
              or app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));
create policy course_requests_delete on public.course_requests for delete to authenticated
  using ((requested_by = auth.uid() and status = 'pending')
         or app.can_write(tenant_id, array['company_admin','hr_manager']::app.tenant_role[]));

create policy votes_read on public.course_request_votes for select to authenticated using (app.is_member(tenant_id));
create policy votes_insert on public.course_request_votes for insert to authenticated
  with check (user_id = auth.uid() and app.is_member(tenant_id) and app.tenant_writable(tenant_id));
create policy votes_delete on public.course_request_votes for delete to authenticated using (user_id = auth.uid());

-- Pagos: la empresa ve su historial; solo Fusión Profesional registra.
create policy payments_read on public.payments for select to authenticated
  using (app.is_platform_admin() or app.has_role(tenant_id, array['company_admin']::app.tenant_role[]));
create policy payments_admin on public.payments for all to authenticated
  using (app.is_platform_admin()) with check (app.is_platform_admin());

grant select, insert, update, delete on public.course_requests, public.course_request_votes to authenticated;
grant select, insert, update, delete on public.payments to authenticated;

-- -----------------------------------------------------------------------------
-- Registrar pago y extender vigencia (superadministrador)
-- -----------------------------------------------------------------------------
create or replace function public.record_payment(
  p_tenant uuid, p_amount numeric, p_method text, p_reference text default null,
  p_months integer default null, p_notes text default null, p_currency text default null)
returns jsonb
language plpgsql security definer set search_path = public, pg_temp as $$
declare
  t public.tenants; v_months integer; v_start date; v_end date; v_id uuid;
begin
  if not app.is_platform_admin() then raise exception 'No autorizado' using errcode = '42501'; end if;
  select * into t from public.tenants where id = p_tenant for update;
  if t.id is null then raise exception 'Empresa inexistente' using errcode = 'P0002'; end if;
  v_months := coalesce(p_months, case when t.billing_cycle = 'yearly' then 12 else 1 end);
  if v_months < 1 or v_months > 36 then raise exception 'Meses entre 1 y 36' using errcode = '22023'; end if;
  -- El nuevo período empieza al vencer el actual (si aún está vigente) o hoy.
  v_start := greatest(coalesce(t.current_period_end::date, current_date), current_date);
  v_end := (v_start + make_interval(months => v_months))::date;
  insert into public.payments(tenant_id, plan_id, amount, currency, period_start, period_end, method, reference, status, paid_at, notes, recorded_by)
  values (p_tenant, t.plan_id, p_amount,
          upper(coalesce(p_currency, (select currency from public.plans where id = t.plan_id), 'PYG')),
          v_start, v_end, p_method, p_reference, 'paid', now(), p_notes, auth.uid())
  returning id into v_id;
  update public.tenants set subscription_status = 'active', current_period_end = v_end::timestamptz + interval '23 hours 59 minutes'
   where id = p_tenant;
  perform app.audit(p_tenant, 'payment.recorded', 'payment', v_id::text,
    jsonb_build_object('amount', p_amount, 'currency', p_currency, 'months', v_months, 'period_end', v_end));
  return jsonb_build_object('payment_id', v_id, 'period_start', v_start, 'period_end', v_end);
end $$;

-- -----------------------------------------------------------------------------
-- Actualización automática de estados de suscripción (tarea diaria, service_role)
-- -----------------------------------------------------------------------------
create or replace function public.refresh_subscription_states() returns jsonb
language plpgsql security definer set search_path = public, pg_temp as $$
declare r record; n_past_due int := 0; n_suspended int := 0;
begin
  for r in
    select t.id, t.subscription_status, t.trial_ends_at, t.current_period_end, p.grace_days
      from public.tenants t join public.plans p on p.id = t.plan_id
     where t.subscription_status in ('trial', 'active', 'past_due')
  loop
    if r.subscription_status = 'trial' and r.trial_ends_at is not null and r.trial_ends_at < now() then
      update public.tenants set subscription_status = 'suspended' where id = r.id;
      perform app.audit(r.id, 'subscription.trial_expired', 'tenant', r.id::text, '{}');
      n_suspended := n_suspended + 1;
    elsif r.subscription_status = 'active' and r.current_period_end is not null and r.current_period_end < now() then
      update public.tenants set subscription_status = 'past_due' where id = r.id;
      perform app.audit(r.id, 'subscription.past_due', 'tenant', r.id::text, '{}');
      n_past_due := n_past_due + 1;
    elsif r.subscription_status = 'past_due' and r.current_period_end is not null
          and r.current_period_end + make_interval(days => r.grace_days) < now() then
      update public.tenants set subscription_status = 'suspended' where id = r.id;
      perform app.audit(r.id, 'subscription.suspended_unpaid', 'tenant', r.id::text, '{}');
      n_suspended := n_suspended + 1;
    end if;
  end loop;
  return jsonb_build_object('past_due', n_past_due, 'suspended', n_suspended);
end $$;

-- -----------------------------------------------------------------------------
-- Vista de clientes para Fusión Profesional
-- -----------------------------------------------------------------------------
create or replace function public.platform_tenants_overview()
returns table (
  id uuid, slug text, trade_name text, legal_name text, tax_id text, country text,
  plan_code text, plan_name text, billing_cycle text, subscription_status text,
  trial_ends_at timestamptz, current_period_end timestamptz, days_left integer,
  active_employees integer, user_limit integer, ai_used_month bigint, ai_limit integer,
  last_payment_at timestamptz, last_payment_amount numeric, total_paid numeric, mrr numeric, currency text, created_at timestamptz)
language plpgsql stable security definer set search_path = public, pg_temp as $$
begin
  if not app.is_platform_admin() then raise exception 'No autorizado' using errcode = '42501'; end if;
  return query
  select t.id, t.slug, t.trade_name, t.legal_name, t.tax_id, t.country::text,
         p.code, p.name, t.billing_cycle::text, t.subscription_status::text,
         t.trial_ends_at, t.current_period_end,
         case when t.subscription_status = 'trial' then (t.trial_ends_at::date - current_date)
              else (t.current_period_end::date - current_date) end,
         (select count(*)::int from employees e where e.tenant_id = t.id and e.status = 'active'),
         coalesce(t.max_users_override, p.max_users),
         (select coalesce(sum(u.input_tokens + u.output_tokens), 0) from ai_usage u
           where u.tenant_id = t.id and u.created_at >= date_trunc('month', now())),
         coalesce(t.max_ai_tokens_override, p.max_ai_tokens_month),
         lp.paid_at, lp.amount,
         (select coalesce(sum(x.amount), 0) from payments x where x.tenant_id = t.id and x.status = 'paid'),
         case when t.subscription_status in ('active', 'past_due')
              then case when t.billing_cycle = 'yearly' then round(p.price_yearly / 12) else p.price_monthly end
              else 0 end,
         p.currency::text,
         t.created_at
    from tenants t
    join plans p on p.id = t.plan_id
    left join lateral (select x.paid_at, x.amount from payments x
                        where x.tenant_id = t.id and x.status = 'paid' order by x.paid_at desc nulls last limit 1) lp on true
   order by t.trade_name;
end $$;

-- -----------------------------------------------------------------------------
-- Panel de indicadores de la empresa
-- Alcance: administración, RRHH y auditor ven toda la empresa; el supervisor, solo su equipo.
-- -----------------------------------------------------------------------------
create or replace function public.tenant_dashboard(p_tenant uuid, p_sector uuid default null)
returns jsonb
language plpgsql stable security definer set search_path = public, pg_temp as $$
declare
  full_scope boolean := app.can_read_tenant_admin(p_tenant);
  result jsonb;
begin
  if not (full_scope or app.has_role(p_tenant, array['supervisor']::app.tenant_role[])) then
    raise exception 'No autorizado' using errcode = '42501';
  end if;

  with emp as (
    select e.* from employees e
     where e.tenant_id = p_tenant
       and (p_sector is null or e.sector_id = p_sector)
       and (full_scope or app.is_supervisor_of(e.id))
  ),
  enr as (
    select en.*, (en.status in ('assigned', 'in_progress') and en.due_date < current_date) as is_overdue
      from enrollments en join emp on emp.id = en.employee_id
     where en.status <> 'cancelled'
  ),
  activity as (
    select en.employee_id, max(x.at) as last_at from enr en
      join lateral (
        select lp.completed_at as at from lesson_progress lp where lp.enrollment_id = en.id
        union all
        select aa.created_at from assessment_attempts aa where aa.enrollment_id = en.id
      ) x on true
     group by en.employee_id
  ),
  kpis as (
    select jsonb_build_object(
      'employees_active', (select count(*) from emp where status = 'active'),
      'employees_with_access', (select count(*) from emp where status = 'active' and user_id is not null),
      'learners_active_30d', (select count(*) from activity where last_at >= now() - interval '30 days'),
      'enrollments', (select count(*) from enr),
      'completed', (select count(*) from enr where status = 'completed'),
      'in_progress', (select count(*) from enr where status = 'in_progress'),
      'not_started', (select count(*) from enr where status = 'assigned'),
      'failed', (select count(*) from enr where status = 'failed'),
      'overdue', (select count(*) from enr where is_overdue),
      'compliance_pct', (select round(100.0 * count(*) filter (where status = 'completed') / nullif(count(*), 0), 1) from enr),
      'on_time_pct', (select round(100.0 * count(*) filter (where completed_at::date <= coalesce(due_date, completed_at::date))
                                   / nullif(count(*), 0), 1) from enr where status = 'completed'),
      'avg_score', (select round(avg(final_score), 1) from enr where status = 'completed'),
      'certificates_valid', (select count(*) from certificates c join emp on emp.id = c.employee_id
                              where c.revoked_at is null and (c.expires_at is null or c.expires_at > now())),
      'certificates_expiring_30d', (select count(*) from certificates c join emp on emp.id = c.employee_id
                                     where c.revoked_at is null and c.expires_at between now() and now() + interval '30 days'),
      'requests_pending', (select count(*) from course_requests r where r.tenant_id = p_tenant and r.status = 'pending')
    ) as v
  ),
  ranking as (
    select coalesce(jsonb_agg(x order by x.enrolled desc, x.completed desc), '[]'::jsonb) as v from (
      select c.id as course_id, c.code, c.title,
             count(*) as enrolled,
             count(*) filter (where enr.status = 'completed') as completed,
             round(100.0 * count(*) filter (where enr.status = 'completed') / count(*), 1) as completion_pct,
             round(avg(enr.final_score) filter (where enr.status = 'completed'), 1) as avg_score,
             round(avg(enr.progress_pct), 0) as avg_progress,
             count(*) filter (where enr.is_overdue) as overdue
        from enr join courses c on c.id = enr.course_id
       group by c.id, c.code, c.title
       limit 50) x
  ),
  by_sector as (
    select coalesce(jsonb_agg(x order by x.compliance_pct nulls first), '[]'::jsonb) as v from (
      select coalesce(s.name, 'Sin sector') as sector,
             count(distinct emp.id) filter (where emp.status = 'active') as employees,
             count(enr.id) as assigned,
             count(enr.id) filter (where enr.status = 'completed') as completed,
             count(enr.id) filter (where enr.is_overdue) as overdue,
             round(100.0 * count(enr.id) filter (where enr.status = 'completed') / nullif(count(enr.id), 0), 1) as compliance_pct
        from emp left join sectors s on s.id = emp.sector_id
        left join enr on enr.employee_id = emp.id
       group by s.name) x
  ),
  collaborators as (
    select coalesce(jsonb_agg(x order by x.compliance_pct nulls last, x.overdue desc, x.name), '[]'::jsonb) as v from (
      select emp.id as employee_id, emp.last_name || ', ' || emp.first_name as name, s.name as sector,
             count(enr.id) as assigned,
             count(enr.id) filter (where enr.status = 'completed') as completed,
             count(enr.id) filter (where enr.is_overdue) as overdue,
             round(avg(enr.final_score) filter (where enr.status = 'completed'), 1) as avg_score,
             round(100.0 * count(enr.id) filter (where enr.status = 'completed') / nullif(count(enr.id), 0), 1) as compliance_pct,
             a.last_at as last_activity
        from emp
        left join sectors s on s.id = emp.sector_id
        left join enr on enr.employee_id = emp.id
        left join activity a on a.employee_id = emp.id
       where emp.status = 'active'
       group by emp.id, emp.last_name, emp.first_name, s.name, a.last_at
      having count(enr.id) > 0
       order by 9 nulls last, 7 desc
       limit 500) x
  ),
  trend as (
    select coalesce(jsonb_agg(x order by x.month), '[]'::jsonb) as v from (
      select to_char(m, 'YYYY-MM') as month,
             (select count(*) from enr where date_trunc('month', enr.created_at) = m) as assigned,
             (select count(*) from enr where enr.status = 'completed' and date_trunc('month', enr.completed_at) = m) as completed
        from generate_series(date_trunc('month', now()) - interval '5 months', date_trunc('month', now()), interval '1 month') m) x
  ),
  top_requests as (
    select coalesce(jsonb_agg(x order by x.votes desc, x.created_at), '[]'::jsonb) as v from (
      select r.id, r.title, r.status, r.created_at,
             (select count(*) from course_request_votes v where v.request_id = r.id) + 1 as votes
        from course_requests r where r.tenant_id = p_tenant and r.status in ('pending', 'approved', 'planned')
       order by 5 desc limit 10) x
  )
  select jsonb_build_object(
    'scope', case when full_scope then 'empresa' else 'equipo' end,
    'kpis', (select v from kpis), 'ranking', (select v from ranking), 'sectors', (select v from by_sector),
    'collaborators', (select v from collaborators), 'trend', (select v from trend), 'requests', (select v from top_requests))
    into result;
  return result;
end $$;

grant execute on function public.record_payment(uuid, numeric, text, text, integer, text, text),
  public.platform_tenants_overview(), public.tenant_dashboard(uuid, uuid) to authenticated;
revoke execute on function public.record_payment(uuid, numeric, text, text, integer, text, text),
  public.platform_tenants_overview(), public.tenant_dashboard(uuid, uuid), public.refresh_subscription_states() from anon, public;
-- refresh_subscription_states: solo service_role (tarea programada).
grant execute on function public.refresh_subscription_states() to service_role;

-- Planes públicos para la portada (precios administrados por Fusión Profesional).
create or replace function public.public_plans()
returns table (code text, name text, description text, currency text, price_monthly numeric, price_yearly numeric,
               max_users integer, allows_custom_courses boolean, allows_custom_subdomain boolean, features jsonb)
language sql stable security definer set search_path = public, pg_temp as $$
  select code, name, description, currency::text, price_monthly, price_yearly, max_users,
         allows_custom_courses, allows_custom_subdomain, features
    from plans where is_active and is_public order by price_monthly, max_users;
$$;
grant execute on function public.public_plans() to anon, authenticated;
