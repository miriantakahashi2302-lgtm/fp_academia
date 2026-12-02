-- =============================================================================
-- FP ACADEMIA CORPORATIVA — Esquema núcleo multiempresa
-- Migración 0001: tipos, planes, empresas, membresías, estructura organizativa,
-- funcionarios, competencias.
-- =============================================================================

create extension if not exists pgcrypto;

create schema if not exists app;

-- -----------------------------------------------------------------------------
-- Tipos
-- -----------------------------------------------------------------------------
create type app.tenant_role as enum (
  'company_admin',  -- Administrador de empresa
  'hr_manager',     -- Responsable de RRHH
  'instructor',     -- Instructor / creador de contenidos
  'supervisor',     -- Supervisor / jefe de sector
  'learner',        -- Funcionario / alumno
  'auditor'         -- Auditor (solo lectura)
);

create type app.subscription_status as enum ('trial', 'active', 'past_due', 'suspended', 'cancelled');
create type app.employee_status as enum ('active', 'inactive', 'terminated');
create type app.billing_cycle as enum ('monthly', 'yearly');

-- -----------------------------------------------------------------------------
-- Utilidades
-- -----------------------------------------------------------------------------
create or replace function app.touch_updated_at() returns trigger
language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end $$;

-- -----------------------------------------------------------------------------
-- Planes comerciales (globales, administrados por Fusión Profesional)
-- -----------------------------------------------------------------------------
create table public.plans (
  id                   uuid primary key default gen_random_uuid(),
  code                 text not null unique,
  name                 text not null,
  description          text,
  currency             char(3) not null default 'PYG',        -- ISO 4217 (PYG = guaraníes)
  price_monthly        numeric(14,2) not null default 0 check (price_monthly >= 0),
  price_yearly         numeric(14,2) not null default 0 check (price_yearly >= 0),
  max_users            integer not null check (max_users > 0),
  max_storage_mb       integer not null check (max_storage_mb > 0),
  max_ai_tokens_month  integer not null default 0 check (max_ai_tokens_month >= 0),
  allows_custom_courses boolean not null default true,
  allows_custom_subdomain boolean not null default false,
  features             jsonb not null default '{}'::jsonb,
  is_public            boolean not null default true,
  is_active            boolean not null default true,
  created_at           timestamptz not null default now(),
  updated_at           timestamptz not null default now()
);
create trigger plans_touch before update on public.plans
  for each row execute function app.touch_updated_at();

-- -----------------------------------------------------------------------------
-- Superadministradores de Fusión Profesional
-- -----------------------------------------------------------------------------
create table public.platform_admins (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

-- -----------------------------------------------------------------------------
-- Perfiles de usuario (1:1 con auth.users)
-- -----------------------------------------------------------------------------
create table public.profiles (
  id          uuid primary key references auth.users(id) on delete cascade,
  full_name   text,
  email       text,
  locale      text not null default 'es',
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);
create trigger profiles_touch before update on public.profiles
  for each row execute function app.touch_updated_at();

-- -----------------------------------------------------------------------------
-- Empresas (tenants)
-- -----------------------------------------------------------------------------
create table public.tenants (
  id                    uuid primary key default gen_random_uuid(),
  slug                  text not null unique
                        check (slug ~ '^[a-z0-9](?:[a-z0-9-]{1,48}[a-z0-9])$'),
  legal_name            text not null,
  trade_name            text not null,
  tax_id                text,               -- RUC / identificación tributaria
  country               char(2) not null default 'PY',
  address               text,
  phone                 text,
  email                 text,
  website               text,
  logo_path             text,               -- ruta en Object Storage privado
  cover_path            text,
  primary_color         text not null default '#0B3D91' check (primary_color ~ '^#[0-9A-Fa-f]{6}$'),
  secondary_color       text not null default '#F2A900' check (secondary_color ~ '^#[0-9A-Fa-f]{6}$'),
  contact_name          text,
  contact_email         text,
  contact_phone         text,
  custom_domain         text unique,        -- planes superiores (subdominio propio)
  plan_id               uuid not null references public.plans(id),
  billing_cycle         app.billing_cycle not null default 'monthly',
  subscription_status   app.subscription_status not null default 'trial',
  trial_ends_at         timestamptz,
  current_period_end    timestamptz,
  -- Sobrescrituras de límites (promociones / acuerdos especiales). NULL = usar plan.
  max_users_override    integer,
  max_storage_mb_override integer,
  max_ai_tokens_override integer,
  certificate_settings  jsonb not null default '{
    "signer_name": null, "signer_title": null, "validity_months": null,
    "show_score": true, "footer_text": null }'::jsonb,
  notification_settings jsonb not null default '{
    "reminder_days_before_due": [7, 1], "notify_supervisor_on_overdue": true,
    "certificate_expiry_days_before": 30 }'::jsonb,
  created_at            timestamptz not null default now(),
  updated_at            timestamptz not null default now()
);
create index tenants_tax_id_idx on public.tenants(tax_id);
create trigger tenants_touch before update on public.tenants
  for each row execute function app.touch_updated_at();

-- Membresías: un usuario puede tener uno o varios roles en una o varias empresas.
create table public.memberships (
  id          uuid primary key default gen_random_uuid(),
  tenant_id   uuid not null references public.tenants(id) on delete cascade,
  user_id     uuid not null references auth.users(id) on delete cascade,
  role        app.tenant_role not null,
  is_active   boolean not null default true,
  created_at  timestamptz not null default now(),
  unique (tenant_id, user_id, role)
);
create index memberships_user_idx on public.memberships(user_id);

