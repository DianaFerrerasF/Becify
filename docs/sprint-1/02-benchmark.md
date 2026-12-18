# Sprint 1 — Benchmark de plataformas de becas

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S1-02-BENCHMARK` |
| **Versión** | 1.1 |
| **Issue** | #24 Revisar plataformas de becas existentes (benchmark) |
| **Fecha de revisión** | 5 y 6 de diciembre de 2026 |
| **Responsable** | Diana Estephan Ferreras Feliz |
| **Documento completo** | [`02-benchmark.pdf`](./02-benchmark.pdf) (matriz, hallazgos por fuente y fuentes externas) |
| **Evidencias** | `Evidencias_Benchmark_Becify_v1.0.docx` en el Google Drive del equipo (carpeta Becify › Sprint 1 › Benchmark). Ver la sección 6. |

> Este documento resume los resultados y lo que significan para Becify. **No agrega requerimientos.** Los cambios a `docs/requerimientos.md` se hacen en otro Issue y Pull Request.

---

## 1. Alcance

Se revisaron **11 fuentes** en un teléfono Android:

| Tipo | Fuentes |
| :--- | :--- |
| Agregadores | Beca Tu Futuro, OEA |
| Institucionales | Embajada de EE. UU., UNIBE, MESCYT, Banco Popular, Banreservas, INTEC |
| Apps móviles | Mi Beca, Scholarar, Scholarships & Grants App |

Todas se evaluaron con los mismos criterios: vigencia, fecha límite, dónde postular, público objetivo, filtros, lectura en móvil, jerarquía y canal de aviso. La matriz completa está en el PDF.

---

## 2. Resultados principales

1. **Nadie muestra quién verificó la información ni cuándo se actualizó.** Se repite en las 11 fuentes. Es la brecha más clara del mercado y el centro de la propuesta de Becify (RF-14, RF-16, RF-19).
2. **Lo vencido aparece como vigente** (Beca Tu Futuro, OEA, INTEC, Embajada).
3. **El público objetivo casi nunca se indica bien.** El nivel académico no basta: muchas becas exigen una condición (nuevo ingreso, un año cursado, años de experiencia).
4. **Un programa puede tener varias sedes, cupos y fechas** (Excelencia Popular: 14 universidades, 14 fechas).
5. **Quién otorga, quién selecciona y quién imparte suelen ser distintos** (ELAP, AWE, EUDE).
6. **No hay un competidor fuerte en español que combine becas dominicanas e internacionales.** Mi Beca está desactualizada y cobra; Scholarar es un intermediario de admisiones; Scholarships & Grants App es un blog con anuncios.
7. **Beca Tu Futuro es el portal oficial de postulación a las becas del Estado.** Pide muchos datos sensibles y no permite borrar un borrador de solicitud.

---

## 3. Qué significa para Becify

- **No competir con Beca Tu Futuro** en las becas del Estado: enlazarlo como fuente oficial y aportar lo que no cubre (becas privadas, bancarias, universitarias e internacionales, con avisos y verificación).
- **Mantener el MVP con enlace a la fuente oficial.** Centralizar la postulación convertiría a Becify en custodio de documentos y datos sensibles (Ley 172-13; no somos abogados).
- **Hacer visible la verificación:** fecha de última verificación por oportunidad y una página "Cómo verificamos".
- **Todo lo que el usuario crea debe poder borrarlo**, incluida la cuenta, sin fricción.
- **Mostrar valor antes de pedir datos, permisos o pagos** (explorar sin cuenta, RF-13).
- **Quedarse en oportunidades de estudio durante el MVP.** Las apps que se expandieron a cursos, chat y anuncios perdieron el foco.

**Riesgo abierto:** que no exista un competidor fuerte en RD puede ser una oportunidad o la señal de un mercado pequeño. La encuesta tuvo 1 respuesta institucional.

---

## 4. Brechas propuestas

| ID | Brecha | Área que coordina |
| :--- | :--- | :--- |
| B-1 | Condición del postulante (por ingresar, en curso, egresado o "Cualquier condición") | Deurys (esquema) |
| B-2 | Idioma de la oportunidad | Deurys (esquema) |
| B-3 | Búsqueda por texto | Deurys (índice) |
| B-4 | Cupos (solo se muestran, no se filtran) | Deurys (esquema) |
| B-5 | Orden por defecto: fecha límite más cercana | Diana |
| B-6 | Programas recurrentes ("Avisarme cuando abra") | Ambos |
| B-7 | Oportunidades cuyo único canal es el correo | Ambos |
| B-8 | Filtro por institución | Diana |
| B-9 | Un programa con varias sedes, cupos y fechas | Deurys (esquema) |
| B-10 | Requisitos de elegibilidad estructurados (edad, índice, nacionalidad) | Ambos |
| B-11 | Fecha de última verificación y página "Cómo verificamos" | Ambos |
| B-12 | Cobertura estructurada (completa, parcial o porcentaje) | Deurys (esquema) |
| B-13 | Separar quién otorga la beca de quién la imparte o gestiona | Deurys (esquema) |

La evidencia y el valor/costo de cada brecha están en el PDF (sección 8.2).

---

## 5. Decisiones

Las decisiones que salieron de este benchmark se registran en [`docs/decisiones.md`](../decisiones.md), con su estado, justificación y responsables: DEC-14, DEC-23, DEC-25 a DEC-31, DEC-33 a DEC-35 y DEC-38. Cada una conserva su ID anterior (DB-x o B-x). La tabla original está en la versión 1.0 de este documento, en el historial de Git.

---

## 6. Evidencias

Las capturas de pantalla están en **`Evidencias_Benchmark_Becify_v1.0.docx`**, en el Google Drive del equipo (carpeta **Becify › Sprint 1 › Benchmark**), con acceso solo para el equipo.

**Por qué no están en el repositorio:** algunas capturas venían de cuentas y formularios del equipo. Aunque se recortaron las barras del sistema y se taparon nombres, correos, teléfonos y fechas de nacimiento, este repositorio es público y no deben versionarse. Además, muestran contenido de sitios y apps de terceros que se usa solo para análisis interno.

Cada figura tiene un código con el prefijo de su fuente (por ejemplo, `BTF-03` para Beca Tu Futuro). El PDF indica qué muestra cada grupo de capturas (sección 11).

---

## 7. Límites

- No se evaluaron las secciones 4 y 5 del formulario de Beca Tu Futuro ni el paso 5 del formulario de Scholarar, porque requieren documentos personales.
- No se puede verificar desde fuera si "Delete Account" de Scholarar elimina los datos en el servidor.
- Los hallazgos valen para el 5 y 6 de diciembre de 2026; los sitios y apps pueden cambiar.
