# Requerimientos — Becify

| Dato | Valor |
|---|---|
| Versión del documento | 1.0 |
| Última actualización | 7 de diciembre de 2026 |
| Relacionado con | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md) · [Visión y alcance](01-vision-y-alcance.md) |

## Cómo usar este documento

- **Fuente única de verdad.** Los requerimientos se agregan, cambian o descartan solo aquí. Los demás documentos enlazan a este y mencionan únicamente lo de la versión actual (sección 1).
- **Requerimientos y reglas de negocio no son lo mismo.** Un requerimiento dice **qué** hace la app; una regla de negocio (RN) dice **cómo** debe comportarse. Aquí se citan las RN por su número, sin copiarlas.
- **Organización.** Fase → módulo → rol. La fase indica cuándo se construye: 1.0 (MVP), Próxima (1.x), 2.0 o Ideas sin fase. El número exacto de versión se asigna al planificarla. Los módulos coinciden con los del backlog en GitHub.
- **Numeración.** Los RF (requerimientos funcionales) y los RNF (no funcionales) se numeran de forma secuencial en todo el documento. Un número no se reutiliza, aunque el requerimiento se descarte.
- **Nada se borra.** Lo que se descarta pasa a la sección 5 con el motivo, para no repetir la misma discusión.

### Prioridad

Solo se prioriza la fase que se está planificando. Las demás quedan sin prioridad (—).

| Prioridad | Significado |
|---|---|
| **Crítico** | Sin esto no se lanza la versión. |
| **Importante** | Se lanza sin esto, pero se nota su falta. |
| **Opcional** | Se hace si sobra tiempo. |

Regla de control: si más de la mitad de las funciones de producto de una fase son Críticas, se revisa la clasificación. No cuentan para esta regla las funciones básicas de cuenta (módulo 1), los requisitos legales ni los que exigen las tiendas de aplicaciones.

### Estado

`Propuesto` → `Aprobado` → `En desarrollo` → `Hecho`, o `Descartado`.
`Aprobado*` significa que fue aprobado, pero requiere un cambio en las reglas de negocio o en el esquema que debe revisar Deurys (sección 6.1).

### Origen y evidencia

- **Origen:** `RN-xx` (regla de negocio), `Encuesta` (encuesta v1.1) o `Equipo` (decisión del equipo).
- **Evidencia de la encuesta:** encuesta v1.1 a estudiantes: 44 respuestas recibidas, 3 eliminadas por duplicadas y 41 válidas (N = 41), muestra por conveniencia (contactos, Instagram, INTEC). Los intervalos de confianza (IC 95 %) solo miden el error por tamaño de muestra, no corrigen el sesgo de la muestra. Por eso la encuesta **refuerza** requerimientos, pero no los **valida**.
- El análisis completo está en un Excel privado del equipo. No se sube al repositorio porque contiene respuestas individuales. La correspondencia con sus IDs está en el anexo A.

---

## 1. Versión 1.0 (MVP)

### Módulo 1. Cuenta y acceso

#### Todos los usuarios

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-01 | Crear cuenta | Como visitante, quiero crear una cuenta con correo y contraseña o con Google. | Crítico | RN-04, RN-06 | — | Aprobado | — |
| RF-02 | Verificar correo | Como usuario, quiero verificar mi correo antes de usar las funciones que requieren cuenta. | Crítico | RN-05 | — | Aprobado | — |
| RF-03 | Aceptar términos y consentimiento | Como usuario, quiero aceptar los términos y dar mi consentimiento de datos por separado al registrarme. | Crítico | RN-07, RN-42 | Ley 172-13. | Aprobado | — |
| RF-04 | Iniciar sesión | Como usuario, quiero iniciar sesión con correo y contraseña o con Google. | Crítico | RN-03, RN-04 | — | Aprobado | — |
| RF-05 | Cerrar sesión | Como usuario, quiero cerrar sesión en el dispositivo que estoy usando. | Crítico | Equipo | — | Aprobado | — |
| RF-06 | Recuperar contraseña | Como usuario, quiero restablecer mi contraseña desde un enlace enviado a mi correo si la olvido. | Crítico | Equipo | — | Aprobado | — |
| RF-07 | Cambiar contraseña | Como usuario con sesión iniciada, quiero cambiar mi contraseña. | Importante | Equipo | — | Aprobado | — |
| RF-08 | Eliminar cuenta | Como usuario, quiero eliminar mi cuenta y mis datos desde la app. | Crítico | RN-08 | Exigido por Google Play y App Store. | Aprobado | — |
| RF-09 | Ejercer derechos sobre mis datos | Como usuario, quiero solicitar acceso, corrección o eliminación de mis datos por un canal oficial. | Crítico | RN-41 | Ley 172-13. | Aprobado | — |

