-- =============================================================================
-- Migración 0004: procedimientos (RPC) con reglas de negocio.
-- =============================================================================

-- Inscripción vigente del usuario actual para un curso.
create or replace function app.my_active_enrollment(p_course uuid) returns public.enrollments
language sql stable security definer set search_path = public, pg_temp as $$
  select en.* from public.enrollments en
    join public.employees e on e.id = en.employee_id
   where en.course_id = p_course and e.user_id = auth.uid() and e.status = 'active'
     and en.status in ('assigned', 'in_progress')
   order by en.created_at desc limit 1;
$$;

create or replace function app.recompute_progress(p_enrollment uuid) returns smallint
language plpgsql security definer set search_path = public, pg_temp as $$
declare
  total integer; done integer; pct smallint; v_course uuid;
begin
  select course_id into v_course from public.enrollments where id = p_enrollment;
  select count(*) into total from public.lessons l join public.course_modules m on m.id = l.module_id where m.course_id = v_course;
  select count(*) into done from public.lesson_progress where enrollment_id = p_enrollment;
  pct := case when total = 0 then 0 else least(100, (done * 100) / total) end;
  update public.enrollments
     set progress_pct = pct,
         status = case when status = 'assigned' then 'in_progress' else status end,
         started_at = coalesce(started_at, now())
   where id = p_enrollment;
  return pct;
end $$;

-- Marcar lección completada (alumno).
create or replace function public.complete_lesson(p_lesson uuid) returns smallint
language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_course uuid; en public.enrollments;
begin
  select m.course_id into v_course from public.lessons l join public.course_modules m on m.id = l.module_id where l.id = p_lesson;
  if v_course is null then raise exception 'Lección inexistente' using errcode = 'P0002'; end if;
  en := app.my_active_enrollment(v_course);
  if en.id is null then raise exception 'No tiene una inscripción vigente en este curso' using errcode = '42501'; end if;
  if not app.tenant_writable(en.tenant_id) then raise exception 'Suscripción de la empresa inactiva' using errcode = '42501'; end if;
  insert into public.lesson_progress(enrollment_id, lesson_id, tenant_id) values (en.id, p_lesson, en.tenant_id)
  on conflict do nothing;
  return app.recompute_progress(en.id);
end $$;

-- Preguntas de una evaluación (sin respuestas), con muestreo aleatorio opcional.
create or replace function public.get_assessment_questions(p_assessment uuid)
returns table (id uuid, prompt text, options jsonb)
language plpgsql stable security definer set search_path = public, pg_temp as $$
declare a public.assessments;
begin
  select * into a from public.assessments where assessments.id = p_assessment;
  if a.id is null or not app.can_view_course(a.course_id) then
    raise exception 'Evaluación no disponible' using errcode = '42501';
  end if;
  return query
    select q.id, q.prompt, q.options from public.questions q
     where q.assessment_id = p_assessment
     order by case when a.questions_per_attempt is null then q.position::float else random() end
     limit coalesce(a.questions_per_attempt, 1000);
end $$;

-- Enviar evaluación: califica en servidor, registra intento, cierra curso y emite certificado.
create or replace function public.submit_assessment(p_assessment uuid, p_answers jsonb)
returns jsonb
language plpgsql security definer set search_path = public, pg_temp as $$
declare
  a public.assessments; c public.courses; en public.enrollments; emp public.employees; t public.tenants;
  total integer; correct integer; v_score smallint; v_pass boolean; v_threshold smallint;
  prev_attempts integer; pending_modules integer; feedback jsonb; cert_code text; validity smallint;
