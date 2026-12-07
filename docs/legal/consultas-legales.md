# Consultas legales — Becify

| Dato | Valor |
|---|---|
| Versión del documento | 1.0 |
| Última actualización | 7 de diciembre de 2026 |
| Issue | #42 |
| Relacionado con | [Reglas de negocio](../sprint-0/01-reglas-de-negocio.md) (sección 4) · [Requerimientos](../requerimientos.md) · [Modelo de amenazas](../seguridad/01-modelo-amenazas.md) |

## Cómo usar este documento

- **Para qué sirve:** reunir todas las preguntas que el equipo debe hacer a un abogado especialista en derecho digital y protección de datos en República Dominicana, y registrar sus respuestas.
- **Fuente de seguimiento:** aquí se registra el estado de cada consulta. Las consultas L-1 a L-15 vienen de la sección 4 de las reglas de negocio; desde esta versión se siguen aquí.
- **Versión para el abogado:** existe una copia en Word (`Consultas_Legales_Becify.docx`) con espacios para anotar sus respuestas durante la sesión. Después de la sesión, las respuestas se pasan a este documento y a las reglas marcadas con ⚖.
- **Aviso:** las preguntas y el marco normativo los preparó el equipo, que no está formado por abogados. Nada de lo escrito aquí es una opinión legal.
- **Datos personales:** este documento no contiene datos de usuarios reales. No se deben agregar.

### Prioridad

| Prioridad | Significado |
|---|---|
| **Antes del lanzamiento** | Debe resolverse antes de abrir el registro a usuarios reales (RN-42). |
| **Futuro** | Se consulta antes de construir la función de una versión posterior. |

### Estado

`Pendiente` → `Consultado` → `Resuelto` (la regla o el documento ya se actualizó).

---

## 1. Contexto para el abogado

**Qué es Becify:** una app móvil gratuita que reúne becas y oportunidades de estudio en un solo lugar. Los estudiantes las buscan y guardan, y reciben recordatorios antes de la fecha límite. Las instituciones verificadas las publican. Para postular, el estudiante va al sitio oficial de la institución: Becify no recibe ni envía postulaciones en esta versión.

**Quién la desarrolla:** dos personas físicas (estudiantes de ingeniería), sin sociedad constituida. Es un proyecto de portafolio que se abrirá a usuarios reales.

**Quiénes la usan:**
- Estudiantes desde los 13 años. De 13 a 17 años, con confirmación del tutor legal por correo.
- Instituciones educativas y fundaciones, que se registran y se verifican.
- Administradores (el equipo), que verifican instituciones y moderan.

**Datos que se recogen en la primera versión:**
- De todos: correo, nombre, contraseña (guardada con hash por el proveedor; nadie puede leerla, ni siquiera el equipo), fechas de aceptación de términos y consentimiento.
- De estudiantes: tramo de edad (no la fecha de nacimiento), alias, nivel de estudio e intereses, oportunidades guardadas, marca "Ya apliqué", preferencias de avisos y un identificador del teléfono para enviar notificaciones.
- De estudiantes de 13 a 17 años: nombre y correo del tutor legal, y su respuesta.
- De instituciones: nombre, país, sitio web, logo, descripción y datos de contacto institucional.
- Registros técnicos de los proveedores: dirección IP y datos del dispositivo en los registros de acceso (Supabase Auth) y del sitio web (Netlify).
- No se recogen: fecha de nacimiento, documento de identidad, fotos, notas, CV ni ubicación precisa (la IP permite estimar una ubicación aproximada).

**Dónde se guardan:** en servicios en la nube fuera del país: Supabase (base de datos y autenticación), Firebase de Google (notificaciones) y Netlify (sitio web y encuesta).

**Glosario breve:**
- **Notificación push:** mensaje que aparece en la pantalla del teléfono aunque la app esté cerrada.
- **Proveedor en la nube:** empresa que aloja los datos en sus servidores.
- **Publicación asistida:** el equipo de Becify publica una convocatoria pública de una institución que aún no se ha registrado, enlazando a su fuente oficial.

**Documentos que acompañan la consulta:**
1. Reglas de negocio (`docs/sprint-0/01-reglas-de-negocio.md`).
2. Requerimientos (`docs/requerimientos.md`).
3. Política de privacidad y términos provisionales (becify.app/privacidad.html y becify.app/terminos.html).
4. Flujos de registro, validación del tutor, eliminación de cuenta y reporte de oportunidades.

---

## 2. Consultas antes del lanzamiento