#### Estudiante

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-10 | Registro de menores con tutor | Como estudiante de 13 a 17 años, quiero registrarme con la confirmación de mi tutor legal. | Crítico | RN-38 | Ley 136-03. | Aprobado | — |
| RF-11 | Perfil académico | Como estudiante, quiero guardar y editar mi alias, nivel de estudio e intereses para no repetirlos. | Importante | RN-25, Encuesta | P9: 83 % lo guardaría (pregunta sesgada a favor). P6: el perfil fue lo menos valorado. | Aprobado | — |

#### Institución

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-12 | Solicitar registro institucional | Como institución, quiero solicitar mi registro y aportar datos de validación para poder publicar. | Crítico | RN-09, RN-10 | Encuesta: 1 respuesta institucional (insuficiente). | Aprobado | — |

### Módulo 2. Oportunidades

#### Visitante y estudiante

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-13 | Explorar sin iniciar sesión | Como visitante, quiero ver el listado y el detalle de las oportunidades publicadas sin iniciar sesión. | Crítico | RN-02 | — | Aprobado | — |
| RF-14 | Instituciones verificadas | Como estudiante, quiero ver qué instituciones están verificadas para saber que la oportunidad es real. | Crítico | RN-09, RN-10, Encuesta | P5: 90 % lo elige para confiar (IC 77–96 %). Posible sugestión: la introducción mencionaba oportunidades "verificadas". | Aprobado | — |
| RF-15 | Enlace oficial para postular | Como estudiante, quiero que cada oportunidad tenga el enlace oficial de la institución para postular en la fuente original. | Crítico | RN-18, Encuesta | P5: 56 % lo elige para confiar. | Aprobado | — |
| RF-16 | Ocultar oportunidades vencidas | Como estudiante, quiero que las oportunidades vencidas no aparezcan como vigentes. | Crítico | RN-16, RN-17, Encuesta | P4: 29 % sufre información desactualizada. Respuestas abiertas: becas vencidas en Instagram. | Aprobado | — |
| RF-17 | Detalle por secciones | Como estudiante, quiero que cada oportunidad muestre su información en secciones uniformes (descripción, beneficios, requisitos, documentos, pasos para postular y fechas) para entenderla sin saturarme. | Importante | RN-14, Encuesta, Equipo | P4: 32 % requisitos poco claros y 34 % trámites complicados. Tema repetido en respuestas abiertas. | Aprobado* | — |
| RF-18 | Filtrar oportunidades | Como estudiante, quiero filtrar por nivel, carrera o área, país, modalidad y tipo para encontrar las que me aplican. | Importante | RN-14, RN-15, Encuesta | P6: 71 % le dio 5. P4: 27 % dice que están dispersas. | Aprobado | #47 |
| RF-47 | Buscar por texto | Como estudiante, quiero buscar oportunidades escribiendo palabras clave (título, institución o área) para encontrarlas rápido. | Importante | Equipo | Incluida en Visión y alcance (RF-04). | Aprobado* | — |
| RF-19 | Fecha de publicación | Como estudiante, quiero ver la fecha de publicación de cada oportunidad. | Opcional | Encuesta | P5: 39 % pide fecha de publicación. | Aprobado | — |
| RF-20 | Reportar oportunidad | Como estudiante, quiero reportar una oportunidad sospechosa, falsa o vencida. | Crítico | RN-40 | — | Aprobado | — |

