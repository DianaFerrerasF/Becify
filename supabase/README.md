# Base de datos de Becify (Supabase)

Esta carpeta guarda el esquema de la base de datos como **migraciones versionadas** (RNF-05). Una base vacía queda igual que `becify-dev` aplicando solo estas migraciones.

| Carpeta o archivo | Qué contiene |
| :--- | :--- |
| `migrations/` | Cambios del esquema, en orden. El nombre empieza con la fecha y hora (`AAAAMMDDHHMMSS_descripcion.sql`). |
| `tests/database/` | Pruebas pgTAP de RLS, restricciones y funciones. |
| `seed.sql` | Datos de ejemplo **solo para la base local**. No se aplica en la nube. |
| `config.jsonc` | Configuración de la CLI de Supabase para el entorno local. |

> `database/01_esquema_inicial.sql` y `database/02_pruebas_y_semillas.sql` son **históricos** (no se ejecutan). Lo vigente está aquí. La descripción de cada tabla y columna está en [`database/01_diccionario_datos.md`](../database/01_diccionario_datos.md).

---

## 1. Requisitos

- [Supabase CLI](https://supabase.com/docs/guides/local-development/cli/getting-started) (versión 3 o mayor).
- Docker Desktop abierto, solo para la base local.
- Para `becify-dev`: sesión iniciada con `supabase login` y el proyecto vinculado con `supabase link`. La contraseña de la base **nunca** va en el repositorio.

> La CLI apunta a la **base local** por defecto. Para la nube hay que agregar `--remote`.

---

## 2. Trabajar en local

```bash
supabase start        # levanta la base local (Docker)
supabase db reset     # borra la base local, aplica todas las migraciones y el seed
supabase test db      # corre las pruebas pgTAP
supabase stop         # apaga la base local
```

## 3. Crear una migración nueva

1. Crear el archivo:
   ```bash
   supabase migration new descripcion_corta
   ```
2. Escribir el cambio en SQL. Toda tabla nueva lleva `ENABLE ROW LEVEL SECURITY`, sus políticas, `REVOKE ALL` y los `GRANT` mínimos que necesite **en la misma migración**, para que nunca exista sin RLS ni con más permisos de los necesarios.
3. Agregar o ajustar pruebas en `tests/database/`.
4. Probar en local con `supabase db reset` y `supabase test db`. Todas las pruebas deben pasar.
5. Actualizar el diccionario de datos y abrir el PR. La migración se aplica en la nube **solo después de fusionar**.

## 4. Aplicar en `becify-dev`

Siempre desde `develop` actualizado y siempre primero en modo de prueba:

```bash
git checkout develop
git pull
supabase db push --remote --dry-run   # muestra qué se aplicaría, sin cambiar nada
supabase db push --remote             # aplica (pide confirmación)
supabase migration list --remote      # Local y Remote deben coincidir
```

Después, revisar el **Security Advisor** del panel de Supabase: no debe quedar ningún aviso.

> Algunas redes (por ejemplo, el wifi de la universidad) bloquean los puertos de la base (5432 y 6543). Si la conexión se corta en `Initialising login role...`, usa otra red.

## 5. Revertir un cambio

Supabase **no** tiene migraciones "hacia atrás". Para deshacer algo:

- **Si la migración todavía no está en `becify-dev`:** corregir el archivo y volver a probar con `supabase db reset`.
- **Si ya está aplicada en `becify-dev`:** **nunca** editar ni borrar ese archivo. Se crea una **migración nueva** que deshaga el cambio (por ejemplo, `DROP` de lo que se agregó, o restaurar la política anterior), con sus pruebas, y se sigue el flujo normal (PR → fusión → `db push`).
- **Si borrar algo pierde datos** (una columna o tabla con información): antes de aplicarlo, sacar una copia (ver el Issue de copias de seguridad, #77) y coordinarlo con el equipo.
- `supabase migration repair` solo corrige el **registro** de migraciones aplicadas, no el esquema. Usarlo solo si `migration list` muestra una diferencia que no corresponde a un cambio real.

---

## 6. Políticas RLS por tabla

RLS está activo en **todas** las tablas de `public`. Si una tabla no tiene política para una acción, esa acción está **prohibida** para `anon` y `authenticated`. Además, los permisos por columna limitan qué campos se pueden crear o editar. Las funciones de apoyo viven en el esquema `privado` (no expuesto por la API).

**Leyenda:** *visitante* = `anon` · *usuario* = `authenticated` · *institución aprobada* = su perfil es dueño de una institución en estado `aprobada` · *admin* = `privado.es_admin()`.

| Tabla | Leer | Crear | Editar | Borrar |
| :--- | :--- | :--- | :--- | :--- |
| `perfiles` | El propio perfil; admin todos | — (lo crea el registro, #39) | Solo el nombre (`nombre_completo`) del propio perfil | — |
| `instituciones` | Visitante: aprobadas. Usuario: aprobadas, la propia y admin todas | Usuario con rol `institucion`, en estado `pendiente` | Descripción de la propia, si está `pendiente` o `aprobada`; logo, solo si está `pendiente` (RN-10) | — (al borrar la cuenta, un trigger cierra sus oportunidades, RN-08) |
| `becas` | Visitante: activas, vigentes y de institución aprobada. Usuario: además las de su institución, las que guardó y admin todas | Institución aprobada, en `borrador`; se publica después de guardar países y carreras (RN-14) | Institución aprobada, sobre `borrador` o `activa` (puede pasarla a `cerrada`) | — (nunca se borran, RN-20) |
| `beca_paises`, `beca_carreras` | Si se puede ver la oportunidad | Institución aprobada dueña, en `borrador` o `activa` | — | Igual que crear |
| `paises`, `areas_estudio`, `carreras` | Todos (catálogos) | — (solo por migración) | — | — |
| `becas_guardadas` | Las propias | Estudiante adulto o con tutor validado, sobre una oportunidad visible | Las propias (no marcar "Ya apliqué" si la oportunidad ya no está activa) | Las propias |
| `preferencias_notificacion` | Las propias | Adulto o con tutor validado | Las propias | — |
| `reportes` | Los propios; admin todos | Estudiante, sobre una oportunidad visible | — | — |

En `instituciones` la app debe pedir las columnas por nombre: `select('*')` da *permission denied*, porque algunas columnas no se exponen.

**Funciones que usa la app (`supabase.rpc`)**, solo para `authenticated` y con los permisos de quien llama (RLS se aplica igual):

- `guardar_paises_beca(p_beca_id, p_paises)`
- `guardar_carreras_beca(p_beca_id, p_todas_las_carreras, p_carreras)`

Además de RLS, varias reglas se validan con restricciones (`CHECK`) y triggers: transiciones de estado (RN-17), fecha límite (RN-16), `actualizado_en` (RN-19), coherencia de países y carreras (RN-14, RN-15), edad y tutor (RN-38). El detalle está en el diccionario de datos y en los comentarios de cada migración.

**Fuera de las migraciones:** `becify-dev` tiene la función `public.rls_auto_enable()` y el trigger de eventos `ensure_rls`, creados por Supabase, que activan RLS en toda tabla nueva de `public`. No sustituyen a las migraciones: cada tabla nueva igual debe activar RLS en su migración. Para comprobarlo en otro proyecto: `select evtname from pg_event_trigger where evtname = 'ensure_rls';`

**Pendiente:** las acciones del administrador (aprobar instituciones, retirar oportunidades, resolver reportes) todavía no tienen políticas de escritura. Se definen junto con DEC-49 (dónde trabaja el administrador).