### 2.1 Menores de edad

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-1 | ¿La casilla de compromiso del menor de 13 a 17 años, junto con el correo de confirmación y validación enviado al tutor legal, basta como consentimiento para el tratamiento de sus datos, o se exige otro mecanismo? | La Ley 172-13 (art. 79) remite a la Ley 136-03 para la protección de datos de menores. | Casilla con fecha y versión de los términos, más correo de confirmación al tutor. | RN-38, RF-10 | Antes del lanzamiento | Pendiente | |
| L-2 | ¿Es jurídicamente válido establecer los 13 años como edad mínima de registro para un servicio digital educativo en RD? | La Ley 136-03 define la adolescencia a partir de los 13 años, sin una edad digital de consentimiento. | Edad mínima: 13 años. | RN-38 | Antes del lanzamiento | Pendiente | |
| L-15 | Datos del tutor legal (nombre y correo, proporcionados por el menor): ¿qué base legal ampara su tratamiento? ¿Se requiere su documento de identidad? ¿Qué contenido mínimo debe tener el correo de confirmación y cuánto tiempo se conservan los datos si el tutor no responde o no autoriza? | El tutor es un tercero que no inició el registro. | Sin documento de identidad; uso exclusivo para la verificación; borrado inmediato si rechaza, si vence el plazo (provisional: 7 días) o si se elimina la cuenta; límite de envíos. | RN-38, RN-08, RF-10 | Antes del lanzamiento | Pendiente | |
| L-26 | ¿Hay restricciones para enviar notificaciones y resúmenes de oportunidades a estudiantes de 13 a 17 años? ¿El tutor debe autorizarlos de forma expresa? | Los avisos son parte del servicio, pero el resumen por intereses usa datos del perfil. | Los avisos se activan por el estudiante, después de la validación del tutor. | RN-38, RF-27, RF-29 | Antes del lanzamiento | Pendiente | |

### 2.2 Consentimiento, privacidad y documentos legales

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-8 | Revisión formal de los textos de consentimiento, términos de servicio y política de privacidad (finalidad, destinatarios, derechos y casilla separada). | Los arts. 5.3 y 5.4 de la Ley 172-13 exigen información previa clara y consentimiento destacado. | Borradores provisionales redactados por el equipo (v0.1). | RN-07, RN-28, RF-03 | Antes del lanzamiento | Pendiente | |
| L-23 | ¿Las casillas de aceptación registradas con fecha, hora y versión del texto tienen validez como consentimiento electrónico? ¿Aplica la Ley 126-02 de Comercio Electrónico, Documentos y Firmas Digitales u otra norma? | El consentimiento se da solo dentro de la app. | Registro de fecha, hora y versión de los términos aceptados. | RN-07, RF-03 | Antes del lanzamiento | Pendiente | |
| L-18 | ¿Usar el nivel de estudio y los intereses del perfil para enviar un resumen de oportunidades está cubierto por la finalidad general del consentimiento, o requiere un consentimiento específico? | El resumen es opcional: el estudiante lo activa y elige si es diario o semanal. | Opcional y desactivado por defecto; finalidad descrita en la política. | RN-07, RN-29, RF-29 | Antes del lanzamiento | Pendiente | |
| L-22 | ¿La medición de uso de la app y del sitio web (analítica mínima, sin identificar a la persona) requiere consentimiento o aviso? ¿Y las cookies del sitio web? | Se planea una analítica mínima antes del lanzamiento. | Analítica sin datos que identifiquen, informada en la política. | RN-07 | Antes del lanzamiento | Pendiente | |
| L-25 | ¿Las declaraciones de privacidad que exigen las tiendas (Google Play "Seguridad de los datos" y App Store "Etiquetas de privacidad") deben revisarse legalmente para que coincidan con la política? | Una diferencia entre ambas puede causar el rechazo de la app o un reclamo. | El equipo las completa a partir de la política. | RNF-01, RNF-02 | Antes del lanzamiento | Pendiente | |

### 2.3 Responsable del tratamiento y proveedores

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-6 | Al operar como dos personas físicas sin sociedad constituida, ¿cómo se declara la responsabilidad del tratamiento, qué domicilio se informa y aplica algún registro de banco de datos? | El art. 5.3 exige informar la identidad y el domicilio del responsable. | Corresponsables del equipo; domicilio por definir. | RN-42 | Antes del lanzamiento | Pendiente | |
| L-7 | Para alojar los datos en servidores en la nube fuera del país (Supabase, Firebase), ¿basta el consentimiento expreso e informado del usuario (art. 80, numerales 1 y 6)? | Regula la transferencia internacional de datos. | Consentimiento informado en una casilla independiente. | RN-07 | Antes del lanzamiento | Pendiente | |
| L-19 | Los proveedores que tratan datos por cuenta de Becify (Supabase, Firebase de Google, Netlify y el futuro proveedor de correo), ¿son encargados del tratamiento? ¿Basta aceptar sus términos estándar o se necesita un contrato? ¿Deben nombrarse en la política? | Complementa L-7. | Nombrarlos en la política como destinatarios. | RN-07 | Antes del lanzamiento | Pendiente | |
| L-10 | ¿Los datos de contacto corporativo de las instituciones (nombre, cargo, correo y teléfono institucional) quedan cubiertos por la excepción del art. 4.4? | Define las obligaciones sobre las cuentas institucionales. | Exigir correo con dominio institucional. | RN-10, RN-41 | Antes del lanzamiento | Pendiente | |
| L-35 | Registros técnicos: Supabase Auth y Netlify guardan la dirección IP y datos del dispositivo en sus registros de acceso. ¿Son datos personales? ¿Deben informarse en la política, con qué finalidad y por cuánto tiempo? | Complementa L-21 (encuesta) para la app y el sitio web. | Informarlos como datos técnicos usados por seguridad, con el plazo de cada proveedor. | RN-07, RNF-07 | Antes del lanzamiento | Pendiente | |