#### Institución

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-21 | Gestionar oportunidades | Como institución aprobada, quiero crear, editar, cerrar y republicar mis oportunidades. | Crítico | RN-11, RN-14, RN-16, RN-17, RN-20, RN-40 | — | Aprobado | — |
| RF-22 | Duplicar oportunidad | Como institución, quiero crear una oportunidad nueva a partir de una existente para no repetir requisitos, documentos y pasos. | Opcional | Equipo | — | Propuesto | — |
| RF-23 | Reclamar publicaciones | Como institución que se registra después, quiero reclamar las oportunidades que Becify publicó en mi nombre para administrarlas yo. | — | Equipo | Parte de la opción híbrida (C-2). | Propuesto | — |

#### Administrador

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-24 | Publicación asistida | Como administrador, quiero publicar convocatorias públicas de instituciones aún no registradas, marcadas como "Revisada por Becify" y con enlace a la fuente oficial. | — | Equipo | Riesgo: pocas instituciones registradas al lanzar (R-01 en Visión y alcance). | Propuesto | — |

**Criterios de aceptación de RF-17:**
- Son obligatorias: descripción, requisitos, pasos para postular y documentos.
- "Documentos" solo puede quedar vacío si quien publica marca "La convocatoria no indica documentos por ahora". En ese caso, el estudiante ve: "La institución no ha indicado documentos para postular por ahora. Te avisaremos si los agrega".
- Beneficios también es obligatoria. Si no hay beneficio económico, se indica de forma explícita en el texto (por ejemplo, "No remunerada; ofrece experiencia y certificado").

### Módulo 3. Seguimiento

#### Estudiante

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-25 | Guardar y marcar "Ya apliqué" | Como estudiante, quiero guardar oportunidades y marcar "Ya apliqué" para darles seguimiento. | Crítico | RN-21, RN-22, RN-23, Encuesta | P6: 66 % le dio 5. | Aprobado | — |

### Módulo 4. Notificaciones

#### Estudiante

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-26 | Permiso de notificaciones | Como estudiante, quiero que la app me pida permiso para enviarme notificaciones cuando lo necesite (por ejemplo, al guardar mi primera oportunidad), entender para qué sirven y poder activarlas después desde la configuración. | Crítico | RN-32, Equipo | Android 13 o superior e iOS exigen pedir este permiso; sin él, los recordatorios no llegan como push. | Aprobado | — |
| RF-27 | Recordatorio de fecha límite | Como estudiante, quiero recibir recordatorios 7 días y 24 horas antes de la fecha límite de las oportunidades que guardé. | Crítico | RN-16, RN-29, Encuesta | P6: 85 % le dio 5. P7: 73 % quiere este aviso. | Aprobado | — |
| RF-28 | Aviso de cambios | Como estudiante, quiero recibir un aviso cuando cambie información que afecte la postulación de una oportunidad que guardé. | Importante | RN-19, RN-29 | — | Aprobado | — |
| RF-29 | Resumen de nuevas oportunidades | Como estudiante, quiero recibir un resumen diario o semanal, según elija, de nuevas oportunidades que coinciden con mis intereses, si lo activo en mis preferencias. | Importante | RN-29, RN-30, Encuesta | P7: 80 % quiere este aviso (IC 66–90 %). | Aprobado* | — |
| RF-30 | Bandeja de avisos | Como estudiante, quiero ver mis avisos en una bandeja dentro de la app aunque no haya permitido las notificaciones push. | Importante | RN-32 | — | Aprobado | — |

**Criterios de aceptación de RF-26:**
- El permiso se pide en contexto (al guardar la primera oportunidad o al activar un aviso), nunca al abrir la app por primera vez.
- Antes del aviso del sistema, la app explica en una pantalla breve para qué sirven las notificaciones.
- Si el estudiante lo niega, la app sigue funcionando y los avisos quedan en la bandeja (RF-30).
- No se vuelve a pedir en cada uso; se puede activar después desde la configuración.

**Criterios de aceptación de RF-28:**
- Generan aviso los cambios en: fecha límite, requisitos, documentos, pasos para postular, beneficios, modalidad, nivel, país, carreras, enlace oficial y estado (cerrada o retirada).
- El título y la descripción no generan aviso.
- Se envía **un solo aviso por edición**, aunque cambien varios campos (RN-31).
- Toda edición, genere aviso o no, muestra "Actualizada el …" en el detalle.

