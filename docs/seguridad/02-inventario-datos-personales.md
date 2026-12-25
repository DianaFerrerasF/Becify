# Inventario de datos personales

**Proyecto:** Becify · **Issue:** #75 · **Responsable:** Deurys Mercedes Batista · **Revisión de pantallas:** Diana Ferreras

Registro de **qué datos personales guarda Becify, para qué, quién los ve, cuánto tiempo y cómo se borran**. Aplica a la base de datos de Supabase (`becify-dev`) según las migraciones de `supabase/migrations/`.

> ⚠️ **No sustituye la consulta legal de #42.** Las leyes 172-13 (datos personales) y 136-03 (menores) aplican. Las bases legales y los plazos de este documento son una **propuesta técnica** que el abogado debe confirmar. No somos abogados.

**Leyenda de la columna "Menor":** 🧒 dato de un menor de edad · 👤 dato del tutor (un tercero que no es usuario).

---

## 1. Regla del equipo

1. **Ningún usuario ve datos personales de otra persona.** Cada estudiante ve solo su perfil, sus guardados, sus preferencias y sus reportes (RLS, probado en `supabase/tests/`).
2. **Las instituciones no ven a los estudiantes.** No saben quién guardó, marcó "Ya apliqué" o reportó sus oportunidades.
3. **El equipo de desarrollo accede solo cuando es necesario**, con mínimo privilegio: nunca con la clave `service_role` desde la app, nunca copiando datos reales a la base local (el seed usa datos inventados) y dejando registro en el Issue o PR que justificó el acceso.
4. **Minimización:** no se pide fecha de nacimiento (solo tramo de edad), ni documentos, ni calificaciones, ni datos sensibles (salud, religión, etc.).

---

## 2. Inventario por tabla

### 2.1 `auth.users` (Supabase Auth)

| Dato | Finalidad | Base legal (propuesta) | Quién lo ve | Retención (propuesta) | Cómo se borra | Menor |
| :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| Correo electrónico | Iniciar sesión y recuperar la cuenta | Consentimiento al registrarse (términos) | El propio usuario; el equipo solo en el panel de Supabase | Mientras exista la cuenta | Al borrar la cuenta | 🧒 |
| Contraseña (solo el hash) | Autenticación | Ídem | Nadie (Supabase guarda solo el hash) | Ídem | Ídem | 🧒 |
| Fechas de registro y último acceso, sesiones (IP y navegador) | Seguridad de la sesión | Interés legítimo de seguridad | Solo el equipo en el panel | Según los registros de Supabase | Automático por Supabase; las sesiones se borran con la cuenta | 🧒 |
| Datos que envía Google al iniciar sesión (RN-04): nombre, enlace a la foto, correo e identificador de la cuenta, en los metadatos del usuario | Solo el correo y el identificador sirven para iniciar sesión | Consentimiento al elegir Google | Solo el equipo en el panel | **Decisión:** el nombre y la foto no se usan, y la foto se borra para todos los usuarios, no solo para menores (RN-25). Se implementa en #99 | Al borrar la cuenta | 🧒 |

### 2.2 `public.perfiles`

