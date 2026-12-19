-- ============================================================================
-- Migración 6: institución propia y minimización de datos del admin
-- Issue: #121. Surge de #73 (contrato de datos) y #75
-- (inventario de datos personales).
--
-- Decisiones:
-- 1. La app no puede leer instituciones.perfil_id (no se expone, migración 2),
--    así que no tenía forma de saber cuál es la institución de la cuenta actual.
--    Se agrega public.mi_institucion_id(), que devuelve solo ese id usando la
--    función interna privado.mis_institucion_ids() (la misma que usan las
--    políticas). No expone perfil_id ni datos de otras instituciones.
-- 2. becas.retirada_por y reportes.resuelto_por guardan el id del admin que
--    actuó. La app no los necesita y conocerlos podría ayudar a un atacante si
--    en el futuro algún endpoint confiara en un id enviado por el cliente
--    (defensa en profundidad, minimización de datos). Se dejan de exponer.
--    Consecuencia para la app: en becas y reportes hay que pedir las columnas
--    por nombre; select(*) devuelve "permission denied" (igual que en
--    instituciones desde la migración 2). La auditoría sigue en la base y la
--    consulta el equipo desde el panel de Supabase.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Institución de la cuenta actual
-- Devuelve NULL si el usuario no tiene institución (por ejemplo, un estudiante).
-- Incluye instituciones en cualquier estado, para que una institución pendiente
-- o rechazada pueda ver su propia ficha.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.mi_institucion_id()
RETURNS UUID
LANGUAGE sql
STABLE
SECURITY INVOKER
SET search_path = ''
AS $$
  SELECT privado.mis_institucion_ids() LIMIT 1;
$$;

COMMENT ON FUNCTION public.mi_institucion_id() IS
  'Id de la institución de la cuenta actual, o NULL. Se llama con supabase.rpc(''mi_institucion_id'').';

REVOKE ALL ON FUNCTION public.mi_institucion_id() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION public.mi_institucion_id() TO authenticated;

-- ----------------------------------------------------------------------------
-- 2. Dejar de exponer el id del admin
-- En PostgreSQL no se puede quitar una columna de un permiso dado a toda la
-- tabla: se quita el permiso de la tabla y se dan las columnas una por una.
-- ----------------------------------------------------------------------------
REVOKE SELECT ON public.becas FROM anon, authenticated;
GRANT SELECT (id, institucion_id, titulo, descripcion, nivel_academico,
              todas_las_carreras, modalidad, tipo_oportunidad, fecha_limite,
              enlace_oficial, estado, motivo_cierre, motivo_retiro, retirada_en,
              creado_en, actualizado_en)
  ON public.becas TO anon, authenticated;

REVOKE SELECT ON public.reportes FROM authenticated;
GRANT SELECT (id, beca_id, reportado_por, motivo, creado_en, resolucion, resuelto_en)
  ON public.reportes TO authenticated;
