# Sprint 1 — Review y Retrospectiva

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S1-03-REV-RETRO` |
| **Sprint** | Sprint 1 (Requerimientos, Diseño Base, Infraestructura Segura y Autenticación) |
| **Fecha de cierre** | 7 de diciembre de 2026 |
| **Fecha de este documento** | 18 de diciembre de 2026, reconstruido a partir de GitHub y de la experiencia del equipo |
| **Incremento / Release** | Integrado en `develop`. Sin PR `develop` → `main` ni tag. |
| **Participantes** | **Diana Estephan Ferreras Feliz** (Scrum Master / Frontend & UI)<br>**Deurys Mercedes Batista** (Security, Base de Datos & Backend) |

---

## 1. Sprint Review (Revisión del Incremento)

### 1.1 Objetivo del Sprint 1 (*Sprint Goal*)

Cerrar requerimientos, Product Backlog y wireframes; dejar lista la base técnica (Supabase con RLS, Flutter y páginas legales provisionales); e iniciar el registro y el inicio de sesión.

**Resultado: cumplido en parte.** La base de Flutter y las páginas legales quedaron listas a tiempo, y la de Supabase, un día después del cierre. El documento de requerimientos se publicó, pero `#15` siguió abierto. El Product Backlog, los wireframes y el registro no se terminaron.

### 1.2 Compromisos de la planificación (5 de 9 terminados)

| Issue | Compromiso | Responsable(s) | Resultado |
| :--- | :--- | :--- | :--- |
| `#36` | Review y Retrospectiva del Sprint 0 y Planificación del Sprint 1 | Diana y Deurys | Terminado |
| `#14` | Recolectar respuestas de la encuesta | Diana | Terminado |
| `#24` | Benchmark de plataformas de becas | Diana | Terminado |
| `#38` | Proyecto Flutter, variables y sistema de temas | Diana | Terminado |
| `#37` | Supabase, RLS y Auth | Deurys | Terminado el 8 de diciembre; el acceso con Google pasó a `#99` |
| `#15` | Levantamiento de requerimientos | Diana | No terminado: documento publicado (PR `#66`), Issue abierto |
| `#17` | Product Backlog priorizado | Diana | No terminado |
| `#20` | Pantallas clave en Figma | Diana | No terminado |
| `#39` | Registro e inicio de sesión | Diana y Deurys | No terminado |

Los cinco elementos que la planificación ya daba por cerrados o en revisión (`#18`, `#22`, `#26`, `#34` y `#43`) también se completaron.

### 1.3 Trabajo agregado durante el sprint (7 Issues)

| Issue | Entregable | Responsable | Resultado |
| :--- | :--- | :--- | :--- |
| `#49` | Tipo de Issue en plantillas y guía | Diana | Cerrado; el PR `#48` se revirtió (`#58`) y el tema se retomó en `#69` y `#79` |
| `#50` | Web de bienvenida de pre-lanzamiento | Diana | Terminado |
| `#51` | Guía de identidad visual v1.3 | Diana | Terminado |
| `#64` | Rediseño de la página de bienvenida | Diana | Terminado |
| `#79` | Plantilla de Issues por tipo | Diana | Terminado |
| `#47` | Países, carreras y reglas de tutor en el esquema | Deurys | Terminado el 9 de diciembre |
| `#97` | Avisos de los asesores de Supabase | Deurys | Terminado el 9 de diciembre |

### 1.4 Elementos trasladados (*Carry-over*)

`#15`, `#17` y `#39` están hoy en el Milestone `Sprint 3`, y `#20`, en `Backlog`. Por eso el Milestone `Sprint 1` aparece completo aunque cuatro compromisos no se terminaron.

### 1.5 Evidencia de cierre del incremento

- 22 PR del Milestone `Sprint 1` fusionados en `develop`.
- No hubo PR de cierre hacia `main` ni tag `v0.2.0-sprint-1`, que eran criterios de cierre de la planificación.
- No consta una demostración a una persona externa al equipo.

---

## 2. Sprint Retrospective (Retrospectiva)

### 2.1 Qué funcionó bien

- **Alcance de la encuesta con estudiantes:** 44 respuestas, frente a una meta de 15 a 20.
- **Base técnica separada de las pantallas:** `#37` y `#38` avanzaron primero y `#39` no adelantó interfaz, como se acordó en la retrospectiva del Sprint 0.
- **Avance constante en documentación, web e identidad visual:** Diana completó cinco tareas que no estaban en la planificación.

### 2.2 Qué debemos mejorar

1. **Comprometimos más de lo que podíamos terminar.** Quedaron sin terminar 4 de 9 compromisos. La carga académica de Deurys retrasó las tareas de base de datos, que se completaron después del cierre.
2. **Entró trabajo nuevo con compromisos abiertos.** Se agregaron 7 Issues mientras `#15`, `#17` y `#20` seguían pendientes.
3. **Los compromisos dependían unos de otros.** `#17` esperaba a `#15`; `#20`, a ambos; y `#39`, a `#20` y `#37`. Al no cerrarse `#15`, los demás no podían terminarse.
4. **Poca participación de instituciones.** Respondió 1, frente a una meta de 2 a 3. El contacto directo continúa en `#110`.
5. **Revisiones de más de 24 horas.** Ocurrió en 5 de 22 PR: `#45`, `#59`, `#66`, `#78` y `#80`.

### 2.3 Acciones concretas de mejora

Este documento se escribió después del Sprint 2. Las acciones se acordaron con la experiencia de ambos sprints y están en la retrospectiva del Sprint 2 (`docs/sprint-2/01-review-y-retrospectiva.md`).
