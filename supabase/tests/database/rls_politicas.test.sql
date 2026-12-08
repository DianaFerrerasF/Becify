-- ============================================================================
-- Pruebas de RLS y permisos (#37, RNF-03). Se ejecutan con: supabase test db
-- Cada prueba corre dentro de una transacción que se deshace al final (ROLLBACK),
-- así que no deja datos en la base local.
-- ============================================================================
BEGIN;
CREATE EXTENSION IF NOT EXISTS pgtap WITH SCHEMA extensions;
SELECT plan(55);

-- ----------------------------------------------------------------------------
-- Datos de prueba (se insertan como postgres, que no pasa por RLS)
-- A y B: estudiantes adultos. M: estudiante menor con tutor pendiente.
-- I: institución aprobada. P: institución pendiente. Q: cuenta de institución sin registrar.
-- S: institución suspendida. R: cuenta que intenta registrar una institución duplicada.
-- ----------------------------------------------------------------------------
INSERT INTO auth.users (id, email) VALUES
  ('11111111-1111-1111-1111-111111111111', 'est.a@example.com'),
  ('22222222-2222-2222-2222-222222222222', 'est.b@example.com'),
  ('33333333-3333-3333-3333-333333333333', 'inst.aprobada@example.com'),
  ('44444444-4444-4444-4444-444444444444', 'inst.pendiente@example.com'),
  ('55555555-5555-5555-5555-555555555555', 'menor.prueba@example.com'),
  ('66666666-6666-6666-6666-666666666666', 'inst.nueva@example.com'),
  ('77777777-7777-7777-7777-777777777777', 'inst.duplicada@example.com'),
  ('88888888-8888-8888-8888-888888888888', 'inst.suspendida@example.com');

INSERT INTO public.perfiles (id, correo, nombre_completo, rol, tramo_edad, tutor_nombre, tutor_correo, tutor_resolucion) VALUES
  ('11111111-1111-1111-1111-111111111111', 'est.a@example.com', 'Estudiante A', 'estudiante', '18_o_mas', NULL, NULL, NULL),
  ('22222222-2222-2222-2222-222222222222', 'est.b@example.com', 'Estudiante B', 'estudiante', '18_o_mas', NULL, NULL, NULL),
  ('33333333-3333-3333-3333-333333333333', 'inst.aprobada@example.com', 'Institucion Aprobada', 'institucion', '18_o_mas', NULL, NULL, NULL),
  ('44444444-4444-4444-4444-444444444444', 'inst.pendiente@example.com', 'Institucion Pendiente', 'institucion', '18_o_mas', NULL, NULL, NULL),
  ('55555555-5555-5555-5555-555555555555', 'menor.prueba@example.com', 'Menor Pendiente', 'estudiante', 'entre_13_y_17', 'Tutor Ejemplo', 'tutor.prueba@example.com', 'pendiente'),
  ('66666666-6666-6666-6666-666666666666', 'inst.nueva@example.com', 'Institucion Nueva', 'institucion', '18_o_mas', NULL, NULL, NULL),
  ('77777777-7777-7777-7777-777777777777', 'inst.duplicada@example.com', 'Institucion Duplicada', 'institucion', '18_o_mas', NULL, NULL, NULL),
  ('88888888-8888-8888-8888-888888888888', 'inst.suspendida@example.com', 'Institucion Suspendida', 'institucion', '18_o_mas', NULL, NULL, NULL);

INSERT INTO public.instituciones (id, perfil_id, nombre, pais, estado) VALUES
  ('aaaaaaaa-0000-0000-0000-000000000001', '33333333-3333-3333-3333-333333333333', 'Institucion Aprobada de Prueba', 'Republica Dominicana', 'aprobada'),
  ('aaaaaaaa-0000-0000-0000-000000000002', '44444444-4444-4444-4444-444444444444', 'Institucion Pendiente de Prueba', 'Republica Dominicana', 'pendiente'),
  ('aaaaaaaa-0000-0000-0000-000000000003', '88888888-8888-8888-8888-888888888888', 'Institucion Suspendida de Prueba', 'Republica Dominicana', 'suspendida');

INSERT INTO public.becas (id, institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES
  ('bbbbbbbb-0000-0000-0000-000000000001', 'aaaaaaaa-0000-0000-0000-000000000001', 'Beca activa de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-1', 'activa'),
  ('bbbbbbbb-0000-0000-0000-000000000002', 'aaaaaaaa-0000-0000-0000-000000000001', 'Beca borrador de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-2', 'borrador'),
  ('bbbbbbbb-0000-0000-0000-000000000003', 'aaaaaaaa-0000-0000-0000-000000000002', 'Beca de institucion pendiente', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-3', 'activa'),
  ('bbbbbbbb-0000-0000-0000-000000000006', 'aaaaaaaa-0000-0000-0000-000000000001', 'Beca vencida de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE - 5, 'https://example.com/beca-6', 'activa'),
  ('bbbbbbbb-0000-0000-0000-000000000007', 'aaaaaaaa-0000-0000-0000-000000000003', 'Beca de institucion suspendida', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-7', 'activa');

INSERT INTO public.becas (id, institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado, motivo_cierre, motivo_retiro, retirada_en) VALUES
  ('bbbbbbbb-0000-0000-0000-000000000004', 'aaaaaaaa-0000-0000-0000-000000000001', 'Beca retirada de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-4', 'retirada', NULL, 'Retirada por un reporte de prueba', NOW()),
  ('bbbbbbbb-0000-0000-0000-000000000005', 'aaaaaaaa-0000-0000-0000-000000000001', 'Beca cerrada de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-5', 'cerrada', 'cierre_manual', NULL, NULL);

INSERT INTO public.becas_guardadas (perfil_id, beca_id, ya_aplique, aplicada_en) VALUES
  ('11111111-1111-1111-1111-111111111111', 'bbbbbbbb-0000-0000-0000-000000000001', FALSE, NULL),
  ('11111111-1111-1111-1111-111111111111', 'bbbbbbbb-0000-0000-0000-000000000005', TRUE, NOW()),
  ('11111111-1111-1111-1111-111111111111', 'bbbbbbbb-0000-0000-0000-000000000007', FALSE, NULL);

INSERT INTO public.reportes (beca_id, reportado_por, motivo) VALUES
  ('bbbbbbbb-0000-0000-0000-000000000001', '11111111-1111-1111-1111-111111111111', 'Motivo de prueba del reporte');

-- ----------------------------------------------------------------------------
-- Visitante sin sesión (anon)
-- ----------------------------------------------------------------------------
SET LOCAL ROLE anon;

SELECT is(
  (SELECT count(*) FROM public.becas WHERE id IN ('bbbbbbbb-0000-0000-0000-000000000001', 'bbbbbbbb-0000-0000-0000-000000000002', 'bbbbbbbb-0000-0000-0000-000000000003'))::int,
  1, 'anon: solo ve becas activas de instituciones aprobadas (RN-02, RN-09)');

SELECT is((SELECT count(*) FROM public.becas WHERE id = 'bbbbbbbb-0000-0000-0000-000000000006')::int, 0,
  'anon: no ve becas activas con la fecha limite vencida (RN-16)');

SELECT throws_ok($$ SELECT id FROM public.perfiles $$, '42501', NULL,
  'anon: no puede leer perfiles (RNF-03)');

SELECT throws_ok($$ SELECT perfil_id FROM public.instituciones $$, '42501', NULL,
  'anon: no ve las columnas internas de instituciones');

-- ----------------------------------------------------------------------------
-- Estudiante A
-- ----------------------------------------------------------------------------
SET LOCAL ROLE authenticated;
SELECT set_config('request.jwt.claims', '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}', true);

SELECT is((SELECT count(*) FROM public.becas_guardadas)::int, 3,
  'A ve sus becas guardadas, incluida la cerrada (RN-17, RN-23)');

SELECT is((SELECT count(*) FROM public.perfiles)::int, 1,
  'A solo ve su propio perfil (RN-27)');

SELECT is((SELECT count(*) FROM public.becas WHERE id = 'bbbbbbbb-0000-0000-0000-000000000002')::int, 0,
  'A no ve borradores de otras instituciones');

SELECT throws_ok($$ UPDATE public.perfiles SET rol = 'admin' WHERE id = '11111111-1111-1111-1111-111111111111' $$, '42501', NULL,
  'A no puede cambiar su propio rol');

SELECT throws_ok($$ DELETE FROM public.becas WHERE id = 'bbbbbbbb-0000-0000-0000-000000000001' $$, '42501', NULL,
  'nadie puede borrar una oportunidad (RN-20)');

SELECT throws_ok($$ INSERT INTO public.instituciones (perfil_id, nombre, pais) VALUES ('11111111-1111-1111-1111-111111111111', 'Institucion falsa', 'Republica Dominicana') $$, '42501', NULL,
  'un estudiante no puede registrar una institucion (RN-01)');

-- "Ya apliqué" (RN-22, RN-23)
SELECT lives_ok($$ UPDATE public.becas_guardadas SET ya_aplique = FALSE WHERE beca_id = 'bbbbbbbb-0000-0000-0000-000000000005' $$,
  'A puede desmarcar "ya apliqué" aunque la beca este cerrada (RN-23)');

SELECT throws_ok($$ UPDATE public.becas_guardadas SET ya_aplique = TRUE WHERE beca_id = 'bbbbbbbb-0000-0000-0000-000000000005' $$, '42501', NULL,
  'A no puede marcar "ya apliqué" en una beca cerrada (RN-22)');

SELECT throws_ok($$ UPDATE public.becas_guardadas SET aplicada_en = '2020-01-01' WHERE beca_id = 'bbbbbbbb-0000-0000-0000-000000000001' $$, '42501', NULL,
  'A no puede escribir la fecha de "ya apliqué" (RN-22)');

SELECT lives_ok($$ UPDATE public.becas_guardadas SET ya_aplique = TRUE WHERE beca_id = 'bbbbbbbb-0000-0000-0000-000000000001' $$,
  'A marca "ya apliqué" en una beca activa (RN-22)');

SELECT ok((SELECT aplicada_en IS NOT NULL FROM public.becas_guardadas WHERE beca_id = 'bbbbbbbb-0000-0000-0000-000000000001'),
  'la fecha de "ya apliqué" la pone el servidor (RN-22)');

SELECT throws_ok($$ INSERT INTO public.becas_guardadas (perfil_id, beca_id) VALUES ('11111111-1111-1111-1111-111111111111', 'bbbbbbbb-0000-0000-0000-000000000006') $$, '42501', NULL,
  'A no puede guardar una beca vencida (RN-16)');

SELECT throws_ok($$ UPDATE public.becas_guardadas SET ya_aplique = TRUE WHERE beca_id = 'bbbbbbbb-0000-0000-0000-000000000007' $$, '42501', NULL,
  'A no marca "ya apliqué" en una beca de institucion suspendida (RN-12, RN-22)');

-- ----------------------------------------------------------------------------
-- Estudiante B
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"22222222-2222-2222-2222-222222222222","role":"authenticated"}', true);

SELECT is((SELECT count(*) FROM public.becas_guardadas)::int, 0,
  'B no ve las becas guardadas de A (RN-23)');

SELECT throws_ok($$ INSERT INTO public.becas_guardadas (perfil_id, beca_id) VALUES ('11111111-1111-1111-1111-111111111111', 'bbbbbbbb-0000-0000-0000-000000000001') $$, '42501', NULL,
  'B no puede guardar una beca a nombre de A');

SELECT lives_ok($$ INSERT INTO public.becas_guardadas (perfil_id, beca_id) VALUES ('22222222-2222-2222-2222-222222222222', 'bbbbbbbb-0000-0000-0000-000000000001') $$,
  'B puede guardar una beca activa (RN-21)');

SELECT is((SELECT count(*) FROM public.reportes)::int, 0,
  'B no ve los reportes de otros (RN-40)');

SELECT throws_ok($$ INSERT INTO public.reportes (beca_id, reportado_por, motivo) VALUES ('bbbbbbbb-0000-0000-0000-000000000001', '22222222-2222-2222-2222-222222222222', repeat('x', 1001)) $$, '23514', NULL,
  'un reporte no puede pasar de 1000 caracteres (abuso de almacenamiento)');

SELECT lives_ok($$ INSERT INTO public.reportes (beca_id, reportado_por, motivo) VALUES ('bbbbbbbb-0000-0000-0000-000000000001', '22222222-2222-2222-2222-222222222222', 'Enlace sospechoso') $$,
  'B puede reportar una oportunidad (RN-40)');

SELECT throws_ok($$ INSERT INTO public.reportes (beca_id, reportado_por, motivo) VALUES ('bbbbbbbb-0000-0000-0000-000000000001', '22222222-2222-2222-2222-222222222222', 'Reporte repetido') $$, '23505', NULL,
  'B no puede reportar dos veces la misma oportunidad (spam, RN-40)');

-- ----------------------------------------------------------------------------
-- Estudiante menor con tutor pendiente (RN-38)
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"55555555-5555-5555-5555-555555555555","role":"authenticated"}', true);

SELECT throws_ok($$ INSERT INTO public.becas_guardadas (perfil_id, beca_id) VALUES ('55555555-5555-5555-5555-555555555555', 'bbbbbbbb-0000-0000-0000-000000000001') $$, '42501', NULL,
  'menor sin validacion del tutor no puede guardar becas (RN-38)');

SELECT throws_ok($$ INSERT INTO public.preferencias_notificacion (perfil_id) VALUES ('55555555-5555-5555-5555-555555555555') $$, '42501', NULL,
  'menor sin validacion del tutor no activa avisos (RN-38)');

-- ----------------------------------------------------------------------------
-- Institución aprobada I
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"33333333-3333-3333-3333-333333333333","role":"authenticated"}', true);

SELECT lives_ok($$ INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000001', 'Nueva beca de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/nueva', 'borrador') $$,
  'institucion aprobada publica sus oportunidades (RN-09)');

SELECT throws_ok($$ INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000002', 'Beca ajena de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/ajena', 'activa') $$, '42501', NULL,
  'institucion no publica a nombre de otra (RN-11)');

SELECT throws_ok($$ UPDATE public.becas SET estado = 'retirada' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000001' $$, '42501', NULL,
  'institucion no puede retirar oportunidades (es accion del admin, RN-17)');

SELECT is((SELECT count(*) FROM public.reportes)::int, 0,
  'institucion no ve quien la reporto (RN-24)');

SELECT throws_ok($$ UPDATE public.instituciones SET nombre = 'Otro nombre' WHERE id = 'aaaaaaaa-0000-0000-0000-000000000001' $$, '42501', NULL,
  'institucion no puede cambiar su nombre despues de verificarse (RN-10)');

-- Cerrada y retirada son estados finales (RN-17)
SELECT is_empty($$ UPDATE public.becas SET estado = 'activa' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000004' RETURNING id $$,
  'institucion no reactiva una beca retirada por el admin (RN-17, RN-40)');

SELECT is_empty($$ UPDATE public.becas SET estado = 'activa' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000005' RETURNING id $$,
  'institucion no reabre una beca cerrada (RN-17)');

SELECT isnt_empty($$ UPDATE public.becas SET estado = 'activa' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000002' RETURNING id $$,
  'institucion publica su borrador (RN-17)');

SELECT throws_ok($$ INSERT INTO public.reportes (beca_id, reportado_por, motivo) VALUES ('bbbbbbbb-0000-0000-0000-000000000001', '33333333-3333-3333-3333-333333333333', 'Motivo de prueba') $$, '42501', NULL,
  'una institucion no puede reportar oportunidades (RN-40)');

-- Validaciones de contenido (RN-16, RNF-04, abuso de almacenamiento)
SELECT throws_ok($$INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000001', 'Beca de prueba nueva', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', '2000-01-01', 'https://example.com/nueva-2', 'activa')$$, '23514', NULL,
  'no se publica una oportunidad con fecha limite en el pasado (RN-16)');

SELECT throws_ok($$INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000001', 'Beca de prueba nueva', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'http://sitio-falso.example.com/pago', 'activa')$$, '23514', NULL,
  'el enlace oficial debe usar https (RNF-04)');

SELECT throws_ok($$INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000001', 'Beca de prueba nueva', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://', 'activa')$$, '23514', NULL,
  'el enlace oficial debe tener un dominio (RNF-04)');

