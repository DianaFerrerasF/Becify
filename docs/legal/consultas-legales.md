# Consultas legales — Becify

| Dato | Valor |
|---|---|
| Versión del documento | 2.0 |
| Última actualización | 20 de diciembre de 2026 |
| Issue | #42 |
| Relacionado con | [Reglas de negocio](../sprint-0/01-reglas-de-negocio.md) (sección 4) · [Requerimientos](../requerimientos.md) · [Modelo de amenazas](../seguridad/01-modelo-amenazas.md) |

## Cómo usar este documento

- **Para qué sirve:** reunir todas las preguntas que el equipo debe hacer a un abogado especialista en derecho digital y protección de datos en República Dominicana, y registrar sus respuestas.
- **Fuente de seguimiento:** aquí se registra el estado de cada consulta. Las consultas L-1 a L-15 vienen de la sección 4 de las reglas de negocio y se siguen aquí.
- **Versión para el abogado:** existe una copia en Word (`Consultas_Legales_Becify_v2.docx`), guardada fuera del repositorio, con espacios para anotar sus respuestas, un diccionario y los textos legales completos. No incluye los códigos internos (RN, RF) ni la columna "Cambio". En L-13 y L-21, el Word tiene más detalle que este documento, que es público. Después de la sesión, las respuestas se pasan a este documento y a las reglas marcadas con ⚖.
- **Aviso:** las preguntas y el marco normativo los preparó el equipo, que no está formado por abogados. Nada de lo escrito aquí es una opinión legal.
- **Datos personales:** este documento no contiene datos de usuarios reales. No se deben agregar.

### Prioridad

| Prioridad | Significado |
|---|---|
| **Antes del lanzamiento** | Debe resolverse antes de abrir el registro a usuarios reales (RN-42). |
| **Futuro** | Se consulta antes de construir la función de una versión posterior. |

### Cambio respecto a la versión 1.0

| Cambio | Significado |
|---|---|
| **Nueva** | No existía en la versión 1.0. Su propuesta es una opción en estudio, sin decidir, salvo en L-39, L-46, L-49, L-53 y L-54, que ya se apoyan en reglas del proyecto. |
| **Ampliada** | Se agregaron preguntas o contexto. |
| **Corregida** | Se cambió un dato que no era exacto. |
| **Adelantada** | Pasó de "Futuro" a "Antes del lanzamiento". |
| — | Sin cambios de fondo. |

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

**Datos que se recogen hoy** (la app todavía no recoge datos):

| Dato | Quién lo recoge |
|---|---|
| Dirección IP y datos del navegador de quien responde la encuesta | Netlify, de forma automática. El equipo no los pide ni los usa. El tratamiento de estos datos está en consulta (L-21) |
| Respuestas de la encuesta: nivel de estudio o tipo de institución, preferencias y comentarios abiertos. Sin nombre, correo, teléfono ni edad | El equipo, mediante el formulario de Netlify |
| Correos que alguien decida enviar a contacto@becify.app o a becifyapp@gmail.com: dirección, nombre y contenido | El equipo, en Zoho Mail y en Gmail |
| Dirección IP de quien visita el sitio web | Posiblemente Netlify, en sus registros técnicos. Falta confirmarlo con el proveedor |

**Datos que recogerá la app:**

| Dato | De quién | Para qué |
|---|---|---|
| Correo electrónico | Todos | Iniciar sesión y comunicarse |
| Nombre | Todos | Identificar la cuenta |
| Contraseña (protegida de forma irreversible; nadie puede leerla) | Todos | Iniciar sesión |
| Fecha y versión de los términos y del consentimiento | Todos | Demostrar la aceptación |
| Tramo de edad (13 a 17, o 18 o más) | Estudiantes | Saber si hace falta un tutor |
| Nombre y correo del tutor, y su respuesta | Estudiantes de 13 a 17 | Pedir la autorización |
| Oportunidades guardadas y marca "Ya apliqué" | Estudiantes | Seguimiento personal y recordatorios |
| Alias, nivel de estudio e intereses | Estudiantes | Filtrar y enviar el resumen |
| Preferencias de avisos e identificador del teléfono | Estudiantes | Decidir y enviar los avisos |
| Motivo de un reporte y sugerencias (textos libres) | Estudiantes | Moderar convocatorias y mejorar la app |
| Nombre y enlace a la foto de la cuenta de Google | Quien entre con Google | Los puede entregar Google; por decidir (L-42) |
| Nombre, país, sitio web, logo y descripción | Instituciones | Mostrar a la institución verificada |
| Dirección IP y datos del dispositivo | Todos | Seguridad; los registran los proveedores |

