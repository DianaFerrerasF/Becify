-- ============================================================================
-- MIGRACIÓN 3: endurecimiento del esquema (#37, #89)
-- Cierra los fallos encontrados en la auditoría de seguridad del 7 de diciembre
-- de 2026: abuso de almacenamiento, enlaces inseguros, suplantación con el logo,
-- fechas en el pasado, transiciones de estado y baja de instituciones.
-- Reglas: RN-08, RN-10, RN-12, RN-16, RN-17, RN-19, RN-36, RN-40. RNF-04.
--
-- Criterio: lo que se puede expresar como restricción (CHECK, UNIQUE) va como
-- restricción, porque protege incluso contra errores del propio equipo. Lo que
-- depende del valor anterior de la fila va en un trigger.
--
-- Los triggers de validación solo aplican a los roles de la API (anon y
-- authenticated). Los procesos internos (semillas, funciones del administrador,
-- tareas programadas) corren con otro rol y no pasan por estas reglas.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Enlaces solo con HTTPS y un dominio real (RNF-04)
-- Bloquea http://, "https://" sin dominio, javascript: y trucos como
-- https://sitio-real@sitio-falso.com (el @ no se acepta en el dominio).
-- ----------------------------------------------------------------------------
ALTER TABLE public.becas DROP CONSTRAINT chk_beca_enlace;
ALTER TABLE public.becas ADD CONSTRAINT chk_beca_enlace_https CHECK (
  enlace_oficial ~ '^https://[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}(:[0-9]{1,5})?(/[^[:space:]]*)?$'
);

ALTER TABLE public.instituciones DROP CONSTRAINT chk_institucion_web;
ALTER TABLE public.instituciones ADD CONSTRAINT chk_institucion_web_https CHECK (
  sitio_web IS NULL
  OR sitio_web ~ '^https://[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}(:[0-9]{1,5})?(/[^[:space:]]*)?$'
);
ALTER TABLE public.instituciones ADD CONSTRAINT chk_institucion_logo_https CHECK (
  url_logo IS NULL
  OR url_logo ~ '^https://[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)*\.[A-Za-z]{2,}(:[0-9]{1,5})?(/[^[:space:]]*)?$'
);

-- ----------------------------------------------------------------------------
-- 2. Límites de tamaño y campos obligatorios sin texto vacío
-- Sin límite, una sola cuenta puede llenar los 500 MB del plan gratuito y dejar
-- la base en solo lectura, o hacer que cada carga del feed pese megabytes.
-- ----------------------------------------------------------------------------
ALTER TABLE public.becas
  ADD CONSTRAINT chk_beca_descripcion CHECK (length(trim(descripcion)) BETWEEN 1 AND 10000),
  ADD CONSTRAINT chk_beca_area CHECK (length(trim(area_estudio)) > 0),
  ADD CONSTRAINT chk_beca_pais CHECK (length(trim(pais)) > 0),
  ADD CONSTRAINT chk_beca_motivo_cierre_len CHECK (motivo_cierre IS NULL OR length(motivo_cierre) <= 1000),
  ADD CONSTRAINT chk_beca_motivo_retiro_len CHECK (motivo_retiro IS NULL OR length(motivo_retiro) <= 1000),
  -- RN-17: cerrar o retirar siempre deja el motivo; retirar deja además la fecha (RN-36).
  -- retirada_por no se exige: pasa a NULL si se borra la cuenta del admin (RN-37).
  ADD CONSTRAINT chk_beca_cerrada_motivo CHECK (
    estado <> 'cerrada' OR length(trim(coalesce(motivo_cierre, ''))) > 0
  ),
  ADD CONSTRAINT chk_beca_retirada_auditoria CHECK (
    estado <> 'retirada' OR (length(trim(coalesce(motivo_retiro, ''))) > 0 AND retirada_en IS NOT NULL)
  );

ALTER TABLE public.instituciones
  ADD CONSTRAINT chk_institucion_descripcion CHECK (descripcion IS NULL OR length(descripcion) <= 2000),
  ADD CONSTRAINT chk_institucion_pais CHECK (length(trim(pais)) > 0),
  ADD CONSTRAINT chk_institucion_motivo_len CHECK (motivo_resolucion IS NULL OR length(motivo_resolucion) <= 1000);

ALTER TABLE public.reportes
  ADD CONSTRAINT chk_reporte_motivo_max CHECK (length(motivo) <= 1000),
  ADD CONSTRAINT chk_reporte_resolucion_len CHECK (resolucion IS NULL OR length(resolucion) <= 1000),
  -- Un reporte por estudiante y oportunidad: evita el spam a la cola del admin (RN-40).
  ADD CONSTRAINT uq_reporte_por_estudiante UNIQUE (beca_id, reportado_por);

-- ----------------------------------------------------------------------------
-- 3. Una institución no se registra dos veces (RN-10)
-- Mismo nombre o mismo dominio que otra institución vigente: se rechaza antes de
-- llegar a la revisión manual. No cuenta a las rechazadas ni a las dadas de baja.
-- ----------------------------------------------------------------------------
CREATE UNIQUE INDEX uq_institucion_nombre_vigente
  ON public.instituciones (lower(trim(nombre)))
  WHERE estado IN ('pendiente', 'aprobada', 'suspendida');

CREATE UNIQUE INDEX uq_institucion_dominio_vigente
  ON public.instituciones (regexp_replace(lower(sitio_web), '^https://(www\.)?([^/:]+).*$', '\2'))
  WHERE sitio_web IS NOT NULL AND estado IN ('pendiente', 'aprobada', 'suspendida');

-- ----------------------------------------------------------------------------
-- 4. Reglas de las oportunidades (RN-16, RN-17, RN-19)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION privado.validar_beca()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = ''
AS $$
DECLARE
  hoy DATE := (now() AT TIME ZONE 'America/Santo_Domingo')::date;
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

  RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION privado.validar_beca() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER trg_becas_validar
  BEFORE INSERT OR UPDATE ON public.becas
  FOR EACH ROW EXECUTE FUNCTION privado.validar_beca();

-- ----------------------------------------------------------------------------
-- 5. El logo no cambia después de la verificación (RN-10)
-- Sin esto, una institución aprobada puede ponerse el logo de otra universidad.
-- Mientras está pendiente sí puede cambiarlo, porque el admin aún lo revisa.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION privado.proteger_logo_institucion()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = ''
AS $$
BEGIN
  IF current_user = 'authenticated'
     AND NEW.url_logo IS DISTINCT FROM OLD.url_logo
     AND OLD.estado <> 'pendiente' THEN
    RAISE EXCEPTION 'El logo solo se cambia mientras la institución está pendiente de verificación (RN-10)'
      USING ERRCODE = 'insufficient_privilege';
  END IF;
  RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION privado.proteger_logo_institucion() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER trg_instituciones_logo
  BEFORE UPDATE ON public.instituciones
  FOR EACH ROW EXECUTE FUNCTION privado.proteger_logo_institucion();

-- ----------------------------------------------------------------------------
-- 6. Baja de una institución (RN-08)
-- Al borrar la cuenta, perfil_id pasa a NULL (ON DELETE SET NULL). Sin este
-- trigger, la institución seguía 'aprobada' y sus becas seguían públicas sin
-- nadie que las gestionara. Es SECURITY DEFINER porque cierra becas que la
-- cuenta ya no puede tocar; solo se dispara en ese caso concreto.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION privado.baja_institucion()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = ''
AS $$
BEGIN
  NEW.estado := 'dada_de_baja';
  UPDATE public.becas
     SET estado = 'cerrada', motivo_cierre = 'baja_institucion'
   WHERE institucion_id = NEW.id
     AND estado IN ('borrador', 'activa');
  RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION privado.baja_institucion() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER trg_instituciones_baja
  BEFORE UPDATE OF perfil_id ON public.instituciones
  FOR EACH ROW
  WHEN (OLD.perfil_id IS NOT NULL AND NEW.perfil_id IS NULL)
  EXECUTE FUNCTION privado.baja_institucion();

-- ----------------------------------------------------------------------------
-- 7. Índices en las claves foráneas que faltaban
-- Sin índice, borrar una cuenta de admin recorre las tablas completas para
-- poner estas columnas en NULL.
-- ----------------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_instituciones_asignado_a ON public.instituciones(asignado_a);
CREATE INDEX IF NOT EXISTS idx_becas_retirada_por ON public.becas(retirada_por);
CREATE INDEX IF NOT EXISTS idx_reportes_resuelto_por ON public.reportes(resuelto_por);
