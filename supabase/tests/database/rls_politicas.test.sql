-- ============================================================================
-- Pruebas de RLS y permisos (#37, RNF-03). Se ejecutan con: supabase test db
-- Cada prueba corre dentro de una transacción que se deshace al final (ROLLBACK),
-- así que no deja datos en la base local.
-- ============================================================================
BEGIN;
CREATE EXTENSION IF NOT EXISTS pgtap WITH SCHEMA extensions;
SELECT plan(22);

-- ----------------------------------------------------------------------------
-- Datos de prueba (se insertan como postgres, que no pasa por RLS)
-- A y B: estudiantes adultos. M: estudiante menor con tutor pendiente.
-- I: institución aprobada. P: institución pendiente. Q: cuenta de institución sin registrar.
-- ----------------------------------------------------------------------------
INSERT INTO auth.users (id, email) VALUES
  ('11111111-1111-1111-1111-111111111111', 'est.a@example.com'),
  ('22222222-2222-2222-2222-222222222222', 'est.b@example.com'),
  ('33333333-3333-3333-3333-333333333333', 'inst.aprobada@example.com'),
  ('44444444-4444-4444-4444-444444444444', 'inst.pendiente@example.com'),
  ('55555555-5555-5555-5555-555555555555', 'menor.prueba@example.com'),
  ('66666666-6666-6666-6666-666666666666', 'inst.nueva@example.com');

INSERT INTO public.perfiles (id, correo, nombre_completo, rol, tramo_edad, tutor_nombre, tutor_correo, tutor_resolucion) VALUES
  ('11111111-1111-1111-1111-111111111111', 'est.a@example.com', 'Estudiante A', 'estudiante', '18_o_mas', NULL, NULL, NULL),
  ('22222222-2222-2222-2222-222222222222', 'est.b@example.com', 'Estudiante B', 'estudiante', '18_o_mas', NULL, NULL, NULL),
  ('33333333-3333-3333-3333-333333333333', 'inst.aprobada@example.com', 'Institucion Aprobada', 'institucion', '18_o_mas', NULL, NULL, NULL),
  ('44444444-4444-4444-4444-444444444444', 'inst.pendiente@example.com', 'Institucion Pendiente', 'institucion', '18_o_mas', NULL, NULL, NULL),
  ('55555555-5555-5555-5555-555555555555', 'menor.prueba@example.com', 'Menor Pendiente', 'estudiante', 'entre_13_y_17', 'Tutor Ejemplo', 'tutor.prueba@example.com', 'pendiente'),
  ('66666666-6666-6666-6666-666666666666', 'inst.nueva@example.com', 'Institucion Nueva', 'institucion', '18_o_mas', NULL, NULL, NULL);

INSERT INTO public.instituciones (id, perfil_id, nombre, pais, estado) VALUES
  ('aaaaaaaa-0000-0000-0000-000000000001', '33333333-3333-3333-3333-333333333333', 'Institucion Aprobada de Prueba', 'Republica Dominicana', 'aprobada'),
  ('aaaaaaaa-0000-0000-0000-000000000002', '44444444-4444-4444-4444-444444444444', 'Institucion Pendiente de Prueba', 'Republica Dominicana', 'pendiente');

INSERT INTO public.becas (id, institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES
  ('bbbbbbbb-0000-0000-0000-000000000001', 'aaaaaaaa-0000-0000-0000-000000000001', 'Beca activa de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-1', 'activa'),
  ('bbbbbbbb-0000-0000-0000-000000000002', 'aaaaaaaa-0000-0000-0000-000000000001', 'Beca borrador de prueba', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-2', 'borrador'),
  ('bbbbbbbb-0000-0000-0000-000000000003', 'aaaaaaaa-0000-0000-0000-000000000002', 'Beca de institucion pendiente', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/beca-3', 'activa');

INSERT INTO public.becas_guardadas (perfil_id, beca_id) VALUES
  ('11111111-1111-1111-1111-111111111111', 'bbbbbbbb-0000-0000-0000-000000000001');

INSERT INTO public.reportes (beca_id, reportado_por, motivo) VALUES
  ('bbbbbbbb-0000-0000-0000-000000000001', '11111111-1111-1111-1111-111111111111', 'Motivo de prueba del reporte');

-- ----------------------------------------------------------------------------
-- Visitante sin sesión (anon)
-- ----------------------------------------------------------------------------
SET LOCAL ROLE anon;

SELECT is(
  (SELECT count(*) FROM public.becas WHERE id IN ('bbbbbbbb-0000-0000-0000-000000000001', 'bbbbbbbb-0000-0000-0000-000000000002', 'bbbbbbbb-0000-0000-0000-000000000003'))::int,
  1, 'anon: solo ve becas activas de instituciones aprobadas (RN-02, RN-09)');

SELECT throws_ok($$ SELECT id FROM public.perfiles $$, '42501', NULL,
  'anon: no puede leer perfiles (RNF-03)');

SELECT throws_ok($$ SELECT perfil_id FROM public.instituciones $$, '42501', NULL,
  'anon: no ve las columnas internas de instituciones');

-- ----------------------------------------------------------------------------
-- Estudiante A
-- ----------------------------------------------------------------------------
SET LOCAL ROLE authenticated;
SELECT set_config('request.jwt.claims', '{"sub":"11111111-1111-1111-1111-111111111111","role":"authenticated"}', true);

SELECT is((SELECT count(*) FROM public.becas_guardadas)::int, 1,
  'A ve su beca guardada (RN-23)');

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

-- ----------------------------------------------------------------------------
-- Estudiante menor con tutor pendiente (RN-38)
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"55555555-5555-5555-5555-555555555555","role":"authenticated"}', true);

SELECT throws_ok($$ INSERT INTO public.becas_guardadas (perfil_id, beca_id) VALUES ('55555555-5555-5555-5555-555555555555', 'bbbbbbbb-0000-0000-0000-000000000001') $$, '42501', NULL,
  'menor sin validacion del tutor no puede guardar becas (RN-38)');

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

-- ----------------------------------------------------------------------------
-- Institución pendiente P
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"44444444-4444-4444-4444-444444444444","role":"authenticated"}', true);

SELECT throws_ok($$ INSERT INTO public.becas (institucion_id, titulo, descripcion, nivel_academico, area_estudio, pais, fecha_limite, enlace_oficial, estado) VALUES ('aaaaaaaa-0000-0000-0000-000000000002', 'Beca sin aprobacion', 'Descripcion', 'grado', 'Ingenieria', 'Republica Dominicana', CURRENT_DATE + 30, 'https://example.com/pendiente', 'activa') $$, '42501', NULL,
  'institucion pendiente no puede publicar (RN-09)');

SELECT throws_ok($$ UPDATE public.instituciones SET estado = 'aprobada' WHERE id = 'aaaaaaaa-0000-0000-0000-000000000002' $$, '42501', NULL,
  'institucion no puede aprobarse a si misma (RN-09)');

-- ----------------------------------------------------------------------------
-- Cuenta de institución nueva Q (RF-12)
-- ----------------------------------------------------------------------------
SELECT set_config('request.jwt.claims', '{"sub":"66666666-6666-6666-6666-666666666666","role":"authenticated"}', true);

SELECT lives_ok($$ INSERT INTO public.instituciones (perfil_id, nombre, pais) VALUES ('66666666-6666-6666-6666-666666666666', 'Institucion Nueva de Prueba', 'Republica Dominicana') $$,
  'una cuenta de institucion registra su institucion y nace pendiente (RF-12, RN-09)');

RESET ROLE;
SELECT * FROM finish();
ROLLBACK;
