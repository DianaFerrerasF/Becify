-- ============================================================================
-- MIGRACIÓN 5: países, carreras y reglas de edad y tutor (#47)
-- Reglas: RN-14 (países y carreras de la oportunidad), RN-15 (secundaria con
-- "Todas las carreras"), RN-25 (minimización de datos), RN-38 (edad mínima y
-- tutor). Requerimiento: RF-18 (filtrar por país y por carrera o área). D-5.
--
-- Decisiones (responsable de BD):
-- 1. Países: catálogo con el código ISO 3166-1 alfa-2 y el nombre oficial en
--    español. El código evita variantes como "RD" o "República Dominicana".
-- 2. Carreras: catálogo de dos niveles basado en la clasificación CINE-F 2013
--    de la UNESCO (campos de educación). RF-18 filtra por "carrera o área":
--      - areas_estudio: los 10 campos amplios (ej. 06 TIC, 09 Salud).
--      - carreras: los 26 campos específicos (ej. 061, 091). El código admite
--        4 dígitos para agregar más adelante los campos detallados (ej. 0912
--        Medicina) sin cambiar el esquema.
-- 3. becas.pais y becas.area_estudio se eliminan: una sola fuente de verdad
--    (beca_paises y beca_carreras). La base en la nube no tiene datos.
-- 4. Una oportunidad publicada (activa) debe tener al menos un país y, si no es
--    para "Todas las carreras", al menos una carrera. Se valida al publicar,
--    así que la app crea la oportunidad en borrador, agrega países y carreras,
--    y después la publica.
-- 5. RN-38: tutor_resolucion sin valor por defecto. Un adulto no guarda ningún
--    dato de tutor (RN-25); un menor siempre tiene resolución. 'menor_13' queda
--    bloqueado con un CHECK (PostgreSQL no permite quitar valores de un enum).
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Edad y tutor (RN-38, RN-25)
-- ----------------------------------------------------------------------------
UPDATE public.perfiles SET tutor_resolucion = NULL
 WHERE tramo_edad <> 'entre_13_y_17';

ALTER TABLE public.perfiles ALTER COLUMN tutor_resolucion DROP DEFAULT;

ALTER TABLE public.perfiles
  ADD CONSTRAINT chk_sin_menores_de_13 CHECK (tramo_edad <> 'menor_13'),
  ADD CONSTRAINT chk_menor_con_resolucion CHECK (
    tramo_edad <> 'entre_13_y_17' OR tutor_resolucion IS NOT NULL
  ),
  ADD CONSTRAINT chk_adulto_sin_datos_de_tutor CHECK (
    tramo_edad <> '18_o_mas' OR (
      tutor_nombre IS NULL AND tutor_correo IS NULL AND tutor_resolucion IS NULL
      AND tutor_aviso_enviado_en IS NULL AND tutor_resuelto_en IS NULL
    )
  );

-- ----------------------------------------------------------------------------
-- 2. Catálogos (datos de referencia, se cargan aquí y no en el seed)
-- ----------------------------------------------------------------------------
CREATE TABLE public.paises (
  codigo CHAR(2) PRIMARY KEY CHECK (codigo ~ '^[A-Z]{2}$'),
  nombre VARCHAR(100) NOT NULL UNIQUE
);
COMMENT ON TABLE public.paises IS 'Catálogo de países ISO 3166-1 alfa-2 con nombre en español (RN-14).';

CREATE TABLE public.areas_estudio (
  codigo CHAR(2) PRIMARY KEY CHECK (codigo ~ '^[0-9]{2}$'),
  nombre VARCHAR(120) NOT NULL UNIQUE
);
COMMENT ON TABLE public.areas_estudio IS 'Campos amplios de la CINE-F 2013 (UNESCO). Filtro por área (RF-18).';

CREATE TABLE public.carreras (
  codigo VARCHAR(4) PRIMARY KEY CHECK (codigo ~ '^[0-9]{3,4}$'),
  area_codigo CHAR(2) NOT NULL REFERENCES public.areas_estudio(codigo),
  nombre VARCHAR(120) NOT NULL UNIQUE,
  CONSTRAINT chk_carrera_en_su_area CHECK (left(codigo, 2) = area_codigo)
);
COMMENT ON TABLE public.carreras IS 'Campos específicos de la CINE-F 2013; admite campos detallados de 4 dígitos (RN-14, RF-18).';
CREATE INDEX idx_carreras_area ON public.carreras(area_codigo);

INSERT INTO public.areas_estudio (codigo, nombre) VALUES
  ('01', 'Educación'),
  ('02', 'Artes y humanidades'),
  ('03', 'Ciencias sociales, periodismo e información'),
  ('04', 'Administración de empresas y derecho'),
  ('05', 'Ciencias naturales, matemáticas y estadística'),
  ('06', 'Tecnologías de la información y la comunicación (TIC)'),
  ('07', 'Ingeniería, industria y construcción'),
  ('08', 'Agricultura, silvicultura, pesca y veterinaria'),
  ('09', 'Salud y bienestar'),
  ('10', 'Servicios');

INSERT INTO public.carreras (codigo, area_codigo, nombre) VALUES
  ('011', '01', 'Educación y pedagogía'),
  ('021', '02', 'Artes'),
  ('022', '02', 'Humanidades (excepto idiomas)'),
  ('023', '02', 'Idiomas'),
  ('031', '03', 'Ciencias sociales y del comportamiento'),
  ('032', '03', 'Periodismo e información'),
  ('041', '04', 'Administración y negocios'),
  ('042', '04', 'Derecho'),
  ('051', '05', 'Ciencias biológicas y afines'),
  ('052', '05', 'Medio ambiente'),
  ('053', '05', 'Ciencias físicas'),
  ('054', '05', 'Matemáticas y estadística'),
  ('061', '06', 'Informática y TIC'),
  ('071', '07', 'Ingeniería y profesiones afines'),
  ('072', '07', 'Industria y producción'),
  ('073', '07', 'Arquitectura y construcción'),
  ('081', '08', 'Agricultura'),
  ('082', '08', 'Silvicultura'),
  ('083', '08', 'Pesca'),
  ('084', '08', 'Veterinaria'),
  ('091', '09', 'Salud'),
  ('092', '09', 'Bienestar y trabajo social'),
  ('101', '10', 'Servicios personales y turismo'),
  ('102', '10', 'Higiene y salud ocupacional'),
  ('103', '10', 'Servicios de seguridad'),
  ('104', '10', 'Servicios de transporte');

INSERT INTO public.paises (codigo, nombre) VALUES
  ('AD', 'Andorra'),
  ('AE', 'Emiratos Árabes Unidos'),
  ('AF', 'Afganistán'),
  ('AG', 'Antigua y Barbuda'),
  ('AI', 'Anguila'),
  ('AL', 'Albania'),
  ('AM', 'Armenia'),
  ('AO', 'Angola'),
  ('AQ', 'Antártida'),
  ('AR', 'Argentina'),
  ('AS', 'Samoa Estadounidense'),
  ('AT', 'Austria'),
  ('AU', 'Australia'),
  ('AW', 'Aruba'),
  ('AX', 'Islas Äland'),
  ('AZ', 'Azerbaiyán'),
  ('BA', 'Bosnia y Herzegovina'),
  ('BB', 'Barbados'),
  ('BD', 'Bangladés'),
  ('BE', 'Bélgica'),
  ('BF', 'Burquina Faso'),
  ('BG', 'Bulgaria'),
  ('BH', 'Baréin'),
  ('BI', 'Burundi'),
  ('BJ', 'Benín'),
  ('BL', 'San Bartolomé'),
  ('BM', 'Islas Bermudas'),
  ('BN', 'Brunei Darussalam'),
  ('BO', 'Bolivia, Estado plurinacional de'),
  ('BQ', 'Islas BES (Caribe Neerlandés)'),
  ('BR', 'Brasil'),
  ('BS', 'Bahamas'),
  ('BT', 'Bután'),
  ('BV', 'Isla Bouvet'),
  ('BW', 'Botsuana'),
  ('BY', 'Bielorrusia'),
  ('BZ', 'Belice'),
  ('CA', 'Canadá'),
  ('CC', 'Islas Cocos (Keeling)'),
  ('CD', 'Congo, República Democrática del'),
  ('CF', 'República Centroafricana'),
  ('CG', 'Congo'),
  ('CH', 'Suiza'),
  ('CI', 'Costa de Marfil'),
  ('CK', 'Islas Cook'),
  ('CL', 'Chile'),
  ('CM', 'Camerún'),
  ('CN', 'China'),
  ('CO', 'Colombia'),
  ('CR', 'Costa Rica'),
  ('CU', 'Cuba'),
  ('CV', 'Cabo Verde'),
  ('CW', 'Curazao'),
  ('CX', 'Isla de Navidad'),
  ('CY', 'Chipre'),
  ('CZ', 'Chequia'),
  ('DE', 'Alemania'),
  ('DJ', 'Yibuti'),
  ('DK', 'Dinamarca'),
  ('DM', 'Dominica'),
  ('DO', 'República Dominicana'),
  ('DZ', 'Algeria'),
  ('EC', 'Ecuador'),
  ('EE', 'Estonia'),
  ('EG', 'Egipto'),
  ('EH', 'Sahara Occidental'),
  ('ER', 'Eritrea'),
  ('ES', 'España'),
  ('ET', 'Etiopía'),
  ('FI', 'Finlandia'),
  ('FJ', 'Fiyi'),
  ('FK', 'Islas Falkland (Malvinas)'),
  ('FM', 'Micronesia, Estados Federados de'),
  ('FO', 'Islas Feroe'),
  ('FR', 'Francia'),
  ('GA', 'Gabón'),
  ('GB', 'Reino Unido'),
  ('GD', 'Granada'),
  ('GE', 'Georgia'),
  ('GF', 'Guayana Francesa'),
  ('GG', 'Guernsey'),
  ('GH', 'Ghana'),
  ('GI', 'Gibraltar'),
  ('GL', 'Groenlandia'),
  ('GM', 'Gambia'),
  ('GN', 'Guinea'),
  ('GP', 'Guadalupe'),
  ('GQ', 'Guinea Ecuatorial'),
  ('GR', 'Grecia'),
  ('GS', 'Islas Georgias del Sur y Sándwich del Sur'),
  ('GT', 'Guatemala'),
  ('GU', 'Guam'),
  ('GW', 'Guinea-Bisáu'),
  ('GY', 'Guyana'),
  ('HK', 'Hong Kong'),
  ('HM', 'Isla Heard e Islas McDonald'),
  ('HN', 'Honduras'),
  ('HR', 'Croacia'),
  ('HT', 'Haití'),
  ('HU', 'Hungría'),
  ('ID', 'Indonesia'),
  ('IE', 'Irlanda'),
  ('IL', 'Israel'),
  ('IM', 'Isla de Man'),
  ('IN', 'India'),
  ('IO', 'Territorio Británico del Océano Índico'),
  ('IQ', 'Irak'),
  ('IR', 'Irán, República islámica de'),
  ('IS', 'Islandia'),
  ('IT', 'Italia'),
  ('JE', 'Jersey'),
  ('JM', 'Jamaica'),
  ('JO', 'Jordania'),
  ('JP', 'Japón'),
  ('KE', 'Kenia'),
  ('KG', 'Kirguistán'),
  ('KH', 'Camboya'),
  ('KI', 'Kiribati'),
  ('KM', 'Comores, Islas'),
  ('KN', 'San Cristóbal y Nieves'),
  ('KP', 'Corea, República Democrática Popular de'),
  ('KR', 'Corea, República de'),
  ('KW', 'Kuwait'),
  ('KY', 'Islas Caimán'),
  ('KZ', 'Kazajistán'),
  ('LA', 'República Democrática Popular de Lao'),
  ('LB', 'Líbano'),
  ('LC', 'Santa Lucía'),
  ('LI', 'Liechtenstein'),
  ('LK', 'Sri Lanka'),
  ('LR', 'Liberia'),
  ('LS', 'Lesoto'),
  ('LT', 'Lituania'),
  ('LU', 'Luxemburgo'),
  ('LV', 'Letonia'),
  ('LY', 'Libia'),
  ('MA', 'Marruecos'),
  ('MC', 'Mónaco'),
  ('MD', 'Moldavia, República de'),
  ('ME', 'Montenegro'),
  ('MF', 'San Martín (zona francesa)'),
  ('MG', 'Madagascar'),
  ('MH', 'Islas Marshall'),
  ('MK', 'Macedonia del Norte'),
  ('ML', 'Malí'),
  ('MM', 'Birmania'),
  ('MN', 'Mongolia'),
  ('MO', 'Macao'),
  ('MP', 'Islas Marianas del Norte'),
  ('MQ', 'Martinica'),
  ('MR', 'Mauritania'),
  ('MS', 'Montserrat'),
  ('MT', 'Malta'),
  ('MU', 'Mauricio'),
  ('MV', 'Islas Maldivas'),
  ('MW', 'Malaui'),
  ('MX', 'México'),
  ('MY', 'Malasia'),
  ('MZ', 'Mozambique'),
  ('NA', 'Namibia'),
  ('NC', 'Nueva Caledonia'),
  ('NE', 'Niger'),
  ('NF', 'Isla Norfolk'),
  ('NG', 'Nigeria'),
  ('NI', 'Nicaragua'),
  ('NL', 'Países Bajos'),
  ('NO', 'Noruega'),
  ('NP', 'Nepal'),
  ('NR', 'Nauru'),
  ('NU', 'Niue'),
  ('NZ', 'Nueva Zelanda'),
  ('OM', 'Omán'),
  ('PA', 'Panamá'),
  ('PE', 'Perú'),
  ('PF', 'Polinesia Francesa'),
  ('PG', 'Papúa Nueva Guinea'),
  ('PH', 'Filipinas'),
  ('PK', 'Pakistán'),
  ('PL', 'Polonia'),
  ('PM', 'San Pedro y Miquelon'),
  ('PN', 'Pitcairn'),
  ('PR', 'Puerto Rico'),
  ('PS', 'Palestina, Estado de'),
  ('PT', 'Portugal'),
  ('PW', 'Palaos'),
  ('PY', 'Paraguay'),
  ('QA', 'Catar'),
  ('RE', 'Reunión'),
  ('RO', 'Rumanía'),
  ('RS', 'Serbia'),
  ('RU', 'Federación Rusa'),
  ('RW', 'Ruanda'),
  ('SA', 'Arabia Saudí'),
  ('SB', 'Islas Salomón'),
  ('SC', 'Seychelles'),
  ('SD', 'Sudán'),
  ('SE', 'Suecia'),
  ('SG', 'Singapur'),
  ('SH', 'Santa Elena, Ascensión y Tristán de Acuña'),
  ('SI', 'Eslovenia'),
  ('SJ', 'Svalbard y Jan Mayen'),
  ('SK', 'Eslovaquia'),
  ('SL', 'Sierra Leona'),
  ('SM', 'San Marino'),
  ('SN', 'Senegal'),
  ('SO', 'Somalia'),
  ('SR', 'Surinám'),
  ('SS', 'Sudán del Sur'),
  ('ST', 'Santo Tomé y Príncipe'),
  ('SV', 'El Salvador'),
  ('SX', 'Isla de San Martín (zona holandesa)'),
  ('SY', 'República árabe de Siria'),
  ('SZ', 'Esuatini'),
  ('TC', 'Islas Turcas y Caicos'),
  ('TD', 'Chad'),
  ('TF', 'Territorios Franceses del Sur'),
  ('TG', 'Togo'),
  ('TH', 'Tailandia'),
  ('TJ', 'Tayikistán'),
  ('TK', 'Tokelau'),
  ('TL', 'Timor Oriental'),
  ('TM', 'Turkmenistán'),
  ('TN', 'Tunez'),
  ('TO', 'Tonga'),
  ('TR', 'Turquía'),
  ('TT', 'Trinidad y Tobago'),
  ('TV', 'Tuvalu'),
  ('TW', 'Taiwán, Provincia de China'),
  ('TZ', 'Tanzania, República unida de'),
  ('UA', 'Ucrania'),
  ('UG', 'Uganda'),
  ('UM', 'Islas Ultramarinas Menores de Estados Unidos'),
  ('US', 'Estados Unidos'),
  ('UY', 'Uruguay'),
  ('UZ', 'Uzbekistán'),
  ('VA', 'Santa Sede (Ciudad Estado del Vaticano)'),
  ('VC', 'San Vicente y las Granadinas'),
  ('VE', 'Venezuela, República Bolivariana de'),
  ('VG', 'Islas Vírgenes, Británicas'),
  ('VI', 'Islas Vírgenes, de EEUU.'),
  ('VN', 'Vietnam'),
  ('VU', 'Vanuatu'),
  ('WF', 'Wallis y Futuna'),
  ('WS', 'Samoa'),
  ('YE', 'Yemen'),
  ('YT', 'Mayotte'),
  ('ZA', 'Sudáfrica'),
  ('ZM', 'Zambia'),
  ('ZW', 'Zimbabue');

-- ----------------------------------------------------------------------------
-- 3. La oportunidad pasa a tener varios países y carreras (RN-14)
-- Borrar las columnas elimina también sus CHECK, sus permisos por columna y
-- los índices que las usaban; el índice del feed se crea sin país.
-- ----------------------------------------------------------------------------
DROP INDEX IF EXISTS public.idx_becas_feed_filtros;
DROP INDEX IF EXISTS public.idx_becas_area_estudio;
ALTER TABLE public.becas DROP COLUMN pais, DROP COLUMN area_estudio;
CREATE INDEX idx_becas_feed_filtros
  ON public.becas(estado, nivel_academico, modalidad, tipo_oportunidad, fecha_limite);

CREATE TABLE public.beca_paises (
  beca_id UUID NOT NULL REFERENCES public.becas(id) ON DELETE CASCADE,
  pais_codigo CHAR(2) NOT NULL REFERENCES public.paises(codigo),
  PRIMARY KEY (beca_id, pais_codigo)
);
COMMENT ON TABLE public.beca_paises IS 'País o países donde se cursa la oportunidad; en modalidad virtual, el país sede (RN-14).';
CREATE INDEX idx_beca_paises_pais ON public.beca_paises(pais_codigo);

CREATE TABLE public.beca_carreras (
  beca_id UUID NOT NULL REFERENCES public.becas(id) ON DELETE CASCADE,
  carrera_codigo VARCHAR(4) NOT NULL REFERENCES public.carreras(codigo),
  PRIMARY KEY (beca_id, carrera_codigo)
);
COMMENT ON TABLE public.beca_carreras IS 'Carreras cubiertas por la oportunidad; vacía si todas_las_carreras (RN-14, RN-15).';
CREATE INDEX idx_beca_carreras_carrera ON public.beca_carreras(carrera_codigo);

-- ----------------------------------------------------------------------------
-- 4. RLS y permisos
-- Catálogos: lectura pública; nadie los modifica desde la API (se cambian con
-- migraciones). beca_paises y beca_carreras: se ven si se ve la oportunidad;
-- solo la institución dueña y aprobada las cambia, mientras la oportunidad
-- esté en borrador o activa (RN-11, RN-17). No hay UPDATE: se borra y se
-- inserta.
-- ----------------------------------------------------------------------------
ALTER TABLE public.paises        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.areas_estudio ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.carreras      ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.beca_paises   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.beca_carreras ENABLE ROW LEVEL SECURITY;

REVOKE ALL ON public.paises, public.areas_estudio, public.carreras,
              public.beca_paises, public.beca_carreras
  FROM anon, authenticated;

GRANT SELECT ON public.paises, public.areas_estudio, public.carreras TO anon, authenticated;
GRANT SELECT ON public.beca_paises, public.beca_carreras TO anon, authenticated;
GRANT INSERT, DELETE ON public.beca_paises, public.beca_carreras TO authenticated;

CREATE POLICY paises_select ON public.paises
  FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY areas_estudio_select ON public.areas_estudio
  FOR SELECT TO anon, authenticated USING (true);
CREATE POLICY carreras_select ON public.carreras
  FOR SELECT TO anon, authenticated USING (true);

-- La subconsulta sobre becas pasa por las políticas de becas: cada quien ve
-- los países y carreras de las oportunidades que puede ver.
CREATE POLICY beca_paises_select ON public.beca_paises
  FOR SELECT TO anon, authenticated
  USING (beca_id IN (SELECT b.id FROM public.becas b));

CREATE POLICY beca_carreras_select ON public.beca_carreras
  FOR SELECT TO anon, authenticated
  USING (beca_id IN (SELECT b.id FROM public.becas b));

CREATE POLICY beca_paises_insert ON public.beca_paises
  FOR INSERT TO authenticated
  WITH CHECK (beca_id IN (
    SELECT b.id FROM public.becas b
    WHERE b.estado IN ('borrador', 'activa')
      AND b.institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  ));

CREATE POLICY beca_paises_delete ON public.beca_paises
  FOR DELETE TO authenticated
  USING (beca_id IN (
    SELECT b.id FROM public.becas b
    WHERE b.estado IN ('borrador', 'activa')
      AND b.institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  ));

CREATE POLICY beca_carreras_insert ON public.beca_carreras
  FOR INSERT TO authenticated
  WITH CHECK (beca_id IN (
    SELECT b.id FROM public.becas b
    WHERE b.estado IN ('borrador', 'activa')
      AND b.institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  ));

CREATE POLICY beca_carreras_delete ON public.beca_carreras
  FOR DELETE TO authenticated
  USING (beca_id IN (
    SELECT b.id FROM public.becas b
    WHERE b.estado IN ('borrador', 'activa')
      AND b.institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  ));

-- ----------------------------------------------------------------------------
-- 5. Reglas de publicación (RN-14, RN-15)
-- Se agrega al trigger de becas: al publicar (o al quitar "Todas las carreras"
-- de una oportunidad activa) debe haber al menos un país y, si no es para
-- todas las carreras, al menos una carrera. El resto de la función no cambia.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION privado.validar_beca()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = ''
AS $$
DECLARE
  hoy DATE := (now() AT TIME ZONE 'America/Santo_Domingo')::date;
  publica BOOLEAN;
BEGIN
  -- RN-19: toda edición deja la fecha de la última modificación.
  IF TG_OP = 'UPDATE' THEN
    NEW.actualizado_en := now();
  END IF;

  IF current_user NOT IN ('anon', 'authenticated') THEN
    RETURN NEW;
  END IF;

  -- RN-17: borrador -> activa -> cerrada. Pasar a 'retirada' lo decide RLS
  -- (solo el admin), por eso aquí no se evalúa.
  IF TG_OP = 'UPDATE'
     AND NEW.estado IS DISTINCT FROM OLD.estado
     AND NEW.estado <> 'retirada'
     AND (OLD.estado, NEW.estado) NOT IN (
       ('borrador'::public.estado_beca_enum, 'activa'::public.estado_beca_enum),
       ('borrador'::public.estado_beca_enum, 'cerrada'::public.estado_beca_enum),
       ('activa'::public.estado_beca_enum,   'cerrada'::public.estado_beca_enum)
     ) THEN
    RAISE EXCEPTION 'Transición de estado no permitida: % -> % (RN-17)', OLD.estado, NEW.estado
      USING ERRCODE = 'check_violation';
  END IF;

  -- RN-16: no se publica, ni se deja publicada, una oportunidad con la fecha
  -- límite en el pasado.
  IF NEW.estado = 'activa'
     AND NEW.fecha_limite < hoy
     AND (TG_OP = 'INSERT'
          OR OLD.estado <> 'activa'
          OR NEW.fecha_limite IS DISTINCT FROM OLD.fecha_limite) THEN
    RAISE EXCEPTION 'La fecha límite no puede estar en el pasado (RN-16)'
      USING ERRCODE = 'check_violation';
  END IF;

  -- RN-14: al publicar, al menos un país y, salvo "Todas las carreras", al
  -- menos una carrera.
  publica := NEW.estado = 'activa' AND (TG_OP = 'INSERT' OR OLD.estado <> 'activa');

  IF publica AND NOT EXISTS (
       SELECT 1 FROM public.beca_paises p WHERE p.beca_id = NEW.id) THEN
    RAISE EXCEPTION 'Una oportunidad publicada necesita al menos un país (RN-14)'
      USING ERRCODE = 'check_violation';
  END IF;

  IF NEW.estado = 'activa' AND NOT NEW.todas_las_carreras
     AND (publica OR OLD.todas_las_carreras)
     AND NOT EXISTS (SELECT 1 FROM public.beca_carreras c WHERE c.beca_id = NEW.id) THEN
    RAISE EXCEPTION 'Una oportunidad publicada necesita al menos una carrera o "Todas las carreras" (RN-14)'
      USING ERRCODE = 'check_violation';
  END IF;

  -- RN-15: con "Todas las carreras" no se listan carreras específicas.
  IF NEW.todas_las_carreras
     AND (TG_OP = 'INSERT' OR NOT OLD.todas_las_carreras)
     AND EXISTS (SELECT 1 FROM public.beca_carreras c WHERE c.beca_id = NEW.id) THEN
    RAISE EXCEPTION 'Quita las carreras específicas antes de marcar "Todas las carreras" (RN-15)'
      USING ERRCODE = 'check_violation';
  END IF;

  RETURN NEW;
END;
$$;

-- Países y carreras de una oportunidad: no se agregan carreras si es para
-- todas las carreras, y una oportunidad activa no se queda sin país ni sin
-- carreras (RN-14, RN-15).
CREATE OR REPLACE FUNCTION privado.validar_paises_carreras()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = ''
AS $$
DECLARE
  b public.becas%ROWTYPE;
  beca UUID := CASE WHEN TG_OP = 'DELETE' THEN OLD.beca_id ELSE NEW.beca_id END;
BEGIN
  IF current_user NOT IN ('anon', 'authenticated') THEN
    RETURN NULL;
  END IF;

  SELECT * INTO b FROM public.becas WHERE id = beca;
  IF NOT FOUND THEN
    RETURN NULL;
  END IF;

  IF TG_OP = 'INSERT' AND TG_TABLE_NAME = 'beca_carreras' AND b.todas_las_carreras THEN
    RAISE EXCEPTION 'La oportunidad es para "Todas las carreras"; no lleva carreras específicas (RN-15)'
      USING ERRCODE = 'check_violation';
  END IF;

  IF TG_OP = 'DELETE' AND b.estado = 'activa' THEN
    IF TG_TABLE_NAME = 'beca_paises'
       AND NOT EXISTS (SELECT 1 FROM public.beca_paises p WHERE p.beca_id = beca) THEN
      RAISE EXCEPTION 'Una oportunidad activa necesita al menos un país (RN-14)'
        USING ERRCODE = 'check_violation';
    END IF;
    IF TG_TABLE_NAME = 'beca_carreras' AND NOT b.todas_las_carreras
       AND NOT EXISTS (SELECT 1 FROM public.beca_carreras c WHERE c.beca_id = beca) THEN
      RAISE EXCEPTION 'Una oportunidad activa necesita al menos una carrera (RN-14)'
        USING ERRCODE = 'check_violation';
    END IF;
  END IF;

  RETURN NULL;
END;
$$;

REVOKE ALL ON FUNCTION privado.validar_paises_carreras() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER trg_beca_paises_validar
  AFTER INSERT OR DELETE ON public.beca_paises
  FOR EACH ROW EXECUTE FUNCTION privado.validar_paises_carreras();

CREATE TRIGGER trg_beca_carreras_validar
  AFTER INSERT OR DELETE ON public.beca_carreras
  FOR EACH ROW EXECUTE FUNCTION privado.validar_paises_carreras();