**Criterios de aceptación de RF-29** (condiciones para darlo por terminado):
- Está desactivado hasta que el estudiante lo active en sus preferencias.
- Llega como **un solo resumen**, no un aviso por cada oportunidad.
- El estudiante elige la frecuencia (diaria o semanal) en sus preferencias.
- **Si no hay novedades, no se envía nada.**
- Usa el nivel y los intereses del perfil (depende de RF-11).

### Módulo 5. Administración y moderación

#### Administrador

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-31 | Verificar instituciones y resolver reportes | Como administrador, quiero aprobar o rechazar instituciones y resolver reportes, retirando oportunidades cuando corresponda. | Crítico | RN-09, RN-36, RN-40 | — | Aprobado | — |
| RF-32 | Suspender instituciones | Como administrador, quiero suspender una institución para que sus oportunidades dejen de mostrarse de inmediato. | Importante | RN-12 | — | Aprobado | — |

### Módulo 6. Retroalimentación

#### Estudiante

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-33 | Enviar sugerencias | Como estudiante, quiero enviar sugerencias de mejora desde la app. | Importante | Equipo | Objetivo: recoger opiniones durante el uso del MVP. | Aprobado* | — |

### Requerimientos no funcionales (1.0)

Aplican a todos los módulos.

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RNF-01 | Compatibilidad con Android | La app debe funcionar en Android. | Crítico | Encuesta, Equipo | P8: Android 61 %. | Aprobado | — |
| RNF-02 | Compatibilidad con iOS | La app debe funcionar en iPhone y cumplir los requisitos de la App Store, incluido iniciar sesión con Apple (RN-04). | — | Encuesta, Equipo | P8: iPhone 37 %. | Propuesto (pendiente de la evaluación de costos) | — |
| RNF-03 | Aislamiento de datos | Cada usuario solo puede ver y modificar los datos que le pertenecen, controlado en la base de datos con RLS. | Crítico | RN-11, RN-27 | — | Aprobado | — |
| RNF-04 | Enlaces seguros | Todo enlace oficial debe usar HTTPS, tener un formato válido y no apuntar a direcciones internas ni a acortadores de enlaces. Se valida en el servidor, no solo en el formulario. Antes de salir de la app, el estudiante ve el dominio de destino. | Crítico | RN-14, RN-18, Equipo | OWASP MASVS (comunicación segura). | Aprobado | — |
| RNF-05 | Privacidad en notificaciones | Las notificaciones push no muestran datos personales sensibles en la pantalla de bloqueo. | Crítico | RN-33 | — | Aprobado | — |
| RNF-06 | Permisos no bloqueantes | La app pide cada permiso del sistema solo cuando hace falta, explica para qué sirve y, si se niega, sigue funcionando sin bloquear el flujo. | Importante | Equipo | — | Aprobado | — |
| RNF-07 | Auditoría administrativa | Toda acción administrativa queda registrada con su autor y fecha, y ese registro no se borra en cascada. | Crítico | RN-36, RN-37 | — | Aprobado | — |
| RNF-08 | Respaldos | Existen copias de seguridad periódicas, cifradas y fuera del repositorio. | Crítico | RN-43 | — | Aprobado | — |
| RNF-09 | Notificaciones configurables | El usuario elige qué avisos recibir y nunca recibe dos veces el mismo aviso. | Importante | RN-30, RN-31, Encuesta | Respuestas abiertas: 2 menciones sobre exceso de mensajes. | Aprobado | — |
| RNF-10 | Contenido claro | La información de cada oportunidad debe ser fácil de entender (lenguaje claro e interfaz intuitiva). | Importante | Encuesta | Respuestas abiertas: pocas menciones. | Aprobado | #20 |
| RNF-11 | Accesibilidad | La interfaz cumple WCAG AA (contraste, tamaño de áreas táctiles y compatibilidad con lectores de pantalla). | Importante | Equipo | — | Aprobado | — |
| RNF-12 | Cifrado en tránsito | Toda comunicación entre la app, Supabase y FCM viaja cifrada (HTTPS con TLS 1.2 o superior). | Crítico | Equipo | OWASP MASVS (comunicación segura). Antes RNF-01 en `02-stack-y-seguridad.md`. | Aprobado | — |
| RNF-13 | Rendimiento del listado | Las consultas filtradas del listado responden en menos de 500 ms por página, medido con un volumen de datos realista. | Importante | Equipo | Antes RNF-03 en `02-stack-y-seguridad.md`. | Aprobado | — |
| RNF-14 | Cambios de base de datos versionados | Todo cambio en el esquema o en las políticas de seguridad se guarda como migración versionada en el repositorio. | Importante | Equipo | Antes RNF-05 en `02-stack-y-seguridad.md`. | Aprobado | #74 |