No se recogerán: fecha de nacimiento, documento de identidad, notas, currículum, ubicación precisa ni datos sensibles.

**Proveedores** (sus servidores pueden estar fuera del país):

| Proveedor | Para qué se usa | Qué recibe |
|---|---|---|
| Netlify (en uso) | Sitio web y encuesta | Respuestas, dirección IP y datos del navegador |
| Zoho Mail (en uso) | Correo contacto@becify.app | Nombre, correo y contenido de los mensajes |
| Google, Gmail (en uso) | Correo anterior, becifyapp@gmail.com | Nombre, correo y contenido de los mensajes |
| Almacenamiento interno del equipo (en uso) | Guardar el análisis de la encuesta | Respuestas de la encuesta |
| Supabase | Base de datos, cuentas y contraseñas | Todos los datos de la app. Hoy solo contiene datos inventados |
| Google (Firebase) | Notificaciones en el teléfono | Identificador del teléfono y texto del aviso |
| Google (inicio de sesión) | Entrar sin crear contraseña | Correo, nombre y, posiblemente, foto |
| Servicio de envío de correos (por elegir) | Correos al tutor y de recuperación | Correo del usuario o del tutor, y nombre |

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

**Prioritarias** (cambian la forma de construir la app):

| Consulta | Por qué es urgente |
|---|---|
| L-1, L-15 y L-39 | Definen cómo se construye la autorización del tutor. |
| L-2 y L-38 | Definen qué datos de edad se guardan. |
| L-36 | Define quién acepta los términos cuando el usuario es menor. |
| L-42 | Define qué se conserva al entrar con Google. Está por configurarse. |
| L-6 y L-33 | Definen quién responde y qué domicilio se publica. |
| L-7 y L-19 | Definen si se pueden usar los proveedores actuales. |
| L-44 | Define en qué países se publica la app. |
| L-49 | Define la responsabilidad ante una convocatoria falsa. |
| L-52 | Define si se puede probar la app antes de tener los textos definitivos. |
| L-53 | Define el riesgo penal de los dos integrantes. |

### 2.1 Menores de edad

| ID | Cambio | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-1 | Ampliada | **Autorización del tutor.** ¿La casilla de compromiso del menor de 13 a 17 años, junto con el correo de validación al tutor legal, basta como consentimiento para tratar sus datos, o se exige otro mecanismo? ¿Es suficiente la respuesta de uno solo de los padres? ¿Qué diligencia debe tener Becify para comprobar que quien responde es de verdad el tutor? | La Ley 172-13 (art. 79) remite a la Ley 136-03, al Código Penal y a leyes especiales. Está previsto rechazar que el correo del tutor sea igual al del menor, pero eso no impide que el menor escriba otro correo suyo. | Casilla con fecha y versión de los términos, más correo de validación al tutor. Sin comprobar el vínculo familiar. | RN-38, RF-10 | Pendiente |  |
| L-2 | Ampliada | **Edad mínima y edad falsa.** ¿Es válido fijar los 13 años como edad mínima de registro para un servicio digital educativo en RD? Si una persona declara una edad falsa, ¿qué responsabilidad tiene Becify y qué debe hacer al descubrir que un usuario tiene menos de 13 años? | Según entiende el equipo, la Ley 136-03 define la adolescencia desde los 13 años y no fija una edad digital de consentimiento. La edad es declarada: no se comprueba. | Edad mínima de 13 años. En estudio: si se detecta un menor de 13, borrar la cuenta y sus datos. | RN-38 | Pendiente |  |
| L-15 | — | **Datos del tutor.** Datos del tutor legal (nombre y correo, proporcionados por el menor): ¿qué base legal ampara su tratamiento? ¿Se requiere su documento de identidad? ¿Qué contenido mínimo debe tener el correo de confirmación y cuánto tiempo se conservan los datos si el tutor no responde o no autoriza? | El tutor es un tercero que no inició el registro. Recibe un correo que no pidió. | Sin documento de identidad; uso exclusivo para la verificación; borrado inmediato si rechaza, si vence el plazo (provisional: 7 días) o si se elimina la cuenta; límite de envíos. | RN-38, RN-08, RF-10 | Pendiente |  |
| L-36 | Nueva | **Aceptación de los términos por un menor.** ¿Puede un menor de 13 a 17 años aceptar por sí mismo los Términos y Condiciones, o carece de capacidad para obligarse? ¿Debe aceptarlos el tutor en su nombre? ¿Qué cláusulas no se le podrían oponer a un menor? | Es distinto de L-1: allí se consulta el permiso para tratar datos; aquí, la validez del contrato de uso. | Hoy el menor acepta los términos y el tutor solo valida el registro. El correo al tutor podría incluir también la aceptación de los términos. | RN-07, RN-38 | Pendiente |  |
| L-37 | Nueva | **Qué puede hacer el menor antes de la autorización.** Mientras el tutor no ha validado la cuenta, ¿qué puede hacer el menor? En particular, ¿puede reportar una oportunidad sospechosa, escribir sugerencias o pedir ayuda por correo? | La cuenta pendiente solo permite explorar el catálogo. El diseño actual impide guardar oportunidades, pero permite reportarlas. Las reglas internas no aclaran este caso. | Por definir según su respuesta. | RN-38, RN-40, RF-20 | Pendiente |  |
| L-26 | Ampliada | **Avisos a menores.** ¿Hay restricciones para enviar avisos y resúmenes de oportunidades a estudiantes de 13 a 17 años? ¿El tutor debe autorizarlos de forma expresa? | Los avisos son parte del servicio, pero el resumen por intereses usa datos del perfil. Ver también L-18. | Los avisos los activa el estudiante, después de la validación del tutor. | RN-38, RF-27, RF-29 | Pendiente |  |
| L-38 | Nueva | **Al cumplir 18 años.** Cuando el usuario cumple 18 años, ¿debe dar un consentimiento nuevo? ¿Hay que borrar los datos del tutor en ese momento? ¿Es aceptable que Becify no sepa la fecha exacta? | Por minimización se guarda solo el tramo de edad ("13 a 17" o "18 o más"), no la fecha de nacimiento. El sistema no puede saber cuándo alguien cumple 18. | Preguntar de nuevo el tramo una vez al año y, si ya es mayor, borrar los datos del tutor. Aún sin decidir. | RN-25, RN-38 | Pendiente |  |
| L-39 | Nueva | **Retiro de la autorización y acceso del tutor.** ¿Puede el tutor retirar su autorización después de haberla dado? ¿Puede pedir una copia de los datos del menor o ver qué guarda, o prevalece la intimidad del adolescente? ¿Qué se hace si los padres no están de acuerdo entre sí? | La política reconoce derechos al tutor, pero no explica sus límites. El art. 18 de la Ley 172-13 menciona a los tutores al hablar de quién puede demandar. | El tutor puede pedir por correo el acceso o la eliminación de la cuenta. | RN-41 | Pendiente |  |

