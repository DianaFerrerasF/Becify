# Registro de decisiones — Becify

| Dato | Valor |
|---|---|
| Versión del documento | 1.0 |
| Última actualización | 17 de diciembre de 2026 |
| Issue | [#107](https://github.com/DianaFerrerasF/Becify/issues/107) |
| Relacionado con | [Requerimientos](requerimientos.md) · [Reglas de negocio](sprint-0/01-reglas-de-negocio.md) · [Benchmark](sprint-1/02-benchmark.md) · [ADR](adr/README.md) |

## Cómo usar este documento

- **Fuente de verdad.** Toda decisión del proyecto, tomada o por tomar, se registra aquí. Los documentos anteriores remiten a este registro; sus tablas originales se conservan como antecedente o en el historial de Git.
- **Qué va aquí y qué va en un ADR.** Aquí van las decisiones de producto, alcance, reglas y proceso. Las de arquitectura (tecnología, patrones, estructura) van en un [ADR](adr/README.md); si una decisión de este registro depende de un ADR, lo cita.
- **Quién aprueba.** Cada persona decide en su área. Lo que afecta a las dos áreas o al equipo se aprueba solo cuando están de acuerdo Diana y Deurys.
- **No se edita.** Una decisión aprobada o rechazada no se modifica. Si cambia, se registra una nueva y la anterior pasa a `Reemplazada por DEC-xx`.
- **Conversaciones.** Una decisión tomada en una conversación indica la fecha, quiénes participaron y dónde quedó registrada.
- **ID anterior.** Conserva el código que tenía la decisión en su documento de origen, para que las referencias antiguas sigan siendo válidas.

**Estados:** `Pendiente` → `Aprobada` o `Rechazada` → `Reemplazada`.

**Cómo leer las tablas:** cada fila es una decisión. Si está pendiente, "Quiénes" indica el responsable y "Justificación" indica de qué depende.

---

## 1. Proceso

| ID | Decisión | Justificación | Estado | Quiénes | Origen y relacionados |
|---|---|---|---|---|---|
| DEC-01 | **Registro de decisiones del proyecto.** Las decisiones se centralizan en este documento. Los documentos anteriores remiten aquí. Las tareas van a Issues, no a los documentos. | Las decisiones estaban repartidas en cuatro documentos, sin un lugar único para consultar su estado. Depende de: aprobación del PR de #107. | Pendiente | Responsable: Diana y Deurys | Conversación de Diana del 17/12/2026; registrada en #107.<br>Rel.: #107, #15. |
| DEC-02 | **Sprints de 14 días.** Desde el Sprint 4 los sprints duran 14 días, de martes a lunes. Sprint 4: del 22/12/2026 al 04/01/2027. El Sprint 3 termina el 21/12/2026. Los Sprints 3 y 4 terminan pendientes y bases; el MVP se construye desde el Sprint 5. Reemplaza los sprints de 1 semana de [`03-equipo-scrum-y-github.md`](03-equipo-scrum-y-github.md). | Deurys propuso 2 semanas por el contexto académico; Diana aceptó 14 días para dejar margen a compromisos externos que no se pueden mover. El margen depende de comprometer menos trabajo por sprint. | Aprobada<br>17/12/2026 | Diana y Deurys | Conversación del equipo; registrada en #107.<br>Rel.: #70. |

---

## 2. Cuentas y menores

| ID | Decisión | Justificación | Estado | Quiénes | Origen y relacionados |
|---|---|---|---|---|---|
| DEC-03<br>Antes: Reglas de negocio, decisión 1 | **Edad mínima y registro de menores.** Edad mínima 13 años. De 13 a 17 años se piden nombre y correo del tutor y una casilla de compromiso obligatoria; el tutor recibe un correo para validar o no autorizar, y la cuenta queda pendiente hasta que valide. Sin documento de identidad en el MVP. Cuenta de tutor en la versión 2.0. | Ley 136-03 y Ley 172-13; se pide lo mínimo necesario hasta confirmar con asesoría legal. | Aprobada (provisional hasta la consulta legal)<br>26/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-38, RN-39, RF-10, RF-42, #41, #42. |
| DEC-04<br>Antes: Reglas de negocio, puntos abiertos | **Plazo para la respuesta del tutor.** Propuesta: 7 días. | Depende de: consulta legal (#42). | Pendiente | Responsable: Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-38, DEC-03. |
| DEC-05<br>Antes: Reglas de negocio, puntos abiertos | **Documento de identidad del tutor.** Propuesta: no se pide en el MVP. | Depende de: consulta legal (L-1 y L-15, #42). | Pendiente | Responsable: Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-38, DEC-03. |
| DEC-06<br>Antes: Reglas de negocio, puntos abiertos | **Límites de envío de correos al tutor.** Pendiente: límites por dirección de correo y por dispositivo. | — | Pendiente | Responsable: Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-38, #41. |
| DEC-07<br>Antes: Reglas de negocio, decisión 5 | **Retención de datos tras la baja.** Estudiante, borrado inmediato (incluidos los datos del tutor). Institución, se conservan la auditoría y los reportes durante 2 años (parámetro provisional). | Minimización de datos (Ley 172-13) y trazabilidad de las acciones administrativas. | Aprobada (provisional hasta la consulta legal)<br>26/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-08, RN-37, RF-08, #42. |
| DEC-08<br>Antes: D-6 | **Configuración de Supabase Auth.** Enlace de retorno a la app (deep link), PKCE, enlaces que caducan en 1 hora o menos y límites de intentos. Con usuarios reales se usa SMTP propio. | Seguridad de la autenticación (OWASP MASVS). | Aprobada<br>06/12/2026 | Deurys | Respuestas de Deurys en [requerimientos](requerimientos.md), sección 6.1.1 (PR #66).<br>Rel.: RF-02, RF-05, RF-06, RF-07, #52, #99. |
| DEC-09<br>Antes: D-8 | **Iniciar sesión con Apple.** No por ahora; se retoma si iOS entra al MVP (DEC-10). | Apple lo exige solo si la app sale en iOS y ofrece iniciar sesión con Google. | Aprobada<br>06/12/2026 | Deurys | Respuestas de Deurys en [requerimientos](requerimientos.md), sección 6.1.1 (PR #66).<br>Rel.: RN-04, RNF-02, DEC-10. |
| DEC-10<br>Antes: C-1 | **iOS en el lanzamiento del MVP.**  | Depende de: evaluar costos (Apple Developer Program, Google Play y disponibilidad de una Mac). | Pendiente | Responsable: Diana | [Requerimientos](requerimientos.md), sección 6.4.<br>Rel.: RNF-02, DEC-09. |

---

## 3. Instituciones y verificación

| ID | Decisión | Justificación | Estado | Quiénes | Origen y relacionados |
|---|---|---|---|---|---|
| DEC-11<br>Antes: Reglas de negocio, decisión 2 | **Verificación de instituciones.** Dominio de correo oficial, sitio web verificable y aprobación manual de un administrador. | La confianza es la propuesta de valor central de Becify. | Aprobada (provisional)<br>25/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-09, RN-10, RF-12, RF-14. |
| DEC-12<br>Antes: Reglas de negocio, decisión 3 | **Moderación de oportunidades.** Las instituciones aprobadas publican directamente; hay reportes y retiro posterior. | Evita revisar cada oportunidad con un equipo de 2 personas; la verificación se hace sobre la institución. | Aprobada<br>25/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-40, RF-20, RF-31. |
| DEC-13<br>Antes: C-2, D-4 | **Publicación asistida (opción híbrida).** Propuesta: el equipo publica al inicio convocatorias públicas marcadas "Revisada por Becify" y las instituciones las reclaman al registrarse. Diana prefiere esta opción; Deurys está de acuerdo con ADR (06/12/2026). | Depende de: ADR, consulta legal (#42) y contacto con instituciones. | Pendiente | Responsable: Diana y Deurys | [Requerimientos](requerimientos.md), secciones 6.1.1 y 6.4.<br>Rel.: RF-23, RF-24, RN-09, RN-40. |
| DEC-14<br>Antes: DB-6 | **Verificación visible y "Cómo verificamos".** Se muestra la fecha de verificación de la institución, no de cada oportunidad, solo si está aprobada. Una página breve explica qué revisa Becify y qué no garantiza (la adjudicación ni lo que ocurre en el sitio externo); no promete seguridad total. Deurys revisa el texto. | Ninguna de las 11 fuentes del benchmark muestra quién verificó ni cuándo. Una fecha por oportunidad envejece y obligaría a verificar cada una. | Aprobada<br>08/12/2026 | Diana y Deurys | Conversación de Diana (08/12/2026) y respuesta de Deurys en #15.<br>Rel.: RF-14, RF-48, RN-10. |

---

## 4. Oportunidades

| ID | Decisión | Justificación | Estado | Quiénes | Origen y relacionados |
|---|---|---|---|---|---|
| DEC-15<br>Antes: Reglas de negocio, decisión 4 | **País de la oportunidad.** Uno o varios países de destino académico; en modalidad virtual, el país sede de la institución. | — | Aprobada<br>25/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-14, RF-18. |
| DEC-16<br>Antes: Reglas de negocio, decisión 7 | **Modalidad y tipo de oportunidad.** Dos atributos separados: `modalidad` y `tipo_oportunidad`. | — | Aprobada<br>25/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-14, RF-18. |
| DEC-17<br>Antes: Reglas de negocio, puntos abiertos | **Catálogos de modalidad y tipo.** Pendiente: valores definitivos de `modalidad` y `tipo_oportunidad`. | Depende de: cierre de la encuesta. | Pendiente | Responsable: Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-14, DEC-16. |
| DEC-18<br>Antes: Reglas de negocio, decisión 8 | **Fecha límite obligatoria.** Siempre obligatoria; en admisión continua se registra el cierre del ciclo vigente. | — | Aprobada<br>25/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-16, RF-16, DEC-19. |
| DEC-19<br>Antes: C-7 | **Admisión continua.** No se permiten oportunidades sin fecha límite. Pasa a IDEA-03 y se reconsidera si las instituciones muestran que es frecuente. | Contradice RN-16 y DEC-18, que ya cubre el caso (cierre del ciclo y republicación). | Rechazada para el MVP<br>07/12/2026 | Diana | [Requerimientos](requerimientos.md), sección 6.4 (PR #90).<br>Rel.: RN-16, IDEA-03, DEC-18. |
| DEC-20<br>Antes: Reglas de negocio, decisión 9 | **Secundaria con "Todas las carreras".** En el MVP, una oportunidad de secundaria siempre lleva "Todas las carreras"; las áreas técnicas quedan para la versión 2.0. | — | Aprobada<br>25/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3.<br>Rel.: RN-15, #82. |
| DEC-21<br>Antes: C-3, D-2 | **Secciones de la oportunidad.** Columnas fijas. Son obligatorias descripción, requisitos, pasos para postular, documentos y beneficios. "Documentos" solo puede quedar vacío si se marca "La convocatoria no indica documentos por ahora". Cada sección obligatoria lleva `NOT NULL` y `CHECK (length(trim(columna)) > 0)`. El catálogo de documentos frecuentes pasa a 1.x junto con RF-35. | El 32 % de la encuesta señala requisitos poco claros y el 34 %, trámites complicados. | Aprobada<br>07/12/2026 | Diana y Deurys | [Requerimientos](requerimientos.md), secciones 6.1.1 y 6.4 (PR #66 y #90).<br>Rel.: RF-17, RF-28, RF-35, RN-14, #89. |
| DEC-22<br>Antes: D-1 | **Validación de enlaces oficiales.** `CHECK` de `^https://` y una función en el servidor que rechaza IP, `localhost`, redes internas y acortadores. Si el dominio no coincide con el de la institución, avisa sin bloquear. | OWASP MASVS (comunicación segura); la regla que manda es la del servidor, no la del formulario. | Aprobada<br>06/12/2026 | Deurys | Respuestas de Deurys en [requerimientos](requerimientos.md), sección 6.1.1 (PR #66).<br>Rel.: RNF-04, RF-15, RF-21. |
| DEC-23<br>Antes: DB-4 | **Correo de postulación.** El enlace oficial `https` sigue obligatorio y se puede agregar un correo de postulación opcional. La base valida su formato y largo máximo. Va a revisión del administrador, sin bloquear la publicación, si su dominio no coincide con el de la institución o si es de un proveedor genérico (Gmail, Outlook, Hotmail, Yahoo). | Hay convocatorias cuyo único canal es el correo (benchmark). Los proveedores genéricos son donde más se suplanta. | Aprobada<br>08/12/2026 | Diana y Deurys | Conversación de Diana (08/12/2026) y respuesta de Deurys en #15.<br>Rel.: RF-15, RNF-04, DEC-22, DEC-24. |
| DEC-24 | **Visibilidad mientras el correo está en revisión.** Pendiente: si el estudiante ve la oportunidad, o solo el correo, mientras el administrador revisa el correo de postulación. | — | Pendiente | Responsable: Deurys | Revisión de la respuesta de Deurys a DB-4 (08/12/2026).<br>Rel.: DEC-23, RNF-04. |
| DEC-25<br>Antes: DB-5 | **Programa con varias sedes.** Propuesta de Diana (08/12/2026): en el MVP se publica como oportunidades separadas, sin cambio de esquema. | Depende de: #82, junto con DEC-26. | Pendiente | Responsable: Diana y Deurys | [Benchmark](sprint-1/02-benchmark.md) v1.0, sección 5.<br>Rel.: RF-21, #82. |
| DEC-26<br>Antes: DB-7 (B-13) | **Quién otorga y quién imparte.** Pendiente: separar quién otorga la beca de quién la imparte o gestiona. | Depende de: #82, junto con DEC-25. | Pendiente | Responsable: Deurys | [Benchmark](sprint-1/02-benchmark.md) v1.0, sección 5, y respuesta de Deurys en #15.<br>Rel.: #82. |
| DEC-27<br>Antes: DB-7 (B-12) | **Cobertura de la beca.** En el MVP basta `beca_completa` o `beca_parcial`. Si es parcial, "Beneficios" indica el porcentaje o remite a la convocatoria. El campo de porcentaje pasa a 1.x. | El estudiante debe saber cuánto cubre la beca (Diana); `tipo_oportunidad` ya distingue completa y parcial, y el campo quedaría vacío a menudo (Deurys). | Aprobada<br>08/12/2026 | Diana y Deurys | Respuesta de Deurys en #15 y conversación de Diana (08/12/2026). Deurys confirma el criterio del texto en la revisión de este documento.<br>Rel.: RF-17, RF-54. |
| DEC-28<br>Antes: DB-1 (B-1), DB-2 | **Condición del postulante.** Entra al MVP. Es obligatoria y vale "Cualquier condición" por defecto (por ingresar, en curso, egresado). | El nivel académico no basta: muchas becas exigen una condición. Con un valor por defecto el filtro siempre funciona y no hay valores vacíos. | Aprobada<br>08/12/2026 | Diana y Deurys | Respuesta de Deurys en #15; Diana de acuerdo (08/12/2026).<br>Rel.: RF-18. |
| DEC-29<br>Antes: DB-1 (B-4) | **Cupos.** No entra al MVP; pasa a 1.x. Durante el uso del MVP se explora si hace falta. | La mayoría de las convocatorias no publica cupos; el campo quedaría casi siempre vacío. | Aprobada<br>08/12/2026 | Diana y Deurys | Respuesta de Deurys en #15; Diana de acuerdo (08/12/2026).<br>Rel.: RF-52. |
| DEC-30<br>Antes: B-2 | **Idioma de la oportunidad.** En el MVP, si la oportunidad se imparte en un idioma distinto del español, "Requisitos" lo indica y el formulario lo recuerda. El filtro por idioma pasa a 1.x. | Quien postula sin dominar el idioma pierde tiempo y la oportunidad (Diana). El filtro se agrega después con poco costo y no bloquea el MVP (Deurys). | Aprobada<br>08/12/2026 | Diana y Deurys | Respuesta de Deurys en #15 y conversación de Diana (08/12/2026). Deurys confirma el criterio del texto en la revisión de este documento.<br>Rel.: RF-17, RF-53. |
| DEC-31<br>Antes: B-10 | **Requisitos de elegibilidad estructurados.** Edad, índice y nacionalidad como datos pasan a la versión 2.0; en el MVP van en el texto de "Requisitos". | Compararlos exigiría pedir esos datos al estudiante, contra la minimización de datos (Ley 172-13 y Ley 136-03). | Aprobada<br>08/12/2026 | Diana y Deurys | Conversación de Diana (08/12/2026) y respuesta de Deurys en #15.<br>Rel.: RF-50, RF-41. |
| DEC-32<br>Antes: D-3 (respuesta en #15) | **Republicar es duplicar.** Para republicar, la institución duplica la oportunidad como borrador, con las fechas vacías. `publicada_en` se llena sola la primera vez que pasa a activa, así que el duplicado cuenta como nuevo en el resumen. RF-22 queda absorbido por RF-21. | Una oportunidad cerrada no vuelve a activa (#94); duplicar conserva el historial. | Aprobada<br>08/12/2026 | Diana y Deurys | Propuesta de Deurys en #15; Diana elige incluirlo en RF-21 (08/12/2026).<br>Rel.: RF-21, RF-22, RF-29, #82, #94. |

---

## 5. Búsqueda y listado

| ID | Decisión | Justificación | Estado | Quiénes | Origen y relacionados |
|---|---|---|---|---|---|
| DEC-33<br>Antes: C-6, DB-1 (B-3), D-11 | **Búsqueda por texto.** Entra al MVP como Importante. Búsqueda de texto completo de PostgreSQL con `unaccent` e índice GIN, después de los países y carreras (#47). | — | Aprobada<br>07/12/2026 | Diana y Deurys | [Requerimientos](requerimientos.md), sección 6.4, y [benchmark](sprint-1/02-benchmark.md) v1.0, sección 5.<br>Rel.: RF-47, RNF-13. |
| DEC-34<br>Antes: DB-3 | **Orden del listado.** El listado se ordena por defecto por la fecha límite más cercana. | Quien explora ve primero lo que está por vencer; quien busca algo específico usa filtros y búsqueda. | Aprobada<br>07/12/2026 | Diana y Deurys | [Benchmark](sprint-1/02-benchmark.md) v1.0, sección 5; aprobada por Deurys en la revisión del PR #78.<br>Rel.: RF-13. |
| DEC-35<br>Antes: B-8 | **Filtro por institución.** Entra al MVP como Opcional. | — | Aprobada<br>08/12/2026 | Diana | Conversación de Diana (08/12/2026); registrada en este documento.<br>Rel.: RF-51. |

---

## 6. Notificaciones

| ID | Decisión | Justificación | Estado | Quiénes | Origen y relacionados |
|---|---|---|---|---|---|
| DEC-36<br>Antes: C-4, D-3 | **Resumen de nuevas oportunidades.** El estudiante elige diaria o semanal; empieza desactivado (`frecuencia_resumen`). La tabla `avisos_enviados` evita duplicados y sirve de bandeja. La hora de envío está por definir. | — | Aprobada<br>07/12/2026 | Diana y Deurys | [Requerimientos](requerimientos.md), secciones 6.1.1 y 6.4.<br>Rel.: RF-29, RF-30, RN-29, RN-31. |
| DEC-37<br>Antes: C-8, D-12 | **Avisos de cambios.** Se avisa cuando cambia contenido que afecta la postulación (ver criterios de RF-28), con un solo aviso por edición e incluyendo carreras. El título y la descripción no generan aviso, pero toda edición muestra "Actualizada el …". | — | Aprobada<br>07/12/2026 | Diana y Deurys | [Requerimientos](requerimientos.md), sección 6.4 (PR #90).<br>Rel.: RF-28, RN-19, RN-31. |
| DEC-38<br>Antes: B-6 | **Programas recurrentes.** "Avisarme cuando abra" pasa a 1.x. | No bloquea el valor principal del MVP; las vencidas se ocultan (RF-16) y la republicación ya cuenta como nueva en el resumen (DEC-32). | Aprobada<br>08/12/2026 | Diana y Deurys | Conversación de Diana (08/12/2026) y respuesta de Deurys en #15.<br>Rel.: RF-49. |
| DEC-39<br>Antes: D-9 | **Detección de cambios y enlaces rotos.** No entra al MVP; pasa a 1.x. | — | Aprobada<br>06/12/2026 | Deurys | Respuestas de Deurys en [requerimientos](requerimientos.md), sección 6.1.1 (PR #66).<br>Rel.: RF-36, RF-37. |

---

## 7. Otros

| ID | Decisión | Justificación | Estado | Quiénes | Origen y relacionados |
|---|---|---|---|---|---|
| DEC-40<br>Antes: D-7 | **Canal de sugerencias.** Tabla propia, solo insertar, con largo máximo y límite de envíos. | — | Aprobada<br>06/12/2026 | Deurys | Respuestas de Deurys en [requerimientos](requerimientos.md), sección 6.1.1 (PR #66).<br>Rel.: RF-33. |
| DEC-41<br>Antes: Reglas de negocio, decisión 6 | **Idioma de la plataforma.** MVP en español; la app queda preparada para español e inglés en la versión 2.0. | — | Aprobada<br>25/11/2026 | Diana y Deurys | [Reglas de negocio](sprint-0/01-reglas-de-negocio.md), sección 3. |
| DEC-42<br>Antes: C-5 | **Metas para la versión 2.0.** Pendiente: metas medibles, con números y plazo, para empezar la versión 2.0. | — | Pendiente | Responsable: Diana y Deurys | [Requerimientos](requerimientos.md), sección 6.4.<br>Rel.: requerimientos, sección 3. |