SELECT throws_ok($$INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000001', 'Beca de prueba nueva', repeat('x', 10001), 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/nueva-2', 'activa')$$, '23514', NULL,
  'la descripcion no puede pasar de 10000 caracteres');

SELECT throws_ok($$INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000001', 'Beca de prueba nueva', '   ', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/nueva-2', 'activa')$$, '23514', NULL,
  'la descripcion no puede estar vacia (RN-14)');

SELECT throws_ok($$ UPDATE public.becas SET fecha_limite = '2000-01-01' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000001' $$, '23514', NULL,
  'no se mueve al pasado la fecha de una oportunidad activa (RN-16)');

SELECT throws_ok($$ UPDATE public.becas SET estado = 'borrador' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000001' $$, '23514', NULL,
  'una oportunidad activa no vuelve a borrador (RN-17)');

SELECT throws_ok($$ UPDATE public.becas SET estado = 'cerrada' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000001' $$, '23514', NULL,
  'cerrar una oportunidad exige motivo_cierre (RN-17)');

SELECT lives_ok($$ UPDATE public.becas SET titulo = 'Titulo editado de prueba' WHERE id = 'bbbbbbbb-0000-0000-0000-000000000001' $$,
  'la institucion edita su oportunidad activa');

SELECT ok((SELECT actualizado_en IS NOT NULL FROM public.becas WHERE id = 'bbbbbbbb-0000-0000-0000-000000000001'),
  'cada edicion registra actualizado_en (RN-19)');

