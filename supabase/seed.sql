-- ============================================================================
-- DATOS DE PRUEBA SOLO PARA EL ENTORNO LOCAL (supabase db reset)
-- Origen: database/02_pruebas_y_semillas.sql (secciones 1 a 8).
-- Los correos usan dominios de ejemplo (example.com, RFC 2606) para no usar
-- direcciones que podrían ser reales. Este archivo NO se aplica a becify-dev.
-- ============================================================================

-- 1. IDENTIDADES AUTH
INSERT INTO auth.users (id, email) VALUES
('a0000000-0000-0000-0000-000000000001', 'admin@example.com'),
('a0000000-0000-0000-0000-000000000002', 'becas@intec.example.com'),
('a0000000-0000-0000-0000-000000000003', 'carlos@example.com'),
('a0000000-0000-0000-0000-000000000004', 'menor@example.com');

-- 2. PERFILES (RN-01, RN-07, RN-38)
INSERT INTO perfiles (id, correo, nombre_completo, rol, tramo_edad, version_terminos, consentimiento_datos_en) VALUES
('a0000000-0000-0000-0000-000000000001', 'admin@example.com', 'Deurys Batista (Admin)', 'admin', '18_o_mas', '1.0', NOW()),
('a0000000-0000-0000-0000-000000000002', 'becas@intec.example.com', 'Instituto Tecnologico de Santo Domingo', 'institucion', '18_o_mas', '1.0', NOW()),
('a0000000-0000-0000-0000-000000000003', 'carlos@example.com', 'Carlos Santana Mendez', 'estudiante', '18_o_mas', '1.0', NOW());

-- RN-38: Estudiante menor (13-17) con datos de tutor obligatorios
INSERT INTO perfiles (id, correo, nombre_completo, rol, tramo_edad, tutor_nombre, tutor_correo, tutor_resolucion, version_terminos, consentimiento_datos_en) VALUES
('a0000000-0000-0000-0000-000000000004', 'menor@example.com', 'Ana Garcia Lopez', 'estudiante', 'entre_13_y_17', 'Maria Lopez', 'tutor@example.com', 'pendiente', '1.0', NOW());

-- 3. INSTITUCION en estado pendiente (RN-09) con id independiente y perfil_id vinculado
INSERT INTO instituciones (id, perfil_id, nombre, pais, sitio_web, url_logo, descripcion, estado) VALUES
('c0000000-0000-0000-0000-000000000001', 'a0000000-0000-0000-0000-000000000002', 'INTEC - Instituto Tecnologico de Santo Domingo', 'Republica Dominicana', 'https://www.intec.edu.do', 'https://www.intec.edu.do/images/logo.png', 'Universidad lider en ingenieria en RD.', 'pendiente');

-- 4. APROBAR institucion (RN-09, RN-36)
UPDATE instituciones SET
    estado = 'aprobada',
    verificada_en = NOW(),
    verificado_por = 'a0000000-0000-0000-0000-000000000001',
    asignado_a = 'a0000000-0000-0000-0000-000000000001',
    motivo_resolucion = 'Dominio oficial intec.edu.do verificado y sitio web activo'
WHERE id = 'c0000000-0000-0000-0000-000000000001';

-- 5. PREFERENCIAS (RN-30)
INSERT INTO preferencias_notificacion (perfil_id, notificar_7_dias, notificar_24_horas, notificar_cambios_beca) VALUES
('a0000000-0000-0000-0000-000000000003', TRUE, TRUE, TRUE);

-- 6. BECAS con tipo_oportunidad y todas_las_carreras (RN-14, RN-15, RN-16)
-- Fechas relativas a hoy: con fechas fijas, las becas de ejemplo desaparecen
-- del feed local al vencer (RN-16).
INSERT INTO becas (id, institucion_id, titulo, descripcion, nivel_academico, todas_las_carreras, modalidad, tipo_oportunidad, fecha_limite, enlace_oficial, estado) VALUES
('b0000000-0000-0000-0000-000000000001', 'c0000000-0000-0000-0000-000000000001', 'Programa PIES - Beca de Excelencia Academica', 'Beca total para bachilleres sobresalientes.', 'grado', FALSE, 'presencial', 'beca_completa', CURRENT_DATE + 7, 'https://www.intec.edu.do/admisiones/becas-pies', 'activa'),
('b0000000-0000-0000-0000-000000000002', 'c0000000-0000-0000-0000-000000000001', 'Intercambio Academico INTEC-MIT', 'Intercambio de un semestre para posgrado.', 'posgrado', FALSE, 'presencial', 'intercambio', CURRENT_DATE + 22, 'https://www.intec.edu.do/posgrado/intercambios', 'activa'),
('b0000000-0000-0000-0000-000000000003', 'c0000000-0000-0000-0000-000000000001', 'Beca de Secundaria - Programa Futuro', 'Beca parcial para secundaria.', 'secundaria', TRUE, 'presencial', 'beca_parcial', CURRENT_DATE + 38, 'https://www.intec.edu.do/secundaria/futuro', 'activa');

-- 6b. PAISES Y CARRERAS de cada beca (RN-14). La de secundaria es para
-- "Todas las carreras" (RN-15), así que no lleva carreras específicas.
INSERT INTO beca_paises (beca_id, pais_codigo) VALUES
('b0000000-0000-0000-0000-000000000001', 'DO'),
('b0000000-0000-0000-0000-000000000002', 'US'),
('b0000000-0000-0000-0000-000000000003', 'DO');

INSERT INTO beca_carreras (beca_id, carrera_codigo) VALUES
('b0000000-0000-0000-0000-000000000001', '071'),
('b0000000-0000-0000-0000-000000000001', '061'),
('b0000000-0000-0000-0000-000000000002', '061');

-- 7. BECA GUARDADA con marca "Ya aplique" (RN-21, RN-22)
INSERT INTO becas_guardadas (perfil_id, beca_id, ya_aplique, aplicada_en) VALUES
('a0000000-0000-0000-0000-000000000003', 'b0000000-0000-0000-0000-000000000001', TRUE, NOW());

-- 8. REPORTE de estudiante (RN-40)
INSERT INTO reportes (beca_id, reportado_por, motivo) VALUES
('b0000000-0000-0000-0000-000000000002', 'a0000000-0000-0000-0000-000000000003', 'El enlace redirige a un sitio diferente al de INTEC');
