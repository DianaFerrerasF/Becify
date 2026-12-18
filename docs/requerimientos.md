# Requerimientos — Becify

| Dato | Valor |
|---|---|
| Versión del documento | 1.2 |
| Última actualización | 17 de diciembre de 2026 |
| Relacionado con | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md) · [Visión y alcance](01-vision-y-alcance.md) · [Benchmark](sprint-1/02-benchmark.md) · [Decisiones](decisiones.md) |

## Cómo usar este documento

- **Fuente única de verdad.** Los requerimientos se agregan, cambian o descartan solo aquí. Los demás documentos enlazan a este y mencionan únicamente lo de la versión actual (sección 1).
- **Requerimientos y reglas de negocio no son lo mismo.** Un requerimiento dice **qué** hace la app; una regla de negocio (RN) dice **cómo** debe comportarse. Aquí se citan las RN por su número, sin copiarlas.
- **Organización.** Fase → módulo → rol. La fase indica cuándo se construye: 1.0 (MVP), Próxima (1.x), 2.0 o Ideas sin fase. El número exacto de versión se asigna al planificarla. Los módulos coinciden con los del backlog en GitHub.
- **Numeración.** Los RF (requerimientos funcionales) y los RNF (no funcionales) se numeran de forma secuencial en todo el documento. Un número no se reutiliza, aunque el requerimiento se descarte.
- **Nada se borra.** Lo que se descarta pasa a la sección 5 con el motivo, para no repetir la misma discusión.
- **Solo requerimientos.** Las decisiones se registran en [`decisiones.md`](decisiones.md) y se citan por su ID (DEC-xx). Las tareas pendientes van a Issues.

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
`Aprobado*` significa que fue aprobado, pero requiere un cambio en las reglas de negocio o en el esquema, a cargo de Deurys.

### Origen y evidencia

- **Origen:** `RN-xx` (regla de negocio), `Encuesta` (encuesta v1.1), `B-xx` (brecha del benchmark) o `Equipo` (decisión del equipo).
- **Evidencia de la encuesta:** encuesta v1.1 a estudiantes: 44 respuestas recibidas, 3 eliminadas por duplicadas y 41 válidas (N = 41), muestra por conveniencia (contactos, Instagram, INTEC). Los intervalos de confianza (IC 95 %) solo miden el error por tamaño de muestra, no corrigen el sesgo de la muestra. Por eso la encuesta **refuerza** requerimientos, pero no los **valida**.
- El análisis completo está en un Excel privado del equipo. No se sube al repositorio porque contiene respuestas individuales. La correspondencia con sus IDs está en el anexo A.
- **Instituciones:** solo 1 respuesta institucional. Los requerimientos del lado de la institución tienen evidencia insuficiente y se validarán con entrevistas.
- **Benchmark:** revisión cualitativa de 11 fuentes (5 y 6 de diciembre de 2026). Cada brecha y dónde quedó está en el anexo B.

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
| RF-55 | Logo de la institución | Como institución, quiero agregar el logo de mi institución, para que los estudiantes la reconozcan en sus oportunidades. | Importante | Equipo | Sin datos de la encuesta; se valida en las entrevistas con instituciones. Hoy las instituciones publican con su identidad visual en Instagram. Antes en IDEA-02 (DEC-50). | Aprobado* | — |
| RF-55 | Logo de la institución | Como institución, quiero agregar el logo de mi institución, para que los estudiantes la reconozcan en sus oportunidades. | Importante | Equipo | Sin datos de la encuesta; se valida en las entrevistas con instituciones. Hoy las instituciones publican con su identidad visual en Instagram. Antes en IDEA-02 (DEC-50). | Aprobado* | — |

### Módulo 2. Oportunidades