SELECT throws_ok($$ UPDATE public.instituciones SET url_logo = 'https://otra-universidad.example.com/logo.png' WHERE id = 'aaaaaaaa-0000-0000-0000-000000000001' $$, '42501', NULL,
  'una institucion aprobada no cambia su logo (suplantacion, RN-10)');

-- ----------------------------------------------------------------------------
-- Institución pendiente P
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"44444444-4444-4444-4444-444444444444","role":"authenticated"}', true);

SELECT throws_ok($$ INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000002', 'Beca sin aprobacion', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/pendiente', 'activa') $$, '42501', NULL,
  'institucion pendiente no puede publicar (RN-09)');

SELECT throws_ok($$ UPDATE public.instituciones SET estado = 'aprobada' WHERE id = 'aaaaaaaa-0000-0000-0000-000000000002' $$, '42501', NULL,
  'institucion no puede aprobarse a si misma (RN-09)');

SELECT lives_ok($$ UPDATE public.instituciones SET url_logo = 'https://pendiente.example.com/logo.png' WHERE id = 'aaaaaaaa-0000-0000-0000-000000000002' $$,
  'una institucion pendiente puede cambiar su logo antes de la revision');

SELECT throws_ok($$ UPDATE public.instituciones SET url_logo = 'javascript:alert(1)' WHERE id = 'aaaaaaaa-0000-0000-0000-000000000002' $$, '23514', NULL,
  'el logo solo acepta enlaces https');

