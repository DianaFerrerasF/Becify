# Product Backlog — Becify

| Dato | Valor |
|---|---|
| Versión del documento | 1.0 |
| Última actualización | 18 de diciembre de 2026 |
| Issue | [#17](https://github.com/DianaFerrerasF/Becify/issues/17) |
| Relacionado con | [Requerimientos](requerimientos.md) · [Decisiones](decisiones.md) |

## Cómo usar este documento

- **Qué contiene.** Las historias de usuario (HU) del MVP, ordenadas por prioridad, con sus criterios de aceptación. Solo incluye la versión actual (MVP); las historias de 1.x y 2.0 se escriben al planificar esas versiones.
- **Orden.** Sigue [DEC-43](decisiones.md): primero el recorrido mínimo del estudiante y después nivel de prioridad, dependencias y valor frente a esfuerzo. El corte del MVP está en [DEC-44](decisiones.md).
- **Prioridad.** Va entre corchetes junto al título y es la del RF que cumple la historia; si cumple varios, la más alta. Si la prioridad de un RF cambia en `requerimientos.md`, se actualiza aquí en la revisión del backlog.
- **RF.** Cada historia cita su RF y no copia su texto.
- **ID.** Una historia conserva su ID (HU-xx) aunque cambie de orden; el número antes del ID es su posición en el backlog. Después de publicar el documento, los ID no se reutilizan.
- **Puntos.** Se estiman con puntos de historia (1, 2, 3, 5 u 8), votados por Diana y Deurys. Una historia de más de 8 puntos se divide antes de entrar a un sprint.
- **Criterios de aceptación.** Se copian al Issue cuando se crea. Desde ese momento, los criterios vigentes son los del Issue; esta ficha se actualiza en cada revisión del backlog (Sprint Review).
- **Sprint y estado.** No van aquí: están en el tablero. Las fechas y la asignación por sprint están en la hoja de ruta (#70).

---

## Épica: Explorar oportunidades

### 1 · HU-01 — Ver oportunidades sin iniciar sesión [CRÍTICO]

**Historia:** Como visitante, quiero ver el listado de oportunidades vigentes sin crear una cuenta, para descubrir qué hay disponible antes de decidir si me registro.

- **RF:** RF-13 · **Decisiones:** DEC-34
- **Puntos:** por estimar con Deurys
- **Depende de:** datos de oportunidades en la base (al principio, el seed) y lectura pública con RLS (Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Sin iniciar sesión, la app muestra el listado de oportunidades publicadas.
- [ ] Cada tarjeta muestra el título, la institución, el nivel y la fecha límite.
- [ ] El listado se ordena por la fecha límite más cercana (DEC-34).
- [ ] El listado carga por páginas y cada página responde en menos de 500 ms con un volumen de datos realista (RNF-13).
- [ ] Un visitante solo puede leer oportunidades publicadas: no ve borradores ni oportunidades retiradas, ni siquiera consultando la API directamente (RLS, RNF-03).
- [ ] **Caso límite, sin oportunidades:** se muestra un mensaje claro en lugar de una pantalla vacía.
- [ ] **Caso límite, sin conexión:** se muestra un aviso y la opción de reintentar; la app no se cierra ni queda cargando para siempre.
- [ ] **Caso límite, error del servidor:** se muestra un mensaje comprensible, sin detalles técnicos.
- [ ] Cumple WCAG AA: contraste, áreas táctiles de al menos 48 dp y tarjetas legibles con lector de pantalla (RNF-11).

### 2 · HU-02 — Ver el detalle de una oportunidad por secciones [CRÍTICO]

**Historia:** Como visitante, quiero ver el detalle de una oportunidad organizado en secciones iguales para todas, para entender rápido si me sirve y qué tengo que hacer.

- **RF:** RF-13, RF-17 · **Decisiones:** DEC-21, DEC-27, DEC-30
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-01; columnas de secciones en el esquema (#89) y fechas opcionales (#82), ambos de Deurys
- **Issue:** —

**Criterios de aceptación**
- [ ] Sin iniciar sesión, al tocar una tarjeta se abre su detalle.
- [ ] El detalle muestra, en este orden: descripción, beneficios, requisitos, documentos, pasos para postular y fechas.
- [ ] Si la convocatoria no indica documentos, se muestra: "La institución no ha indicado documentos para postular por ahora. Te avisaremos si los agrega".
- [ ] La sección de fechas siempre muestra la fecha límite. Las fechas opcionales (inicio de estudios, resultados, entrevistas) aparecen solo si existen; si no hay ninguna, no queda un espacio vacío.
- [ ] **Caso límite, se abre una oportunidad retirada desde un enlace directo:** se muestra "Esta oportunidad fue retirada y ya no está disponible" y un botón para ver las oportunidades vigentes, sin mostrar su contenido.
- [ ] **Caso límite, sin conexión:** se muestra un aviso y la opción de reintentar; la app no se cierra ni queda cargando para siempre.
- [ ] **Caso límite, error del servidor:** se muestra un mensaje comprensible, sin detalles técnicos.
- [ ] Cada sección tiene un título que el lector de pantalla anuncia como encabezado (RNF-11).

### 3 · HU-03 — Ir al sitio oficial para postular [CRÍTICO]

**Historia:** Como visitante, quiero ir desde el detalle al sitio oficial de la institución, sabiendo a dónde voy, para postular en la fuente original con confianza.

- **RF:** RF-15 · **Decisiones:** DEC-22, DEC-23, DEC-24
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-02; validación de enlaces en el servidor (DEC-22) y columna del correo de postulación (DEC-23), ambas de Deurys
- **Issue:** —

**Criterios de aceptación**
- [ ] Antes de salir de la app se muestra el dominio de destino (por ejemplo, "Vas a ir a intec.edu.do").
- [ ] El enlace se abre en el navegador del sistema, no dentro de la app (RNF-04).
- [ ] El texto del botón dice si se postula en el sitio ("Postular en el sitio oficial") o si el enlace solo lleva a la convocatoria ("Ver convocatoria").
- [ ] Si hay correo de postulación, se muestra como texto que se puede copiar, y al copiarlo se confirma.
- [ ] **Caso límite, no se puede abrir el enlace:** se muestra un mensaje y la opción de copiarlo.
- [ ] **Caso límite, correo en revisión del administrador:** se cumple lo que decida DEC-24 (pendiente).
- [ ] El botón y el correo copiable se pueden usar con lector de pantalla (RNF-11).

### 4 · HU-04 — No ver oportunidades vencidas como vigentes [CRÍTICO]

**Historia:** Como visitante, quiero que las oportunidades cuya fecha límite ya pasó no aparezcan como disponibles, para no perder tiempo en convocatorias cerradas.

- **RF:** RF-16 · **Decisiones:** DEC-18
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-01, HU-02; hora y zona horaria de la fecha límite (#82) y lectura mínima del estado y la fecha de una oportunidad no pública (Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Una oportunidad deja de aparecer en el listado al pasar su fecha límite, según la hora y la zona definidas en #82.
- [ ] El filtro se aplica en la base, no solo en la app.
- [ ] **Caso límite, vence mientras el estudiante la está viendo:** al refrescar, desaparece del listado.
- [ ] **Caso límite, se abre una vencida desde un enlace directo:** se muestra "Esta oportunidad cerró el [fecha] y ya no recibe postulaciones" y un botón para ver las oportunidades vigentes, sin mostrar su contenido.

---

## Épica: Cuenta y acceso

### 5 · HU-05 — Crear una cuenta con correo y contraseña [CRÍTICO]

**Historia:** Como visitante, quiero crear una cuenta con mi correo y una contraseña, para guardar oportunidades y recibir avisos.

- **RF:** RF-01, RF-03 · **Decisiones:** DEC-03, DEC-08
- **Puntos:** por estimar con Deurys
- **Depende de:** configuración de Supabase Auth (DEC-08, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] El formulario pide correo, contraseña y tramo de edad (menor de 13, de 13 a 17, o 18 o más); no pide fecha de nacimiento.
- [ ] La contraseña cumple el mínimo de seguridad definido en Supabase Auth y el formulario lo explica antes de enviar.
- [ ] Los términos de uso y el consentimiento de tratamiento de datos se aceptan con dos casillas separadas, sin marcar por defecto, con enlace a cada texto (RF-03, Ley 172-13).
- [ ] No se puede crear la cuenta sin aceptar ambas casillas.
- [ ] Si elige "de 13 a 17", el registro sigue el flujo de HU-09.
- [ ] **Caso límite, menor de 13:** no se crea la cuenta y se muestra un mensaje claro de que la app es para mayores de 13 años; la base también lo impide (DEC-03).
- [ ] **Caso límite, correo ya registrado:** el mensaje no confirma si el correo existe; indica revisar el correo o recuperar la contraseña.
- [ ] **Caso límite, sin conexión:** se muestra un aviso, no se pierden los datos escritos y se puede reintentar.
- [ ] Los campos tienen etiquetas legibles por lector de pantalla y los errores se anuncian (RNF-11).

### 6 · HU-06 — Verificar mi correo [CRÍTICO]

**Historia:** Como usuario recién registrado, quiero confirmar mi correo con un enlace, para demostrar que es mío y usar las funciones que requieren cuenta.

- **RF:** RF-02 · **Decisiones:** DEC-08
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-05; enlace de retorno a la app (deep link) y plantilla del correo (DEC-08, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Al registrarse, el usuario recibe un correo con un enlace que abre la app y confirma la cuenta.
- [ ] El enlace caduca en 1 hora o menos (DEC-08).
- [ ] Sin verificar, el usuario puede explorar, pero al intentar guardar u otra función con cuenta se le pide verificar.
- [ ] Puede pedir un nuevo enlace, con un límite de envíos (DEC-08).
- [ ] **Caso límite, enlace vencido o ya usado:** se muestra un mensaje claro y la opción de pedir otro.
- [ ] **Caso límite, el enlace se abre en un dispositivo sin la app:** se muestra una página que explica cómo continuar.

### 7 · HU-07 — Iniciar sesión con correo y contraseña [CRÍTICO]

**Historia:** Como usuario registrado, quiero iniciar sesión con mi correo y contraseña, para acceder a mis oportunidades guardadas.

- **RF:** RF-04 · **Decisiones:** DEC-08
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-05
- **Issue:** —

**Criterios de aceptación**
- [ ] Con datos correctos, el usuario entra y la sesión se mantiene al cerrar y abrir la app.
- [ ] La sesión se guarda en el almacenamiento seguro del dispositivo, no en texto plano.
- [ ] **Caso límite, datos incorrectos:** el mensaje no indica si falló el correo o la contraseña.
- [ ] **Caso límite, muchos intentos fallidos:** se aplica el límite de intentos de Supabase Auth y se informa cuándo reintentar (DEC-08).
- [ ] **Caso límite, correo sin verificar:** entra, pero se le recuerda verificar (HU-06).
- [ ] **Caso límite, sin conexión:** se muestra un aviso y la opción de reintentar.

### 8 · HU-08 — Crear una cuenta o iniciar sesión con Google [CRÍTICO]

**Historia:** Como visitante, quiero registrarme o entrar con mi cuenta de Google, para no tener que crear otra contraseña.

- **RF:** RF-01, RF-03, RF-04 · **Decisiones:** DEC-03, DEC-08, DEC-09
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-05; inicio de sesión con Google en Supabase Auth (#99, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] El botón "Continuar con Google" registra al usuario nuevo o inicia sesión si ya existe.
- [ ] En el primer ingreso se piden el tramo de edad y las dos casillas de términos y consentimiento, igual que en el registro con correo; sin ellas, la cuenta no queda activa.
- [ ] Solo se piden a Google el correo y el nombre básico.
- [ ] **Caso límite, menor de 13:** no se activa la cuenta y se muestra el mismo mensaje que en el registro con correo.
- [ ] Si en el primer ingreso elige "de 13 a 17", el registro sigue el flujo de HU-09 y la cuenta queda pendiente hasta que el tutor valide.
- [ ] **Caso límite, el usuario cancela en la pantalla de Google:** vuelve a la app sin error.
- [ ] **Caso límite, el correo ya tiene cuenta con contraseña:** se informa cómo entrar, sin crear una cuenta duplicada.

### 9 · HU-09 — Registrarme siendo menor, con la confirmación de mi tutor [CRÍTICO]

**Historia:** Como estudiante de 13 a 17 años, quiero registrarme con los datos de mi tutor legal y que él confirme, para usar la app cumpliendo la ley.

- **RF:** RF-10 · **Decisiones:** DEC-03, DEC-04, DEC-05, DEC-06, DEC-45, DEC-46
- **Puntos:** por estimar con Deurys (probablemente más de 8: dividir entre el registro del menor y la confirmación del tutor)
- **Depende de:** HU-05; flujo de confirmación del tutor en el backend (#41, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] El formulario pide el nombre y el correo del tutor y una casilla obligatoria: "Consulté esta decisión con mi tutor legal".
- [ ] No se pide documento de identidad del tutor (DEC-05, pendiente de confirmar).
- [ ] El tutor recibe un correo con dos opciones: validar el registro o no autorizarlo.
- [ ] Mientras el tutor no valide, la cuenta queda pendiente: el menor puede explorar, pero no guardar ni recibir avisos.
- [ ] Si el tutor no autoriza, la cuenta y los datos del tutor se borran y el menor recibe un aviso.
- [ ] **Caso límite, el tutor no responde:** se aplica el plazo de DEC-04 (pendiente; propuesta de 7 días).
- [ ] **Caso límite, el correo del tutor es igual al del menor:** no se acepta; la comparación sigue DEC-46 (pendiente).
- [ ] **Caso límite, el menor no tiene correo propio:** la app explica que puede crear uno con ayuda de su tutor y que mientras tanto puede explorar sin cuenta (DEC-45).
- [ ] **Caso límite, reenvío al tutor:** se puede reenviar con el límite de DEC-06 (pendiente).
- [ ] Los datos del tutor solo los ven el sistema y el equipo, nunca otros usuarios (RLS).

### 10 · HU-10 — Recuperar mi contraseña [CRÍTICO]

**Historia:** Como usuario que olvidó su contraseña, quiero recibir un enlace para crear una nueva, para volver a entrar a mi cuenta.

- **RF:** RF-06 · **Decisiones:** DEC-08
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-07; enlace de retorno a la app (DEC-08, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Al pedir el enlace, el mensaje es el mismo exista o no la cuenta: "Si hay una cuenta con ese correo, te enviamos un enlace".
- [ ] El enlace abre la app en la pantalla para crear la nueva contraseña y caduca en 1 hora o menos.
- [ ] La nueva contraseña cumple el mismo mínimo de seguridad que en el registro.
- [ ] Al cambiarla, se cierran las demás sesiones abiertas.
- [ ] **Caso límite, enlace vencido o ya usado:** se muestra un mensaje y la opción de pedir otro.
- [ ] **Caso límite, cuenta creada con Google:** el correo explica que debe entrar con Google.

### 11 · HU-11 — Cerrar sesión [CRÍTICO]

**Historia:** Como usuario, quiero cerrar sesión en el dispositivo que estoy usando, para que nadie más acceda a mi cuenta desde él.

- **RF:** RF-05
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-07
- **Issue:** —

**Criterios de aceptación**
- [ ] Al cerrar sesión se borran del dispositivo la sesión y los datos personales guardados en caché.
- [ ] El dispositivo deja de recibir notificaciones de esa cuenta.
- [ ] Después de cerrar sesión, la app vuelve al listado como visitante.
- [ ] **Caso límite, sin conexión:** la sesión se cierra en el dispositivo igualmente.

### 12 · HU-12 — Eliminar mi cuenta y mis datos [CRÍTICO]

**Historia:** Como usuario, quiero eliminar mi cuenta desde la app, para que Becify deje de tener mis datos.

- **RF:** RF-08 · **Decisiones:** DEC-07
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-07; borrado en cascada en la base (Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] La opción está en la configuración de la cuenta y pide confirmar, explicando qué se borra y que no se puede deshacer.
- [ ] Antes de borrar, se pide volver a ingresar la contraseña o volver a entrar con Google.
- [ ] Al confirmar, se borran de inmediato la cuenta del estudiante, sus guardados, sus preferencias y, si es menor, los datos del tutor (DEC-07).
- [ ] Existe también una forma de pedir la eliminación desde fuera de la app (por ejemplo, una página web), como pide Google Play.
- [ ] **Caso límite, sin conexión:** no se marca como eliminada hasta que el servidor lo confirme.
- [ ] **Caso límite, cuenta de institución:** se conservan la auditoría y los reportes por el plazo de DEC-07, y el resto se borra.

### 13 · HU-13 — Ejercer mis derechos sobre mis datos [CRÍTICO]

**Historia:** Como usuario, quiero saber cómo pedir acceso, corrección o eliminación de mis datos, para ejercer mis derechos según la ley.

- **RF:** RF-09
- **Puntos:** por estimar con Deurys
- **Depende de:** protocolo para verificar la identidad de quien solicita (consulta legal, #42)
- **Issue:** —

**Criterios de aceptación**
- [ ] La app tiene una sección, accesible sin iniciar sesión, que explica en lenguaje claro qué derechos tiene el usuario y cómo ejercerlos (Ley 172-13).
- [ ] Indica el canal oficial para hacer la solicitud (correo del proyecto).
- [ ] Indica qué datos se piden para verificar la identidad, según el protocolo que salga de #42.
- [ ] **Caso límite, solicitud de un menor:** el procedimiento incluye al tutor, según la consulta legal (#42).

---

## Épica: Seguimiento

### 14 · HU-14 — Guardar una oportunidad [CRÍTICO]

**Historia:** Como estudiante, quiero guardar las oportunidades que me interesan, para encontrarlas después y recibir sus recordatorios.

- **RF:** RF-25
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-02, HU-06; tabla `becas_guardadas` con RLS (Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Desde el detalle y desde la tarjeta del listado, un estudiante con cuenta verificada puede guardar y quitar una oportunidad.
- [ ] La sección "Guardadas" muestra sus oportunidades guardadas, ordenadas por la fecha límite más cercana.
- [ ] Una oportunidad se guarda una sola vez por estudiante (RN-21).
- [ ] Cada estudiante solo ve sus propios guardados, también consultando la API directamente (RLS, RN-23).
- [ ] La institución no puede saber quién guardó sus oportunidades (RN-24).
- [ ] **Caso límite, visitante sin cuenta:** al tocar "Guardar", se le invita a crear una cuenta o iniciar sesión, y después se guarda la oportunidad que eligió.
- [ ] **Caso límite, cuenta sin verificar o menor pendiente del tutor:** se explica por qué todavía no puede guardar.
- [ ] **Caso límite, oportunidad guardada que vence o se retira:** sigue en "Guardadas" con la etiqueta "Cerrada" o "Retirada" y sin el botón de postular.
- [ ] **Caso límite, sin conexión:** no se marca como guardada hasta que el servidor lo confirme, y se informa el error.
- [ ] El botón de guardar indica su estado (guardada o no) al lector de pantalla (RNF-11).

### 15 · HU-15 — Marcar "Ya apliqué" [CRÍTICO]

**Historia:** Como estudiante, quiero marcar las oportunidades a las que ya postulé, para llevar el control de mis postulaciones.

- **RF:** RF-25 · **Decisiones:** DEC-48
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-14
- **Issue:** —

**Criterios de aceptación**
- [ ] El estudiante puede marcar "Ya apliqué" en una oportunidad vigente; la marca guarda la fecha (RN-22).
- [ ] Junto al botón se indica: "Márcalo cuando hayas enviado tu postulación" (DEC-48).
- [ ] Al marcar "Ya apliqué" se detienen los recordatorios de esa oportunidad, y al desmarcar vuelven (DEC-48).
- [ ] La marca se conserva aunque la oportunidad cierre después (RN-22).
- [ ] El estudiante puede ver sus oportunidades marcadas como aplicadas y desmarcarlas en cualquier momento (RN-23).
- [ ] La institución no puede saber quién marcó "Ya apliqué" (RN-24).
- [ ] **Caso límite, oportunidad vencida:** no se puede marcar "Ya apliqué" (RN-22).
- [ ] **Caso límite, sin conexión:** la marca no se muestra como guardada hasta que el servidor lo confirme.

---

## Épica: Notificaciones

### 16 · HU-16 — Dar permiso para recibir notificaciones [CRÍTICO]

**Historia:** Como estudiante, quiero que la app me pida permiso para enviarme notificaciones cuando tenga sentido y me explique para qué sirven, para decidir con información.

- **RF:** RF-26 · **Decisiones:** DEC-47
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-14; configuración de FCM
- **Issue:** —

**Criterios de aceptación**
- [ ] El permiso se pide en contexto (al guardar la primera oportunidad o al activar un aviso), nunca al abrir la app por primera vez.
- [ ] Antes del aviso del sistema, una pantalla breve explica para qué sirven las notificaciones.
- [ ] Si el estudiante lo niega, la app sigue funcionando sin bloquear nada (RNF-06).
- [ ] No se vuelve a pedir en cada uso; se puede activar después desde la configuración.
- [ ] **Caso límite, permiso negado:** los avisos se ven en la bandeja de la app (HU-19).
- [ ] **Caso límite, permiso quitado después desde el sistema:** la app lo detecta y muestra cómo volver a activarlo.

### 17 · HU-17 — Recibir recordatorios de fecha límite [CRÍTICO]

**Historia:** Como estudiante, quiero recibir recordatorios 7 días y 24 horas antes de que cierren las oportunidades que guardé, para no perder la fecha límite.

- **RF:** RF-27 · **Decisiones:** DEC-48
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-14, HU-16; tarea programada de envío y tabla `avisos_enviados` (Deurys); hora y zona horaria de la fecha límite (#82)
- **Issue:** —

**Criterios de aceptación**
- [ ] Se envía un recordatorio 7 días y otro 24 horas antes de la fecha límite de cada oportunidad guardada (RN-29).
- [ ] Nunca se envía dos veces el mismo recordatorio (RN-31).
- [ ] El texto visible en la pantalla de bloqueo no incluye datos personales sensibles (RNF-05, RN-33).
- [ ] Al tocar el recordatorio, la app abre el detalle de esa oportunidad.
- [ ] El estudiante puede desactivar los recordatorios desde la pantalla de preferencias (HU-18, RN-30).
- [ ] Los recordatorios se detienen cuando el estudiante marca "Ya apliqué", y vuelven si lo desmarca (DEC-48).
- [ ] Cada recordatorio también aparece en la bandeja de la app (HU-19).
- [ ] **Caso límite, se guarda con menos de 7 días para el cierre:** solo se envía el recordatorio de 24 horas.
- [ ] **Caso límite, se guarda con menos de 24 horas para el cierre:** no se envía recordatorio.
- [ ] **Caso límite, la oportunidad se retira o se quita de guardadas antes del aviso:** no se envía.
- [ ] **Caso límite, la fecha límite cambia:** los recordatorios se calculan con la fecha nueva.

### 18 · HU-18 — Configurar mis preferencias de avisos [CRÍTICO]

**Historia:** Como estudiante, quiero elegir en un solo lugar qué avisos recibo, para no recibir los que no me sirven.

- **RF:** RF-27, RNF-09
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-17; preferencias de notificación en el esquema (`preferencias_notificacion`, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] En Configuración hay una pantalla "Avisos" con las preferencias del estudiante.
- [ ] La pantalla permite activar o desactivar los recordatorios de fecha límite; vienen activados por defecto (RN-30).
- [ ] La pantalla se diseña completa desde el inicio; las opciones del resumen y de los avisos de cambios las agregan sus propias historias cuando se construyen.
- [ ] Los cambios se guardan en el servidor y se aplican al siguiente envío.
- [ ] Cada estudiante solo ve y cambia sus propias preferencias, también consultando la API directamente (RLS).
- [ ] La pantalla indica si las notificaciones push están permitidas en el sistema y cómo activarlas; aunque no lo estén, los avisos siguen llegando a la bandeja (RN-32).
- [ ] **Caso límite, sin conexión:** el cambio no se muestra como guardado hasta que el servidor lo confirme.
- [ ] Cada opción y su estado (activada o no) se anuncian en el lector de pantalla (RNF-11).

### 19 · HU-19 — Ver mis avisos en la bandeja de la app [CRÍTICO]

**Historia:** Como estudiante, quiero ver mis avisos dentro de la app aunque no haya permitido las notificaciones, para no perder una fecha límite.

- **RF:** RF-30 · **Decisiones:** DEC-47
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-17; tabla `avisos_enviados` como bandeja (DEC-36, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] La bandeja muestra todos los avisos del estudiante, del más reciente al más antiguo, aunque haya negado las notificaciones push (RN-32).
- [ ] Los avisos sin leer se distinguen de los leídos, y hay un indicador de cuántos hay sin leer.
- [ ] Al tocar un aviso, se marca como leído y se abre el detalle de la oportunidad.
- [ ] Cada estudiante solo ve sus propios avisos, también consultando la API directamente (RLS).
- [ ] **Caso límite, sin avisos:** se muestra un mensaje claro en lugar de una pantalla vacía.
- [ ] **Caso límite, el aviso es de una oportunidad retirada o vencida:** al tocarlo se muestra "Esta oportunidad fue retirada y ya no está disponible" o "Esta oportunidad cerró el [fecha] y ya no recibe postulaciones", con un botón para ver las oportunidades vigentes.
- [ ] **Caso límite, sin conexión:** se muestra un aviso y la opción de reintentar.
- [ ] El indicador de avisos sin leer se anuncia en el lector de pantalla (RNF-11).

---

## Épica: Instituciones y publicación

### 20 · HU-20 — Solicitar el registro de mi institución [CRÍTICO]

**Historia:** Como representante de una institución, quiero solicitar el registro de mi institución con sus datos de validación, para que Becify la verifique y pueda publicar oportunidades.

- **RF:** RF-12 · **Decisiones:** DEC-11
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-05, HU-06; tabla de instituciones con estado de verificación y RLS (Deurys)
- **Issue:** —
- **Evidencia:** solo 1 respuesta institucional en la encuesta; se validará con el contacto a instituciones.

**Criterios de aceptación**
- [ ] El formulario pide el nombre de la institución, su sitio web oficial y un correo con el dominio oficial de la institución.
- [ ] Al enviar, la solicitud queda en estado "en revisión" y el representante ve ese estado.
- [ ] Mientras está en revisión, la institución no puede publicar.
- [ ] El representante recibe un aviso cuando la solicitud se aprueba o se rechaza; si se rechaza, se indica el motivo.
- [ ] **Caso límite, correo de un proveedor genérico (Gmail, Outlook):** se permite enviar, pero se advierte que la revisión puede tardar más o ser rechazada.
- [ ] **Caso límite, la institución ya está registrada:** se informa y no se crea un duplicado.
- [ ] **Caso límite, sitio web sin HTTPS o con formato inválido:** se rechaza con un mensaje claro.
- [ ] Los datos de la solicitud solo los ven el representante y los administradores (RLS).

### 21 · HU-21 — Aprobar o rechazar instituciones [CRÍTICO]

**Historia:** Como administrador, quiero revisar las solicitudes de registro de instituciones y aprobarlas o rechazarlas, para que solo publiquen instituciones reales.

- **RF:** RF-31 · **Decisiones:** DEC-11, DEC-49
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-20; rol de administrador y auditoría (RNF-07, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] El administrador ve las solicitudes pendientes con el dominio del correo, el sitio web y la fecha de la solicitud.
- [ ] Puede aprobar o rechazar; al rechazar, el motivo es obligatorio.
- [ ] Al aprobar, se guarda la fecha de verificación, que es la que verá el estudiante (DEC-14).
- [ ] Cada aprobación o rechazo queda registrado con su autor y fecha, y ese registro no se borra en cascada (RNF-07).
- [ ] Solo un administrador puede aprobar o rechazar, también consultando la API directamente (RLS).
- [ ] **Caso límite, el dominio del correo no coincide con el del sitio web:** se destaca para que el administrador lo revise con más cuidado.

### 22 · HU-22 — Ver qué instituciones están verificadas [CRÍTICO]

**Historia:** Como estudiante, quiero ver qué instituciones están verificadas y desde cuándo, para saber que la oportunidad es real.

- **RF:** RF-14 · **Decisiones:** DEC-14
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-01, HU-21; permiso de lectura de `verificada_en` (Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] La tarjeta y el detalle de cada oportunidad muestran una insignia si su institución está verificada.
- [ ] En el detalle, la insignia indica la fecha de verificación (por ejemplo, "Verificada desde marzo de 2027").
- [ ] La insignia solo aparece si la institución está aprobada; una institución rechazada o suspendida nunca la muestra (DEC-14).
- [ ] La insignia tiene un texto alternativo para el lector de pantalla, no solo un ícono (RNF-11).
- [ ] La insignia no se transmite solo con color (RNF-11).

### 23 · HU-23 — Crear y publicar una oportunidad [CRÍTICO]

**Historia:** Como institución aprobada, quiero crear una oportunidad con toda su información y publicarla, para que los estudiantes la encuentren.

- **RF:** RF-21 · **Decisiones:** DEC-21, DEC-22, DEC-23, DEC-27, DEC-30
- **Puntos:** por estimar con Deurys (probablemente más de 8: dividir entre el formulario y las validaciones del servidor)
- **Depende de:** HU-21; esquema de secciones, países, carreras, niveles y fechas (#82, #89) y validación de enlaces (DEC-22), de Deurys
- **Issue:** —

**Criterios de aceptación**
- [ ] El formulario pide título, tipo, modalidad, nivel o niveles, países, carreras (o "Todas las carreras"), fecha límite, enlace oficial y las secciones: descripción, beneficios, requisitos, documentos y pasos para postular.
- [ ] La oportunidad se puede guardar como borrador y publicarse después; los borradores no son visibles para los estudiantes.
- [ ] Son obligatorias descripción, beneficios, requisitos, pasos para postular y documentos; "Documentos" solo puede quedar vacío si se marca "La convocatoria no indica documentos por ahora" (DEC-21).
- [ ] El formulario recuerda indicar en Requisitos si la oportunidad se imparte en un idioma distinto del español, y en Beneficios el porcentaje si la beca es parcial (DEC-27, DEC-30).
- [ ] Una oportunidad de secundaria queda siempre con "Todas las carreras" (DEC-20).
- [ ] El enlace oficial debe empezar con `https://`; se rechazan direcciones IP, `localhost`, redes internas y acortadores, con un mensaje claro (DEC-22).
- [ ] El correo de postulación es opcional; si su dominio no coincide con el de la institución o es de un proveedor genérico, la oportunidad va a revisión del administrador sin bloquear la publicación (DEC-23).
- [ ] Todas estas reglas se validan en el servidor; el formulario las repite solo para mostrar el error al momento.
- [ ] Una institución solo puede crear y ver sus propios borradores (RLS, RNF-03).
- [ ] **Caso límite, fecha límite pasada:** no se puede publicar.
- [ ] **Caso límite, se pierde la conexión al enviar:** no se pierde lo escrito y se puede reintentar.
- [ ] Los campos tienen etiquetas legibles por lector de pantalla y los errores se anuncian (RNF-11).

### 24 · HU-24 — Editar una oportunidad publicada [CRÍTICO]

**Historia:** Como institución aprobada, quiero corregir una oportunidad que ya publiqué, para que los estudiantes vean la información correcta.

- **RF:** RF-21 · **Decisiones:** DEC-21, DEC-22, DEC-23
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-23
- **Issue:** —

**Criterios de aceptación**
- [ ] La institución puede editar todos los campos de sus oportunidades publicadas.
- [ ] Al guardar se aplican las mismas validaciones que al crear la oportunidad, en el servidor.
- [ ] Una institución no puede editar oportunidades de otra, también consultando la API directamente (RLS, RNF-03).
- [ ] **Caso límite, se cambia la fecha límite a una fecha pasada:** no se acepta.
- [ ] **Caso límite, la oportunidad fue retirada por un administrador:** la institución no puede editarla ni volver a publicarla.

### 25 · HU-25 — Cerrar una oportunidad antes de su fecha límite [CRÍTICO]

**Historia:** Como institución aprobada, quiero cerrar una oportunidad antes de su fecha límite, para dejar de recibir postulaciones si ya se cubrió.

- **RF:** RF-21
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-23
- **Issue:** —

**Criterios de aceptación**
- [ ] La institución puede cerrar una oportunidad publicada; antes, la app pide confirmar y explica que no se puede reabrir.
- [ ] Una oportunidad cerrada deja de aparecer en el listado y no se puede volver a abrir (#94).
- [ ] Si un estudiante la tenía guardada, la ve con la etiqueta "Cerrada" y sin el botón de postular.
- [ ] **Caso límite, se abre desde un enlace directo:** se muestra "Esta oportunidad cerró el [fecha] y ya no recibe postulaciones" y un botón para ver las oportunidades vigentes.

### 26 · HU-26 — Duplicar una oportunidad para republicarla [CRÍTICO]

**Historia:** Como institución aprobada, quiero duplicar una oportunidad anterior como borrador, para publicar un nuevo ciclo sin volver a escribir todo.

- **RF:** RF-21 · **Decisiones:** DEC-32
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-23; fecha de publicación `publicada_en` (#82, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] La institución puede duplicar cualquiera de sus oportunidades, incluidas las cerradas.
- [ ] El duplicado se crea como borrador; la oportunidad original no cambia.
- [ ] La fecha límite y las fechas opcionales quedan vacías y hay que completarlas antes de publicar.
- [ ] Al publicar el duplicado, se registra su fecha de publicación, y cuenta como oportunidad nueva para el resumen (DEC-32).
- [ ] **Caso límite, se intenta publicar sin completar las fechas:** no se permite y se indica qué falta.

---

## Épica: Administración y moderación

### 27 · HU-27 — Reportar una oportunidad [CRÍTICO]

**Historia:** Como estudiante, quiero reportar una oportunidad que parece falsa, sospechosa o vencida, para ayudar a mantener la información confiable.

- **RF:** RF-20 · **Decisiones:** DEC-12
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-02, HU-06; motivo del reporte como lista fija (#89, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Desde el detalle, un estudiante con cuenta verificada puede reportar una oportunidad eligiendo un motivo de una lista fija y, si quiere, un comentario breve.
- [ ] Al enviar, recibe una confirmación de que el reporte se revisará.
- [ ] Un estudiante no puede reportar la misma oportunidad más de una vez.
- [ ] La institución no puede saber quién la reportó.
- [ ] El comentario tiene un largo máximo y se valida en el servidor.
- [ ] **Caso límite, visitante sin cuenta:** se le invita a crear una cuenta o iniciar sesión para reportar.
- [ ] **Caso límite, sin conexión:** se informa el error y no se pierde lo escrito.

### 28 · HU-28 — Resolver reportes y retirar oportunidades [CRÍTICO]

**Historia:** Como administrador, quiero revisar los reportes y retirar las oportunidades que no cumplen, para proteger a los estudiantes.

- **RF:** RF-31 · **Decisiones:** DEC-12, DEC-49
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-27; rol de administrador y auditoría (RNF-07, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] El administrador ve los reportes pendientes con el motivo, el comentario y la oportunidad reportada.
- [ ] Puede descartar el reporte o retirar la oportunidad; al retirarla, el motivo es obligatorio.
- [ ] Una oportunidad retirada deja de mostrarse de inmediato y la institución recibe un aviso con el motivo.
- [ ] Si un estudiante la tenía guardada, la ve con la etiqueta "Retirada" y sin el botón de postular.
- [ ] Cada decisión queda registrada con su autor y fecha, y ese registro no se borra en cascada (RNF-07).
- [ ] Solo un administrador puede resolver reportes, también consultando la API directamente (RLS).
- [ ] **Caso límite, varios reportes de la misma oportunidad:** se agrupan para resolverlos juntos.

---

## Importantes y Opcionales

> **Orden provisional.** Estas historias están ordenadas solo por valor (encuesta y criterio del equipo). El orden se ajusta después de estimar los puntos con Deurys (DEC-43). Entran al lanzamiento en este orden hasta el cierre de la construcción (DEC-44).

### 29 · HU-29 — Filtrar oportunidades [IMPORTANTE]

**Historia:** Como estudiante, quiero filtrar las oportunidades por nivel, carrera o área, país, modalidad, tipo y condición del postulante, para ver solo las que me aplican.

- **RF:** RF-18 · **Decisiones:** DEC-15, DEC-16, DEC-28
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-01; países y carreras (#47) y condición del postulante en el esquema (Deurys)
- **Issue:** —
- **Evidencia:** 71 % le dio la máxima importancia en la encuesta (P6).

**Criterios de aceptación**
- [ ] Se puede filtrar por nivel, carrera o área, país, modalidad, tipo y condición del postulante.
- [ ] Los filtros se combinan entre sí: se muestran las oportunidades que cumplen todos los elegidos.
- [ ] Una oportunidad con "Todas las carreras" aparece al filtrar por cualquier carrera.
- [ ] Una oportunidad con "Cualquier condición" aparece al filtrar por cualquier condición (DEC-28).
- [ ] Se muestra cuántos resultados hay y se pueden quitar todos los filtros con un toque.
- [ ] Los filtros se mantienen al volver del detalle al listado.
- [ ] El filtrado se hace en la base y cada página responde en menos de 500 ms con un volumen de datos realista (RNF-13).
- [ ] **Caso límite, sin resultados:** se muestra un mensaje claro y la opción de quitar filtros.
- [ ] **Caso límite, sin conexión:** se muestra un aviso y la opción de reintentar; la app no se cierra ni queda cargando para siempre.
- [ ] Los filtros y su estado (activo o no) se pueden usar con lector de pantalla (RNF-11).

### 30 · HU-30 — Buscar oportunidades por texto [IMPORTANTE]

**Historia:** Como estudiante, quiero buscar oportunidades escribiendo palabras clave, para encontrar rápido una beca o institución que ya conozco.

- **RF:** RF-47 · **Decisiones:** DEC-33
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-01; índice y consulta de búsqueda de texto completo (DEC-33, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] La búsqueda encuentra coincidencias en el título, la institución y el área.
- [ ] No distingue mayúsculas ni tildes: "ingenieria" encuentra "Ingeniería" (DEC-33).
- [ ] La búsqueda se puede combinar con los filtros.
- [ ] El texto escrito se envía a la base como parámetro, nunca armando la consulta con él.
- [ ] Cada búsqueda responde en menos de 500 ms con un volumen de datos realista (RNF-13).
- [ ] **Caso límite, sin resultados:** se muestra un mensaje claro y una sugerencia (revisar la ortografía o quitar filtros).
- [ ] **Caso límite, texto vacío o solo espacios:** se muestra el listado completo.
- [ ] **Caso límite, sin conexión:** se muestra un aviso y la opción de reintentar.

### 31 · HU-31 — Leer cómo verifica Becify [IMPORTANTE]

**Historia:** Como visitante o estudiante, quiero leer de forma breve cómo revisa Becify a las instituciones y las oportunidades, para decidir si confío.

- **RF:** RF-48 · **Decisiones:** DEC-14
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-22; revisión del texto por Deurys (DEC-14)
- **Issue:** —
- **Evidencia:** 90 % elige la verificación de instituciones para confiar (P5).

**Criterios de aceptación**
- [ ] Se puede abrir sin iniciar sesión, desde la insignia de institución verificada y desde la configuración.
- [ ] Se lee en menos de 1 minuto y usa lenguaje claro (RNF-10).
- [ ] Explica solo lo que Becify hace: verificación de instituciones, enlaces seguros, ocultar vencidas y reportar.
- [ ] Dice qué no garantiza Becify (la adjudicación ni lo que ocurre en el sitio externo) y no promete seguridad total.
- [ ] El texto final está aprobado por Diana y Deurys.

### 32 · HU-32 — Guardar mi perfil académico [IMPORTANTE]

**Historia:** Como estudiante, quiero guardar mi alias, nivel de estudio e intereses, para no repetirlos y recibir oportunidades que me aplican.

- **RF:** RF-11
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-07; perfil académico en el esquema (#89, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] El estudiante puede guardar y editar un alias, su nivel de estudio y sus intereses (áreas o carreras).
- [ ] Todos los campos son opcionales.
- [ ] El alias no tiene que ser el nombre real.
- [ ] El perfil solo lo ve el estudiante, también consultando la API directamente (RLS).
- [ ] No se piden datos que no se usen (minimización, Ley 172-13).
- [ ] **Caso límite, sin conexión:** no se pierde lo escrito y se informa que no se guardó.

### 33 · HU-33 — Activar el resumen y elegir su frecuencia [IMPORTANTE]

**Historia:** Como estudiante, quiero activar un resumen de oportunidades nuevas y elegir si lo recibo cada día o cada semana, para enterarme al ritmo que prefiero.

- **RF:** RF-29 · **Decisiones:** DEC-36
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-18, HU-32; columna `frecuencia_resumen` (DEC-36, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] La pantalla de preferencias (HU-18) agrega la opción del resumen, desactivada por defecto.
- [ ] Al activarla, el estudiante elige la frecuencia: diaria o semanal.
- [ ] Se puede desactivar o cambiar la frecuencia en cualquier momento.
- [ ] **Caso límite, perfil sin nivel ni intereses:** antes de activarlo, se le pide completar el perfil.
- [ ] **Caso límite, sin conexión:** el cambio no se muestra como guardado hasta que el servidor lo confirme.

### 34 · HU-34 — Recibir el resumen de oportunidades nuevas [IMPORTANTE]

**Historia:** Como estudiante con el resumen activado, quiero recibir las oportunidades nuevas que coinciden con mis intereses, para enterarme sin revisar la app todos los días.

- **RF:** RF-29 · **Decisiones:** DEC-32, DEC-36
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-33, HU-19; tarea programada de resumen (DEC-36, Deurys); consulta legal sobre la finalidad del consentimiento (#42)
- **Issue:** —
- **Evidencia:** 80 % quiere este aviso (P7).

**Criterios de aceptación**
- [ ] Se envía con la frecuencia elegida y solo si el resumen está activado.
- [ ] Llega como un solo resumen, no un aviso por cada oportunidad.
- [ ] Usa el nivel y los intereses del perfil.
- [ ] Una oportunidad duplicada para un nuevo ciclo cuenta como nueva (DEC-32).
- [ ] El resumen también aparece en la bandeja de la app.
- [ ] El texto visible en la pantalla de bloqueo no incluye datos personales sensibles (RNF-05).
- [ ] **Caso límite, no hay oportunidades nuevas:** no se envía nada.

### 35 · HU-35 — Recibir un aviso cuando cambie una oportunidad guardada [IMPORTANTE]

**Historia:** Como estudiante, quiero recibir un aviso cuando cambie información que afecta la postulación de una oportunidad que guardé, para no postular con datos viejos.

- **RF:** RF-28 · **Decisiones:** DEC-37
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-14, HU-18, HU-19; detección de cambios con triggers (DEC-37, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Generan aviso los cambios en: fecha límite, requisitos, documentos, pasos para postular, beneficios, modalidad, nivel, país, carreras, enlace oficial y estado (cerrada o retirada).
- [ ] El título y la descripción no generan aviso.
- [ ] Se envía un solo aviso por edición, aunque cambien varios campos (RN-31).
- [ ] Toda edición, genere aviso o no, muestra "Actualizada el [fecha]" en el detalle.
- [ ] El aviso también aparece en la bandeja de la app.
- [ ] La pantalla de preferencias (HU-18) agrega la opción de desactivar estos avisos (RN-30).
- [ ] El texto visible en la pantalla de bloqueo no incluye datos personales sensibles (RNF-05).

### 36 · HU-36 — Enviar sugerencias desde la app [IMPORTANTE]

**Historia:** Como estudiante, quiero enviar sugerencias de mejora desde la app, para ayudar a que Becify mejore.

- **RF:** RF-33 · **Decisiones:** DEC-40
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-07; tabla de sugerencias con límites (DEC-40, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Desde la configuración, un estudiante con cuenta puede escribir y enviar una sugerencia.
- [ ] El texto tiene un largo máximo y se valida en el servidor.
- [ ] Hay un límite de envíos por estudiante (DEC-40).
- [ ] La sugerencia solo se puede crear; ni el estudiante ni otros usuarios pueden leerla ni editarla después.
- [ ] Al enviar, se confirma que se recibió.
- [ ] **Caso límite, límite de envíos alcanzado:** se informa cuándo puede volver a enviar.
- [ ] **Caso límite, sin conexión:** no se pierde lo escrito y se puede reintentar.

### 37 · HU-37 — Suspender una institución [IMPORTANTE]

**Historia:** Como administrador, quiero suspender una institución, para que sus oportunidades dejen de mostrarse de inmediato si incumple las reglas.

- **RF:** RF-32 · **Decisiones:** DEC-49
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-21; rol de administrador y auditoría (RNF-07, Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] Al suspender, el motivo es obligatorio y las oportunidades de la institución dejan de mostrarse de inmediato.
- [ ] La institución suspendida pierde la insignia de verificada y no puede publicar ni editar.
- [ ] La institución recibe un aviso con el motivo.
- [ ] Si un estudiante tenía guardada una de sus oportunidades, la ve con la etiqueta "Retirada" y sin el botón de postular.
- [ ] La suspensión queda registrada con su autor y fecha, y ese registro no se borra en cascada (RNF-07).
- [ ] Solo un administrador puede suspender, también consultando la API directamente (RLS).

### 38 · HU-38 — Cambiar mi contraseña [IMPORTANTE]

**Historia:** Como usuario con sesión iniciada, quiero cambiar mi contraseña, para mantener segura mi cuenta.

- **RF:** RF-07 · **Decisiones:** DEC-08
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-07
- **Issue:** —

**Criterios de aceptación**
- [ ] Se pide la contraseña actual y la nueva.
- [ ] La nueva contraseña cumple el mismo mínimo de seguridad que en el registro.
- [ ] Al cambiarla, se cierran las demás sesiones abiertas.
- [ ] **Caso límite, contraseña actual incorrecta:** no se cambia y se informa, con el límite de intentos de Supabase Auth.
- [ ] **Caso límite, cuenta creada con Google:** la opción no aparece y se explica que la contraseña se gestiona en Google.

### 39 · HU-41 — Agregar el logo de mi institución [IMPORTANTE]

**Historia:** Como institución aprobada, quiero agregar el logo de mi institución, para que los estudiantes la reconozcan en sus oportunidades.

- **RF:** RF-55 · **Decisiones:** DEC-50
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-21, HU-22; almacenamiento de imágenes en Supabase Storage con sus políticas (Deurys)
- **Issue:** —

**Criterios de aceptación**
- [ ] La institución puede subir, cambiar y quitar su logo desde su perfil, usando el selector de fotos del sistema (sin pedir acceso a toda la galería).
- [ ] Solo se aceptan imágenes en formatos y tamaños permitidos; si no cumple, se explica por qué.
- [ ] Antes de guardar la imagen se eliminan sus metadatos (por ejemplo, la ubicación donde se tomó).
- [ ] El logo aparece en las tarjetas y el detalle de las oportunidades de la institución.
- [ ] Solo la institución puede cambiar su logo, también consultando la API directamente (políticas de Storage y RLS).
- [ ] Un administrador puede quitar un logo inapropiado, y esa acción queda registrada (RNF-07).
- [ ] **Caso límite, institución sin logo:** se muestra una imagen genérica con sus iniciales.
- [ ] **Caso límite, falla la subida o no hay conexión:** se informa el error y se mantiene el logo anterior.
- [ ] El logo tiene texto alternativo con el nombre de la institución (RNF-11).

### 40 · HU-39 — Ver la fecha de publicación [OPCIONAL]

**Historia:** Como estudiante, quiero ver cuándo se publicó cada oportunidad, para saber si es reciente.

- **RF:** RF-19
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-02; fecha de publicación `publicada_en` (#82, Deurys)
- **Issue:** —
- **Evidencia:** 39 % pide la fecha de publicación (P5).

**Criterios de aceptación**
- [ ] El detalle muestra la fecha de publicación.
- [ ] Una oportunidad duplicada muestra su propia fecha de publicación, no la de la original.

### 41 · HU-40 — Filtrar por institución [OPCIONAL]

**Historia:** Como estudiante, quiero ver solo las oportunidades de una institución, para revisar todo lo que ofrece.

- **RF:** RF-51 · **Decisiones:** DEC-35
- **Puntos:** por estimar con Deurys
- **Depende de:** HU-29
- **Issue:** —

**Criterios de aceptación**
- [ ] El filtro de institución muestra solo las instituciones que tienen oportunidades vigentes.
- [ ] Se combina con los demás filtros y con la búsqueda.
- [ ] **Caso límite, la institución deja de tener oportunidades vigentes:** desaparece del filtro.