### 2.2 Consentimiento, privacidad y documentos legales

| ID | Cambio | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-8 | Ampliada | **Revisión de los textos legales.** Revisión formal de los textos de consentimiento, Términos y Política de Privacidad. ¿Qué falta, qué sobra y qué debe redactarse de otra forma? | Los arts. 5.3 y 5.4 de la Ley 172-13 exigen informar antes y, cuando el consentimiento va junto a otras declaraciones, que sea expreso y destacado. Los textos completos están en los Anexos B y C, y las omisiones que ya detectamos, en el Anexo A. | Borradores provisionales redactados por el equipo (v0.1). Dos casillas separadas: una para términos y otra para datos. | RN-07, RN-28, RF-03 | Pendiente |  |
| L-23 | Ampliada | **Validez de las casillas de aceptación.** ¿Las casillas registradas con fecha, hora y versión del texto equivalen al consentimiento por escrito que pide la ley? ¿Aplica la Ley 126-02 u otra norma? ¿Qué prueba conviene guardar y por cuánto tiempo, incluso si el usuario borra su cuenta? | El art. 5.4 pide consentimiento por escrito o por un medio equivalente. Hoy el registro del consentimiento se borra junto con la cuenta. | Registro de fecha, hora y versión de los términos aceptados. | RN-07, RF-03 | Pendiente |  |
| L-40 | Nueva | **Cambios en los textos.** Cuando cambien los Términos o la Política, ¿basta con avisar o hay que pedir una aceptación nueva? ¿Con cuánta antelación? En el caso de menores, ¿debe volver a validar el tutor? | Se guarda la versión aceptada, pero no hay un procedimiento para los cambios. Los textos actuales no lo mencionan. | Pedir una nueva aceptación solo si el cambio afecta los datos o los derechos del usuario. | RN-07 | Pendiente |  |
| L-41 | Nueva | **Retiro del consentimiento.** ¿Puede un usuario retirar su consentimiento para un uso concreto sin eliminar la cuenta? ¿Qué debe ocurrir con los datos ya recogidos? ¿En qué plazo? | Hoy solo se prevé desactivar avisos o eliminar la cuenta completa. | Retiro por función (por ejemplo, el resumen por intereses) desde la configuración; para lo esencial, eliminar la cuenta. | RN-07, RN-08, RN-30 | Pendiente |  |
| L-42 | Nueva | **Inicio de sesión con Google.** Al entrar con una cuenta de Google, el proveedor puede entregar el nombre y el enlace a la foto de perfil. ¿Se debe informar? ¿Es un problema conservarlos cuando el usuario es menor? | Becify promete no guardar fotografías de menores. El acceso con Google aún no está activo, así que se puede decidir antes. | Usar solo el correo y el nombre, y no conservar el enlace a la foto. | RN-04, RN-25, RF-01 | Pendiente |  |
| L-18 | Ampliada | **Resumen de oportunidades por intereses.** ¿Usar el nivel de estudio y los intereses para enviar un resumen de oportunidades está cubierto por el consentimiento general, o requiere uno específico? ¿Se considera publicidad (art. 71 de la Ley 172-13) o comunicación comercial (Ley 310-14, sobre correos no solicitados)? | El resumen es opcional: el estudiante lo activa y elige si es diario o semanal. Becify no cobra ni muestra anuncios. | Opcional y desactivado por defecto; finalidad descrita en la política. | RN-07, RN-29, RF-29 | Pendiente |  |
| L-22 | — | **Medición de uso y cookies.** ¿La medición de uso de la app y del sitio web (analítica mínima, sin identificar a la persona) requiere consentimiento o aviso? ¿Y las cookies del sitio web? | Se planea una analítica mínima antes del lanzamiento. | Analítica sin datos que identifiquen, informada en la política. | RN-07 | Pendiente |  |
| L-25 | Ampliada | **Declaraciones en las tiendas de aplicaciones.** ¿Conviene que un abogado revise las declaraciones que exigen las tiendas (Google Play "Seguridad de los datos" y App Store "Etiquetas de privacidad") para que coincidan con la política? ¿Qué implica declarar que la app se dirige a personas de 13 a 17 años? | Una diferencia entre la declaración y la política puede causar el rechazo de la app o un reclamo. Google exige declarar los grupos de edad a los que se dirige la app. | El equipo las completa a partir de la política. En estudio: declarar como público los grupos de 13 a 17 y 18 o más. | RNF-01, RNF-02 | Pendiente |  |

