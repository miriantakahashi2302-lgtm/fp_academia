-- =============================================================================
-- Migración 0002: cursos, evaluaciones, inscripciones, certificados,
-- notificaciones, consumo de IA y auditoría.
-- =============================================================================

create type app.course_status as enum ('draft', 'in_review', 'published', 'archived');
create type app.course_level as enum ('basico', 'intermedio', 'avanzado');
create type app.assessment_kind as enum ('module', 'final');
create type app.enrollment_status as enum ('assigned', 'in_progress', 'completed', 'failed', 'expired', 'cancelled');

-- Academias / categorías (globales)
create table public.course_categories (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  name text not null,
  description text,
  sort_order integer not null default 0
);

-- Cursos. tenant_id NULL = biblioteca global de Fusión Profesional.
create table public.courses (
  id                uuid primary key default gen_random_uuid(),
  tenant_id         uuid references public.tenants(id) on delete cascade,
  code              text not null,
  title             text not null,
  category_id       uuid references public.course_categories(id),
  description       text not null default '',
  target_audience   text,
  level             app.course_level not null default 'basico',
  duration_minutes  integer not null default 60 check (duration_minutes > 0),
  objectives        text[] not null default '{}',
  prerequisites     text[] not null default '{}',
  competencies      text[] not null default '{}',
  passing_score     smallint not null default 70 check (passing_score between 1 and 100),
  certificate_validity_months smallint,           -- NULL = sin vencimiento
  is_regulatory     boolean not null default false,
  disclaimer        text,
  references_list   jsonb not null default '[]'::jsonb,  -- [{title, publisher, url}]
  version           text not null default '1.0.0',
  status            app.course_status not null default 'draft',
  editorial_review_required boolean not null default true,
  reviewed_by       uuid,
  reviewed_at       timestamptz,
  created_by        uuid,
  created_at        timestamptz not null default now(),
  updated_at        timestamptz not null default now()
);
create unique index courses_code_global_uidx on public.courses(code) where tenant_id is null;
create unique index courses_code_tenant_uidx on public.courses(tenant_id, code) where tenant_id is not null;
create trigger courses_touch before update on public.courses
  for each row execute function app.touch_updated_at();

create table public.course_modules (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.courses(id) on delete cascade,
  position smallint not null,
  title text not null,
  summary text not null default '',
  unique (course_id, position)
);

create table public.lessons (
  id uuid primary key default gen_random_uuid(),
  module_id uuid not null references public.course_modules(id) on delete cascade,
  position smallint not null,
  title text not null,
  content_md text not null default '',
  business_example text,
  case_study text,
  activity text,
  resources jsonb not null default '[]'::jsonb,   -- [{title, url|storage_path, kind}]
  estimated_minutes smallint not null default 10,
  unique (module_id, position)
);

create table public.assessments (
  id uuid primary key default gen_random_uuid(),
  course_id uuid not null references public.courses(id) on delete cascade,
  module_id uuid references public.course_modules(id) on delete cascade,
  kind app.assessment_kind not null,
  title text not null,
  passing_score smallint check (passing_score between 1 and 100), -- NULL = la del curso
  questions_per_attempt smallint,          -- NULL = todas; si no, muestreo aleatorio del banco
  max_attempts smallint not null default 3 check (max_attempts > 0),
  check ((kind = 'module') = (module_id is not null))
);
create unique index assessments_final_uidx on public.assessments(course_id) where kind = 'final';
create unique index assessments_module_uidx on public.assessments(module_id) where kind = 'module';

-- Banco de preguntas (enunciado y opciones visibles para el alumno).
create table public.questions (
  id uuid primary key default gen_random_uuid(),
  assessment_id uuid not null references public.assessments(id) on delete cascade,
  position smallint not null,
  prompt text not null,
  options jsonb not null check (jsonb_typeof(options) = 'array' and jsonb_array_length(options) between 2 and 6),
  unique (assessment_id, position)
);

-- Clave de respuestas: tabla separada, NUNCA legible por el rol alumno.
create table public.question_keys (
  question_id uuid primary key references public.questions(id) on delete cascade,
  correct_option smallint not null check (correct_option >= 0),
  explanation text not null default ''
);

-- Activación de cursos globales por empresa
create table public.tenant_courses (
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  course_id uuid not null references public.courses(id) on delete cascade,
  activated_at timestamptz not null default now(),
  activated_by uuid,
  primary key (tenant_id, course_id)
);