**Criterios de aceptación de RNF-04:**
- Se rechaza al publicar (RF-21 y RF-24) cualquier enlace que no empiece con `https://`, con un mensaje claro de por qué.
- Se rechazan direcciones IP, `localhost`, redes internas y acortadores (por ejemplo, bit.ly), porque ocultan el destino real.
- Si el dominio del enlace no coincide con el dominio verificado de la institución (RN-10), se muestra un aviso a quien publica y el administrador lo revisa.
- El enlace se abre en el navegador del sistema, no dentro de la app.

---

## 2. Próxima (1.x)

Se prioriza al planificar esa versión.

| ID | Título | Módulo | Requerimiento | Origen | Estado |
|---|---|---|---|---|---|
| RF-34 | Autocompletar desde el enlace | Oportunidades (institución) | Como institución, quiero que el título y la descripción se completen a partir del enlace oficial (metadatos de la página), para publicar más rápido. | Equipo | Propuesto |
| RF-35 | Plantillas de contenido | Oportunidades (institución) | Como institución, quiero guardar bloques reutilizables (requisitos, documentos, pasos) y elegirlos al publicar. | Equipo | Propuesto |
| RF-36 | Detección de cambios en la fuente | Administración (administrador) | Como administrador, quiero que el sistema revise periódicamente el enlace oficial de las publicaciones asistidas y me avise si la página cambió, para revisarla y actualizarla. El sistema no publica cambios por sí solo. | Equipo | Propuesto |
| RF-37 | Detección de enlaces rotos | Administración (administrador) | Como administrador, quiero que el sistema me avise cuando el enlace oficial de una oportunidad deje de funcionar. | Equipo | Propuesto |

---

## 3. Versión 2.0

Condicionada a que se cumplan las metas del MVP (por definir).

| ID | Título | Módulo | Requerimiento | Origen | Evidencia | Estado |
|---|---|---|---|---|---|---|
| RF-38 | Postulación integrada | Oportunidades (estudiante) | Como estudiante, quiero postularme dentro de la app y ver el estado de mi postulación. | RN-18, Equipo | — | Propuesto |
| RF-39 | Mensajería con instituciones | Mensajería (estudiante e institución) | Como estudiante, quiero comunicarme con la institución o recibir su respuesta dentro de la app. | RN-34, RN-35, Encuesta | P6: 66 % le dio 5. P7: 78 % quiere el aviso de respuesta. Débil: se preguntó por funciones fuera del MVP. | Aprobado |
| RF-40 | Opiniones de estudiantes | Oportunidades (estudiante) | Como estudiante, quiero ver opiniones de otros estudiantes sobre una oportunidad. | Encuesta | P5: 59 % lo elige para confiar. Requiere moderación. | Aprobado |
| RF-41 | Documentos académicos | Cuenta y acceso (estudiante) | Como estudiante, quiero guardar mis notas, certificados y CV en el perfil, de forma opcional. | RN-26, Encuesta | P9: CV 61 %, certificados 66 % (pregunta sesgada). Datos sensibles. | Aprobado |
| RF-42 | Cuenta de tutor | Cuenta y acceso (tutor) | Como tutor legal, quiero crear una cuenta para dar seguimiento a oportunidades en nombre de un menor. | RN-39 | — | Propuesto |
| RF-43 | Varios administradores por institución | Cuenta y acceso (institución) | Como institución, quiero que varias personas de mi organización administren la cuenta. | RN-13 | — | Propuesto |
| RF-44 | Ver estudiantes interesados | Oportunidades (institución) | Como institución, quiero ver a los estudiantes interesados que hayan dado su consentimiento. | RN-24 | — | Propuesto |
| RF-45 | Autocompletado inteligente | Oportunidades (institución) | Como institución, quiero que la información de la convocatoria se complete automáticamente a partir del enlace o del PDF, con revisión humana. | Equipo | — | Propuesto |
| RF-46 | Recomendaciones por actividad | Notificaciones (estudiante) | Como estudiante, quiero recomendaciones basadas en mi actividad, no solo en mi perfil. | Encuesta | P6 recomendaciones: 66 % le dio 5. | Propuesto |