### 2.3 Responsables, proveedores y alcance territorial

| ID | Cambio | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-6 | Ampliada | **Quiénes son responsables y qué domicilio se informa.** Al ser dos personas físicas sin sociedad, ¿cómo se declara la responsabilidad del tratamiento? ¿Es solidaria? ¿Qué domicilio se informa, y se puede evitar publicar la dirección de la casa? ¿Hay que registrar el archivo de datos y ante quién? | El art. 5.3 exige informar la identidad y el domicilio del responsable. El art. 5.1 habla de archivos "debidamente registrados", pero el equipo no encontró un registro para proyectos que no son burós de crédito. | Corresponsables del equipo; domicilio por definir. | RN-42 | Pendiente |  |
| L-33 | Ampliada y adelantada | **Sociedad y marca.** ¿Conviene constituir una sociedad (por ejemplo, una SRL) antes del lanzamiento para limitar la responsabilidad personal del equipo? ¿Conviene registrar la marca "Becify" en la ONAPI antes de publicarla en las tiendas? | El riesgo personal y el uso público del nombre empiezan con el lanzamiento. | Sin decidir. El proyecto busca operar con herramientas gratuitas. | RN-42 | Pendiente |  |
| L-43 | Nueva | **Acuerdo entre los integrantes.** ¿Qué acuerdo escrito deben firmar los dos integrantes sobre la propiedad del código, el nombre, el dominio y las cuentas, el reparto de responsabilidades y lo que ocurre si una deja el proyecto? | Las dos integrantes no tienen un acuerdo escrito. | Acuerdo privado sencillo, firmado por ambos. | — | Pendiente |  |
| L-7 | Ampliada | **Datos alojados fuera del país.** Para alojar los datos en servidores fuera del país, ¿basta el consentimiento expreso e informado del usuario (art. 80, numerales 1 y 6)? ¿Hay que indicar el país? ¿Quién lo autoriza en el caso de un menor? | El numeral 1 permite la transferencia con autorización de la persona; el 6, cuando es necesaria para ejecutar un contrato con ella. | Consentimiento informado en una casilla independiente de los términos. | RN-07 | Pendiente |  |
| L-19 | Ampliada | **Contratos con los proveedores.** Los proveedores que tratan datos por cuenta de Becify (Supabase, Google, Netlify y Zoho), ¿son encargados del tratamiento? ¿Basta aceptar sus términos estándar o se necesita un contrato? ¿Deben nombrarse en la política? | Complementa L-7. La sección "Proveedores que reciben datos" los describe. Netlify y Zoho ya se usan; Supabase solo contiene datos inventados. | Nombrarlos en la política como destinatarios. | RN-07 | Pendiente |  |
| L-44 | Nueva | **Países donde se ofrece la app.** ¿Conviene ofrecer la app solo en República Dominicana al principio? Si se descarga desde otro país o publica una institución extranjera, ¿qué leyes extranjeras podrían aplicar (por ejemplo, el RGPD europeo o la COPPA de Estados Unidos)? | Las tiendas permiten elegir los países. La app incluye oportunidades en el extranjero, pero se dirige a estudiantes en RD. | Publicar solo en RD en la primera versión. Aún sin decidir. | RNF-01 | Pendiente |  |
| L-10 | Corregida | **Datos de quien representa a la institución.** Una persona registra y administra la cuenta de la institución. ¿Su nombre y su correo institucional quedan cubiertos por la excepción del art. 4.4, o son datos personales con todas las obligaciones? | La excepción menciona nombre, cargo y datos de contacto profesionales. Hoy Becify guarda el nombre y el correo de la cuenta, no el cargo ni el teléfono. | Exigir correo con dominio institucional. | RN-10, RN-41 | Pendiente |  |
| L-35 | — | **Registros técnicos.** Supabase y Netlify guardan la dirección IP y datos del dispositivo en sus registros de acceso. ¿Son datos personales? ¿Deben informarse en la política, con qué finalidad y por cuánto tiempo? | Complementa L-21 (encuesta) para la app y el sitio web. | Informarlos como datos técnicos usados por seguridad, con el plazo de cada proveedor. | RN-07, RNF-07 | Pendiente |  |