#### Visitante y estudiante

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-13 | Explorar sin iniciar sesión | Como visitante, quiero ver el listado y el detalle de las oportunidades publicadas sin iniciar sesión. | Crítico | RN-02 | — | Aprobado | — |
| RF-14 | Instituciones verificadas | Como estudiante, quiero ver qué instituciones están verificadas y desde cuándo, para saber que la oportunidad es real. | Crítico | RN-09, RN-10, Encuesta, B-11 | P5: 90 % lo elige para confiar (IC 77–96 %). Posible sugestión: la introducción mencionaba oportunidades "verificadas". Benchmark: ninguna de las 11 fuentes muestra quién verificó ni cuándo. | Aprobado* | — |
| RF-15 | Enlace oficial para postular | Como estudiante, quiero que cada oportunidad tenga el enlace oficial de la institución y, si se postula por correo, ese correo, para postular en la fuente original. | Crítico | RN-18, Encuesta, B-7 | P5: 56 % lo elige para confiar. Benchmark: hay convocatorias cuyo único canal es el correo. | Aprobado* | — |
| RF-16 | Ocultar oportunidades vencidas | Como estudiante, quiero que las oportunidades vencidas no aparezcan como vigentes. | Crítico | RN-16, RN-17, Encuesta | P4: 29 % sufre información desactualizada. Respuestas abiertas: becas vencidas en Instagram. Benchmark: 4 de 11 fuentes muestran vencidas como vigentes. | Aprobado | — |
| RF-17 | Detalle por secciones | Como estudiante, quiero que cada oportunidad muestre su información en secciones uniformes (descripción, beneficios, requisitos, documentos, pasos para postular y fechas) para entenderla sin saturarme. | Importante | RN-14, Encuesta, Equipo | P4: 32 % requisitos poco claros y 34 % trámites complicados. Tema repetido en respuestas abiertas. | Aprobado* | — |
| RF-18 | Filtrar oportunidades | Como estudiante, quiero filtrar por nivel, carrera o área, país, modalidad, tipo y condición del postulante para encontrar las que me aplican. | Importante | RN-14, RN-15, Encuesta, B-1 | P6: 71 % le dio 5. P4: 27 % dice que están dispersas. Benchmark: el nivel no basta; muchas becas exigen una condición. | Aprobado* | #47 |
| RF-47 | Buscar por texto | Como estudiante, quiero buscar oportunidades escribiendo palabras clave (título, institución o área) para encontrarlas rápido. | Importante | Equipo, B-3 | Incluida en Visión y alcance (RF-04). | Aprobado* | — |
| RF-48 | Cómo verificamos | Como visitante o estudiante, quiero leer de forma breve cómo Becify revisa instituciones y oportunidades, para decidir si confío. | Importante | B-11, Encuesta | P5: la confianza es lo más valorado. | Aprobado* | — |
| RF-51 | Filtrar por institución | Como estudiante, quiero filtrar las oportunidades de una institución. | Opcional | B-8 | — | Aprobado | — |
| RF-19 | Fecha de publicación | Como estudiante, quiero ver la fecha de publicación de cada oportunidad. | Opcional | Encuesta | P5: 39 % pide fecha de publicación. | Aprobado | — |
| RF-20 | Reportar oportunidad | Como estudiante, quiero reportar una oportunidad sospechosa, falsa o vencida. | Crítico | RN-40 | — | Aprobado | — |

#### Institución

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-21 | Gestionar oportunidades | Como institución aprobada, quiero crear, editar, cerrar y republicar mis oportunidades. Republicar es duplicar una existente para no repetir requisitos, documentos y pasos. | Crítico | RN-11, RN-14, RN-16, RN-17, RN-20, RN-40, Equipo | Antes RF-22 (sección 5). | Aprobado* | — |
| RF-23 | Reclamar publicaciones | Como institución que se registra después, quiero reclamar las oportunidades que Becify publicó en mi nombre para administrarlas yo. | — | Equipo | Depende de DEC-13. | Propuesto | — |

#### Administrador

| ID | Título | Requerimiento | Prioridad | Origen | Evidencia | Estado | Issue |
|---|---|---|---|---|---|---|---|
| RF-24 | Publicación asistida | Como administrador, quiero publicar convocatorias públicas de instituciones aún no registradas, marcadas como "Revisada por Becify" y con enlace a la fuente oficial. | — | Equipo | Riesgo: pocas instituciones registradas al lanzar (R-01 en Visión y alcance). Depende de DEC-13. | Propuesto | — |

**Criterios de aceptación de RF-13:**
- El listado se ordena por defecto por fecha límite más cercana (DEC-34).

**Criterios de aceptación de RF-21 (republicar):**
- El duplicado se crea como borrador; la oportunidad original no cambia.
- La fecha límite y las fechas opcionales quedan vacías y se deben completar antes de publicar.
- Al publicar, el duplicado cuenta como oportunidad nueva para el resumen (RF-29).

**Criterios de aceptación de RF-14:**
- La fecha de verificación solo se muestra si la institución está aprobada.

**Criterios de aceptación de RF-18:**
- La condición del postulante (por ingresar, en curso, egresado) es obligatoria al publicar y vale "Cualquier condición" por defecto.

