# Contrato de datos entre la app y Supabase

**Proyecto:** Becify · **Issue:** #73 · **Responsable:** Deurys Mercedes Batista · **Revisión de la app:** Diana Ferreras

Este documento dice **qué puede leer y escribir la app** en cada tabla y función de Supabase, con qué tipos y qué valida el servidor. La fuente es el esquema aplicado en `becify-dev` (migraciones de `supabase/migrations/`). La descripción de cada columna está en [`database/01_diccionario_datos.md`](../database/01_diccionario_datos.md) y el resumen de RLS en [`supabase/README.md`](../supabase/README.md).

> **Regla general:** si una columna o acción no aparece aquí como permitida, el servidor la rechaza. La app no debe depender de validaciones propias para la seguridad: el servidor siempre tiene la última palabra.
>
> **Pedir columnas por nombre.** En `becas`, `instituciones` y `reportes` hay columnas que la app no puede leer, así que `select('*')` devuelve "permission denied". Pide siempre las columnas que necesitas, por ejemplo `select('id, titulo, fecha_limite')`.
>
> Este documento ya incluye la **migración 6** (`20261219060000_institucion_propia_y_minimizacion.sql`, PR #123).

---

## 1. Roles

| Rol en el contrato | Rol en Supabase | Quién es |
| :--- | :--- | :--- |
| **Visitante** | `anon` | Cualquiera sin sesión (explora sin cuenta, RF-13). |
| **Estudiante** | `authenticated` con `perfiles.rol = 'estudiante'` | Usuario con sesión. Si es menor (13 a 17), muchas acciones esperan a que el tutor valide (`tutor_resolucion = 'validada'`). |
| **Institución** | `authenticated` con `perfiles.rol = 'institucion'` | Solo publica si su institución está `aprobada`. |
| **Admin** | `authenticated` con `perfiles.rol = 'admin'` | Hoy solo tiene **lectura** ampliada. Sus acciones de escritura están pendientes (DEC-49). |

La app nunca usa la clave `service_role`. Solo la clave publicable (`anonKey`).

---

## 2. Valores fijos (enums)

| Tipo | Valores |
| :--- | :--- |
| `rol_usuario_enum` | `estudiante`, `institucion`, `admin` |
| `tramo_edad_enum` | `entre_13_y_17`, `18_o_mas` (`menor_13` existe pero el servidor lo rechaza) |
| `tutor_resolucion_enum` | `pendiente`, `validada`, `no_autorizada`, `vencida` |
| `estado_institucion_enum` | `pendiente`, `aprobada`, `rechazada`, `suspendida`, `dada_de_baja` |
| `estado_beca_enum` | `borrador`, `activa`, `cerrada`, `retirada` |
| `nivel_academico_enum` | `secundaria`, `grado`, `posgrado`, `maestria`, `doctorado` |
| `modalidad_enum` | `presencial`, `virtual`, `hibrida` |
| `tipo_oportunidad_enum` | `beca_completa`, `beca_parcial`, `intercambio`, `pasantia` |

---

## 3. Tablas

Columnas marcadas con **L** se pueden leer, **C** enviar al crear y **E** enviar al editar. Las demás las llena el servidor.

### 3.1 `becas` (oportunidades)

| Columna | Tipo | L | C | E | Validación del servidor |
| :--- | :--- | :-: | :-: | :-: | :--- |
| `id` | uuid | ✔ | | | Lo genera el servidor. |
| `institucion_id` | uuid | ✔ | ✔ | | Debe ser la institución propia y aprobada (RLS). |
| `titulo` | varchar(250) | ✔ | ✔ | ✔ | Mínimo 5 caracteres. |
| `descripcion` | text | ✔ | ✔ | ✔ | Entre 1 y 10 000 caracteres. |
| `nivel_academico` | enum | ✔ | ✔ | ✔ | Si es `secundaria`, `todas_las_carreras` debe ser `true` (RN-15). |
| `todas_las_carreras` | boolean | ✔ | ✔ | ✔* | *Para cambiarlo en una beca activa, usar `guardar_carreras_beca`. |
| `modalidad` | enum | ✔ | ✔ | ✔ | Por defecto `presencial`. |
| `tipo_oportunidad` | enum | ✔ | ✔ | ✔ | Por defecto `beca_completa`. |
| `fecha_limite` | date | ✔ | ✔ | ✔ | No puede ser pasada al publicar (RN-16). Se interpreta en hora de República Dominicana. |
| `enlace_oficial` | varchar(500) | ✔ | ✔ | ✔ | Debe empezar con `https://` y tener un dominio válido (RN-18). |
| `estado` | enum | ✔ | ✔ | ✔ | Al crear, solo `borrador`: crear en `activa` falla porque todavía no tiene países (RN-14). Se publica con el flujo de la sección 4. Transiciones permitidas en la sección 5. |
| `motivo_cierre` | text | ✔ | | ✔ | Obligatorio al pasar a `cerrada`. Máximo 1000. |
| `motivo_retiro`, `retirada_en` | text / timestamptz | ✔ | | | Los llena el admin al retirar. |
| `retirada_por` | uuid | | | | Id del admin. **No se lee** desde la app (migración 6). |
| `creado_en` | timestamptz | ✔ | | | Fecha del borrador, **no** de publicación. |
| `actualizado_en` | timestamptz | ✔ | | | La pone el servidor en cada cambio (RN-19). |

**Quién ve qué:**
- **Visitante:** solo `activa`, con fecha límite vigente y de institución aprobada.
- **Estudiante:** lo mismo, más las que guardó (aunque ya estén cerradas o retiradas, para explicarle por qué).
- **Institución:** además todas las propias, en cualquier estado.
- **Nunca se borran** (RN-20): no hay `DELETE`.

### 3.2 `beca_paises` y `beca_carreras`

| Columna | Tipo | L | Validación |
| :--- | :--- | :-: | :--- |
| `beca_id` | uuid | ✔ | Debe ser una oportunidad visible. |
| `pais_codigo` | char(2) | ✔ | Código ISO del catálogo `paises`. |
| `carrera_codigo` | varchar(4) | ✔ | Código del catálogo `carreras`. |

- **Leer:** si se puede ver la oportunidad.
- **Escribir:** **usar siempre las funciones** `guardar_paises_beca` y `guardar_carreras_beca` (sección 4). Insertar o borrar filas sueltas puede fallar en una beca activa, porque la regla "al menos un país y una carrera" se revisa en cada sentencia.

### 3.3 Catálogos: `paises`, `areas_estudio`, `carreras`

Solo lectura para todos. Se cambian únicamente con migraciones.

| Tabla | Columnas | Notas |
| :--- | :--- | :--- |
| `paises` | `codigo` char(2), `nombre` varchar(100) | 249 países, nombres comunes en español (CLDR es-419). |
| `areas_estudio` | `codigo` char(2), `nombre` varchar(120) | 10 áreas de la CINE-F 2013. |
| `carreras` | `codigo` varchar(4), `area_codigo` char(2), `nombre` varchar(120) | 26 campos; en la app se pueden mostrar como "Área de estudio". |

Conviene guardarlos en caché en la app: cambian muy poco.

### 3.4 `instituciones`

| Columna | Tipo | L | C | E | Validación |
| :--- | :--- | :-: | :-: | :-: | :--- |
| `id` | uuid | ✔ | | | |
| `perfil_id` | uuid | | ✔ | | Debe ser el usuario actual. **No se puede leer** (ver nota). |
| `nombre` | varchar(200) | ✔ | ✔ | | Mínimo 3. Único sin distinguir mayúsculas. |
| `pais` | varchar(100) | ✔ | ✔ | | Texto libre (pendiente pasarlo al catálogo). |
| `sitio_web` | varchar(300) | ✔ | ✔ | | `https://` válido. Dominio único. |
| `url_logo` | varchar(500) | ✔ | ✔ | ✔ | `https://` válido. Solo se cambia mientras está `pendiente` (RN-10). |
| `descripcion` | text | ✔ | ✔ | ✔ | Máximo 2000. |
| `estado` | enum | ✔ | | | Nace `pendiente`. Lo cambia el admin. |
| `asignado_a`, `verificada_en`, `verificado_por`, `motivo_resolucion` | | | | | Internos del admin. Hoy no se leen. |

- **Crear:** solo un usuario con rol `institucion`, y una institución por cuenta.
- **Ver:** visitante solo aprobadas; usuario además la propia.
- **Institución propia:** como `perfil_id` no se puede leer, la app obtiene el id de su institución con `supabase.rpc('mi_institucion_id')` (sección 4) y después la consulta por `id`.

### 3.5 `perfiles`

| Columna | Tipo | L (propio) | E | Validación |
| :--- | :--- | :-: | :-: | :--- |
| `id` | uuid | ✔ | | Igual a `auth.users.id`. |
| `correo` | varchar(255) | ✔ | | Formato válido. Único. |
| `nombre_completo` | varchar(150) | ✔ | ✔ | Mínimo 3. |
| `rol` | enum | ✔ | | Lo fija el registro. |
| `terminos_aceptados_en`, `version_terminos`, `consentimiento_datos_en` | | ✔ | | Registro de aceptación. |
| `tramo_edad` | enum | ✔ | | `menor_13` rechazado (RN-38). |
| `tutor_nombre`, `tutor_correo` | varchar | ✔ | | Obligatorios si es menor; prohibidos si es adulto. |
| `tutor_resolucion`, `tutor_aviso_enviado_en`, `tutor_resuelto_en` | | ✔ | | Los maneja el flujo del tutor (#41). |
| `creado_en` | timestamptz | ✔ | | |

- Cada usuario lee **solo su perfil**. No hay `INSERT` desde la app: el perfil lo crea el registro (#39).

### 3.6 `becas_guardadas`

| Columna | Tipo | L | C | E | Validación |
| :--- | :--- | :-: | :-: | :-: | :--- |
| `id` | uuid | ✔ | | | |
| `perfil_id` | uuid | ✔ | ✔ | | Debe ser el usuario actual. |
| `beca_id` | uuid | ✔ | ✔ | | Solo oportunidades activas y vigentes. No se guarda dos veces. |
| `ya_aplique` | boolean | ✔ | | ✔ | No se puede marcar si la oportunidad ya no está activa. |
| `aplicada_en` | timestamptz | ✔ | | | La pone el servidor al marcar "Ya apliqué". |
| `guardado_en` | timestamptz | ✔ | | | |

- Solo estudiantes adultos o con tutor validado. Cada uno ve y borra **solo las suyas**.

### 3.7 `preferencias_notificacion`

| Columna | Tipo | L | C | E |
| :--- | :--- | :-: | :-: | :-: |
| `perfil_id` | uuid | ✔ | ✔ | |
| `notificar_7_dias` | boolean | ✔ | ✔ | ✔ |
| `notificar_24_horas` | boolean | ✔ | ✔ | ✔ |
| `notificar_cambios_beca` | boolean | ✔ | ✔ | ✔ |

- Una fila por usuario. Solo adultos o con tutor validado. Todo `true` por defecto.

### 3.8 `reportes`

| Columna | Tipo | L | C | Validación |
| :--- | :--- | :-: | :-: | :--- |
| `id` | uuid | ✔ | | |
| `beca_id` | uuid | ✔ | ✔ | Solo oportunidades visibles. Un reporte por estudiante y oportunidad. |
| `reportado_por` | uuid | ✔ | ✔ | Debe ser el usuario actual. |
| `motivo` | text | ✔ | ✔ | Entre 5 y 1000 caracteres. |
| `creado_en`, `resolucion`, `resuelto_en` | | ✔ | | Los llena el admin. |
| `resuelto_por` | uuid | | | Id del admin. **No se lee** desde la app (migración 6). |

- Solo estudiantes. Cada uno ve **solo los suyos**.
- **Menor sin tutor validado:** hoy sí puede reportar, aunque no puede guardar oportunidades. **Decisión:** debe esperar a que el tutor valide, igual que para guardar. El cambio de esquema va en #134; hasta entonces, la app debe ocultar o desactivar el botón de reportar en ese caso.

### 3.9 Columnas que pueden venir vacías (`NULL`)

Para definir los modelos en Dart, estas columnas que la app lee pueden ser `NULL`. Todas las demás columnas legibles siempre traen valor.

| Tabla | Columnas que pueden ser `NULL` |
| :--- | :--- |
| `becas` | `motivo_cierre`, `motivo_retiro`, `retirada_en`, `actualizado_en` (hasta la primera edición) |
| `instituciones` | `sitio_web`, `url_logo`, `descripcion` |
| `perfiles` | `consentimiento_datos_en`, `tutor_nombre`, `tutor_correo`, `tutor_resolucion`, `tutor_aviso_enviado_en`, `tutor_resuelto_en` (los datos del tutor solo existen si es menor) |
| `becas_guardadas` | `aplicada_en` (hasta marcar "Ya apliqué") |
| `reportes` | `reportado_por` (si se borró la cuenta de quien reportó), `resolucion`, `resuelto_en` |

---

## 4. Funciones (RPC)

Se llaman con `supabase.rpc('nombre', params: {...})`. Solo para usuarios con sesión. Se ejecutan con los permisos de quien llama, así que RLS aplica igual.

| Función | Parámetros | Qué hace |
| :--- | :--- | :--- |
| `guardar_paises_beca` | `p_beca_id` uuid, `p_paises` text[] | Deja exactamente esos países (máximo 50). Ignora repetidos y mayúsculas. |
| `guardar_carreras_beca` | `p_beca_id` uuid, `p_todas_las_carreras` boolean, `p_carreras` text[] | Marca "Todas las carreras" o deja exactamente esas carreras (máximo 100). Es la única forma de cambiar entre los dos modos en una beca activa. |
| `mi_institucion_id` | — | Devuelve el id de la institución de la cuenta actual, en cualquier estado, o `NULL` si no tiene (por ejemplo, un estudiante). |

**Flujo para publicar:** crear la beca en `borrador` → `guardar_paises_beca` → `guardar_carreras_beca` → cambiar `estado` a `activa`.

---

## 5. Reglas que valida el servidor

| Regla | Qué pasa |
| :--- | :--- |
| Transiciones de estado (RN-17) | La institución puede: `borrador → activa`, `borrador → cerrada` y `activa → cerrada` (con motivo). No puede volver a `borrador`, reabrir una `cerrada` ni tocar una `retirada`. |
| Fecha límite (RN-16) | No se publica ni se deja activa una oportunidad con fecha pasada. Las vencidas dejan de verse en el listado. |
| Coherencia (RN-14, RN-15) | Una beca activa tiene al menos un país y, salvo "Todas las carreras", al menos una carrera. |
| Edad y tutor (RN-38) | Sin menores de 13. Menor siempre con datos del tutor y resolución; adulto sin datos de tutor. |
| `actualizado_en` (RN-19) | Lo pone el servidor; la app no lo envía. |

---

## 6. Errores

Los mensajes de las funciones y triggers vienen en español y se pueden mostrar al usuario. Los códigos útiles para la app:

| Código | Significa | Qué mostrar |
| :--- | :--- | :--- |
| `42501` | Sin permiso (RLS o regla) | "No puedes hacer esto." Revisar sesión y rol. |
| `23514` | Falla un `CHECK` o regla de negocio | El mensaje del servidor, o uno propio según el campo. |
| `23505` | Valor repetido (ya guardada, ya reportada, nombre o dominio de institución en uso) | "Ya existe." |
| `23503` | Código que no está en un catálogo | "Elige una opción de la lista." |
| `22023` | Parámetro fuera de límite (por ejemplo, más de 50 países) | El mensaje del servidor. |

**Leer sin permiso:** depende de si el rol tiene permiso sobre la tabla.
- Si no lo tiene, da `42501`. Por ejemplo, un visitante que lee `perfiles`, `becas_guardadas` o `reportes`.
- Si lo tiene pero RLS filtra las filas, no da error: devuelve una lista vacía. Por ejemplo, un estudiante que pide la oportunidad guardada de otro.

**Ediciones sin efecto:** editar una fila que RLS no deja editar (una beca ajena o cerrada, o intentar reabrirla) **no da error: cambia 0 filas**. La app debe usar `.update(...).select('id')` y tratar la lista vacía como "No se guardó".

---

## 7. Lo que valida solo la app

Estos puntos los valida la app y el servidor no los revisa, así que no son una barrera de seguridad:

- **Aviso si el dominio del enlace oficial no coincide con el de la institución** (DEC-22). Es un aviso, no un bloqueo, y todavía no existe en el servidor.
- **Que el correo del tutor sea distinto del correo del propio menor.** Hoy el servidor solo revisa el formato; lo exigirá con #134.
- **Confirmaciones antes de acciones que no se deshacen**, como cerrar una oportunidad.
- **Ocultar el botón de reportar a un menor sin tutor validado**, hasta que el servidor lo exija (#134).

Los campos obligatorios y formatos (largo del título, `https://`, formato de correo) también se validan en el formulario para avisar antes de enviar, pero esos sí los revisa el servidor (secciones 3 y 5).

## 8. Pendiente (no forma parte del contrato todavía)

- Leer `verificada_en` de instituciones aprobadas (DB-6).
- Acciones del admin: aprobar instituciones, retirar oportunidades, resolver reportes (DEC-49).
- Cambios de #82: varios niveles por oportunidad, hora de la fecha límite, `publicada_en` y fechas opcionales.
- Condición del postulante y correo de postulación (#15).
- Logos en Storage y token del dispositivo para notificaciones push.

---

## 9. Registro de cambios

| Fecha | Cambio | Afecta a la app |
| :--- | :--- | :--- |
| 2026-12-25 | Correcciones de la revisión: crear solo en `borrador`, ediciones sin efecto, columnas que pueden ser `NULL`, lectura sin permiso, lo que valida solo la app y la decisión sobre los reportes de menores. | Sí: usar `.update(...).select('id')` y modelos con campos opcionales. |
| 2026-12-19 | Migración 6: función `mi_institucion_id()`; `becas.retirada_por` y `reportes.resuelto_por` dejan de leerse. | Sí: en `becas` y `reportes` hay que pedir las columnas por nombre. |
| 2026-12-08 | Migración 5: `paises`, `carreras`, `areas_estudio`, `beca_paises`, `beca_carreras` y las dos funciones RPC. Se eliminan `becas.pais` y `becas.area_estudio`. | Sí: países y carreras se leen de las tablas nuevas y se guardan con las funciones. |
| 2026-12-08 | Migración 4: políticas de lectura unificadas. | No cambia lo que la app puede hacer. |
| 2026-12-07 | Migraciones 1 a 3: esquema inicial, RLS, permisos por columna, validaciones y triggers. | Base del contrato. |
| 2026-12-19 | Primera versión de este documento. | — |
