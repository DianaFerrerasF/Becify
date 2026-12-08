-- ============================================================================
-- MIGRACIÓN 2: RLS y permisos mínimos (#37)
-- Requerimientos: RNF-03 (aislamiento de datos). Reglas: RN-02, RN-03, RN-09,
-- RN-11, RN-12, RN-17, RN-20, RN-21, RN-22, RN-23, RN-24, RN-27, RN-38, RN-40.
--
-- Dos candados, los dos necesarios:
--   1. GRANT  -> qué tablas y columnas puede tocar cada rol (anon o authenticated).
--   2. RLS    -> qué filas puede tocar cada usuario dentro de esas tablas.
-- Nada se abre por defecto: primero se quita todo y luego se da lo justo.
--
-- Fuera de alcance (Issues aparte):
--   - Creación del perfil al registrarse (trigger sobre auth.users): #39.
--   - Acciones del administrador (aprobar, suspender, retirar, resolver): RF-31,
--     con funciones propias y auditoría.
--   - Validaciones de contenido (HTTPS, secciones, etc.): #89.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 0. Funciones auxiliares en el esquema "privado"
-- La API de Supabase publica el esquema public: cualquier función que esté ahí se
-- puede llamar directamente por la API. Estas funciones solo las usan las
-- políticas, así que van en un esquema que la API no publica.
--
-- Son SECURITY DEFINER: se ejecutan con los permisos de su dueño. Sin un
-- search_path fijo, alguien podría crear un objeto con el mismo nombre en otro
-- esquema y hacer que la función lo use. Con search_path = '' y nombres
-- completos (public.perfiles), eso no es posible.
-- ----------------------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS privado;
REVOKE ALL ON SCHEMA privado FROM PUBLIC, anon;
GRANT USAGE ON SCHEMA privado TO authenticated;

-- es_admin() nació en public (migración 1); se reemplaza por la versión privada.
DROP FUNCTION IF EXISTS public.es_admin();

CREATE OR REPLACE FUNCTION privado.es_admin()
RETURNS BOOLEAN
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.perfiles
    WHERE id = (SELECT auth.uid()) AND rol = 'admin'
  );
$$;

REVOKE ALL ON FUNCTION privado.es_admin() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION privado.es_admin() TO authenticated;

-- mis_institucion_ids(): ids de las instituciones del usuario actual.
-- Las políticas se ejecutan con los permisos de quien consulta, y ese usuario no
-- puede leer instituciones.perfil_id (no se expone en la API). Esta función lo lee
-- con permisos de su dueño y devuelve solo los ids propios, sin exponer perfil_id.
CREATE OR REPLACE FUNCTION privado.mis_institucion_ids(solo_aprobadas BOOLEAN DEFAULT FALSE)
RETURNS SETOF UUID
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT i.id FROM public.instituciones i
  WHERE i.perfil_id = (SELECT auth.uid())
    AND (NOT solo_aprobadas OR i.estado = 'aprobada');
$$;

REVOKE ALL ON FUNCTION privado.mis_institucion_ids(BOOLEAN) FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION privado.mis_institucion_ids(BOOLEAN) TO authenticated;

-- mis_becas_guardadas_ids(): ids de las becas que guardó el usuario actual.
-- Rompe un ciclo entre políticas: guardar una beca consulta becas, y una política
-- de becas consulta becas_guardadas. Al leer con permisos del dueño, no vuelve a
-- pasar por RLS. Solo devuelve datos del propio usuario.
CREATE OR REPLACE FUNCTION privado.mis_becas_guardadas_ids()
RETURNS SETOF UUID
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = ''
AS $$
  SELECT g.beca_id FROM public.becas_guardadas g
  WHERE g.perfil_id = (SELECT auth.uid());
$$;

REVOKE ALL ON FUNCTION privado.mis_becas_guardadas_ids() FROM PUBLIC, anon;
GRANT EXECUTE ON FUNCTION privado.mis_becas_guardadas_ids() TO authenticated;

-- ----------------------------------------------------------------------------
-- 1. Activar RLS en las 6 tablas
-- Con RLS activo y sin políticas, nadie (salvo el dueño postgres) ve ninguna fila.
-- ----------------------------------------------------------------------------
ALTER TABLE public.perfiles                  ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.instituciones             ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.becas                     ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.becas_guardadas           ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.preferencias_notificacion ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.reportes                  ENABLE ROW LEVEL SECURITY;

-- ----------------------------------------------------------------------------
-- 2. Quitar todos los permisos de la API y dar solo los necesarios
-- ----------------------------------------------------------------------------
REVOKE ALL ON public.perfiles, public.instituciones, public.becas,
              public.becas_guardadas, public.preferencias_notificacion,
              public.reportes
  FROM anon, authenticated;