| Dato | Finalidad | Base legal (propuesta) | Quién lo ve | Retención (propuesta) | Cómo se borra | Menor |
| :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| `correo` | Copia del correo de la cuenta (un correo = una cuenta, RN-06) | Consentimiento | El propio usuario; admin | Mientras exista la cuenta | En cascada al borrar `auth.users` | 🧒 |
| `nombre_completo` | Saludar y mostrar el perfil | Consentimiento | El propio usuario; admin | Ídem | Ídem | 🧒 |
| `rol` | Permisos (estudiante, institución, admin) | Ejecución del servicio | El propio usuario; admin | Ídem | Ídem | 🧒 |
| `tramo_edad` | Saber si hace falta tutor (RN-38) sin pedir la fecha de nacimiento | Obligación legal (Ley 136-03) | El propio usuario; admin | Ídem | Ídem | 🧒 |
| `terminos_aceptados_en`, `version_terminos`, `consentimiento_datos_en` | Demostrar el consentimiento | Obligación legal (Ley 172-13) | El propio usuario; admin | Ídem (ver pendiente 4.3) | Ídem | 🧒 |
| `tutor_nombre` | Identificar al tutor en el correo de confirmación | Obligación legal (Ley 136-03) | El menor; admin | Hasta que el tutor responda o venza el plazo; luego mientras exista la cuenta | Con la cuenta; si el tutor no autoriza o vence, se borra la cuenta (#41) | 👤 |
| `tutor_correo` | Enviar la confirmación al tutor | Ídem | Ídem | Ídem | Ídem | 👤 |
| `tutor_resolucion`, `tutor_aviso_enviado_en`, `tutor_resuelto_en` | Registrar la autorización del tutor | Ídem | Ídem | Ídem | Ídem | 🧒 👤 |
| `creado_en` | Auditoría | Interés legítimo | El propio usuario; admin | Ídem | Ídem | 🧒 |

### 2.3 `public.becas_guardadas`

| Dato | Finalidad | Base legal (propuesta) | Quién lo ve | Retención (propuesta) | Cómo se borra | Menor |
| :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| Oportunidades guardadas (`perfil_id`, `beca_id`, `guardado_en`) | Lista personal del estudiante | Consentimiento | **Solo el propio estudiante** | Hasta que la quite o borre la cuenta | Al quitarla, o en cascada al borrar la cuenta | 🧒 |
| `ya_aplique`, `aplicada_en` | Seguimiento personal y detener recordatorios | Consentimiento | **Solo el propio estudiante** | Ídem | Ídem | 🧒 |

### 2.4 `public.preferencias_notificacion`

| Dato | Finalidad | Base legal (propuesta) | Quién lo ve | Retención (propuesta) | Cómo se borra | Menor |
| :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| `notificar_7_dias`, `notificar_24_horas`, `notificar_cambios_beca` | Decidir qué recordatorios enviar | Consentimiento | Solo el propio usuario | Mientras exista la cuenta | En cascada al borrar la cuenta | 🧒 |

### 2.5 `public.reportes`

| Dato | Finalidad | Base legal (propuesta) | Quién lo ve | Retención (propuesta) | Cómo se borra | Menor |
| :--- | :--- | :--- | :--- | :--- | :--- | :-: |
| `reportado_por` | Saber quién reportó y evitar reportes repetidos | Interés legítimo (moderación, RN-40) | El propio estudiante; admin | Mientras exista la cuenta | Al borrar la cuenta pasa a `NULL`: el reporte queda **anónimo** para no perder la moderación | 🧒 |
| `motivo` | Revisar la irregularidad | Ídem | Ídem | Mientras exista la oportunidad. Si la institución se da de baja, 2 años después de la baja (RN-37 y DEC-07, plazo provisional hasta #42) | Hoy no se borra: falta la purga a los 2 años (sección 3). **No debe contener datos personales** (aviso en el formulario) | 🧒 |

### 2.6 `public.instituciones` (datos de contacto)

Son datos **de una organización**, no de una persona, salvo el vínculo con la cuenta.

| Dato | Finalidad | Quién lo ve | Cómo se borra |
| :--- | :--- | :--- | :--- |
| `perfil_id` (cuenta que la administra) | Saber quién puede publicar | Nadie desde la app; admin en el panel | Al borrar la cuenta pasa a `NULL` y un trigger cierra sus oportunidades (RN-08) |
| `nombre`, `pais`, `sitio_web`, `url_logo`, `descripcion` | Mostrar la institución verificada | Todos, si está aprobada | Se conservan como historial público de las oportunidades publicadas |
| `asignado_a`, `verificado_por` (admins) | Auditoría de la verificación | Admin | Pasan a `NULL` si se borra la cuenta del admin |

### 2.7 Columnas de auditoría del admin en `becas` y `reportes`

`becas.retirada_por` y `reportes.resuelto_por` guardan el identificador del admin que actuó (RN-36, RN-37). Desde la migración 6 **no se leen desde la app**; solo el equipo los consulta en el panel. Pasan a `NULL` si se borra la cuenta de ese admin.

---

## 3. Proceso de borrado de cuenta y datos

**Hoy, en la base de datos** (comprobado en las restricciones de `becify-dev`):

1. Se borra el usuario en `auth.users` (Supabase Auth).
2. En cascada se borran `perfiles` (incluidos los datos del tutor), `becas_guardadas` y `preferencias_notificacion`.
3. En `reportes`, `reportado_por` pasa a `NULL` (el reporte queda anónimo).
4. Si era una institución, `instituciones.perfil_id` pasa a `NULL` y sus oportunidades abiertas se cierran con motivo `baja_institucion`.

**Falta construir** (no hay Issue de backend todavía):

- Que el **usuario** pueda borrar su cuenta desde la app (RF-08, historia HU-12 del Product Backlog). Borrar en `auth.users` requiere la clave `service_role`, así que debe hacerse con una **Edge Function** que verifique la sesión, borre la cuenta y no exponga la clave. Afecta la pantalla de perfil (Diana).
- **Copias de seguridad:** un dato borrado puede seguir en una copia temporal hasta que esta caduque. Se documenta en #77.
- **Menores:** borrar la cuenta y los datos del tutor si el tutor no autoriza o vence el plazo. Es parte de #41.
- **Purga a los 2 años (RN-37):** tras la baja de una institución, borrar o disociar sus reportes y el historial de quién la aprobó cuando pase el plazo. Hoy no existe esa tarea.
- **Traza del acceso del admin (RN-27):** el admin puede leer todos los perfiles, pero no queda registro de qué perfil consultó ni cuándo. Falta una bitácora de esos accesos.
- **Foto de Google:** borrarla de los metadatos del usuario al iniciar sesión con Google. Es parte de #99.

---

## 4. Diferencias con la Política de Privacidad (`web/privacidad.html`, v0.1)

Comparé la política con el esquema actual. Estas diferencias se corrigen en **#122**:

| # | La política dice | El esquema tiene | Qué hacer |
| :--- | :--- | :--- | :--- |
| 4.1 | Se guardan "preferencias académicas de filtrado (nivel, carreras o áreas de interés y país)" del estudiante | **No hay** tabla ni columnas para eso | Decidir si entra al MVP. Si no, quitarlo de la política. |
| 4.2 | Se guarda el "token del dispositivo para alertas push" | **No hay** dónde guardarlo todavía | Se agregará con FCM; registrar aquí cuando exista (es un dato personal). |
| 4.3 | No menciona cuánto tiempo se guardan los datos | Solo RN-37 (DEC-07) fija un plazo: 2 años tras la baja de una institución, provisional y sin purga automática todavía | Mencionar ese plazo en la política. La consulta legal (#42) confirma los plazos; la columna "Retención" de este documento es la propuesta. |
| 4.4 | Al borrar la cuenta "se borran de inmediato" los datos del estudiante | Cierto para perfil, guardados y preferencias; los **reportes quedan anónimos** | Mencionar en la política que los reportes se conservan sin identificar a quien los hizo. |
| 4.5 | Las instituciones dan un "correo electrónico corporativo de contacto" | Solo existe el correo de la **cuenta** (`perfiles.correo`) | Aclarar en la política que es el correo de la cuenta, o agregar el campo si se necesita uno distinto. |
| 4.6 | En las cuentas de estudiantes no menciona el nombre | Se guarda `perfiles.nombre_completo` (RN-25: "nombre o alias de perfil") | Agregar el nombre o alias a la lista de datos de las cuentas de estudiantes. |

> Cambiar la política es trabajo compartido: el texto lo publica el equipo y lo revisa el abogado (#42).

---

## 5. Hallazgos de minimización

Detalles de minimización encontrados al hacer este inventario:

1. **El identificador del admin se podía leer** (`becas.retirada_por` y `reportes.resuelto_por`). **Resuelto en la migración 6 (#123):** esas columnas ya no se exponen a la app.
2. **`motivo` de los reportes es texto libre.** Un estudiante podría escribir datos personales. Propuesta: aviso en el formulario ("no incluyas datos personales") y límite ya existente de 1000 caracteres.

---

## 6. Datos fuera de la base de datos

| Dónde | Dato | Nota |
| :--- | :--- | :--- |
| Encuesta (Netlify Forms) | Respuestas sin nombre ni correo; Netlify registra IP y navegador | Las respuestas individuales **nunca** se suben al repositorio; solo resultados agregados. |
| Firebase Cloud Messaging (futuro) | Token del dispositivo | Ver 4.2. |
| Zoho Mail (`contacto@becify.app`, #52) | Nombre, correo y contenido de los mensajes que se envían al canal oficial, incluidas las solicitudes de derechos ARCO | **No se borran al borrar la cuenta.** Hay que definir cuánto se conservan y borrarlos a mano si el titular lo pide. |
| Servidores de Supabase | Todo lo anterior | Pueden estar fuera de República Dominicana (la política ya lo informa). |

---

## 7. Mantenimiento

- Actualizar este inventario **en el mismo PR** de cada migración que agregue o cambie un dato personal.
- Revisarlo junto con la checklist de seguridad (#76): una vez al mes y antes de cada release.

| Fecha | Cambio |
| :--- | :--- |
| 2026-12-25 | Correcciones de la revisión: datos de Google, plazo de RN-37, nombre en la comparación con la política, Zoho Mail y traza del acceso del admin (RN-27). |
| 2026-12-19 | Primera versión, según las migraciones 1 a 6 y la Política de Privacidad v0.1. |