### 2.4 Derechos, conservación y seguridad

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-9 | ¿Aplican los plazos de 5 días hábiles (acceso) y 10 días hábiles (rectificación o supresión)? ¿Qué medio de acreditación de identidad es proporcional? | Define el manual interno de atención de derechos (art. 13.5). | Plazos de referencia de la Ley 172-13. | RN-41, RF-09 | Antes del lanzamiento | Pendiente | |
| L-5 | Al eliminar una cuenta de estudiante, ¿hay obligación de conservar algún dato desvinculado por razones legales o por reportes en los que participó (arts. 8 y 15)? | Define las excepciones al borrado inmediato. | Borrado del perfil; los reportes quedan sin autor. | RN-08, RN-37, RF-08 | Antes del lanzamiento | Pendiente | |
| L-4 | ¿Cuál es el plazo recomendado para conservar registros de auditoría y reportes de fraude tras la baja de una institución? | El art. 15 vincula la conservación al plazo de prescripción de responsabilidades. | Parámetro configurable de 2 años. | RN-37, RNF-07 | Antes del lanzamiento | Pendiente | |
| L-11 | ¿Cuál es un plazo aceptable de rotación para que los datos de una cuenta eliminada desaparezcan de las copias de respaldo? | Define la cláusula de respaldos de la política. | Rotación periódica documentada en la política. | RN-43, RNF-08 | Antes del lanzamiento | Pendiente | |
| L-24 | Ante una brecha de seguridad (acceso no autorizado a datos), ¿existe obligación de avisar a los usuarios o a una autoridad? ¿En qué plazo y con qué contenido? ¿Aplica la Ley 53-07 sobre Crímenes y Delitos de Alta Tecnología para denunciar? | El equipo necesita un plan de respuesta a incidentes. | Política de reporte de vulnerabilidades en #76. Falta el plan de respuesta a incidentes (contener, evaluar y avisar). | Modelo de amenazas | Antes del lanzamiento | Pendiente | |

### 2.5 Contenido publicado y responsabilidad

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-12 | ¿Qué cláusulas de exención de responsabilidad, normas de publicación y facultad de retiro deben incluirse en los términos que aceptan las instituciones? | Cubre el tiempo entre la publicación y la moderación por reporte. | Moderación posterior con facultad de retiro. | RN-40, RF-21 | Antes del lanzamiento | Pendiente | |
| L-16 | Publicación asistida: ¿puede Becify resumir y enlazar convocatorias públicas de instituciones no registradas, y mostrar su nombre y logo, sin su autorización? ¿Quién responde si la información resumida tiene un error? ¿La etiqueta "Revisada por Becify" puede interpretarse como una garantía? | Busca que la app tenga contenido desde el primer día. La institución puede reclamar la ficha después. | Resumen con palabras propias, enlace a la fuente oficial, fecha de revisión visible y etiqueta distinta de "Verificada". | RN-09, RN-40, RF-23, RF-24 | Antes del lanzamiento | Pendiente | |
| L-17 | ¿Qué límite de responsabilidad debe tener Becify frente a los estudiantes si una fecha publicada es incorrecta o un recordatorio no llega y el estudiante pierde una oportunidad? | La app depende de información de terceros y de servicios de notificaciones. | Aviso en los términos de que la fuente oficial prevalece. | RN-18, RF-15, RF-27 | Antes del lanzamiento | Pendiente | |
| L-20 | Reportes y sugerencias: ¿se debe informar a la institución quién reportó su oportunidad? ¿Cuánto tiempo se conservan los reportes y las sugerencias? ¿Hay riesgo legal si un reporte resulta falso? | Los reportes pueden afectar la reputación de una institución. | No se revela al autor del reporte; las sugerencias no piden datos personales. | RN-40, RF-20, RF-33 | Antes del lanzamiento | Pendiente | |

