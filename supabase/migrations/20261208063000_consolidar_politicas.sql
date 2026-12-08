-- ============================================================================
-- MIGRACIÓN 4: resolver los avisos de los asesores de Supabase (#37)
--
-- 1. Rendimiento (lint 0006, "multiple permissive policies"): cuando una tabla
--    tiene varias políticas permisivas para el mismo rol y la misma acción,
--    PostgreSQL evalúa todas en cada consulta. Se unen en una sola política por
--    rol con OR. Las reglas de acceso no cambian: es el mismo OR que PostgreSQL
--    ya aplicaba entre políticas, escrito en un solo lugar.
-- 2. Seguridad (lints 0028 y 0029): public.rls_auto_enable() la crea Supabase al
--    activar "RLS automático" en el proyecto. Es la función de un event trigger
--    (activa RLS en cada tabla nueva de public) y conviene conservarla, pero no
--    debe poder llamarse por la API.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. perfiles: el titular o el admin (RN-27)
-- ----------------------------------------------------------------------------
DROP POLICY perfiles_select_propio ON public.perfiles;
DROP POLICY perfiles_select_admin ON public.perfiles;

CREATE POLICY perfiles_select ON public.perfiles
  FOR SELECT TO authenticated
  USING (
    id = (SELECT auth.uid())
    OR (SELECT privado.es_admin())
  );

-- ----------------------------------------------------------------------------
-- 2. instituciones (RN-09, RN-11, RN-12)
-- Visitante: solo aprobadas. Con sesión: aprobadas, la propia (aunque esté
-- pendiente) o todas si es admin.
-- ----------------------------------------------------------------------------
DROP POLICY instituciones_select_aprobadas ON public.instituciones;
DROP POLICY instituciones_select_propia ON public.instituciones;
DROP POLICY instituciones_select_admin ON public.instituciones;

CREATE POLICY instituciones_select_publico ON public.instituciones
  FOR SELECT TO anon
  USING (estado = 'aprobada');

-- perfil_id se compara en la propia fila (no con una función) para que el
-- registro con insert().select() vea la fila recién creada.
CREATE POLICY instituciones_select ON public.instituciones
  FOR SELECT TO authenticated
  USING (
    estado = 'aprobada'
    OR perfil_id = (SELECT auth.uid())
    OR (SELECT privado.es_admin())
  );

-- ----------------------------------------------------------------------------
-- 3. becas (RN-02, RN-12, RN-16, RN-17)
-- Visitante: activas, vigentes y de institución aprobada. Con sesión, además:
-- las de su institución (incluidos borradores), las que guardó (aunque cierren
-- o se retiren) o todas si es admin.
-- ----------------------------------------------------------------------------
DROP POLICY becas_select_publicas ON public.becas;
DROP POLICY becas_select_propias ON public.becas;
DROP POLICY becas_select_guardadas ON public.becas;
DROP POLICY becas_select_admin ON public.becas;

CREATE POLICY becas_select_publico ON public.becas
  FOR SELECT TO anon
  USING (
    estado = 'activa'
    AND fecha_limite >= (now() AT TIME ZONE 'America/Santo_Domingo')::date
    AND institucion_id IN (
      SELECT i.id FROM public.instituciones i WHERE i.estado = 'aprobada'
    )
  );

CREATE POLICY becas_select ON public.becas
  FOR SELECT TO authenticated
  USING (
    (
      estado = 'activa'
      AND fecha_limite >= (now() AT TIME ZONE 'America/Santo_Domingo')::date
      AND institucion_id IN (
        SELECT i.id FROM public.instituciones i WHERE i.estado = 'aprobada'
      )
    )
    OR institucion_id IN (SELECT privado.mis_institucion_ids())
    OR id IN (SELECT privado.mis_becas_guardadas_ids())
    OR (SELECT privado.es_admin())
  );

-- ----------------------------------------------------------------------------
-- 4. reportes: el autor o el admin. La institución reportada nunca ve quién
-- reportó (RN-24, RN-40).
-- ----------------------------------------------------------------------------
DROP POLICY reportes_select_propios ON public.reportes;
DROP POLICY reportes_select_admin ON public.reportes;

CREATE POLICY reportes_select ON public.reportes
  FOR SELECT TO authenticated
  USING (
    reportado_por = (SELECT auth.uid())
    OR (SELECT privado.es_admin())
  );

-- ----------------------------------------------------------------------------
-- 5. rls_auto_enable(): sin ejecución desde la API
-- Solo existe en los proyectos donde Supabase la creó (no en el entorno local),
-- por eso se comprueba antes. El event trigger sigue funcionando: lo dispara
-- PostgreSQL con los permisos de su dueño, no los de quien llama a la API.
-- ----------------------------------------------------------------------------
DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM pg_catalog.pg_proc p
    JOIN pg_catalog.pg_namespace n ON n.oid = p.pronamespace
    WHERE n.nspname = 'public' AND p.proname = 'rls_auto_enable'
  ) THEN
    REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM PUBLIC, anon, authenticated;
  END IF;
END;
$$;