-- ----------------------------------------------------------------------------
-- Institución suspendida S (RN-12)
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"88888888-8888-8888-8888-888888888888","role":"authenticated"}', true);

SELECT is_empty($$ UPDATE public.instituciones SET descripcion = 'Seguimos operando' WHERE id = 'aaaaaaaa-0000-0000-0000-000000000003' RETURNING id $$,
  'una institucion suspendida no edita su informacion (RN-12)');

-- ----------------------------------------------------------------------------
-- Cuenta de institución nueva Q (RF-12)
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"66666666-6666-6666-6666-666666666666","role":"authenticated"}', true);

SELECT lives_ok($$ INSERT INTO public.instituciones (perfil_id, nombre, pais) VALUES ('66666666-6666-6666-6666-666666666666', 'Institucion Nueva de Prueba', 'Republica Dominicana') RETURNING id $$,
  'una cuenta de institucion registra su institucion y nace pendiente (RF-12, RN-09)');

-- ----------------------------------------------------------------------------
-- Cuenta R: intenta registrar una institución que ya existe (RN-10)
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"77777777-7777-7777-7777-777777777777","role":"authenticated"}', true);

SELECT throws_ok($$ INSERT INTO public.instituciones (perfil_id, nombre, pais) VALUES ('77777777-7777-7777-7777-777777777777', 'institucion aprobada de prueba', 'Republica Dominicana') $$, '23505', NULL,
  'no se registra una institucion con el nombre de otra vigente (RN-10)');

-- ----------------------------------------------------------------------------
-- Baja de la cuenta de la institución I (RN-08). Se ejecuta como postgres,
-- igual que el borrado de la cuenta en Supabase Auth.
-- ----------------------------------------------------------------------------
RESET ROLE;
DELETE FROM auth.users WHERE id = '33333333-3333-3333-3333-333333333333';

SELECT is((SELECT estado::text FROM public.instituciones WHERE id = 'aaaaaaaa-0000-0000-0000-000000000001'), 'dada_de_baja',
  'al borrar la cuenta, la institucion pasa a dada_de_baja (RN-08)');

SELECT is((SELECT count(*) FROM public.becas WHERE institucion_id = 'aaaaaaaa-0000-0000-0000-000000000001' AND estado IN ('borrador', 'activa'))::int, 0,
  'al borrar la cuenta, sus oportunidades quedan cerradas (RN-08)');

SELECT * FROM finish();
ROLLBACK;
