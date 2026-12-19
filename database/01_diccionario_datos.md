# Diccionario de Datos — Becify
**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas  
**Documento:** `DB-DIC-01` — Diccionario de Datos Relacional  
**Versión:** `1.2.0` (Alineada con Reglas de Negocio `RN-01` a `RN-43`; países, carreras y tutor según #47)  
**Fuente vigente del esquema:** `supabase/migrations/` (este documento la describe; `database/01_esquema_inicial.sql` queda como referencia histórica)  
**Autor:** Deurys Mercedes Batista (Líder de Base de Datos y Ciberseguridad)  
**Metodología:** Carlos Coronel & Steven Morris (*Bases de datos: Diseño, implementación y administración*)  
**Motor:** PostgreSQL 15+ / Supabase BaaS  

---

## 1. Resumen de Tablas y Cardinalidades

| Nombre de Tabla | Tipo de Entidad | Cardinalidad / Conexión | Descripción del Negocio |
| :--- | :--- | :--- | :--- |
| **`perfiles`** | Fuerte (Independiente) | 1:1 con `auth.users` | Identidad del usuario, consentimientos (`RN-07`), tramo de edad y tutor legal (`RN-38`). |
| **`instituciones`** | Débil (Especialización) | 1:0..1 con `perfiles` | Datos de entidades oferentes y ciclo de verificación institucional (`RN-09`). |
| **`becas`** | Dependiente (1:N) | N:1 con `instituciones` | Convocatorias publicadas. Nunca se eliminan físicamente (`RN-20`). |
| **`becas_guardadas`** | Asociativa (M:N) | N:1 con `perfiles`, N:1 con `becas` | Seguimiento personal, favoritos y marca *"Ya apliqué"* (`RN-21` a `RN-24`). |
| **`preferencias_notificacion`** | Débil (Especialización) | 1:1 con `perfiles` | Consentimiento granular de alertas de vencimiento y cambios (`RN-30`). |
| **`reportes`** | Dependiente (N:1) | N:1 con `becas`, N:1 con `perfiles` | Moderación posterior: reportes de oportunidades sospechosas (`RN-40`). |
| **`paises`** | Catálogo | 1:N con `beca_paises` | Países ISO 3166-1 alfa-2 con nombre en español (`RN-14`). |
| **`areas_estudio`** | Catálogo | 1:N con `carreras` | Campos amplios de la CINE-F 2013 de la UNESCO; filtro por área (`RF-18`). |
| **`carreras`** | Catálogo | N:1 con `areas_estudio`, 1:N con `beca_carreras` | Campos específicos de la CINE-F 2013; filtro por carrera (`RN-14`, `RF-18`). |
| **`beca_paises`** | Asociativa (M:N) | N:1 con `becas`, N:1 con `paises` | País o países donde se cursa la oportunidad (`RN-14`). |
| **`beca_carreras`** | Asociativa (M:N) | N:1 con `becas`, N:1 con `carreras` | Carreras cubiertas; vacía si es para *"Todas las carreras"* (`RN-14`, `RN-15`). |

---

## 2. Tipos de Datos Enumerados (Dominios Controlados)

* **`rol_usuario_enum`:** `'estudiante'`, `'institucion'`, `'admin'` (`RN-01`)
* **`nivel_academico_enum`:** `'secundaria'`, `'grado'`, `'posgrado'`, `'maestria'`, `'doctorado'` (`RN-15`)
* **`modalidad_enum`:** `'presencial'`, `'virtual'`, `'hibrida'` (`RN-14`)
* **`tipo_oportunidad_enum`:** `'beca_completa'`, `'beca_parcial'`, `'intercambio'`, `'pasantia'` (`RN-14`)
* **`estado_beca_enum`:** `'borrador'`, `'activa'`, `'cerrada'`, `'retirada'` (`RN-17`)
* **`estado_institucion_enum`:** `'pendiente'`, `'aprobada'`, `'rechazada'`, `'suspendida'`, `'dada_de_baja'` (`RN-09`)
* **`tramo_edad_enum`:** `'menor_13'`, `'entre_13_y_17'`, `'18_o_mas'` (`RN-38`). `'menor_13'` existe en el tipo pero un `CHECK` impide guardarlo: nadie menor de 13 años se registra en el MVP.
* **`tutor_resolucion_enum`:** `'pendiente'`, `'validada'`, `'no_autorizada'`, `'vencida'` (`RN-38`)

---

## 3. Catálogo Detallado de Tablas

### Tabla 1: `perfiles`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id` | `UUID` | **PK, FK** | NO | `auth.uid()` | Llave primaria vinculada a `auth.users(id)` con eliminación en cascada (`RN-08`). |
| `correo` | `VARCHAR(255)` | **UK** | NO | Ninguno | Correo electrónico único (`RN-06`). Validación regex de formato. |
| `nombre_completo` | `VARCHAR(150)` | --- | NO | Ninguno | Nombre o alias de perfil (`RN-25`). Mínimo 3 caracteres. |
| `rol` | `rol_usuario_enum` | --- | NO | `'estudiante'` | Rol único en la plataforma (`RN-01`). |
| `terminos_aceptados_en` | `TIMESTAMPTZ` | --- | NO | `NOW()` | Marca temporal de aceptación de términos (`RN-07`). |
| `version_terminos` | `VARCHAR(20)` | --- | NO | `'1.0'` | Versión de términos aceptada (`RN-07`). |
| `consentimiento_datos_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Marca temporal de casilla independiente de consentimiento de datos (`RN-07`). |
| `tramo_edad` | `tramo_edad_enum` | --- | NO | `'18_o_mas'` | Tramo de edad seleccionado al registrarse; nunca fecha exacta (`RN-38`). |
| `tutor_nombre` | `VARCHAR(150)` | --- | SÍ | `NULL` | Nombre del tutor legal. Obligatorio si `tramo_edad = 'entre_13_y_17'` (`RN-38`). |
| `tutor_correo` | `VARCHAR(255)` | --- | SÍ | `NULL` | Correo del tutor legal. Obligatorio si `tramo_edad = 'entre_13_y_17'` (`RN-38`). |
| `tutor_aviso_enviado_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Fecha de envío del correo de confirmación al tutor (`RN-38`). |
| `tutor_resolucion` | `tutor_resolucion_enum` | --- | SÍ | `NULL` | Estado de autorización del tutor: `'pendiente'`, `'validada'`, `'no_autorizada'`, `'vencida'`. Obligatorio si `tramo_edad = 'entre_13_y_17'`; un adulto no guarda ningún dato de tutor (`RN-25`, `RN-38`). |
| `tutor_resuelto_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Fecha en que el tutor respondió o venció el plazo (`RN-38`). |
| `creado_en` | `TIMESTAMPTZ` | --- | NO | `NOW()` | Fecha y hora de creación de la cuenta. |

---

### Tabla 2: `instituciones`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id` | `UUID` | **PK** | NO | `gen_random_uuid()` | Identificador único propio de la institución. |
| `perfil_id` | `UUID` | **FK, UK** | SÍ | `NULL` | Cuenta de acceso en `perfiles(id)` con `ON DELETE SET NULL` (si se da de baja la cuenta, el historial de la institución no se borra, `RN-08`). |
| `nombre` | `VARCHAR(200)` | --- | NO | Ninguno | Nombre oficial o razón social de la entidad (mínimo 3 caracteres). |
| `pais` | `VARCHAR(100)` | --- | NO | Ninguno | País de origen o sede principal. |
| `sitio_web` | `VARCHAR(300)` | --- | SÍ | `NULL` | Portal web oficial verificable: solo `https://` con dominio válido (`RN-10`, `RNF-04`). Un dominio no se repite entre instituciones vigentes. |
| `url_logo` | `VARCHAR(500)` | --- | SÍ | `NULL` | URL del logotipo (solo `https://`). Solo se cambia mientras la institución está pendiente (`RN-10`). |
| `descripcion` | `TEXT` | --- | SÍ | `NULL` | Reseña institucional y acreditaciones. |
| `estado` | `estado_institucion_enum` | --- | NO | `'pendiente'` | Estado del ciclo de verificación: `'pendiente'`, `'aprobada'`, `'rechazada'`, `'suspendida'`, `'dada_de_baja'` (`RN-09`). |
| `asignado_a` | `UUID` | **FK** | SÍ | `NULL` | Administrador asignado para revisar la solicitud (`RN-09`). |
| `verificada_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Fecha y hora en que fue resuelta por un administrador (`RN-09`). |
| `verificado_por` | `UUID` | **FK** | SÍ | `NULL` | Registro de control: admin en `perfiles(id)` que aprobó o resolvió la cuenta, con `ON DELETE SET NULL` (`RN-36`, `RN-37`). |
| `motivo_resolucion` | `TEXT` | --- | SÍ | `NULL` | Motivo de aprobación, rechazo o suspensión (`RN-09`). |

---

### Tabla 3: `becas`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id` | `UUID` | **PK** | NO | `gen_random_uuid()` | Identificador único de la oportunidad. |
| `institucion_id` | `UUID` | **FK** | NO | Ninguno | Llave foránea hacia `instituciones(id)` con `ON DELETE RESTRICT` (evita borrado en cascada, `RN-20`). |
| `titulo` | `VARCHAR(250)` | --- | NO | Ninguno | Título descriptivo de la oportunidad (mínimo 5 caracteres). |
| `descripcion` | `TEXT` | --- | NO | Ninguno | Bases completas, beneficios y requisitos del programa. |
| `nivel_academico` | `nivel_academico_enum` | --- | NO | Ninguno | `'secundaria'`, `'grado'`, `'posgrado'`, `'maestria'`, `'doctorado'` (`RN-15`). |
| `todas_las_carreras` | `BOOLEAN` | --- | NO | `FALSE` | Bandera para *"Todas las carreras"*. Obligatoria `TRUE` si nivel es `'secundaria'` (`RN-15`). Si es `FALSE`, las carreras van en `beca_carreras`. |
| `modalidad` | `modalidad_enum` | --- | NO | `'presencial'` | `'presencial'`, `'virtual'`, `'hibrida'` (`RN-14`). |
| `tipo_oportunidad` | `tipo_oportunidad_enum` | --- | NO | `'beca_completa'` | `'beca_completa'`, `'beca_parcial'`, `'intercambio'`, `'pasantia'` (`RN-14`). |
| `fecha_limite` | `DATE` | --- | NO | Ninguno | Fecha de cierre siempre obligatoria (`RN-16`). |
| `enlace_oficial` | `VARCHAR(500)` | --- | NO | Ninguno | URL oficial externa para postularse: solo `https://` con dominio válido (`RN-18`, `RNF-04`). |
| `estado` | `estado_beca_enum` | --- | NO | `'borrador'` | `'borrador'`, `'activa'`, `'cerrada'`, `'retirada'` (`RN-17`). |
| `motivo_cierre` | `TEXT` | --- | SÍ | `NULL` | Motivo de cierre (`vencimiento`, `manual`, `baja_institucion`, `RN-17`). |
| `retirada_por` | `UUID` | **FK** | SÍ | `NULL` | Admin que retiró por moderación con `ON DELETE SET NULL` (`RN-17`, `RN-40`). |
| `motivo_retiro` | `TEXT` | --- | SÍ | `NULL` | Motivo del retiro por incumplimiento de normas (`RN-17`). |
| `retirada_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Marca temporal del retiro por moderación (`RN-17`). |
| `creado_en` | `TIMESTAMPTZ` | --- | NO | `NOW()` | Marca temporal de auditoría de creación. |
| `actualizado_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Fecha de última modificación relevante (`RN-19`). |

---

### Tabla 4: `becas_guardadas`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id` | `UUID` | **PK** | NO | `gen_random_uuid()` | Identificador único del registro de seguimiento. |
| `perfil_id` | `UUID` | **FK, UK** | NO | Ninguno | FK hacia `perfiles(id)`. Parte de clave única compuesta (`RN-21`). |
| `beca_id` | `UUID` | **FK, UK** | NO | Ninguno | FK hacia `becas(id)`. Parte de clave única compuesta (`RN-21`). |
| `ya_aplique` | `BOOLEAN` | --- | NO | `FALSE` | Bandera de seguimiento: `TRUE` si el estudiante marcó *"Ya apliqué"* (`RN-22`). |
| `aplicada_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Fecha en que marcó *"Ya apliqué"*; se conserva aunque cierre la beca (`RN-22`). |
| `guardado_en` | `TIMESTAMPTZ` | --- | NO | `NOW()` | Fecha y hora en que se guardó en la lista personal. |

---

### Tabla 5: `preferencias_notificacion`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `perfil_id` | `UUID` | **PK, FK** | NO | Ninguno | Llave primaria referenciada a `perfiles(id)` (1 a 1). |
| `notificar_7_dias` | `BOOLEAN` | --- | NO | `TRUE` | Recordatorio preventivo 7 días antes del cierre (`RN-29`). |
| `notificar_24_horas` | `BOOLEAN` | --- | NO | `TRUE` | Recordatorio urgente 24 horas antes del cierre (`RN-29`). |
| `notificar_cambios_beca` | `BOOLEAN` | --- | NO | `TRUE` | Aviso por modificación relevante en oportunidad guardada (`RN-19`, `RN-29`). |

---

### Tabla 6: `reportes`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `id` | `UUID` | **PK** | NO | `gen_random_uuid()` | Identificador único del reporte (`RN-40`). |
| `beca_id` | `UUID` | **FK** | NO | Ninguno | Oportunidad reportada (`becas(id)`) con `ON DELETE RESTRICT` (evita borrar reportes en cascada, `RN-37`). |
| `reportado_por` | `UUID` | **FK** | SÍ | `NULL` | Estudiante que reportó con `ON DELETE SET NULL` (`RN-37`). |
| `motivo` | `TEXT` | --- | NO | Ninguno | Motivo del reporte (posible fraude, datos falsos, vencida, etc., `RN-40`). |
| `creado_en` | `TIMESTAMPTZ` | --- | NO | `NOW()` | Fecha y hora del reporte. |
| `resuelto_por` | `UUID` | **FK** | SÍ | `NULL` | Administrador resolutor con `ON DELETE SET NULL` (`RN-36`, `RN-37`). |
| `resolucion` | `TEXT` | --- | SÍ | `NULL` | Decisión tomada tras la revisión administrativa (`RN-40`). |
| `resuelto_en` | `TIMESTAMPTZ` | --- | SÍ | `NULL` | Marca temporal de la resolución (`RN-40`). |

---

### Tabla 7: `paises`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `codigo` | `CHAR(2)` | **PK** | NO | Ninguno | Código ISO 3166-1 alfa-2 (ej. `DO`, `US`). Evita variantes como "RD" o "República Dominicana". |
| `nombre` | `VARCHAR(100)` | **UK** | NO | Ninguno | Nombre común en español de Latinoamérica según CLDR `es_419` (el estándar de Unicode que usan Android e iOS), por ejemplo "Corea del Sur". 249 países, cargados en la migración. |

Lectura pública; nadie lo modifica desde la API (se cambia con una migración).

---

### Tabla 8: `areas_estudio`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `codigo` | `CHAR(2)` | **PK** | NO | Ninguno | Campo amplio de la CINE-F 2013 (ej. `06` TIC, `09` Salud y bienestar). |
| `nombre` | `VARCHAR(120)` | **UK** | NO | Ninguno | Nombre del área (10 áreas). |

---

### Tabla 9: `carreras`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `codigo` | `VARCHAR(4)` | **PK** | NO | Ninguno | Campo específico de la CINE-F 2013 (3 dígitos, ej. `061`). Admite 4 dígitos para agregar campos detallados (ej. `0912` Medicina) sin cambiar el esquema. |
| `area_codigo` | `CHAR(2)` | **FK** | NO | Ninguno | Área a la que pertenece (`areas_estudio`). Debe coincidir con los 2 primeros dígitos del código. |
| `nombre` | `VARCHAR(120)` | **UK** | NO | Ninguno | Nombre de la carrera o campo (26 cargados en la migración). |

---

### Tabla 10: `beca_paises`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `beca_id` | `UUID` | **PK, FK** | NO | Ninguno | Oportunidad (`becas(id)`). |
| `pais_codigo` | `CHAR(2)` | **PK, FK** | NO | Ninguno | País donde se cursa; en modalidad virtual, el país sede (`RN-14`). |

Una oportunidad activa siempre tiene al menos un país (`RN-14`). Solo la institución dueña y aprobada lo cambia, mientras la oportunidad esté en borrador o activa (`RN-11`, `RN-17`).

---

### Tabla 11: `beca_carreras`
| Campo / Atributo | Tipo de Dato | Pk / Fk / Uk | Nulo | Valor por Defecto | Descripción y Regla de Integridad |
| :--- | :--- | :---: | :---: | :--- | :--- |
| `beca_id` | `UUID` | **PK, FK** | NO | Ninguno | Oportunidad (`becas(id)`). |
| `carrera_codigo` | `VARCHAR(4)` | **PK, FK** | NO | Ninguno | Carrera cubierta (`carreras(codigo)`). |

Si la oportunidad es para *"Todas las carreras"* no lleva filas aquí (`RN-15`); si no, una oportunidad activa tiene al menos una carrera (`RN-14`). Mismos permisos que `beca_paises`.

**Coherencia (`RN-14`, `RN-15`):** la revisan constraint triggers `DEFERRABLE INITIALLY IMMEDIATE` sobre `becas`, `beca_paises` y `beca_carreras`. En una consulta normal se revisa al final de cada sentencia; dentro de las funciones de abajo, al final de la operación completa.

---

## 4. Funciones de la API

Se llaman con `supabase.rpc(...)`. Son `SECURITY INVOKER` (RLS decide si quien llama puede editar la oportunidad) y solo las puede ejecutar `authenticated`. Reemplazan la lista completa en una sola operación: si el resultado no cumple `RN-14` o `RN-15`, no se guarda nada.

| Función | Parámetros | Qué hace |
| :--- | :--- | :--- |
| `guardar_paises_beca` | `p_beca_id UUID`, `p_paises TEXT[]` | Deja exactamente esos países (códigos ISO; máximo 50). |
| `guardar_carreras_beca` | `p_beca_id UUID`, `p_todas_las_carreras BOOLEAN`, `p_carreras TEXT[]` | Marca o desmarca *"Todas las carreras"* y deja exactamente esas carreras (máximo 100). Es la única 
| `mi_institucion_id` | — | Devuelve el id de la institución de la cuenta actual (en cualquier estado) o `NULL`. Sirve porque `instituciones.perfil_id` no se expone a la app. |forma de cambiar entre *"Todas las carreras"* y carreras específicas en una oportunidad activa. |

**Errores:** los mensajes están en español. Un permiso que falta da `42501`; un código que no está en el catálogo, `23503` (*"País no válido: XX"*, *"Carrera no válida: 999"*); un parámetro fuera de límite, `22023`; y una oportunidad que no cumple `RN-14` o `RN-15`, `23514`.

**Columnas que la app no lee:** `instituciones.perfil_id`, `asignado_a`, `verificada_en`, `verificado_por` y `motivo_resolucion`; `becas.retirada_por` y `reportes.resuelto_por` (migración 6). En esas tres tablas la app pide las columnas por nombre: `select('*')` devuelve "permission denied".

**Flujo para publicar:** la app crea la oportunidad en `borrador`, llama `guardar_paises_beca` y `guardar_carreras_beca`, y después cambia el estado a `activa`.
