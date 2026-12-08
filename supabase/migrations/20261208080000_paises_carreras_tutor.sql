-- ============================================================================
-- MIGRACIÓN 5: países, carreras y reglas de edad y tutor (#47)
-- Reglas: RN-14 (países y carreras de la oportunidad), RN-15 (secundaria con
-- "Todas las carreras"), RN-25 (minimización de datos), RN-38 (edad mínima y
-- tutor). Requerimiento: RF-18 (filtrar por país y por carrera o área). D-5.
--
-- Decisiones (responsable de BD):
-- 1. Países: catálogo con el código ISO 3166-1 alfa-2 y el nombre común en
--    español de Latinoamérica según CLDR (Unicode, es_419; el mismo estándar que
--    usan Android e iOS), por ejemplo "Corea del Sur" y no "Corea, República de".
--    El código evita variantes como "RD" o "República Dominicana".
-- 2. Carreras: catálogo de dos niveles basado en la clasificación CINE-F 2013
--    de la UNESCO (campos de educación). RF-18 filtra por "carrera o área":
--      - areas_estudio: los 10 campos amplios (ej. 06 TIC, 09 Salud).
--      - carreras: los 26 campos específicos (ej. 061, 091). El código admite
--        4 dígitos para agregar más adelante los campos detallados (ej. 0912
--        Medicina) sin cambiar el esquema.
-- 3. becas.pais y becas.area_estudio se eliminan: una sola fuente de verdad
--    (beca_paises y beca_carreras). La base en la nube no tiene datos.
-- 4. Coherencia de la oportunidad (RN-14, RN-15): si está activa, tiene al menos
--    un país y, salvo "Todas las carreras", al menos una carrera; con "Todas las
--    carreras" no lleva carreras específicas. Se valida con constraint triggers
--    DEFERRABLE INITIALLY IMMEDIATE: en una consulta normal se revisa al final
--    de cada sentencia, y las funciones guardar_paises_beca y
--    guardar_carreras_beca los difieren para cambiar todo en una sola operación
--    (por ejemplo, pasar de "Todas las carreras" a carreras específicas en una
--    oportunidad activa, que en pasos sueltos sería imposible).
--    Flujo de la app: crear en borrador, guardar países y carreras con esas
--    funciones y después publicar.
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
COMMENT ON TABLE public.paises IS 'Catálogo de países ISO 3166-1 alfa-2 con nombre común en español (CLDR es_419) (RN-14).';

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
  ('AS', 'Samoa Americana'),
  ('AT', 'Austria'),
  ('AU', 'Australia'),
  ('AW', 'Aruba'),
  ('AX', 'Islas Åland'),
  ('AZ', 'Azerbaiyán'),
  ('BA', 'Bosnia-Herzegovina'),
  ('BB', 'Barbados'),
  ('BD', 'Bangladés'),
  ('BE', 'Bélgica'),
  ('BF', 'Burkina Faso'),
  ('BG', 'Bulgaria'),
  ('BH', 'Baréin'),
  ('BI', 'Burundi'),
  ('BJ', 'Benín'),
  ('BL', 'San Bartolomé'),
  ('BM', 'Bermudas'),
  ('BN', 'Brunéi'),
  ('BO', 'Bolivia'),
  ('BQ', 'Caribe neerlandés'),
  ('BR', 'Brasil'),
  ('BS', 'Bahamas'),
  ('BT', 'Bután'),
  ('BV', 'Isla Bouvet'),
  ('BW', 'Botsuana'),
  ('BY', 'Bielorrusia'),
  ('BZ', 'Belice'),
  ('CA', 'Canadá'),
  ('CC', 'Islas Cocos'),
  ('CD', 'República Democrática del Congo'),
  ('CF', 'República Centroafricana'),
  ('CG', 'República del Congo'),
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
  ('DZ', 'Argelia'),
  ('EC', 'Ecuador'),
  ('EE', 'Estonia'),
  ('EG', 'Egipto'),
  ('EH', 'Sáhara Occidental'),
  ('ER', 'Eritrea'),
  ('ES', 'España'),
  ('ET', 'Etiopía'),
  ('FI', 'Finlandia'),
  ('FJ', 'Fiyi'),
  ('FK', 'Islas Malvinas'),
  ('FM', 'Micronesia'),
  ('FO', 'Islas Feroe'),
  ('FR', 'Francia'),
  ('GA', 'Gabón'),
  ('GB', 'Reino Unido'),
  ('GD', 'Granada'),
  ('GE', 'Georgia'),
  ('GF', 'Guayana Francesa'),
  ('GG', 'Guernesey'),
  ('GH', 'Ghana'),
  ('GI', 'Gibraltar'),
  ('GL', 'Groenlandia'),
  ('GM', 'Gambia'),
  ('GN', 'Guinea'),
  ('GP', 'Guadalupe'),
  ('GQ', 'Guinea Ecuatorial'),
  ('GR', 'Grecia'),
  ('GS', 'Islas Georgia del Sur y Sándwich del Sur'),
  ('GT', 'Guatemala'),
  ('GU', 'Guam'),
  ('GW', 'Guinea-Bisáu'),
  ('GY', 'Guyana'),
  ('HK', 'RAE de Hong Kong (China)'),
  ('HM', 'Islas Heard y McDonald'),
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
  ('IR', 'Irán'),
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
  ('KM', 'Comoras'),
  ('KN', 'San Cristóbal y Nieves'),
  ('KP', 'Corea del Norte'),
  ('KR', 'Corea del Sur'),
  ('KW', 'Kuwait'),
  ('KY', 'Islas Caimán'),
  ('KZ', 'Kazajistán'),
  ('LA', 'Laos'),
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
  ('MD', 'Moldavia'),
  ('ME', 'Montenegro'),
  ('MF', 'San Martín'),
  ('MG', 'Madagascar'),
  ('MH', 'Islas Marshall'),
  ('MK', 'Macedonia del Norte'),
  ('ML', 'Mali'),
  ('MM', 'Myanmar (Birmania)'),
  ('MN', 'Mongolia'),
  ('MO', 'RAE de Macao (China)'),
  ('MP', 'Islas Marianas del Norte'),
  ('MQ', 'Martinica'),
  ('MR', 'Mauritania'),
  ('MS', 'Montserrat'),
  ('MT', 'Malta'),
  ('MU', 'Mauricio'),
  ('MV', 'Maldivas'),
  ('MW', 'Malaui'),
  ('MX', 'México'),
  ('MY', 'Malasia'),
  ('MZ', 'Mozambique'),
  ('NA', 'Namibia'),
  ('NC', 'Nueva Caledonia'),
  ('NE', 'Níger'),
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
  ('PM', 'San Pedro y Miquelón'),
  ('PN', 'Islas Pitcairn'),
  ('PR', 'Puerto Rico'),
  ('PS', 'Territorios Palestinos'),
  ('PT', 'Portugal'),
  ('PW', 'Palaos'),
  ('PY', 'Paraguay'),
  ('QA', 'Catar'),
  ('RE', 'Reunión'),
  ('RO', 'Rumania'),
  ('RS', 'Serbia'),
  ('RU', 'Rusia'),
  ('RW', 'Ruanda'),
  ('SA', 'Arabia Saudita'),
  ('SB', 'Islas Salomón'),
  ('SC', 'Seychelles'),
  ('SD', 'Sudán'),
  ('SE', 'Suecia'),
  ('SG', 'Singapur'),
  ('SH', 'Santa Elena'),
  ('SI', 'Eslovenia'),
  ('SJ', 'Svalbard y Jan Mayen'),
  ('SK', 'Eslovaquia'),
  ('SL', 'Sierra Leona'),
  ('SM', 'San Marino'),
  ('SN', 'Senegal'),
  ('SO', 'Somalia'),
  ('SR', 'Surinam'),
  ('SS', 'Sudán del Sur'),
  ('ST', 'Santo Tomé y Príncipe'),
  ('SV', 'El Salvador'),
  ('SX', 'Sint Maarten'),
  ('SY', 'Siria'),
  ('SZ', 'Esuatini'),
  ('TC', 'Islas Turcas y Caicos'),
  ('TD', 'Chad'),
  ('TF', 'Territorios Australes Franceses'),
  ('TG', 'Togo'),
  ('TH', 'Tailandia'),
  ('TJ', 'Tayikistán'),
  ('TK', 'Tokelau'),
  ('TL', 'Timor Oriental'),
  ('TM', 'Turkmenistán'),
  ('TN', 'Túnez'),
  ('TO', 'Tonga'),
  ('TR', 'Turquía'),
  ('TT', 'Trinidad y Tobago'),
  ('TV', 'Tuvalu'),
  ('TW', 'Taiwán'),
  ('TZ', 'Tanzania'),
  ('UA', 'Ucrania'),
  ('UG', 'Uganda'),
  ('UM', 'Islas Ultramarinas de EE. UU.'),
  ('US', 'Estados Unidos'),
  ('UY', 'Uruguay'),
  ('UZ', 'Uzbekistán'),
  ('VA', 'Ciudad del Vaticano'),
  ('VC', 'San Vicente y las Granadinas'),
  ('VE', 'Venezuela'),
  ('VG', 'Islas Vírgenes Británicas'),
  ('VI', 'Islas Vírgenes de EE. UU.'),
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
-- 5. Coherencia de países y carreras (RN-14, RN-15)
-- ----------------------------------------------------------------------------
-- La función mira el estado completo de la oportunidad (no solo la fila que
-- cambió), así sirve igual para becas, beca_paises y beca_carreras.
-- Solo aplica a los roles de la API: los procesos internos (semillas, funciones
-- del administrador, baja de institución) no pasan por aquí.
CREATE OR REPLACE FUNCTION privado.verificar_coherencia_beca()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = ''
AS $$
DECLARE
  v_beca UUID;
  v_estado public.estado_beca_enum;
  v_todas BOOLEAN;
BEGIN
  IF current_user NOT IN ('anon', 'authenticated') THEN
    RETURN NULL;
  END IF;

  IF TG_TABLE_NAME = 'becas' THEN
    v_beca := NEW.id;
  ELSIF TG_OP = 'DELETE' THEN
    v_beca := OLD.beca_id;
  ELSE
    v_beca := NEW.beca_id;
  END IF;

  SELECT b.estado, b.todas_las_carreras INTO v_estado, v_todas
    FROM public.becas b WHERE b.id = v_beca;
  IF NOT FOUND THEN
    RETURN NULL;
  END IF;

  -- RN-15: "Todas las carreras" y carreras específicas se excluyen.
  IF v_todas AND EXISTS (SELECT 1 FROM public.beca_carreras c WHERE c.beca_id = v_beca) THEN
    RAISE EXCEPTION 'Una oportunidad para "Todas las carreras" no lleva carreras específicas (RN-15)'
      USING ERRCODE = 'check_violation';
  END IF;

  -- RN-14: una oportunidad activa tiene país y carreras (o "Todas las carreras").
  IF v_estado = 'activa' THEN
    IF NOT EXISTS (SELECT 1 FROM public.beca_paises p WHERE p.beca_id = v_beca) THEN
      RAISE EXCEPTION 'Una oportunidad activa necesita al menos un país (RN-14)'
        USING ERRCODE = 'check_violation';
    END IF;
    IF NOT v_todas AND NOT EXISTS (SELECT 1 FROM public.beca_carreras c WHERE c.beca_id = v_beca) THEN
      RAISE EXCEPTION 'Una oportunidad activa necesita al menos una carrera o "Todas las carreras" (RN-14)'
        USING ERRCODE = 'check_violation';
    END IF;
  END IF;

  RETURN NULL;
END;
$$;

REVOKE ALL ON FUNCTION privado.verificar_coherencia_beca() FROM PUBLIC, anon, authenticated;

CREATE CONSTRAINT TRIGGER trg_becas_coherencia
  AFTER INSERT OR UPDATE OF estado, todas_las_carreras ON public.becas
  DEFERRABLE INITIALLY IMMEDIATE
  FOR EACH ROW EXECUTE FUNCTION privado.verificar_coherencia_beca();

CREATE CONSTRAINT TRIGGER trg_beca_paises_coherencia
  AFTER INSERT OR DELETE ON public.beca_paises
  DEFERRABLE INITIALLY IMMEDIATE
  FOR EACH ROW EXECUTE FUNCTION privado.verificar_coherencia_beca();

CREATE CONSTRAINT TRIGGER trg_beca_carreras_coherencia
  AFTER INSERT OR DELETE ON public.beca_carreras
  DEFERRABLE INITIALLY IMMEDIATE
  FOR EACH ROW EXECUTE FUNCTION privado.verificar_coherencia_beca();

-- ----------------------------------------------------------------------------
-- 6. Funciones para que la app guarde países y carreras en una sola operación
-- Se llaman por la API (supabase.rpc). Son SECURITY INVOKER: corren con los
-- permisos de quien llama, así que RLS decide si puede editar esa oportunidad
-- (solo la institución dueña y aprobada, en borrador o activa). Difieren la
-- revisión de coherencia hasta el final y la ejecutan antes de terminar: si el
-- resultado no cumple RN-14 o RN-15, no se guarda nada.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.guardar_paises_beca(
  p_beca_id UUID,
  p_paises TEXT[]
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = ''
AS $$
DECLARE
  v_editable BOOLEAN;
  v_paises TEXT[];
  v_invalidos TEXT;
BEGIN
  -- Comprobar el permiso con las mismas reglas de RLS que el resto de la API.
  SELECT EXISTS (
    SELECT 1 FROM public.becas b
    WHERE b.id = p_beca_id
      AND b.estado IN ('borrador', 'activa')
      AND b.institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  ) INTO v_editable;
  IF NOT v_editable THEN
    RAISE EXCEPTION 'No puedes editar los países de esta oportunidad'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  IF cardinality(coalesce(p_paises, '{}')) > 50 THEN
    RAISE EXCEPTION 'Demasiados países (máximo 50)' USING ERRCODE = 'invalid_parameter_value';
  END IF;

  -- Normalizar una sola vez (mayúsculas, sin espacios, sin repetidos) y
  -- rechazar con un mensaje en español los códigos que no están en el catálogo.
  v_paises := ARRAY(
    SELECT DISTINCT coalesce(upper(trim(x)), '')
      FROM unnest(coalesce(p_paises, '{}')) AS x);

  SELECT string_agg(CASE WHEN c = '' THEN '(vacío)' ELSE left(c, 10) END, ', ' ORDER BY c)
    INTO v_invalidos
    FROM unnest(v_paises) AS c
   WHERE NOT EXISTS (SELECT 1 FROM public.paises p WHERE p.codigo = c);
  IF v_invalidos IS NOT NULL THEN
    RAISE EXCEPTION 'País no válido: %', v_invalidos
      USING ERRCODE = 'foreign_key_violation',
            HINT = 'Usa el código ISO de dos letras del catálogo de países.';
  END IF;

  SET CONSTRAINTS public.trg_beca_paises_coherencia DEFERRED;

  DELETE FROM public.beca_paises
   WHERE beca_id = p_beca_id
     AND NOT (pais_codigo = ANY (v_paises));

  INSERT INTO public.beca_paises (beca_id, pais_codigo)
  SELECT p_beca_id, c
    FROM unnest(v_paises) AS c
   WHERE NOT EXISTS (
     SELECT 1 FROM public.beca_paises bp
      WHERE bp.beca_id = p_beca_id AND bp.pais_codigo = c);

  SET CONSTRAINTS public.trg_beca_paises_coherencia IMMEDIATE;
END;
$$;

CREATE OR REPLACE FUNCTION public.guardar_carreras_beca(
  p_beca_id UUID,
  p_todas_las_carreras BOOLEAN,
  p_carreras TEXT[] DEFAULT '{}'
)
RETURNS VOID
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = ''
AS $$
DECLARE
  v_filas INTEGER;
  v_carreras TEXT[];
  v_invalidos TEXT;
BEGIN
  IF p_todas_las_carreras IS NULL THEN
    RAISE EXCEPTION 'Indica si la oportunidad es para todas las carreras'
      USING ERRCODE = 'null_value_not_allowed';
  END IF;
  IF p_todas_las_carreras AND cardinality(coalesce(p_carreras, '{}')) > 0 THEN
    RAISE EXCEPTION 'Con "Todas las carreras" no se envían carreras específicas (RN-15)'
      USING ERRCODE = 'invalid_parameter_value';
  END IF;
  IF cardinality(coalesce(p_carreras, '{}')) > 100 THEN
    RAISE EXCEPTION 'Demasiadas carreras (máximo 100)' USING ERRCODE = 'invalid_parameter_value';
  END IF;

  -- Normalizar una sola vez (sin espacios, sin repetidos) y rechazar con un
  -- mensaje en español los códigos que no están en el catálogo.
  v_carreras := ARRAY(
    SELECT DISTINCT coalesce(trim(x), '')
      FROM unnest(coalesce(p_carreras, '{}')) AS x);

  SELECT string_agg(CASE WHEN c = '' THEN '(vacío)' ELSE left(c, 10) END, ', ' ORDER BY c)
    INTO v_invalidos
    FROM unnest(v_carreras) AS c
   WHERE NOT EXISTS (SELECT 1 FROM public.carreras ca WHERE ca.codigo = c);
  IF v_invalidos IS NOT NULL THEN
    RAISE EXCEPTION 'Carrera no válida: %', v_invalidos
      USING ERRCODE = 'foreign_key_violation',
            HINT = 'Usa el código del catálogo de carreras.';
  END IF;

  SET CONSTRAINTS public.trg_becas_coherencia, public.trg_beca_carreras_coherencia DEFERRED;

  -- El UPDATE pasa por RLS: si no es la institución dueña y aprobada, o la
  -- oportunidad está cerrada o retirada, no actualiza ninguna fila.
  UPDATE public.becas
     SET todas_las_carreras = p_todas_las_carreras
   WHERE id = p_beca_id;
  GET DIAGNOSTICS v_filas = ROW_COUNT;
  IF v_filas = 0 THEN
    RAISE EXCEPTION 'No puedes editar las carreras de esta oportunidad'
      USING ERRCODE = 'insufficient_privilege';
  END IF;

  DELETE FROM public.beca_carreras
   WHERE beca_id = p_beca_id
     AND NOT (carrera_codigo = ANY (v_carreras));

  INSERT INTO public.beca_carreras (beca_id, carrera_codigo)
  SELECT p_beca_id, c
    FROM unnest(v_carreras) AS c
   WHERE NOT EXISTS (
     SELECT 1 FROM public.beca_carreras bc
      WHERE bc.beca_id = p_beca_id AND bc.carrera_codigo = c);

  SET CONSTRAINTS public.trg_becas_coherencia, public.trg_beca_carreras_coherencia IMMEDIATE;
END;
$$;

-- Supabase da EXECUTE a anon por defecto en public: se quita.
REVOKE ALL ON FUNCTION public.guardar_paises_beca(UUID, TEXT[]) FROM PUBLIC, anon;
REVOKE ALL ON FUNCTION public.guardar_carreras_beca(UUID, BOOLEAN, TEXT[]) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.guardar_paises_beca(UUID, TEXT[]) TO authenticated;
GRANT EXECUTE ON FUNCTION public.guardar_carreras_beca(UUID, BOOLEAN, TEXT[]) TO authenticated;
