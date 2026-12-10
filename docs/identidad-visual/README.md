# Guía de Identidad Visual y Sistema de Temas — Becify

| Metadato | Detalle |
| :--- | :--- |
| **Dirección visual** | Premium Academic Tech |
| **Versión** | `1.3` (guía y PDF) |
| **Eslogan oficial** | *Tu talento. Más oportunidades.* |
| **Lema de marca** | *Becify: porque el talento merece oportunidades.* |
| **Propósito** | Centralizar becas y oportunidades académicas verificadas, facilitando que los estudiantes descubran, guarden y den seguimiento a oportunidades con confianza. |
| **Valores** | Mérito · Seguridad · Progreso · Oportunidad |
| **Issue vinculado** | [#12](https://github.com/DianaFerrerasF/Becify/issues/12) (`Definir identidad visual: logo y colores`) |
| **Autora** | **Diana Estephan Ferreras Feliz** (Líder de Frontend Móvil Flutter & Diseño UI/UX) |

---

## 1. Identidad verbal y origen del nombre

Elegimos el nombre **Becify** porque representa nuestra misión: acercar las oportunidades educativas a quienes tienen el talento, la dedicación y la determinación de alcanzar sus metas.

Su nombre nace de la unión de dos conceptos:
- **«Beca»**: refleja el propósito central de nuestra plataforma.
- **«-ify»**: sufijo que transmite transformación, innovación y acción.

Buscábamos un nombre corto, moderno, fácil de recordar y con personalidad tecnológica, pero con un significado directamente ligado a lo que queremos impulsar: el desarrollo académico y profesional de las personas.

**Becify es más que encontrar una beca; es convertir el esfuerzo y el talento en oportunidades para construir un mejor futuro.**  
*Becify: porque el talento merece oportunidades.*

---

## 2. Activos oficiales de marca (`docs/identidad-visual/`)

> **Fuentes originales:** los maestros a resolución completa y la copia del archivo de Figma están en la [carpeta de fuentes en Drive](https://drive.google.com/drive/folders/1PkXlmCIq_W3AMCrUA4pa63dTTgLey-1U?usp=drive_link) (acceso restringido al equipo). Para generar un activo en otro tamaño, partir siempre de esas fuentes, nunca de los PNG optimizados de este repositorio.

| Archivo | Descripción | Uso principal |
| :--- | :--- | :--- |
| [Guia_Identidad_Visual_Becify.pdf](./Guia_Identidad_Visual_Becify.pdf) | Guía oficial de identidad visual, verbal y sistema de temas | Documento maestro de referencia visual y tokens |
| [Becify_App_Icon_1024.png](./Becify_App_Icon_1024.png) | **App Icon** (cuadrado a sangre, sin esquinas transparentes; iOS y Android aplican su propia máscara) | Icono de launcher iOS/Android, favicon y avatar de aplicación |
| [becify_icon_1x.png](./becify_icon_1x.png) | **Isotipo** / símbolo aislado sin wordmark (fondo transparente) | Emblemas, marcadores, avatares internos y usos sin texto |
| [Becify_wordmark.png](./Becify_wordmark.png) | **Logotipo horizontal principal** (símbolo + nombre + eslogan) | Splash/portada en Light Mode, encabezados y presentaciones claras |
| [becify_logo_dark.png](./becify_logo_dark.png) | **Logotipo horizontal negativo** (en Blanco cálido `#FFFCFA`) | Encabezados, splash y superficies en Dark Mode (`#18191D` / `#25272D`) |
| [becify_logo_sin_eslogan.svg](./becify_logo_sin_eslogan.svg) · [PNG](./becify_logo_sin_eslogan.png) | **Logotipo horizontal sin eslogan** (vector, fondo transparente) | Encabezados de la web y la app, y tamaños pequeños en Light Mode |
| [becify_logo_sin_eslogan_dark.svg](./becify_logo_sin_eslogan_dark.svg) · [PNG](./becify_logo_sin_eslogan_dark.png) | **Logotipo horizontal sin eslogan, negativo** (Blanco cálido `#FFFCFA`) | Encabezados y tamaños pequeños en Dark Mode |
| [becify_isotipo.svg](./becify_isotipo.svg) · [PNG](./becify_isotipo.png) | **Isotipo en vector** (fondo transparente) | Usos sin texto a cualquier tamaño (≥ 24 px) |
| [becify_isotipo_dark.svg](./becify_isotipo_dark.svg) | **Isotipo negativo en vector** | Usos sin texto sobre fondos oscuros |
| [becify_notificacion_512.png](./becify_notificacion_512.png) | **Ícono de notificación** (silueta blanca sobre fondo transparente: birrete, figura con brazo y estrella) | Solo ícono pequeño de notificaciones de Android (`ic_stat_becify`) |

> **Origen de los vectores (v1.3):** los SVG se generaron por **vectorización automática** de los PNG oficiales, reduciendo la imagen a los colores de marca. Limitaciones conocidas: el degradado dorado del arco y la estrella queda como un tono plano y, en ampliaciones muy grandes, los bordes muestran leves irregularidades heredadas del original. El logotipo **con eslogan** se mantiene en PNG porque la vectorización automática pierde detalles del texto (tildes y puntos).

### Reglas de uso de logotipos
- No confundir el **App Icon** con el **logo horizontal** ni añadir el wordmark dentro del icono cuadrado.
- No estirar, inclinar, recolorear ni aplicar sombras pesadas sobre los logotipos.
- Para fondos oscuros, utilizar siempre la variante negativa aprobada ([becify_logo_dark.png](./becify_logo_dark.png)) en lugar de aplicar filtros de inversión automática (`invert()`), preservando intactos el Dorado (`#D4A23A`) y el Carmesí (`#E63946`).
- El **ícono de notificación** (`ic_stat_becify`) solo se usa en la barra de estado de Android; nunca como logo, favicon ni ícono de la app.

### Tamaños mínimos y área de protección *(propuesta v1.3, por validar)*
- **Logo horizontal con eslogan:** usar solo con **200 px de ancho o más** en pantalla. Por debajo, el eslogan deja de leerse.
- **Logo horizontal sin eslogan:** para encabezados y tamaños pequeños (desde **120 px** de ancho).
- **Isotipo:** mínimo **24 px**.
- **Favicon:** se mantiene el **App Icon** actual en `web/favicon.ico` (16, 32 y 48 px), `web/favicon.png` (128 px, esquinas transparentes) y `web/apple-touch-icon.png` (180 px). Decisión (#53): no se crea un favicon simplificado; el isotipo simplificado se usa como ícono de notificación de Android (#101).
- **Área de protección:** dejar alrededor del logo un espacio libre igual a la altura de la letra «B» de *Becify*.

### Activos pendientes
| Activo | Estado |
| :--- | :--- |
| Logos en **SVG** (vector) | ✅ Isotipo y logo sin eslogan (v1.3). Pendiente: logo **con eslogan** en SVG (redibujo o texto real). |
| Logo horizontal **sin eslogan** (claro y oscuro) | ✅ Disponible en SVG y PNG (v1.3). |
| Degradado dorado en los SVG | ✅ Decidido: descartado, no es imprescindible. |
| Isotipo **simplificado** | ✅ Decidido: no se usa como favicon; pasa a ícono de notificación de Android (#101). |
| Logos actualizados en la app (`app/assets/branding/`) | ✅ Integrados (v1.3): el widget `BecifyLogo` usa la variante sin eslogan por debajo de 200 px. |
| Íconos de la app (Android e iOS) | ✅ Regenerados desde el App Icon (v1.3). |

---

## 3. Paleta oficial de marca

La paleta institucional permanece constante en ambos temas; las superficies de interfaz se adaptan alrededor de ella.

| Token | HEX | Función principal |
| :--- | :---: | :--- |
| **Borgoña profundo** | `#7A0F1F` | Color primario institucional, botones principales (CTA) y chips activos |
| **Carmesí** | `#E63946` | Acentos, estados de enfoque, interacción y detalles de marca |
| **Dorado** | `#D4A23A` | Mérito, reconocimientos académicos y destellos puntuales |
| **Blanco cálido** | `#FFFCFA` | Trazos negativos del símbolo y fondos cálidos de presentación |

---

## 4. Sistema de temas y validación de contraste (WCAG 2.1)

### 4.1 Light Mode (Diseño base aprobado)

| Token | HEX | Contraste sobre fondo | Uso en interfaz |
| :--- | :---: | :---: | :--- |
| `Background` | `#FFFFFF` | — | Fondo general de pantalla |
| `Surface / Card` | `#F9FAFB` | — | Tarjetas de becas y contenedores |
| `Primary text` | `#0B0B0F` | **`19.64:1` (AAA)** | Títulos y texto principal de lectura |
| `Secondary text` | `#4B5563` | **`7.56:1` (AAA)** | Metadatos, fechas y texto secundario |
| `Border` | `#E5E7EB` | — | Divisores y bordes sutiles de tarjetas |
| `Primary action` | `#7A0F1F` | **`10.96:1` (AAA con texto `#FFFFFF`)** | Botones CTA y filtros activos |
| `Accent` | `#E63946` | **`4.17:1` (AA Large / UI)** | Acentos, bordes activos e iconos destacados |

> **Regla de contraste en Light Mode:** El Dorado (`#D4A23A`) sobre blanco tiene una relación de `2.33:1`; en Light Mode debe usarse exclusivamente para **iconos, estrellas, bordes o insignias**, nunca para texto pequeño sobre fondo blanco.

### 4.2 Dark Mode — Carbón neutro

Construido sin negro puro (`#000000`) ni grises azulados, diferenciando la profundidad mediante 3 niveles tonales (`Background → Surface/Card → Elevated surface`) sin sombras pesadas:

| Token | HEX | Contraste sobre superficie | Uso en interfaz |
| :--- | :---: | :---: | :--- |
| `Background` | `#18191D` | — | Fondo general de la aplicación |
| `Surface / Card` | `#25272D` | — | Tarjetas y contenedores principales |
| `Elevated surface` | `#30333A` | — | Controles internos, inputs y elementos elevados |
| `Border` | `#3B3E46` | — | Bordes y separadores sutiles |
| `Primary text` | `#F5F5F5` | **`13.69:1` (AAA sobre `#25272D`)** | Títulos y texto principal |
| `Secondary text` | `#C4C6CC` | **`7.41:1` a `8.74:1` (AAA)** | Descripciones y metadatos |
| `Primary action` | `#7A0F1F` | **`10.96:1` (AAA con texto `#FFFFFF`)** | Relleno de botones CTA y filtros activos |
| `Accent` | `#E63946` | **`3.58:1` (AA Large / UI)** | Acentos, iconos y bordes de selección |
| `Merit` | `#D4A23A` | **`6.42:1` (AA sobre `#25272D`)** | Reconocimientos e indicadores de mérito |

> **Regla de contraste en Dark Mode:** El Borgoña profundo (`#7A0F1F`) sobre `#25272D` tiene una relación de `1.36:1`; en Dark Mode `#7A0F1F` debe utilizarse únicamente como **superficie de relleno para botones/chips con texto blanco (`#FFFFFF`)**, nunca como color de fuente suelta sobre fondo oscuro. Para enlaces o textos destacados sobre superficies oscuras se utiliza Blanco cálido (`#FFFCFA`), Carmesí (`#E63946`) o Dorado (`#D4A23A`).

### 4.3 Colores semánticos

Los estados deben combinar siempre **color + icono + etiqueta de texto** (no depender únicamente del color):

| Estado | HEX base | Texto en Light Mode | Texto en Dark Mode | Uso en Becify |
| :--- | :---: | :---: | :---: | :--- |
| **Institución verificada** | `#16A34A` | `#15803D` (5.02:1) | `#4ADE80` (8.57:1) | Insignia de confianza institucional (aprobada por admin) |
| **Recordatorio · 7 días** | `#F59E0B` | `#B45309` (5.02:1) | `#FBBF24` (8.94:1) | Aviso preventivo de fecha límite próxima |
| **Alerta · 24 horas** | `#DC2626` | `#DC2626` (4.83:1) | `#F87171` (5.40:1) | Vencimiento urgente de convocatoria o error de validación |
| **Ya apliqué** | `#EC4899` | `#BE185D` (6.04:1) | `#F472B6` (5.64:1) | Indicador de seguimiento personal en becas guardadas |
| **Aplicación confirmada** | `#16A34A` | `#15803D` (5.02:1) | `#4ADE80` (8.57:1) | Confirmación de estado (aplicaciones internas en Fase 2) |

> **Regla de contraste para estados:** el **HEX base** se usa en iconos, rellenos y bordes. Para **texto**, usar la variante de su tema: los HEX base no alcanzan 4.5:1 sobre blanco (verde `3.30:1`, ámbar `2.15:1`, rosa `3.53:1`). Contrastes calculados sobre `#FFFFFF` (Light) y `#25272D` (Dark).

---

## 5. Tipografía, componentes y estructura en Flutter

- **Marca y encabezados:** `Manrope` (`Bold 700` / `SemiBold 600`).
- **Lectura y contenido:** `Inter` (`Regular 400` / `Medium 500`). En la web también se usa `SemiBold 600` para etiquetas y enlaces.
- **Carga de fuentes:** incluir los archivos en el proyecto (app: `assets/google_fonts/`; web: `web/fonts/`) en lugar de descargarlas de Google en cada uso, por privacidad y uso sin conexión.
- **Componentes (referencia):** las descripciones siguientes guían la experiencia Becify; la estructura final se define y ajusta en Figma.
- **Scholarship Card:** imagen institucional, badge de institución verificada, título, universidad, chips de nivel/área/país, cobertura, fecha límite y CTA "Ver detalles". Mantener la misma jerarquía en ambos temas.
- **Filtros:** chips tipo pill; activo en borgoña con texto blanco; inactivo con superficie y borde del tema.
- **Navegación inferior (pendiente de decisión):** la guía v1.1 nombraba una pestaña *Postulaciones*, pero en el MVP no se postula dentro de la app: cada oportunidad enlaza a su sitio oficial (RN-18) y el estudiante solo marca *Ya apliqué*. Alternativas a evaluar en Figma: *Seguimiento* o *Mis becas*.
- **Checklist de entrega:** icono independiente y logo horizontal independiente; Light Mode preservado; Dark Mode Carbón neutro aplicado; paletas centralizadas; tipografía Manrope + Inter; estados accesibles; pruebas en iOS y Android.
- **Organización recomendada en el proyecto Flutter (`app/`):** centralizar los colores y estilos en `ThemeData` y tokens compartidos; evitar valores HEX repetidos dentro de widgets.

```text
lib/core/theme/
  app_colors.dart
  app_theme.dart
  app_typography.dart
  app_semantics.dart

assets/branding/
  becify_icon_1x.png
  becify_logo_horizontal.png
  becify_logo_dark.png
  becify_logo_sin_eslogan.png
  becify_logo_sin_eslogan_dark.png
```