**Criterios de aceptación de RF-15:**
- El enlace oficial es obligatorio; el correo de postulación es opcional y se puede copiar.
- El texto del botón indica si se postula en el sitio o si el enlace solo lleva a la convocatoria.

**Criterios de aceptación de RF-48:**
- Se lee en menos de 1 minuto y usa lenguaje claro (RNF-10).
- Explica solo lo que Becify hace de verdad: verificación de instituciones (RN-10), enlaces seguros (RNF-04), ocultar vencidas (RF-16) y reportar (RF-20).
- Dice qué no garantiza Becify (la adjudicación ni lo que ocurre en el sitio externo) y no promete seguridad total.

**Criterios de aceptación de RF-17:**
- Son obligatorias: descripción, requisitos, pasos para postular y documentos.
- "Documentos" solo puede quedar vacío si quien publica marca "La convocatoria no indica documentos por ahora". En ese caso, el estudiante ve: "La institución no ha indicado documentos para postular por ahora. Te avisaremos si los agrega".
- Beneficios también es obligatoria. Si no hay beneficio económico, se indica de forma explícita en el texto (por ejemplo, "No remunerada; ofrece experiencia y certificado").
- Si la beca es parcial, Beneficios indica el porcentaje o remite a la convocatoria oficial (DEC-27).
- Si la oportunidad se imparte en un idioma distinto del español, Requisitos lo indica (DEC-30). El formulario de publicación lo recuerda; la base no puede comprobarlo.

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
| RF-30 | Bandeja de avisos | Como estudiante, quiero ver mis avisos en una bandeja dentro de la app aunque no haya permitido las notificaciones push. | Crítico | RN-32, Equipo | Sin la bandeja, quien niega las notificaciones push no recibe los recordatorios (DEC-47). | Aprobado | — |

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
| RNF-02 | Compatibilidad con iOS | La app debe funcionar en iPhone y cumplir los requisitos de la App Store, incluido iniciar sesión con Apple (RN-04). | — | Encuesta, Equipo | P8: iPhone 37 %. | Propuesto (depende de DEC-10) | — |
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
- Si hay correo de postulación (RF-15), la base valida su formato y largo máximo (DEC-23).
- El correo va a revisión del administrador, sin bloquear la publicación, si su dominio no coincide con el verificado de la institución o si es de un proveedor genérico (Gmail, Outlook, Hotmail, Yahoo). Qué ve el estudiante durante esa revisión depende de DEC-24.

---

## 2. Próxima (1.x)

Se prioriza al planificar esa versión.

| ID | Título | Módulo | Requerimiento | Origen | Estado |
|---|---|---|---|---|---|
| RF-34 | Autocompletar desde el enlace | Oportunidades (institución) | Como institución, quiero que el título y la descripción se completen a partir del enlace oficial (metadatos de la página), para publicar más rápido. | Equipo | Propuesto |
| RF-35 | Plantillas de contenido | Oportunidades (institución) | Como institución, quiero guardar bloques reutilizables (requisitos, documentos, pasos) y elegirlos al publicar. | Equipo | Propuesto |
| RF-36 | Detección de cambios en la fuente | Administración (administrador) | Como administrador, quiero que el sistema revise periódicamente el enlace oficial de las publicaciones asistidas y me avise si la página cambió, para revisarla y actualizarla. El sistema no publica cambios por sí solo. | Equipo | Propuesto |
| RF-37 | Detección de enlaces rotos | Administración (administrador) | Como administrador, quiero que el sistema me avise cuando el enlace oficial de una oportunidad deje de funcionar. | Equipo | Propuesto |
| RF-49 | Avisarme cuando abra | Notificaciones (estudiante) | Como estudiante, quiero pedir un aviso cuando vuelva a abrir un programa recurrente que ya cerró. | B-6 | Aprobado |
| RF-52 | Ver cupos | Oportunidades (estudiante) | Como estudiante, quiero ver cuántos cupos ofrece una oportunidad, cuando la convocatoria lo indique. | B-4 | Aprobado |
| RF-53 | Filtrar por idioma | Oportunidades (estudiante) | Como estudiante, quiero filtrar por el idioma en que se imparte la oportunidad. | B-2 | Aprobado |
| RF-54 | Porcentaje de cobertura | Oportunidades (estudiante) | Como estudiante, quiero ver qué porcentaje cubre una beca parcial en un campo propio. | B-12 | Aprobado |

---

## 3. Versión 2.0