### 2.4 Derechos, conservación y seguridad

| ID | Cambio | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-9 | Ampliada | **Solicitudes sobre los datos personales.** ¿Aplican los plazos de 5 días hábiles (acceso) y 10 días hábiles (rectificación o supresión)? ¿Qué medio de acreditación de identidad es proporcional? ¿Qué debe contener el manual interno que exige el art. 13.5? | El manual interno aún no existe. Pedir una copia de la cédula obligaría a guardar un dato que Becify evita. | Plazos de la Ley 172-13. En estudio: confirmar la identidad respondiendo desde el correo de la cuenta. | RN-41, RF-09 | Pendiente |  |
| L-5 | — | **Datos que se conservan al eliminar una cuenta.** Al eliminar una cuenta de estudiante, ¿hay obligación de conservar algún dato desvinculado por razones legales o por reportes en los que participó (arts. 8 y 15)? | Define las excepciones al borrado inmediato. El texto del reporte lo escribe el usuario y podría contener datos personales. | Borrado del perfil; los reportes se conservan sin autor. | RN-08, RN-37, RF-08 | Pendiente |  |
| L-4 | — | **Plazo de conservación de auditoría y reportes.** ¿Cuál es el plazo recomendado para conservar registros de auditoría y reportes de fraude tras la baja de una institución? | El art. 15 vincula la conservación al plazo de prescripción de las responsabilidades. | Parámetro configurable de 2 años. | RN-37, RNF-07 | Pendiente |  |
| L-11 | — | **Copias de respaldo.** ¿Cuál es un plazo aceptable para que los datos de una cuenta eliminada desaparezcan de las copias de respaldo? | Define la cláusula de respaldos de la política. | Rotación periódica documentada en la política. | RN-43, RNF-08 | Pendiente |  |
| L-45 | Nueva | **Correos recibidos.** Los mensajes que llegan al correo de Becify quedan en el buzón aunque la persona elimine su cuenta. ¿Cuánto tiempo se pueden conservar? ¿Qué aviso debe verse antes de escribir? ¿Qué se hace si escribe un menor? | El buzón está en Zoho Mail y lo leen los dos integrantes. El correo anterior, becifyapp@gmail.com, todavía aparece en el sitio web. También servirá para las solicitudes de derechos, que conviene poder demostrar. | Por definir. Borrar los mensajes cuando la persona pida la eliminación de sus datos. | RN-41 | Pendiente |  |
| L-46 | Nueva | **Acceso interno a los datos.** ¿Qué obligaciones de confidencialidad y registro tiene el equipo cuando accede a datos de usuarios como administrador? ¿Conviene firmar un compromiso de confidencialidad? | El art. 5.6 impone secreto profesional a quienes intervienen en el tratamiento. Los administradores pueden ver los perfiles; aún no hay un registro de esas consultas. | Acceso solo para soporte y con registro. | RN-27, RN-36 | Pendiente |  |
| L-24 | Ampliada | **Brecha de seguridad.** Ante una brecha de seguridad, ¿existe obligación de avisar a los usuarios o a una autoridad? ¿En qué plazo y con qué contenido? ¿Aplica la Ley 53-07 para denunciar? ¿Cambia algo si hay menores afectados? | El equipo necesita un plan de respuesta a incidentes. Según un análisis publicado, el proyecto de ley en el Congreso fijaría 72 horas (ver L-14). | Plan de contener, evaluar y avisar. Falta escribirlo. | Modelo de amenazas | Pendiente |  |
| L-47 | Nueva | **Solicitudes de autoridades o terceros.** Si una autoridad, un abogado o un familiar pide datos de un usuario, ¿cuándo debe entregarlos Becify y con qué formalidad? | No hay un procedimiento. El caso es más delicado si el usuario es menor. | No entregar datos sin una orden válida revisada por un abogado. | RN-28 | Pendiente |  |
| L-48 | Nueva | **Cierre o traspaso del proyecto.** Si Becify cierra o pasa a manos de otra persona o empresa, ¿qué se debe hacer con los datos y con cuánto aviso? | Es un proyecto de dos estudiantes: su cierre es un escenario posible. Las reglas internas prohíben ceder datos a terceros. | Avisar, permitir la eliminación y borrar todos los datos. | RN-28 | Pendiente |  |