---

## 4. Ideas sin fase

Se evalúan según lo que pidan los usuarios del MVP.

| ID | Título | Idea | Origen | Evidencia | Estado |
|---|---|---|---|---|---|
| IDEA-01 | Cursos | Incluir cursos como tipo de oportunidad. Requiere resolver los cursos sin fecha límite (RN-16) y agregar el tipo en RN-14. | Encuesta | 51 % busca cursos (IC 36–66 %). | Propuesto |
| IDEA-02 | Foto o logo de perfil | Foto de perfil para estudiantes mayores de edad y logo para instituciones, con el selector de fotos del sistema (no requiere permiso de acceso a la galería). No aplica a menores (RN-25). | Equipo | — | Propuesto |
| IDEA-03 | Admisión continua | Permitir oportunidades sin fecha límite, con la etiqueta "Admisión continua" y una fecha de revisión obligatoria. No entra al MVP porque contradice RN-16 y la decisión 8 de las reglas de negocio (C-7). Se reconsidera si las entrevistas con instituciones muestran que es un caso frecuente. | Equipo | — | Propuesto |

---

## 5. Descartados

Sin entradas por ahora.

---

## 6. Pendientes

### 6.1 Revisión de Deurys

| # | Qué revisar | Por qué le toca | Impacto en el proyecto y en sus tareas |
|---|---|---|---|
| D-1 | Validación de enlaces (RNF-04). | Es seguridad y base de datos. | Restricción en la tabla (CHECK) o función que valide HTTPS y bloquee IP, redes internas y acortadores; comparar el dominio con el verificado de la institución. Diana valida lo mismo en el formulario para dar el mensaje de error, pero la regla que manda es la del servidor. |
| D-2 | Secciones de la oportunidad (RF-17): cambio en RN-14. | Es un cambio de esquema en la base de datos. | Nuevas columnas o tabla en la oportunidad, migración versionada y validación de qué secciones son obligatorias. Evaluar un catálogo de documentos frecuentes (selección en lugar de texto libre) para uniformidad y para RF-22. Diana necesita la estructura final para diseñar el formulario y la pantalla de detalle. |
| D-3 | Resumen de nuevas oportunidades (RF-29): cambio en RN-29 y RN-31. | Es lógica de backend y notificaciones. | Tarea programada que compara oportunidades nuevas con los perfiles, nuevo tipo de aviso en `preferencias_notificacion`, envío sin duplicados y sin envío si no hay novedades. RN-31 también cambia: su clave `(perfil_id, tipo_evento, beca_id)` no sirve para un resumen que no pertenece a una sola oportunidad. Usar el perfil para avisos debe estar en la finalidad informada al usuario (RN-07). |
| D-4 | Publicación asistida (RF-24) y reclamo de publicaciones (RF-23): requiere ADR. | Cambia roles, permisos (RLS) y la RN-09 y la RN-40. | Permitir que un administrador publique, distinguir "Verificada" de "Revisada por Becify" en los datos y definir cómo una institución reclama sus publicaciones. Diana prefiere la opción híbrida. Afecta la propuesta de valor de confianza (RF-14). El ADR debe separar el estado de la institución (`aprobada`) de su verificación, para que la insignia de RF-14 solo aparezca en instituciones verificadas con cuenta. |
| D-5 | Países y carreras de la oportunidad (RF-18). | Ya es tarea suya (#47). | Sin `beca_paises` y `beca_carreras` no se pueden construir los filtros completos. |
| D-6 | Configuración de Supabase Auth para RF-02, RF-05, RF-06 y RF-07. | Es configuración de autenticación y seguridad. | Plantillas de correo de verificación y recuperación, URL de retorno a la app (deep link), expiración de enlaces y límites de intentos. Diana necesita la URL de retorno para las pantallas de la app. |
| D-7 | Canal de sugerencias (RF-33). | Recibe datos de usuarios. | Decidir si se guarda en una tabla propia (solo insertar, con límite de envíos y sin datos personales innecesarios) o con un formulario externo. |
| D-8 | Iniciar sesión con Apple (RNF-02, RN-04). | Configuración de Supabase Auth. | Solo si se confirma iOS. Apple lo exige si la app ofrece iniciar sesión con Google. |
| D-9 | Detección de cambios y enlaces rotos (RF-36, RF-37). | Es backend y seguridad: el servidor visita URLs externas. | Tarea programada que guarda una huella (hash) del contenido y avisa si cambia; lista de dominios permitidos y bloqueo de direcciones internas para evitar SSRF; límites de frecuencia. Depende de la decisión C-2. |
| D-10 | Este documento. | Revisión cruzada del PR. | Confirmar que los requerimientos no contradicen las reglas de negocio ni el esquema. |
| D-11 | Búsqueda por texto (RF-47). | Es consulta e índice en la base de datos. | Índice y consulta de texto en PostgreSQL (búsqueda de texto completo o similar), sin servicios externos, dentro del límite de RNF-13. |
| D-12 | Detección de cambios para avisos (RF-28, C-8). | Es lógica de base de datos. | Triggers que detectan cambios en los campos de RF-28, también en las tablas de país y carreras (después de D-5), y generan un solo aviso por edición (RN-31). |

### 6.1.1 Respuestas de Deurys (6 de diciembre de 2026)

- **D-1 Enlaces seguros:** sí. CHECK `^https://` y función en el servidor que rechaza IP, `localhost`, redes internas y acortadores; si el dominio no coincide, avisa sin bloquear.
- **D-2 Secciones:** sí, con columnas fijas (beneficios, requisitos, documentos, pasos para postular). Catálogo de documentos: no en el MVP; propuesto para 1.x junto con RF-35.
- **D-3 Resumen:** sí. Columna `frecuencia_resumen` (desactivado, diaria o semanal; empieza desactivado) y tabla `avisos_enviados`, que evita duplicados y sirve de bandeja (RF-30).
- **D-4 Publicación asistida:** sí a la opción híbrida, con ADR. Falta la consulta legal (6.3).
- **D-5 Países y carreras:** sí; es lo primero que hace (#47).
- **D-6 Supabase Auth:** sí (deep link, PKCE, enlaces que caducan en 1 hora o menos, límites de intentos). Con usuarios reales se necesita SMTP propio (#52).
- **D-7 Sugerencias:** sí, en una tabla propia (solo insertar, largo máximo, límite de envíos).
- **D-8 Iniciar sesión con Apple:** no por ahora; depende de C-1.
- **D-9 Detección de cambios:** no en el MVP (es de 1.x).
- **Orden de trabajo:** D-5 → D-6 → D-1 → D-2.

### 6.2 Pendientes de Diana

- Evaluar costos: Apple Developer Program, Google Play y disponibilidad de la Mac (RNF-02).
- Contactar entre 3 y 5 instituciones para conocer su interés y lo que esperarían de Becify (informa la decisión de D-4).
- Redactar con Deurys el ADR de publicación asistida (D-4).
- Mostrar el dominio de destino antes de abrir el enlace oficial y validar HTTPS en el formulario de publicación (RNF-04).
- Diseñar en Figma la pantalla que explica el permiso de notificaciones antes del aviso del sistema (RF-26).
- Diseñar en Figma las pantallas de cuenta y acceso (RF-01 a RF-09), las secciones de la oportunidad (RF-17) y la preferencia del resumen (RF-29), una vez cerradas D-2, D-3 y D-6.
- Reemplazar la sección 6.1 de `01-vision-y-alcance.md` por un enlace a este documento (PR aparte).
- Crear los Issues de los requerimientos nuevos (con tipo, etiquetas, milestone y responsable).

### 6.3 Pendientes legales

Ninguno de estos puntos es una opinión legal; deben confirmarse con asesoría.

- **Publicación asistida (RF-24):** si se puede resumir y enlazar convocatorias de terceros, y quién responde por errores en la información publicada.
- **Resumen de nuevas oportunidades (RF-29):** confirmar que usar las preferencias del perfil para enviar avisos queda cubierto por la finalidad del consentimiento (RN-07, Ley 172-13).
- **Consentimiento de menores (L-1, RN-38)** y plazo provisional de 7 días para la respuesta del tutor.
- **Responsable del tratamiento (RN-42):** domicilio formal a informar.
- **Derechos sobre los datos (RN-41):** protocolo para verificar la identidad de quien solicita.

### 6.4 Decisiones por confirmar

| # | Decisión | Depende de | Afecta |
|---|---|---|---|
| C-1 | ¿iOS forma parte del lanzamiento del MVP? | Evaluación de costos | RNF-02, D-8 |
| C-2 | Publicación en el MVP. Preferencia de Diana: **híbrida** (el equipo publica al inicio y las instituciones reclaman sus publicaciones al registrarse). Falta la revisión de Deurys y el ADR. | Contacto con instituciones, ADR y D-4 | RF-23, RF-24 |
| C-3 | Qué secciones de la oportunidad son obligatorias. **Decidido (7/12/2026):** descripción, requisitos, pasos para postular y documentos, con la opción "La convocatoria no indica documentos por ahora". En el esquema, `documentos` solo puede quedar vacío si esa opción está marcada (CHECK). Beneficios también es obligatoria (confirmado el 7/12/2026); si no hay beneficio económico, se indica en el texto. Cada sección obligatoria lleva `NOT NULL` y `CHECK (length(trim(columna)) > 0)` para rechazar textos vacíos (#89). | D-2 | RF-17, RF-28 |
| C-4 | Frecuencia y hora del resumen. **Decidido (7/12/2026):** el estudiante elige diaria o semanal; empieza desactivado (`frecuencia_resumen`). Hora de envío por definir. | D-3 | RF-29 |
| C-5 | Metas medibles (con números y plazo) para empezar la versión 2.0. | Equipo | Sección 3 |
| C-6 | ¿La búsqueda por texto entra al MVP? **Decidido (7/12/2026):** sí, como Importante (RF-47). Búsqueda de texto completo de PostgreSQL con `unaccent` e índice GIN, después de D-5. | Equipo | RF-18, RF-47 |
| C-7 | Admisión continua (RN-16). **No aprobada para el MVP (7/12/2026):** contradice RN-16 y la decisión 8 de las reglas de negocio, que ya cubre el caso (cierre del ciclo vigente y republicación). Pasa a IDEA-03 y se reconsidera con evidencia de instituciones. | Equipo | IDEA-03, RN-16 |
| C-8 | Avisos de cambios (RN-19). **Decidido (7/12/2026):** avisar cuando cambie contenido que afecte la postulación (ver criterios de RF-28), con un solo aviso por edición e incluyendo carreras. El título y la descripción no generan aviso, pero toda edición muestra "Actualizada el …". | D-12 | RF-28, RN-19, RN-31 |

---

## Anexo A. Correspondencia con el análisis de la encuesta

| ID en el Excel | ID en este documento |
|---|---|
| RF-01 | RF-14 |
| RF-02 | RF-15 |
| RF-03 | RF-27 |
| RF-04 | RF-18 |
| RF-05 | RF-25 |
| RF-06 | RF-16 y RF-19 |
| RF-07 | RF-17 |
| RF-08 | RF-29 |
| RF-09 | RF-11 |
| RF-10 | RF-39 |
| RF-11 | RF-40 |
| RF-12 | RF-41 |
| RNF-01 | RNF-01 y RNF-02 |
| RNF-02 | RNF-09 |
| RNF-03 | RNF-10 |