Condicionada a que se cumplan las metas del MVP (DEC-42).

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
| RF-50 | Requisitos de elegibilidad | Oportunidades (estudiante e institución) | Como estudiante, quiero saber si cumplo requisitos como edad, índice o nacionalidad. | B-10 | Requiere pedir datos personales al estudiante (junto con RF-41). | Aprobado |

---

## 4. Ideas sin fase

Se evalúan según lo que pidan los usuarios del MVP.

| ID | Título | Idea | Origen | Evidencia | Estado |
|---|---|---|---|---|---|
| IDEA-01 | Cursos | Incluir cursos como tipo de oportunidad. Requiere resolver los cursos sin fecha límite (RN-16) y agregar el tipo en RN-14. | Encuesta | 51 % busca cursos (IC 36–66 %). | Propuesto |
| IDEA-02 | Foto de perfil del estudiante | Foto de perfil para estudiantes mayores de edad, con el selector de fotos del sistema (no requiere permiso de acceso a la galería). No aplica a menores (RN-25). El logo de las instituciones pasó a RF-55. | Equipo | En el MVP, el perfil del estudiante no lo ve nadie más. La encuesta valoró poco el perfil (P6). | Propuesto |
| IDEA-03 | Admisión continua | Permitir oportunidades sin fecha límite, con la etiqueta "Admisión continua" y una fecha de revisión obligatoria. No entra al MVP porque contradice RN-16 (DEC-18 y DEC-19). Se reconsidera si las entrevistas con instituciones muestran que es un caso frecuente. | Equipo | — | Propuesto |
| IDEA-04 | Resultados para instituciones | Mostrar a cada institución totales anónimos de sus oportunidades (vistas, guardados y clics al sitio oficial), sin saber quién (RN-24) y sin mostrar cifras tan bajas que permitan adivinar quién fue. | Equipo | Hoy las instituciones miden sus publicaciones en Instagram. Se valida en las entrevistas con instituciones. | Propuesto |
| IDEA-05 | Enlace para compartir | Cada oportunidad tiene un enlace que funciona fuera de la app (una página web), para que la institución lo comparta en sus redes, por ejemplo en Instagram. | Equipo | Hoy las instituciones difunden sus oportunidades en Instagram. Se valida en las entrevistas con instituciones. | Propuesto |
| IDEA-04 | Resultados para instituciones | Mostrar a cada institución totales anónimos de sus oportunidades (vistas, guardados y clics al sitio oficial), sin saber quién (RN-24) y sin mostrar cifras tan bajas que permitan adivinar quién fue. | Equipo | Hoy las instituciones miden sus publicaciones en Instagram. Se valida en las entrevistas con instituciones. | Propuesto |
| IDEA-05 | Enlace para compartir | Cada oportunidad tiene un enlace que funciona fuera de la app (una página web), para que la institución lo comparta en sus redes, por ejemplo en Instagram. | Equipo | Hoy las instituciones difunden sus oportunidades en Instagram. Se valida en las entrevistas con instituciones. | Propuesto |

---

## 5. Descartados

| ID | Título | Motivo | Fecha |
|---|---|---|---|
| RF-22 | Duplicar oportunidad | Absorbido por RF-21: republicar se hace duplicando, porque una oportunidad cerrada no vuelve a activa (DEC-32). | 8/12/2026 |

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

## Anexo B. Brechas del benchmark

| Brecha | Requerimiento | Decisión |
|---|---|---|
| B-1 Condición del postulante | RF-18 | DEC-28 |
| B-2 Idioma | Criterios de RF-17, RF-53 (1.x) | DEC-30 |
| B-3 Búsqueda por texto | RF-47 | DEC-33 |
| B-4 Cupos | RF-52 (1.x) | DEC-29 |
| B-5 Orden por fecha límite | Criterios de RF-13 | DEC-34 |
| B-6 Programas recurrentes | RF-49 (1.x) | DEC-38 |
| B-7 Solo correo | RF-15, RNF-04 | DEC-23, DEC-24 |
| B-8 Filtro por institución | RF-51 | DEC-35 |
| B-9 Varias sedes | — | DEC-25 (pendiente) |
| B-10 Elegibilidad estructurada | RF-50 (2.0) | DEC-31 |
| B-11 Verificación visible | RF-14, RF-48 | DEC-14 |
| B-12 Cobertura | Criterios de RF-17, RF-54 (1.x) | DEC-27 |
| B-13 Quién otorga y quién imparte | — | DEC-26 (pendiente) |