### 2.5 Contenido publicado y responsabilidad

| ID | Cambio | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-12 | Ampliada | **Términos para las instituciones.** ¿Qué cláusulas de responsabilidad, normas de publicación y facultad de retiro deben aceptar las instituciones? ¿Necesitan términos separados de los del estudiante? ¿Cómo se comprueba que quien acepta puede obligar a la institución? | Una institución aprobada publica sin revisión previa. Cualquier empleado con correo institucional podría crear la cuenta. | Moderación posterior con facultad de retiro. Un solo documento de términos para todos. | RN-10, RN-40, RF-21 | Pendiente |  |
| L-49 | Nueva | **Convocatoria falsa de una institución verificada.** Si una institución verificada publica una convocatoria falsa y un estudiante resulta perjudicado, ¿qué responsabilidad tiene Becify? ¿La etiqueta "Verificada" crea una garantía? ¿Hay obligación de denunciar el posible fraude? | Parte de las víctimas podría ser menor de edad. Los términos actuales no incluyen una cláusula de límite de responsabilidad. | Verificar el dominio del correo y el sitio web, mostrar un aviso, permitir reportes y retirar la convocatoria. | RN-09, RN-10, RN-40, RF-14 | Pendiente |  |
| L-16 | — | **Publicación de convocatorias de terceros.** Publicación asistida: ¿puede Becify resumir y enlazar convocatorias públicas de instituciones no registradas, y mostrar su nombre y logo, sin su autorización? ¿Quién responde si la información resumida tiene un error? ¿La etiqueta "Revisada por Becify" puede interpretarse como una garantía? | Busca que la app tenga contenido desde el primer día. La institución puede reclamar la ficha después. | Resumen con palabras propias, enlace a la fuente oficial, fecha de revisión visible y etiqueta distinta de "Verificada". | RN-09, RN-40, RF-23, RF-24 | Pendiente |  |
| L-50 | Nueva | **Propiedad intelectual.** ¿Qué licencia deben dar las instituciones sobre los textos y logos que publican? ¿Qué procedimiento seguir si alguien reclama que un contenido no es suyo? ¿Aplican la Ley 65-00 (derecho de autor) y la Ley 20-00 (propiedad industrial)? | Los términos actuales no mencionan la propiedad intelectual, ni la de las instituciones ni la de Becify. | Licencia gratuita y limitada a mostrar la convocatoria, más un correo para reclamos. | RF-21, RF-55 | Pendiente |  |
| L-17 | — | **Información errónea o aviso que no llega.** ¿Qué límite de responsabilidad debe tener Becify frente a los estudiantes si una fecha publicada es incorrecta o un recordatorio no llega y el estudiante pierde una oportunidad? | La app depende de información de terceros y de servicios de notificaciones. | Aviso en los términos de que la fuente oficial prevalece. | RN-18, RF-15, RF-27 | Pendiente |  |
| L-20 | Ampliada | **Reportes y reputación.** ¿Se debe informar a la institución quién la reportó? ¿Cuánto tiempo se conservan los reportes y las sugerencias? ¿Qué riesgo hay si un reporte es falso? ¿Puede una institución reclamar por difamación? | Los reportes pueden afectar la reputación de una institución. El motivo es un texto libre y solo lo ven su autor y los administradores. | No se revela al autor del reporte; las sugerencias no piden datos personales. | RN-40, RF-20, RF-33 | Pendiente |  |
| L-51 | Nueva | **Suspensión y derecho a responder.** Al rechazar o suspender a una institución, o retirar su convocatoria, ¿hay que explicar el motivo y permitirle responder? ¿Qué puede decir Becify en público para no dañar su reputación? ¿Y al suspender a un estudiante? | Los términos permiten retirar contenido y suspender instituciones, pero no prevén un reclamo ni la suspensión de estudiantes. | Comunicar el motivo por correo y permitir un reclamo. | RN-12, RN-17, RF-31, RF-32 | Pendiente |  |