begin
  if jsonb_typeof(p_answers) <> 'object' then
    raise exception 'Formato de respuestas inválido' using errcode = '22023';
  end if;
  select * into a from public.assessments where id = p_assessment;
  if a.id is null then raise exception 'Evaluación inexistente' using errcode = 'P0002'; end if;
  select * into c from public.courses where id = a.course_id;
  en := app.my_active_enrollment(a.course_id);
  if en.id is null then raise exception 'No tiene una inscripción vigente en este curso' using errcode = '42501'; end if;
  if not app.tenant_writable(en.tenant_id) then raise exception 'Suscripción de la empresa inactiva' using errcode = '42501'; end if;

  select count(*) into prev_attempts from public.assessment_attempts
   where enrollment_id = en.id and assessment_id = a.id;
  if prev_attempts >= a.max_attempts then
    raise exception 'Agotó los % intentos permitidos', a.max_attempts using errcode = 'P0001', hint = 'MAX_ATTEMPTS';
  end if;

  if a.kind = 'final' then
    select count(*) into pending_modules from public.assessments ma
     where ma.course_id = a.course_id and ma.kind = 'module'
       and not exists (select 1 from public.assessment_attempts x
                        where x.enrollment_id = en.id and x.assessment_id = ma.id and x.passed);
    if pending_modules > 0 then
      raise exception 'Debe aprobar las evaluaciones de todos los módulos antes de la evaluación final'
        using errcode = 'P0001', hint = 'MODULES_PENDING';
    end if;
  end if;

  -- Se califican solo preguntas que pertenecen a esta evaluación. El total es el número de
  -- preguntas respondidas válidas, con un mínimo igual al tamaño de muestra configurado.
  with given as (
    select (k)::uuid as qid, (v #>> '{}')::int as opt
      from jsonb_each(p_answers) as j(k, v)
     where k ~ '^[0-9a-f-]{36}$' and jsonb_typeof(v) = 'number'
  ), graded as (
    select q.id, g.opt, qk.correct_option, qk.explanation, (g.opt = qk.correct_option) as ok
      from given g
      join public.questions q on q.id = g.qid and q.assessment_id = a.id
      join public.question_keys qk on qk.question_id = q.id
  )
  select count(*), count(*) filter (where ok),
         coalesce(jsonb_object_agg(id, jsonb_build_object('correct', ok, 'correct_option', correct_option, 'explanation', explanation)), '{}'::jsonb)
    into total, correct, feedback
    from graded;

  total := greatest(total, coalesce(a.questions_per_attempt,
             (select count(*) from public.questions where assessment_id = a.id))::int);
  if total = 0 then raise exception 'La evaluación no tiene preguntas' using errcode = 'P0001'; end if;

  v_score := round(correct * 100.0 / total);
  v_threshold := coalesce(a.passing_score, c.passing_score);
  v_pass := v_score >= v_threshold;

  insert into public.assessment_attempts(tenant_id, enrollment_id, assessment_id, answers, score, passed)
  values (en.tenant_id, en.id, a.id, p_answers, v_score, v_pass);

  if a.kind = 'final' then
    if v_pass then
      update public.enrollments set status = 'completed', final_score = v_score, completed_at = now(), progress_pct = 100
       where id = en.id;
      select * into emp from public.employees where id = en.employee_id;
      select * into t from public.tenants where id = en.tenant_id;
      validity := coalesce(c.certificate_validity_months, (t.certificate_settings->>'validity_months')::smallint);
      insert into public.certificates(tenant_id, enrollment_id, employee_id, course_id, score, expires_at, snapshot)
      values (en.tenant_id, en.id, en.employee_id, c.id, v_score,
              case when validity is not null then now() + make_interval(months => validity) end,
              jsonb_build_object(
                'employee_name', emp.first_name || ' ' || emp.last_name,
                'employee_document', emp.document_id,
                'course_code', c.code, 'course_title', c.title, 'course_version', c.version,
                'duration_minutes', c.duration_minutes,
                'tenant_name', t.trade_name, 'tenant_legal_name', t.legal_name,
                'primary_color', t.primary_color,
                'signer_name', t.certificate_settings->>'signer_name',
                'signer_title', t.certificate_settings->>'signer_title',
                'show_score', coalesce((t.certificate_settings->>'show_score')::boolean, true)))
      returning verification_code into cert_code;
      perform app.audit(en.tenant_id, 'certificate.issued', 'certificate', cert_code, jsonb_build_object('course', c.code, 'score', v_score));
    elsif prev_attempts + 1 >= a.max_attempts then
      update public.enrollments set status = 'failed', final_score = v_score where id = en.id;
    end if;
  end if;

  -- Mientras queden intentos y no se haya aprobado, solo se informa acierto/error
  -- (sin revelar la opción correcta ni la explicación).
  if not v_pass and prev_attempts + 1 < a.max_attempts then
    select coalesce(jsonb_object_agg(key, jsonb_build_object('correct', value->'correct')), '{}'::jsonb)
      into feedback from jsonb_each(feedback);
  end if;

  return jsonb_build_object(
    'score', v_score, 'passed', v_pass, 'passing_score', v_threshold,
    'attempt', prev_attempts + 1, 'max_attempts', a.max_attempts,
    'certificate_code', cert_code, 'feedback', feedback);
end $$;

-- Verificación pública de certificados (QR). Expone solo datos mínimos.
create or replace function public.verify_certificate(p_code text)
returns jsonb
language sql stable security definer set search_path = public, pg_temp as $$
  select case when c.id is null then jsonb_build_object('valid', false)
  else jsonb_build_object(
    'valid', c.revoked_at is null and (c.expires_at is null or c.expires_at > now()),
    'status', case when c.revoked_at is not null then 'revocado'
                   when c.expires_at is not null and c.expires_at <= now() then 'vencido'
                   else 'vigente' end,
    'holder', c.snapshot->>'employee_name',
    'course', c.snapshot->>'course_title',
    'course_code', c.snapshot->>'course_code',
    'issuer', c.snapshot->>'tenant_name',
    'issued_at', c.issued_at, 'expires_at', c.expires_at) end
  from (select 1) d
  left join public.certificates c on c.verification_code = upper(trim(p_code));
$$;

-- Datos públicos de marca para la página de acceso de cada empresa.
create or replace function public.tenant_public_info(p_slug text)
returns jsonb
language sql stable security definer set search_path = public, pg_temp as $$
  select jsonb_build_object('id', id, 'slug', slug, 'trade_name', trade_name, 'logo_path', logo_path,
                            'cover_path', cover_path, 'primary_color', primary_color, 'secondary_color', secondary_color,
                            'active', subscription_status not in ('suspended', 'cancelled'))
    from public.tenants where slug = lower(p_slug);
$$;

-- Acceso excepcional de soporte (justificado, temporal y auditado).
create or replace function public.grant_support_access(p_tenant uuid, p_justification text, p_ticket text, p_hours integer default 2)
returns uuid
language plpgsql security definer set search_path = public, pg_temp as $$
declare g uuid;
begin
  if not app.is_platform_admin() then raise exception 'No autorizado' using errcode = '42501'; end if;
  if p_hours < 1 or p_hours > 24 then raise exception 'Duración entre 1 y 24 horas' using errcode = '22023'; end if;
  insert into public.support_access_grants(tenant_id, admin_user_id, justification, ticket_ref, expires_at)
  values (p_tenant, auth.uid(), p_justification, p_ticket, now() + make_interval(hours => p_hours))
  returning id into g;
  perform app.audit(p_tenant, 'support_access.granted', 'tenant', p_tenant::text,
                    jsonb_build_object('hours', p_hours, 'ticket', p_ticket), p_justification);
  return g;
end $$;

-- Asignación automática por cargo / sector.
create or replace function app.apply_assignment_rules(p_employee uuid) returns integer
language plpgsql security definer set search_path = public, pg_temp as $$
declare e public.employees; r record; n integer := 0;
begin
  select * into e from public.employees where id = p_employee;
  if e.id is null or e.status <> 'active' then return 0; end if;
  for r in
    select ar.* from public.assignment_rules ar
     where ar.tenant_id = e.tenant_id and ar.is_active
       and (ar.position_id is null or ar.position_id = e.position_id)
       and (ar.sector_id is null or ar.sector_id = e.sector_id)
       and (ar.position_id is not null or ar.sector_id is not null)
  loop
    if not exists (select 1 from public.enrollments en
                    where en.employee_id = e.id and en.course_id = r.course_id
                      and en.status in ('assigned', 'in_progress', 'completed')) then
      insert into public.enrollments(tenant_id, employee_id, course_id, rule_id, due_date, assigned_by)
      values (e.tenant_id, e.id, r.course_id, r.id, current_date + r.due_days, auth.uid());
      n := n + 1;
    end if;
  end loop;
  return n;
end $$;

create or replace function app.employees_auto_assign() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
begin
  perform app.apply_assignment_rules(new.id);
  return null;
end $$;
create trigger employees_auto_assign after insert or update of position_id, sector_id, status on public.employees
  for each row execute function app.employees_auto_assign();

-- Informe de cumplimiento por curso (respeta permisos de gestión).
create or replace function public.tenant_compliance(p_tenant uuid)
returns table (course_id uuid, course_code text, course_title text,
               assigned integer, in_progress integer, completed integer, overdue integer, compliance_pct numeric)
language plpgsql stable security definer set search_path = public, pg_temp as $$
begin
  if not (app.can_read_tenant_admin(p_tenant) or app.has_role(p_tenant, array['supervisor']::app.tenant_role[])) then
    raise exception 'No autorizado' using errcode = '42501';
  end if;
  return query
    select c.id, c.code, c.title,
           count(*)::int,
           count(*) filter (where en.status = 'in_progress')::int,
           count(*) filter (where en.status = 'completed')::int,
           count(*) filter (where en.status in ('assigned','in_progress') and en.due_date < current_date)::int,
           round(100.0 * count(*) filter (where en.status = 'completed') / nullif(count(*), 0), 1)
      from public.enrollments en
      join public.courses c on c.id = en.course_id
     where en.tenant_id = p_tenant and en.status <> 'cancelled'
       and (app.can_read_tenant_admin(p_tenant) or app.is_supervisor_of(en.employee_id))
     group by c.id, c.code, c.title
     order by c.code;
end $$;

-- Cuota de IA restante del mes en curso.
create or replace function public.ai_quota(p_tenant uuid) returns jsonb
language sql stable security definer set search_path = public, pg_temp as $$
  select jsonb_build_object(
    'limit', coalesce(t.max_ai_tokens_override, p.max_ai_tokens_month),
    'used', coalesce((select sum(input_tokens + output_tokens) from public.ai_usage u
                       where u.tenant_id = t.id and u.created_at >= date_trunc('month', now())), 0))
  from public.tenants t join public.plans p on p.id = t.plan_id
  where t.id = p_tenant and (app.is_member(p_tenant) or app.is_platform_admin());
$$;

-- Estadísticas comerciales (superadmin).
create or replace function public.platform_stats() returns jsonb
language plpgsql stable security definer set search_path = public, pg_temp as $$
declare r jsonb;
begin
  if not app.is_platform_admin() then raise exception 'No autorizado' using errcode = '42501'; end if;
  select jsonb_build_object(
    'tenants_total', (select count(*) from tenants),
    'tenants_by_status', (select coalesce(jsonb_object_agg(subscription_status, n), '{}') from
                           (select subscription_status, count(*) n from tenants group by 1) s),
    'mrr', (select coalesce(sum(case when t.billing_cycle = 'monthly' then p.price_monthly
                                         else round(p.price_yearly / 12) end), 0)
                  from tenants t join plans p on p.id = t.plan_id where t.subscription_status in ('active','past_due')),
    'currency', (select coalesce(min(currency), 'PYG') from plans),
    'active_employees', (select count(*) from employees where status = 'active'),
    'certificates_issued', (select count(*) from certificates),
    'ai_tokens_month', (select coalesce(sum(input_tokens + output_tokens), 0) from ai_usage
                         where created_at >= date_trunc('month', now()))
  ) into r;
  return r;
end $$;

grant execute on function public.complete_lesson(uuid), public.get_assessment_questions(uuid),
  public.submit_assessment(uuid, jsonb), public.grant_support_access(uuid, text, text, integer),
  public.tenant_compliance(uuid), public.ai_quota(uuid), public.platform_stats() to authenticated;
grant execute on function public.verify_certificate(text), public.tenant_public_info(text) to anon, authenticated;
revoke execute on function public.complete_lesson(uuid), public.submit_assessment(uuid, jsonb),
  public.grant_support_access(uuid, text, text, integer), public.platform_stats() from anon, public;

-- Perfil automático al registrarse un usuario.
create or replace function app.handle_new_user() returns trigger
language plpgsql security definer set search_path = public, pg_temp as $$
begin
  insert into public.profiles(id, email, full_name)
  values (new.id, new.email, coalesce(new.raw_user_meta_data->>'full_name', split_part(coalesce(new.email, ''), '@', 1)))
  on conflict (id) do nothing;
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function app.handle_new_user();

-- Funciones internas: nadie las ejecuta directamente salvo las de lectura usadas por políticas.
revoke execute on all functions in schema app from public;
grant execute on function app.is_platform_admin(), app.has_role(uuid, app.tenant_role[]), app.is_member(uuid),
  app.has_support_access(uuid), app.tenant_writable(uuid), app.can_write(uuid, app.tenant_role[]),
  app.can_read_tenant_admin(uuid), app.my_employee_id(uuid), app.is_supervisor_of(uuid),
  app.can_view_employee(uuid), app.can_view_course(uuid), app.can_view_course_row(uuid, app.course_status), app.can_manage_course(uuid),
  app.course_of_module(uuid), app.course_of_assessment(uuid), app.course_of_question(uuid),
  app.tenant_user_limit(uuid)
  to authenticated;