-- -----------------------------------------------------------------------------
-- Estructura organizativa
-- -----------------------------------------------------------------------------
create table public.branches (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  name text not null, address text, created_at timestamptz not null default now(),
  unique (tenant_id, name)
);
create table public.departments (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  name text not null, created_at timestamptz not null default now(),
  unique (tenant_id, name)
);
create table public.sectors (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  department_id uuid references public.departments(id) on delete set null,
  name text not null, created_at timestamptz not null default now(),
  unique (tenant_id, name)
);
create table public.positions (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  name text not null, description text, created_at timestamptz not null default now(),
  unique (tenant_id, name)
);

-- -----------------------------------------------------------------------------
-- Funcionarios (participantes)
-- -----------------------------------------------------------------------------
create table public.employees (
  id               uuid primary key default gen_random_uuid(),
  tenant_id        uuid not null references public.tenants(id) on delete cascade,
  user_id          uuid references auth.users(id) on delete set null,
  internal_code    text not null,
  first_name       text not null,
  last_name        text not null,
  document_id      text not null,
  email            text,
  phone            text,
  photo_path       text,
  hire_date        date,
  branch_id        uuid references public.branches(id) on delete set null,
  department_id    uuid references public.departments(id) on delete set null,
  sector_id        uuid references public.sectors(id) on delete set null,
  position_id      uuid references public.positions(id) on delete set null,
  supervisor_id    uuid references public.employees(id) on delete set null,
  status           app.employee_status not null default 'active',
  termination_date date,
  -- Funcionarios sin correo corporativo: acceden con documento + código de acceso.
  -- El código se guarda solo como contraseña en Supabase Auth (hash), nunca aquí.
  login_without_email boolean not null default false,
  created_at       timestamptz not null default now(),
  updated_at       timestamptz not null default now(),
  unique (tenant_id, internal_code),
  unique (tenant_id, document_id),
  unique (tenant_id, user_id)
);
create index employees_tenant_idx on public.employees(tenant_id);
create index employees_supervisor_idx on public.employees(supervisor_id);
create trigger employees_touch before update on public.employees
  for each row execute function app.touch_updated_at();

-- Integridad multiempresa: las referencias organizativas deben pertenecer a la misma empresa.
create or replace function app.employees_same_tenant() returns trigger
language plpgsql as $$
begin
  if new.branch_id is not null and not exists (select 1 from public.branches b where b.id = new.branch_id and b.tenant_id = new.tenant_id) then
    raise exception 'La sucursal no pertenece a la empresa' using errcode = '23514';
  end if;
  if new.department_id is not null and not exists (select 1 from public.departments d where d.id = new.department_id and d.tenant_id = new.tenant_id) then
    raise exception 'El departamento no pertenece a la empresa' using errcode = '23514';
  end if;
  if new.sector_id is not null and not exists (select 1 from public.sectors s where s.id = new.sector_id and s.tenant_id = new.tenant_id) then
    raise exception 'El sector no pertenece a la empresa' using errcode = '23514';
  end if;
  if new.position_id is not null and not exists (select 1 from public.positions p where p.id = new.position_id and p.tenant_id = new.tenant_id) then
    raise exception 'El cargo no pertenece a la empresa' using errcode = '23514';
  end if;
  if new.supervisor_id is not null and not exists (select 1 from public.employees e where e.id = new.supervisor_id and e.tenant_id = new.tenant_id) then
    raise exception 'El supervisor no pertenece a la empresa' using errcode = '23514';
  end if;
  return new;
end $$;
create trigger employees_same_tenant before insert or update on public.employees
  for each row execute function app.employees_same_tenant();

-- Historial de modificaciones del funcionario
create table public.employee_history (
  id          bigint generated always as identity primary key,
  tenant_id   uuid not null references public.tenants(id) on delete cascade,
  employee_id uuid not null references public.employees(id) on delete cascade,
  changed_by  uuid,
  changes     jsonb not null,
  created_at  timestamptz not null default now()
);
create index employee_history_emp_idx on public.employee_history(employee_id);

create or replace function app.employees_history() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
declare
  diff jsonb;
begin
  select jsonb_object_agg(n.key, jsonb_build_object('antes', o.value, 'despues', n.value))
    into diff
    from jsonb_each(to_jsonb(new)) n
    join jsonb_each(to_jsonb(old)) o using (key)
   where n.value is distinct from o.value
     and n.key not in ('updated_at');
  if diff is not null then
    insert into public.employee_history(tenant_id, employee_id, changed_by, changes)
    values (new.tenant_id, new.id, auth.uid(), diff);
  end if;
  return new;
end $$;
create trigger employees_history after update on public.employees
  for each row execute function app.employees_history();

-- -----------------------------------------------------------------------------
-- Competencias
-- -----------------------------------------------------------------------------
create table public.competencies (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  name text not null, description text,
  created_at timestamptz not null default now(),
  unique (tenant_id, name)
);
create table public.position_competencies (
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  position_id uuid not null references public.positions(id) on delete cascade,
  competency_id uuid not null references public.competencies(id) on delete cascade,
  required_level smallint not null default 1 check (required_level between 1 and 5),
  primary key (position_id, competency_id)
);
create table public.employee_competencies (
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  employee_id uuid not null references public.employees(id) on delete cascade,
  competency_id uuid not null references public.competencies(id) on delete cascade,
  level smallint not null check (level between 0 and 5),
  evaluated_at timestamptz not null default now(),
  evaluated_by uuid,
  primary key (employee_id, competency_id)
);