### 2.6 Encuesta, entrevistas y pruebas

| ID | Cambio | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-13 | Corregida y ampliada | **Encuesta y participación de menores.** La encuesta no pide nombre, correo, teléfono ni edad, pero tiene comentarios abiertos. ¿Requiere algún aviso adicional (arts. 5.3 y 72)? ¿Qué ocurre si responden menores de edad? ¿Puede seguir abierta mientras tanto? | El art. 72 excluye las encuestas cuyos datos no puedan vincularse a una persona. El detalle está en el documento enviado al abogado. | Mantenerla abierta, con el aviso al inicio. Respuestas guardadas en un lugar privado, sin publicarlas. | — | Pendiente |  |
| L-21 | Ampliada | **Dirección IP en la encuesta.** El servicio de formularios (Netlify) registra la dirección IP de quien responde. ¿Eso convierte la encuesta en no anónima? ¿Responde Becify por ese dato aunque lo registre el proveedor? ¿Qué debe hacer el equipo con las respuestas ya recibidas y cuánto tiempo pueden conservarse? | Hay dudas sobre el tratamiento de la IP en la primera versión de la encuesta. El detalle está en el documento enviado al abogado. | Por definir según su respuesta. | — | Pendiente |  |
| L-52 | Nueva | **Pruebas y entrevistas con personas reales.** Antes del lanzamiento, la app se probará con personas reales. ¿Qué consentimiento hace falta si los textos legales aún son provisionales? ¿Pueden participar menores? ¿Y para entrevistar a instituciones o grabar esas entrevistas? | Google Play pide a algunas cuentas personales nuevas una prueba cerrada con 12 personas durante 14 días. También se planean entrevistas y pruebas con al menos 3 usuarios. | Solo personas adultas, con una hoja de consentimiento breve y datos que se borran al terminar. | RN-42 | Pendiente |  |

### 2.7 Marco normativo

| ID | Cambio | Consulta | Contexto | Propuesta actual del equipo | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|---|---|
| L-14 | Ampliada | **Vigencia y reforma de la ley de datos.** ¿Hay reglamentos o modificaciones de la Ley 172-13 aplicables a Becify? ¿En qué estado está el proyecto de ley de protección de datos que conoció la Cámara de Diputados en mayo de 2026? ¿Conviene diseñar la app desde ahora según ese proyecto? | Según un análisis de la firma ECIJA (mayo de 2026), el proyecto crearía una autoridad nacional, obligaría a notificar brechas y fijaría multas. Al 20/12/2026 no encontramos constancia de su aprobación. | Cumplir la Ley 172-13 y preparar lo que el proyecto exigiría si el costo es bajo. | Todas las reglas legales | Pendiente |  |
| L-53 | Nueva | **Riesgo penal.** ¿Qué riesgo penal tienen los dos integrantes, como personas físicas, según el nuevo Código Penal? En particular, por la captación y uso no consentido de datos (art. 198) y el atentado a la intimidad agravado cuando afecta a menores (art. 186, párrafo III). | Ley 74-25, modificada por la Ley 44-26, en vigor desde agosto de 2026. El art. 88 de la Ley 172-13 también prevé prisión y multas. | Consentimiento previo, mínima recolección y acceso restringido. | Todas las reglas legales | Pendiente |  |
| L-27 | Ampliada | **Otras normas aplicables.** ¿Qué otras normas aplican a Becify? La lista del equipo está en la sección "Normas identificadas". ¿Falta o sobra alguna? ¿Aplica la Ley 358-05, de protección al consumidor, a un servicio gratuito? | El equipo no tiene formación jurídica. | — | Todas las reglas legales | Pendiente |  |
| L-54 | Nueva | **Autorizaciones del sector educativo y accesibilidad.** ¿Hace falta alguna autorización o aviso al MESCyT, al MINERD o a otra entidad para difundir becas o verificar instituciones educativas? ¿Aplican a la app obligaciones de accesibilidad para personas con discapacidad (Ley 5-13)? | Becify no otorga becas ni acredita instituciones, pero muestra una etiqueta de "Verificada". | Ningún trámite previsto. La app se diseña con pautas de accesibilidad (WCAG AA). | RNF-11, RN-10 | Pendiente |  |