-- Reglas de asignación automática (por cargo y/o sector)
create table public.assignment_rules (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  course_id uuid not null references public.courses(id) on delete cascade,
  position_id uuid references public.positions(id) on delete cascade,
  sector_id uuid references public.sectors(id) on delete cascade,
  is_induction boolean not null default false,
  due_days smallint not null default 30 check (due_days > 0),
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

-- Inscripciones / asignaciones
create table public.enrollments (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  employee_id uuid not null references public.employees(id) on delete cascade,
  course_id uuid not null references public.courses(id) on delete cascade,
  assigned_by uuid,
  rule_id uuid references public.assignment_rules(id) on delete set null,
  due_date date,
  status app.enrollment_status not null default 'assigned',
  progress_pct smallint not null default 0 check (progress_pct between 0 and 100),
  final_score smallint,
  started_at timestamptz,
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
-- Solo una inscripción vigente por funcionario y curso.
create unique index enrollments_active_uidx on public.enrollments(employee_id, course_id)
  where status in ('assigned', 'in_progress');
create index enrollments_tenant_idx on public.enrollments(tenant_id, status);
create trigger enrollments_touch before update on public.enrollments
  for each row execute function app.touch_updated_at();

create table public.lesson_progress (
  enrollment_id uuid not null references public.enrollments(id) on delete cascade,
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  completed_at timestamptz not null default now(),
  primary key (enrollment_id, lesson_id)
);

create table public.assessment_attempts (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  enrollment_id uuid not null references public.enrollments(id) on delete cascade,
  assessment_id uuid not null references public.assessments(id) on delete cascade,
  answers jsonb not null,          -- {question_id: option_index}
  score smallint not null,
  passed boolean not null,
  created_at timestamptz not null default now()
);
create index attempts_enrollment_idx on public.assessment_attempts(enrollment_id);

create table public.certificates (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  enrollment_id uuid not null unique references public.enrollments(id) on delete cascade,
  employee_id uuid not null references public.employees(id) on delete cascade,
  course_id uuid not null references public.courses(id),
  verification_code text not null unique default upper(encode(gen_random_bytes(8), 'hex')),
  score smallint,
  issued_at timestamptz not null default now(),
  expires_at timestamptz,
  revoked_at timestamptz,
  revoked_reason text,
  -- Instantánea para que el certificado no cambie si luego se edita el curso o la persona.
  snapshot jsonb not null default '{}'::jsonb
);
create index certificates_tenant_idx on public.certificates(tenant_id);

create table public.notifications (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null,
  title text not null,
  body text not null default '',
  link text,
  read_at timestamptz,
  created_at timestamptz not null default now()
);
create index notifications_user_idx on public.notifications(user_id, read_at);

-- Cola de trabajos en segundo plano (correos, recordatorios, importaciones).
create table public.jobs (
  id bigint generated always as identity primary key,
  tenant_id uuid references public.tenants(id) on delete cascade,
  kind text not null,
  payload jsonb not null default '{}'::jsonb,
  run_after timestamptz not null default now(),
  attempts smallint not null default 0,
  last_error text,
  locked_at timestamptz,
  done_at timestamptz,
  created_at timestamptz not null default now()
);
create index jobs_pending_idx on public.jobs(run_after) where done_at is null;

create table public.ai_usage (
  id bigint generated always as identity primary key,
  tenant_id uuid references public.tenants(id) on delete cascade,
  user_id uuid,
  provider text not null,
  model text not null,
  feature text not null,
  input_tokens integer not null default 0,
  output_tokens integer not null default 0,
  created_at timestamptz not null default now()
);
create index ai_usage_tenant_month_idx on public.ai_usage(tenant_id, created_at);

-- Auditoría (append-only)
create table public.audit_log (
  id bigint generated always as identity primary key,
  tenant_id uuid references public.tenants(id) on delete set null,
  actor_id uuid,
  action text not null,
  entity text not null,
  entity_id text,
  justification text,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index audit_tenant_idx on public.audit_log(tenant_id, created_at desc);

-- Accesos excepcionales de soporte (superadmin → datos privados de una empresa).
create table public.support_access_grants (
  id uuid primary key default gen_random_uuid(),
  tenant_id uuid not null references public.tenants(id) on delete cascade,
  admin_user_id uuid not null references auth.users(id) on delete cascade,
  justification text not null check (length(justification) >= 20),
  ticket_ref text,
  expires_at timestamptz not null,
  created_at timestamptz not null default now(),
  check (expires_at <= created_at + interval '24 hours')
);
create index support_grants_idx on public.support_access_grants(tenant_id, admin_user_id, expires_at);
