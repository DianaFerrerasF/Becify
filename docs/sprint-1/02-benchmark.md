# Sprint 1 — Benchmark de plataformas de becas

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S1-02-BENCHMARK` |
| **Versión** | 1.0 |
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

> **Registro vigente:** desde el 17/12/2026, estas decisiones se registran en [`docs/decisiones.md`](../decisiones.md). Esta tabla se conserva como antecedente.

Las decisiones de **Diana y Deurys** solo se marcan como aprobadas cuando ambos están de acuerdo. La fase indica dónde se implementará; si la decisión está pendiente, se muestra la fase propuesta.

| ID | Decisión | Brechas | Estado | Fase | Justificación |
| :--- | :--- | :--- | :--- | :--- | :--- |
| DB-1 | ¿Condición del postulante, búsqueda por texto y cupos entran al MVP? | B-1, B-3, B-4 | B-3: **Aprobada** (Diana y Deurys). B-1 y B-4: Pendiente | B-3: MVP. B-1: propuesta MVP. B-4: por decidir | B-3: la búsqueda por texto entra al MVP como Importante (C-6 / RF-47 en `docs/requerimientos.md`). B-1 y B-4: se completa al decidir. |
| DB-2 | Si entra la condición del postulante, ¿es obligatoria con "Cualquier condición" por defecto o es opcional? | B-1 | Pendiente | Propuesta: obligatoria | Se completa al decidir. |
| DB-3 | Orden por defecto del listado | B-5 | **Aprobada** (Diana y Deurys) | MVP | Si el estudiante explora, debe ver primero lo que está por vencer para no perder una oportunidad escondida entre otras. Si busca algo específico, usa filtros y búsqueda (esta última depende de DB-1). |
| DB-4 | ¿Cómo se publica una oportunidad cuyo único canal es el correo? | B-7 | Pendiente | Por decidir | Se completa al decidir. Choca con RNF-04. |
| DB-5 | ¿Un programa con varias universidades se publica como varias oportunidades o como una con varias sedes y fechas? | B-9 | Pendiente | Por decidir | Se completa al decidir. Afecta el esquema (#47). |
| DB-6 | ¿Entran la fecha de última verificación y "Cómo verificamos" al MVP? | B-11 | Pendiente | Propuesta: MVP | Se completa al decidir. |
| DB-7 | ¿Entran la cobertura y la separación entre quién otorga y quién imparte al MVP? | B-12, B-13 | Pendiente | Por decidir | Se completa al decidir. |

**Siguiente paso:** cuando una decisión se apruebe, actualizar esta tabla y llevar el cambio a `docs/requerimientos.md` en un Issue y PR aparte.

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