---

## 3. Consultas para versiones futuras

| ID | Cambio | Consulta | Reglas y requerimientos | Estado | Respuesta (resumen) |
|---|---|---|---|---|---|
| L-3 | — | ¿Qué requisitos de verificación del vínculo y del consentimiento debe cumplir una cuenta de tutor para menores de 13 años? | RN-39, RF-42 | Pendiente |  |
| L-28 | — | Postulación integrada: si Becify envía los datos del estudiante a la institución, ¿qué base legal aplica, quién es responsable de esos datos y se necesita un consentimiento por cada postulación? | RN-18, RF-38 | Pendiente |  |
| L-29 | — | Documentos académicos (notas, certificados, CV): ¿son datos sensibles? ¿Qué medidas mínimas de seguridad exigen? ¿Pueden guardarse de menores? | RN-25, RN-26, RF-41 | Pendiente |  |
| L-30 | — | Mensajería y opiniones: ¿qué responsabilidad tiene Becify por mensajes entre estudiantes e instituciones y por opiniones publicadas? ¿Qué reglas aplican a mensajes con menores? | RN-34, RN-35, RF-39, RF-40 | Pendiente |  |
| L-31 | — | Recomendaciones basadas en la actividad del estudiante: ¿se consideran decisiones automatizadas o elaboración de perfiles con obligaciones adicionales? | RF-46 | Pendiente |  |
| L-32 | — | Instituciones con varios administradores y acceso a estudiantes interesados: ¿qué consentimiento hace falta para que una institución vea a los estudiantes interesados? | RN-13, RN-24, RF-43, RF-44 | Pendiente |  |
| L-34 | — | Si en el futuro Becify obtiene ingresos (publicidad, planes para instituciones u otros), ¿qué obligaciones adicionales aparecen (fiscales, de consumo y de privacidad)? | — | Pendiente |  |
| L-55 | Nueva | Requisitos de elegibilidad: para decirle a un estudiante si cumple una convocatoria habría que pedirle edad, índice académico o nacionalidad. ¿Qué base legal y qué cuidados exige, sobre todo con menores? | RF-50 | Pendiente |  |
| L-56 | Nueva | Autocompletado con inteligencia artificial: si se envía una convocatoria pública a un servicio de IA para rellenar el formulario, ¿quién responde por los errores y qué se debe informar? | RF-45 | Pendiente |  |

---

## 3.1 Omisiones detectadas en los textos provisionales (v0.1)

**Política de Privacidad**
- Dónde se guardan las respuestas descargadas de la encuesta y por cuánto tiempo.
- El correo anterior, becifyapp@gmail.com, y qué pasa con los mensajes recibidos allí.
- El nombre del estudiante, que la app sí guarda (la política no lo menciona).
- Los datos que entrega Google al iniciar sesión.
- El motivo de los reportes y las sugerencias, que son textos libres.
- El logo de la institución.
- La dirección IP y los datos técnicos de la app (solo se mencionan los de la encuesta).
- La base legal de cada uso.
- Cuánto tiempo se conserva cada dato, incluidos los correos y las copias de respaldo.
- Que los reportes se conservan sin el nombre de su autor.
- El domicilio de los responsables.
- Los plazos de respuesta, cómo se confirma la identidad y la vía del hábeas data si no hay respuesta.
- Cómo retirar el consentimiento sin eliminar la cuenta.
- Cómo se avisan los cambios de la política.
- Qué pasa cuando el menor cumple 18 años y qué límites tiene el acceso del tutor.
- Qué se hace ante una brecha de seguridad.

**Términos y Condiciones**
- Quién acepta los términos cuando el usuario es menor (L-36).
- Un límite de responsabilidad por fechas erróneas, recordatorios que no llegan o convocatorias falsas.
- Qué significa "Verificada" y qué no garantiza. Tampoco se menciona la etiqueta "Revisada por Becify".
- Propiedad intelectual: contenido de las instituciones, y código y marca de Becify.
- Normas de conducta para estudiantes y causas de suspensión de su cuenta.
- Motivo, aviso y reclamo cuando se suspende a una institución o se retira una convocatoria.
- Cómo se acredita que una persona representa a la institución.
- Disponibilidad del servicio y qué ocurre si Becify cierra.
- Cómo se modifican los términos.
- Ley aplicable y tribunal competente.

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