### 2.6 Encuesta de investigación

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-13 | ¿La encuesta anónima de levantamiento de requerimientos requiere algún aviso adicional si no recolecta datos identificables (arts. 5.3 y 72)? | Encuesta del Sprint 0 en encuesta.becify.app. | Encuesta anónima; respuestas fuera del repositorio. | — | Antes del lanzamiento | Pendiente | |
| L-21 | El servicio de formularios (Netlify) registra la dirección IP de quien responde. ¿Eso convierte la encuesta en no anónima? ¿Cuánto tiempo pueden conservarse las respuestas exportadas y cómo se documenta su borrado? | La versión 1.2 de la encuesta ya informa que se registra la IP. | Aviso en la introducción; copia local con fecha de borrado; respuestas borradas del servicio. | — | Antes del lanzamiento | Pendiente | |

### 2.7 Marco normativo

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-14 | ¿Existen reglamentos complementarios o modificaciones posteriores a la Ley 172-13 aplicables a plataformas móviles en RD? | Asegura que el marco de referencia esté actualizado. | Ley 172-13 (texto de 2013) y Ley 136-03. | Todas ⚖ | Antes del lanzamiento | Pendiente | |
| L-27 | ¿Qué otras normas aplican a Becify? Lista preparada por el equipo, a confirmar: Constitución (derecho a la intimidad y acción de hábeas data), Ley 172-13, Ley 136-03, Ley 126-02 (comercio electrónico), Ley 53-07 (delitos de alta tecnología) y Ley 358-05 (protección al consumidor, si aplica a un servicio gratuito). ¿Falta o sobra alguna? | El equipo no tiene formación jurídica. | — | Todas ⚖ | Antes del lanzamiento | Pendiente | |

---

## 3. Consultas para versiones futuras

| ID | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Prioridad | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-3 | ¿Qué requisitos de verificación del vínculo y del consentimiento debe cumplir una cuenta de tutor para menores de 13 años? | Define el flujo de tutores de la versión 2.0. | Diferido a la versión 2.0. | RN-39, RF-42 | Futuro | Pendiente | |
| L-28 | Postulación integrada: si Becify envía los datos del estudiante a la institución, ¿qué base legal aplica, quién es responsable de esos datos y se necesita un consentimiento por cada postulación? | Cambia el papel de Becify: pasa de mostrar información a transmitir datos. | Consentimiento por postulación. | RN-18, RF-38 | Futuro | Pendiente | |
| L-29 | Documentos académicos (notas, certificados, CV): ¿son datos sensibles? ¿Qué medidas mínimas de seguridad exigen? ¿Pueden guardarse de menores? | Hoy están prohibidos en el MVP (RN-25, RN-26). | No se guardan en el MVP. | RN-25, RN-26, RF-41 | Futuro | Pendiente | |
| L-30 | Mensajería y opiniones: ¿qué responsabilidad tiene Becify por mensajes entre estudiantes e instituciones y por opiniones publicadas? ¿Qué reglas aplican a mensajes con menores? | Contenido creado por usuarios. | Con moderación. | RN-34, RN-35, RF-39, RF-40 | Futuro | Pendiente | |
| L-31 | Recomendaciones basadas en la actividad del estudiante: ¿se consideran decisiones automatizadas o elaboración de perfiles con obligaciones adicionales? | Usaría el historial de uso, no solo el perfil. | Opcional y explicable. | RF-46 | Futuro | Pendiente | |
| L-32 | Instituciones con varios administradores y acceso a estudiantes interesados: ¿qué consentimiento hace falta para que una institución vea a los estudiantes interesados? | Hoy las instituciones no ven datos de estudiantes. | Solo con consentimiento expreso. | RN-13, RN-24, RF-43, RF-44 | Futuro | Pendiente | |
| L-33 | ¿Cuándo conviene constituir una sociedad (por ejemplo, una SRL) para limitar la responsabilidad personal del equipo? ¿Conviene registrar la marca "Becify" en la ONAPI? | Relacionado con L-6. | Por evaluar al crecer. | RN-42 | Futuro | Pendiente | |
| L-34 | Si en el futuro Becify obtiene ingresos (publicidad, planes para instituciones u otros), ¿qué obligaciones adicionales aparecen (fiscales, de consumo y de privacidad)? | Hipotético: hoy no hay ingresos. | — | — | Futuro | Pendiente | |

---

## 4. Registro de la sesión

Se completa después de cada sesión con el abogado.

| Fecha | Abogado o institución | Asistentes | Consultas tratadas | Documento de respuestas |
|---|---|---|---|---|
| | | | | |

## 5. Acciones derivadas

Cada respuesta que cambie una regla, un requerimiento o un documento genera un Issue.

| Consulta | Acción | Issue | Estado |
|---|---|---|---|
| | | | |
