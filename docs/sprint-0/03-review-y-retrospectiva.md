# Sprint 0 — Review y Retrospectiva

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas  

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S0-03-REV-RETRO` |
| **Sprint** | Sprint 0 (Cimientos, Gobernanza, Identidad y Seguridad) |
| **Fecha de cierre** | 30 de noviembre de 2026 |
| **Incremento / Release** | PR [#35](https://github.com/DianaFerrerasF/Becify/pull/35) (`develop` → `main`) · Tag [`v0.1.0-sprint-0`](https://github.com/DianaFerrerasF/Becify/releases/tag/v0.1.0-sprint-0) |
| **Participantes** | **Diana Estephan Ferreras Feliz** (Scrum Master / Frontend & UI)<br>**Deurys Mercedes Batista** (Security, Base de Datos & Backend) |

---

## 1. Sprint Review (Revisión del Incremento)

### 1.1 Objetivo del Sprint 0 (*Sprint Goal*)
Establecer los cimientos arquitectónicos, visuales, documentales y de seguridad del proyecto **Becify** antes de iniciar el desarrollo de funcionalidades de la aplicación móvil.

### 1.2 Entregables completados en el Milestone `Sprint 0` (15/15)

| Issue | Entregable | Estado |
| :--- | :--- | :---: |
| `#5` | Crear repositorio y README inicial | Cerrado |
| `#6` | Crear estructura de carpetas del repositorio | Cerrado |
| `#7` | Configurar `.gitignore` para archivos de secretos | Cerrado |
| `#8` | Redactar documentos iniciales: visión, stack, equipo y Scrum | Cerrado |
| `#9` | Crear rama `develop` y reglas de protección de ramas | Cerrado |
| `#10` | Crear tablero Scrum en GitHub Projects | Cerrado |
| `#11` | Definir el nombre del proyecto: **Becify** | Cerrado |
| `#12` | Definir identidad visual: logo, paleta y guía en `/docs/identidad-visual/` | Cerrado |
| `#13` | Crear y publicar encuesta de requerimientos en Netlify | Cerrado |
| `#16` | Definir reglas de negocio provisionales (`docs/sprint-0/01-reglas-de-negocio.md`) | Cerrado |
| `#19` | Elaborar el modelo de amenazas (`docs/seguridad/01-modelo-amenazas.md`) | Cerrado |
| `#21` | Verificar Dependabot y escaneo de secretos en GitHub | Cerrado |
| `#23` | Unir a `develop` las ramas de documentos e identidad pendientes | Cerrado |
| `#25` | Guía de entrevista para instituciones *(pausada/cerrada según alcance actual; retomable si el contexto futuro lo requiere)* | Cerrado |
| `#27` | Corregir nombre en el README (`beca-app/` a `Becify/`) | Cerrado |

> **Avances adicionales completados antes del cierre del Sprint 0 (registrados en Milestone `Sprint 1`):** modelo de datos relacional (`#18`), plantillas de Issue y PR (`#22`), verificación de disponibilidad del nombre **Becify** (`#26`) y configuración de certificado SSL/TLS en `https://becify.app` (`#34`).

### 1.3 Elementos trasladados al Sprint 1 (*Carry-over*)
Por tiempo de recolección de respuestas reales y priorización de la base técnica/legal, los siguientes elementos continúan en el **Sprint 1**:
- `#14` Recolectar respuestas de la encuesta
- `#15` Levantamiento de requerimientos
- `#17` Elaborar Product Backlog priorizado
- `#20` Diseñar pantallas clave en Figma
- `#24` Revisar plataformas de becas existentes (benchmark)

### 1.4 Evidencia de cierre del incremento
- Integración completa en `main` mediante **PR #35** (`release: cierre de Sprint 0 — Baseline de ingeniería Becify`), revisado y aprobado de forma cruzada.
- Etiqueta de versión creada y publicada: **`v0.1.0-sprint-0`** sobre `main`.

---

## 2. Sprint Retrospective (Retrospectiva)

### 2.1 Qué funcionó bien
- **Flujo GitFlow y revisión cruzada:** las ramas protegidas (`main` y `develop`) y la revisión obligatoria por Pull Request evitaron errores directos y mantuvieron el historial limpio.
- **Seguridad desde el diseño:** se configuraron `.gitignore`, Dependabot, Secret Scanning, el modelo de amenazas (`#19`) y el certificado HTTPS en `https://becify.app` (`#34`) antes de escribir código de la app.
- **Identidad visual y encuesta operativas rápido:** contar con marca, guía visual (`#12`) y encuesta publicada (`#13`) facilitó validar el proyecto hacia afuera desde la primera semana.

### 2.2 Qué debemos mejorar
1. **No adelantar código de UI que dependa de requerimientos abiertos:** cerrar el levantamiento de requerimientos (`#14`, `#15`), el Product Backlog (`#17`) y los wireframes en Figma (`#20`) antes de construir pantallas sujetas a cambio en `#39`.
2. **Precisión en textos provisionales y alcance legal:** evitar redactar borradores que afirmen cumplimiento legal aún no validado o funciones técnicas que todavía no existen; mantener visibles las marcas de provisionalidad hasta la consulta legal (`#42`).
3. **Higiene de ramas, Issues y tablero:** fusionar ramas temporales a tiempo, cerrar Issues y Milestones inmediatamente al integrarse y mantener sincronizadas las columnas del tablero (`Ready`, `In progress`, `In review`, `Done`).

### 2.3 Acciones concretas de mejora para el Sprint 1

| # | Acción concreta | Responsable | Cómo se verifica |
| :---: | :--- | :--- | :--- |
| 1 | Separar en el Sprint 1 la base técnica independiente de la encuesta (`#37` Supabase/RLS y `#38` Flutter base) del desarrollo de pantallas dependientes de requerimientos/Figma (`#39`). | Diana y Deurys | `#37` y `#38` avanzan primero; `#39` no inicia UI final sin `#15` y `#20`. |
| 2 | Usar siempre las nuevas plantillas de Issue y Pull Request (`.github/`) y revisar que ningún texto público/legal prometa funciones no implementadas ni cumplimiento legal no validado. | Diana y Deurys | Todos los PRs del Sprint 1 incluyen checklist de DoD y seguridad completo. |
| 3 | Mantener comunicación breve diaria (*Daily* asíncrono) para desbloquear revisiones de PR en menos de 24 horas y ajustar carga según exámenes/clases universitarias. | Diana y Deurys | PRs revisados y fusionados sin acumular ramas pendientes al cierre del Sprint 1. |