-- perfiles: cada usuario lee su perfil y solo puede cambiar su nombre.
-- No se da INSERT: el perfil lo crea un trigger al registrarse (#39), para que
-- nadie pueda elegir su propio rol (por ejemplo, 'admin').
GRANT SELECT ON public.perfiles TO authenticated;
GRANT UPDATE (nombre_completo) ON public.perfiles TO authenticated;

-- instituciones: solo columnas públicas (minimización de datos). No se exponen
-- perfil_id, asignado_a, verificado_por ni motivo_resolucion.
-- IMPORTANTE para la app: en esta tabla hay que pedir las columnas por nombre;
-- select(*) devuelve "permission denied".
GRANT SELECT (id, nombre, pais, sitio_web, url_logo, descripcion, estado)
  ON public.instituciones TO anon, authenticated;
GRANT INSERT (perfil_id, nombre, pais, sitio_web, url_logo, descripcion)
  ON public.instituciones TO authenticated;
-- Después de la verificación, la institución no puede cambiar su nombre ni su
-- sitio web: eso permitiría hacerse pasar por otra (RN-10).
GRANT UPDATE (url_logo, descripcion) ON public.instituciones TO authenticated;

-- becas: lectura completa. Las filas visibles las decide RLS. Se da a toda la
-- tabla para que la app pueda pedir select(*); retirada_por es solo el id de un admin.
GRANT SELECT ON public.becas TO anon, authenticated;
GRANT INSERT (institucion_id, titulo, descripcion, nivel_academico,
              area_estudio, todas_las_carreras, pais, modalidad,
              tipo_oportunidad, fecha_limite, enlace_oficial, estado)
  ON public.becas TO authenticated;
GRANT UPDATE (titulo, descripcion, nivel_academico, area_estudio,
              todas_las_carreras, pais, modalidad, tipo_oportunidad,
              fecha_limite, enlace_oficial, estado, motivo_cierre)
  ON public.becas TO authenticated;
-- Sin DELETE: una oportunidad publicada nunca se borra (RN-20).

-- becas_guardadas: lista personal del estudiante (RN-21 a RN-23).
GRANT SELECT, DELETE ON public.becas_guardadas TO authenticated;
GRANT INSERT (perfil_id, beca_id) ON public.becas_guardadas TO authenticated;
-- aplicada_en no se da: la fecha la pone el trigger fijar_aplicada_en (RN-22).
GRANT UPDATE (ya_aplique) ON public.becas_guardadas TO authenticated;

-- preferencias_notificacion: preferencias propias (RN-30).
GRANT SELECT ON public.preferencias_notificacion TO authenticated;
GRANT INSERT (perfil_id, notificar_7_dias, notificar_24_horas, notificar_cambios_beca)
  ON public.preferencias_notificacion TO authenticated;
GRANT UPDATE (notificar_7_dias, notificar_24_horas, notificar_cambios_beca)
  ON public.preferencias_notificacion TO authenticated;

-- reportes: el estudiante crea y ve sus reportes; la resolución es del admin (RN-40).
GRANT SELECT ON public.reportes TO authenticated;
GRANT INSERT (beca_id, reportado_por, motivo) ON public.reportes TO authenticated;

-- ----------------------------------------------------------------------------
-- 3. Políticas RLS
-- Se usa (SELECT auth.uid()) en lugar de auth.uid(): PostgreSQL lo calcula una
-- vez por consulta y no una vez por fila (recomendación de Supabase).
-- ----------------------------------------------------------------------------

-- perfiles (RN-27): solo el titular; el admin para soporte.
CREATE POLICY perfiles_select_propio ON public.perfiles
  FOR SELECT TO authenticated
  USING (id = (SELECT auth.uid()));

CREATE POLICY perfiles_select_admin ON public.perfiles
  FOR SELECT TO authenticated
  USING ((SELECT privado.es_admin()));

CREATE POLICY perfiles_update_propio ON public.perfiles
  FOR UPDATE TO authenticated
  USING (id = (SELECT auth.uid()))
  WITH CHECK (id = (SELECT auth.uid()));

-- instituciones (RN-09, RN-11, RN-12)
CREATE POLICY instituciones_select_aprobadas ON public.instituciones
  FOR SELECT TO anon, authenticated
  USING (estado = 'aprobada');

-- Se compara perfil_id de la propia fila (no la función): así el registro con
-- insert().select() ve la fila recién creada. Una política puede leer columnas
-- de su propia tabla aunque el rol no tenga permiso de SELECT sobre ellas.
CREATE POLICY instituciones_select_propia ON public.instituciones
  FOR SELECT TO authenticated
  USING (perfil_id = (SELECT auth.uid()));

CREATE POLICY instituciones_select_admin ON public.instituciones
  FOR SELECT TO authenticated
  USING ((SELECT privado.es_admin()));

-- Solo una cuenta con rol 'institucion' registra su institución; nace 'pendiente'.
CREATE POLICY instituciones_insert_propia ON public.instituciones
  FOR INSERT TO authenticated
  WITH CHECK (
    perfil_id = (SELECT auth.uid())
    AND estado = 'pendiente'
    AND EXISTS (
      SELECT 1 FROM public.perfiles p
      WHERE p.id = (SELECT auth.uid()) AND p.rol = 'institucion'
    )
  );

-- Solo pendiente o aprobada: una institución suspendida, rechazada o dada de
-- baja no puede cambiar su información (RN-12).
CREATE POLICY instituciones_update_propia ON public.instituciones
  FOR UPDATE TO authenticated
  USING (perfil_id = (SELECT auth.uid()) AND estado IN ('pendiente', 'aprobada'))
  WITH CHECK (perfil_id = (SELECT auth.uid()));

-- becas (RN-02, RN-11, RN-12, RN-17)
-- Público: solo activas, vigentes y de instituciones aprobadas. Si una
-- institución se suspende, sus becas desaparecen del listado al instante (RN-12).
-- Una beca vencida deja de mostrarse aunque nadie la haya cerrado (RN-16).
-- La fecha se calcula en hora de República Dominicana, no en UTC.
CREATE POLICY becas_select_publicas ON public.becas
  FOR SELECT TO anon, authenticated
  USING (
    estado = 'activa'
    AND fecha_limite >= (now() AT TIME ZONE 'America/Santo_Domingo')::date
    AND institucion_id IN (
      SELECT i.id FROM public.instituciones i WHERE i.estado = 'aprobada'
    )
  );

-- La institución ve todas las suyas, incluidos los borradores.
CREATE POLICY becas_select_propias ON public.becas
  FOR SELECT TO authenticated
  USING (institucion_id IN (SELECT privado.mis_institucion_ids()));

-- El estudiante sigue viendo las que guardó aunque cierren o se retiren (RN-17).
CREATE POLICY becas_select_guardadas ON public.becas
  FOR SELECT TO authenticated
  USING (id IN (SELECT privado.mis_becas_guardadas_ids()));

CREATE POLICY becas_select_admin ON public.becas
  FOR SELECT TO authenticated
  USING ((SELECT privado.es_admin()));

-- Solo instituciones aprobadas publican, y solo para sí mismas (RN-09, RN-11).
-- Nadie se retira a sí mismo: 'retirada' es una acción del administrador.
CREATE POLICY becas_insert_propia ON public.becas
  FOR INSERT TO authenticated
  WITH CHECK (
    estado IN ('borrador', 'activa')
    AND institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  );

-- Solo se editan becas en borrador o activa: cerrada y retirada son estados
-- finales (RN-17). Sin esto, una institución podría reactivar una beca que el
-- admin retiró y deshacer la moderación (RN-40).
-- Una política no ve el valor anterior de la fila: las transiciones (RN-17) y
-- actualizado_en (RN-19) las controla el trigger trg_becas_validar (migración 3).
-- El autor del cambio y el aviso a quienes la guardaron (RN-19) quedan para D-12.
CREATE POLICY becas_update_propia ON public.becas
  FOR UPDATE TO authenticated
  USING (
    estado IN ('borrador', 'activa')
    AND institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  )
  WITH CHECK (
    estado IN ('borrador', 'activa', 'cerrada')
    AND institucion_id IN (SELECT privado.mis_institucion_ids(TRUE))
  );

-- becas_guardadas (RN-03, RN-21, RN-23, RN-38)
CREATE POLICY guardadas_select_propias ON public.becas_guardadas
  FOR SELECT TO authenticated
  USING (perfil_id = (SELECT auth.uid()));

-- Solo estudiantes, y los menores solo cuando el tutor ya validó (RN-38).
-- Solo se guardan oportunidades vigentes (las mismas que ve el público).
CREATE POLICY guardadas_insert_propias ON public.becas_guardadas
  FOR INSERT TO authenticated
  WITH CHECK (
    perfil_id = (SELECT auth.uid())
    AND EXISTS (
      SELECT 1 FROM public.perfiles p
      WHERE p.id = (SELECT auth.uid())
        AND p.rol = 'estudiante'
        AND (p.tramo_edad = '18_o_mas' OR p.tutor_resolucion = 'validada')
    )
    AND beca_id IN (
      SELECT b.id FROM public.becas b
      JOIN public.instituciones i ON i.id = b.institucion_id
      WHERE b.estado = 'activa' AND i.estado = 'aprobada'
        AND b.fecha_limite >= (now() AT TIME ZONE 'America/Santo_Domingo')::date
    )
  );

-- "Ya apliqué" solo sobre oportunidades vigentes (RN-22): activas, no vencidas y
-- de una institución aprobada. Desmarcar se permite siempre (RN-23).
CREATE POLICY guardadas_update_propias ON public.becas_guardadas
  FOR UPDATE TO authenticated
  USING (perfil_id = (SELECT auth.uid()))
  WITH CHECK (
    perfil_id = (SELECT auth.uid())
    AND (
      NOT ya_aplique
      OR beca_id IN (
        SELECT b.id FROM public.becas b
      JOIN public.instituciones i ON i.id = b.institucion_id
      WHERE b.estado = 'activa' AND i.estado = 'aprobada'
        AND b.fecha_limite >= (now() AT TIME ZONE 'America/Santo_Domingo')::date
      )
    )
  );

CREATE POLICY guardadas_delete_propias ON public.becas_guardadas
  FOR DELETE TO authenticated
  USING (perfil_id = (SELECT auth.uid()));

-- preferencias_notificacion (RN-30)
CREATE POLICY preferencias_select_propias ON public.preferencias_notificacion
  FOR SELECT TO authenticated
  USING (perfil_id = (SELECT auth.uid()));

-- Un menor no recibe avisos hasta que su tutor valide (RN-38).
CREATE POLICY preferencias_insert_propias ON public.preferencias_notificacion
  FOR INSERT TO authenticated
  WITH CHECK (
    perfil_id = (SELECT auth.uid())
    AND EXISTS (
      SELECT 1 FROM public.perfiles p
      WHERE p.id = (SELECT auth.uid())
        AND (p.tramo_edad = '18_o_mas' OR p.tutor_resolucion = 'validada')
    )
  );

CREATE POLICY preferencias_update_propias ON public.preferencias_notificacion
  FOR UPDATE TO authenticated
  USING (perfil_id = (SELECT auth.uid()))
  WITH CHECK (perfil_id = (SELECT auth.uid()));

-- reportes (RN-24, RN-40): la institución reportada nunca ve quién reportó.
CREATE POLICY reportes_select_propios ON public.reportes
  FOR SELECT TO authenticated
  USING (reportado_por = (SELECT auth.uid()));

CREATE POLICY reportes_select_admin ON public.reportes
  FOR SELECT TO authenticated
  USING ((SELECT privado.es_admin()));

CREATE POLICY reportes_insert_propios ON public.reportes
  FOR INSERT TO authenticated
  WITH CHECK (
    reportado_por = (SELECT auth.uid())
    AND EXISTS (
      SELECT 1 FROM public.perfiles p
      WHERE p.id = (SELECT auth.uid()) AND p.rol = 'estudiante'
    )
    AND beca_id IN (
      SELECT b.id FROM public.becas b
      JOIN public.instituciones i ON i.id = b.institucion_id
      WHERE b.estado = 'activa' AND i.estado = 'aprobada'
        AND b.fecha_limite >= (now() AT TIME ZONE 'America/Santo_Domingo')::date
    )
  );

-- ----------------------------------------------------------------------------
-- 4. Fecha de "ya apliqué" puesta por el servidor (RN-22)
-- La app solo cambia ya_aplique; el trigger pone la fecha al marcar y la borra
-- al desmarcar. Así nadie puede escribir una fecha falsa.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION privado.fijar_aplicada_en()
RETURNS TRIGGER
LANGUAGE plpgsql
SET search_path = ''
AS $$
BEGIN
  IF NEW.ya_aplique AND NOT OLD.ya_aplique THEN
    NEW.aplicada_en := now();
  ELSIF NOT NEW.ya_aplique THEN
    NEW.aplicada_en := NULL;
  ELSE
    NEW.aplicada_en := OLD.aplicada_en;
  END IF;
  RETURN NEW;
END;
$$;

REVOKE ALL ON FUNCTION privado.fijar_aplicada_en() FROM PUBLIC, anon, authenticated;

CREATE TRIGGER trg_becas_guardadas_aplicada_en
  BEFORE UPDATE ON public.becas_guardadas
  FOR EACH ROW EXECUTE FUNCTION privado.fijar_aplicada_en();

-- ----------------------------------------------------------------------------
-- 5. Índices para las columnas que usan las políticas
-- Las políticas filtran por estas columnas en cada consulta. Las demás ya tienen
-- índice: instituciones.perfil_id (UNIQUE), becas.institucion_id y
-- becas_guardadas.perfil_id (migración 1).
-- ----------------------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_reportes_reportado_por ON public.reportes(reportado_por);
