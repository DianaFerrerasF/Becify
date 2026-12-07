# Encuesta de Requerimientos — Becify

Página web estática (*mobile-first* y accesible, sin pedir datos que identifiquen a quien responde) para levantar requerimientos de **Becify** con **estudiantes** e **instituciones educativas**, diseñada según la *Guía de Identidad Visual de Becify* y lista para publicarse con **Netlify Forms**.

---

## 1. Archivos de la carpeta

- `index.html`: Pantalla de bienvenida, selector de perfil (*Estudiante* / *Institución*) y los dos formularios estáticos (`name="estudiantes"` y `name="instituciones"`) con `data-netlify="true"`, campo anti-bots (*honeypot* `bot-field`) y `<meta name="robots" content="noindex">`.
- `gracias.html`: Página de confirmación tras el envío (`action="/gracias.html"`), con la línea de contacto institucional y `<meta name="robots" content="noindex">`.
- `styles.css`: Sistema visual basado en la guía oficial de Becify (Borgoña profundo `#7A0F1F`, Carmesí `#E63946`, Dorado `#D4A23A`, Blanco cálido `#FFFCFA`, tipografías `Manrope` e `Inter`, diseño *mobile-first* y foco de teclado accesible).
- `script.js`: Lógica en JavaScript puro (barra de progreso, validación de preguntas cerradas obligatorias, límite de máximo 2 opciones en la pregunta 4, campos desplegables para *"Otro" / "Otra"*, opciones excluyentes y construcción dinámica del enlace `mailto:`).
- `fonts/`: tipografías Inter y Manrope (`.woff2`) con sus licencias OFL.
- `logo.png`, `logo-dark.png` y `favicon.png`: Logotipo horizontal sin eslogan (para modo claro), variante negativa aprobada en Blanco cálido `#FFFCFA` (para modo oscuro Carbón neutro `#18191D`) e icono de app optimizados para carga rápida.
- `README.md`: Esta guía de configuración, publicación y exportación.

---

## 2. Correo de contacto configurado

El correo de contacto se encuentra en **una sola constante** al inicio de `script.js` (línea 7) y no se repite en ningún archivo HTML:

```javascript
const CORREO_CONTACTO = "becifyapp@gmail.com";
```

El script construye dinámicamente el enlace `mailto:becifyapp@gmail.com` tanto en la pregunta 10 de Instituciones como en `gracias.html` para reducir el spam. Si en el futuro necesitas cambiarlo, solo debes editar esa línea.

---

## 3. Cómo publicar en Netlify arrastrando la carpeta

1. Inicia sesión en [app.netlify.com](https://app.netlify.com/).
2. En el menú lateral izquierdo, entra a **Sites** (o **Projects**).
3. Baja hasta el recuadro punteado que dice **"...or deploy manually — Drag and drop your site output folder here"** (o haz clic en **Add new site → Deploy manually**).
4. **Arrastra la carpeta `encuesta` completa** desde tu explorador de archivos y suéltala dentro del recuadro de Netlify.
5. En pocos segundos Netlify publicará el sitio y te asignará una URL gratuita (que puedes renombrar en **Site configuration → Change site name**, por ejemplo `encuesta-becify.netlify.app`).

### ¿Cómo actualizar un sitio que ya subiste a Netlify?
Si hiciste cambios en los archivos y quieres actualizar el mismo sitio sin perder tu URL ni las respuestas ya recibidas:
1. En el panel de Netlify, haz clic en tu sitio ya creado.
2. En el menú lateral izquierdo, entra a **Deploys**.
3. En la sección **Deploys**, verás un recuadro punteado que dice **"Need to update your site? Drag and drop your site output folder here"**.
4. Arrastra de nuevo la carpeta `encuesta` actualizada dentro de ese recuadro. Netlify creará un nuevo deploy en segundos manteniendo tu misma dirección web y tus formularios.

---

## 4. Cómo comprobar que Netlify detectó los dos formularios

Netlify analiza el HTML estático de `index.html` automáticamente al subir la carpeta:

1. Entra al panel de tu sitio recién creado en Netlify.
2. En el menú lateral izquierdo, haz clic en **Forms**.
3. En la sección **Active forms**, verifica que aparezcan listados los **dos formularios separados**:
   - **`estudiantes`**
   - **`instituciones`**
4. Si haces clic en cualquiera de los dos, verás la lista de envíos recibidos (*Verified submissions*) y una pestaña de *Spam submissions* filtrada por el campo `bot-field`.

---

## 5. Cómo exportar las respuestas en CSV

Cuando hayas recibido respuestas y quieras analizarlas en Excel, Google Sheets o Python:

1. En el panel de tu sitio en Netlify, ve a **Forms** en el menú lateral.
2. Haz clic sobre el formulario que deseas descargar (**`estudiantes`** o **`instituciones`**).
3. Arriba a la derecha de la lista de respuestas, haz clic en el botón **Download as CSV**.
4. Se descargará un archivo `.csv` con todas las respuestas recibidas para ese rol, donde cada pregunta (incluyendo las filas de la escala del 1 al 5 y los detalles de *"Otro"*) aparece en su propia columna.
5. Repite el paso para el segundo formulario para tener ambos archivos CSV por separado.

---

## Versiones del cuestionario

Publicada en **https://encuesta.becify.app**. Cada envío guarda el campo oculto `version_encuesta`, para analizar por separado las respuestas de cada versión (no se deben sumar entre versiones).

| Versión | Fecha | Cambios |
| :--- | :--- | :--- |
| **1.1** | Nov. 2026 | Versión original. Respuestas: 41 estudiantes válidas y 1 institución (exportadas el 30/11/2026). Las respuestas de esta versión no tienen el campo `version_encuesta`. |
| **1.2** | Dic. 2026 | Introducción neutral (sin "verificadas" ni "segura") y visible al inicio. Texto de privacidad exacto (Netlify registra la IP). P1 y P2 (instituciones) sin opciones que se solapen (Posgrado → Especialidad). P6: "elige las 3 funciones más importantes" en lugar de la escala 1–5 (evita el efecto techo). La introducción aclara que las funciones aún se están decidiendo (sin repetirlo en cada pregunta). P9 sin el beneficio en la pregunta y con "Prefiero no guardar datos". P5 con lenguaje inclusivo. Botón de envío que se desactiva para evitar duplicados. Fuentes alojadas en `fonts/` (sin Google Fonts) y logo sin eslogan. |

## Datos de las respuestas

- **Nunca subir los CSV al repositorio**: el `.gitignore` de la raíz bloquea `encuesta/**/*.csv`.
- Guardar los CSV en un lugar privado del equipo y borrarlos de Netlify y de las computadoras cuando el análisis esté validado.
