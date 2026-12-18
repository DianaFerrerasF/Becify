# Sprint 2 — Review y Retrospectiva

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S2-01-REV-RETRO` |
| **Sprint** | Sprint 2 (Documentación, decisiones de arquitectura e identidad visual) |
| **Fecha de cierre** | 14 de diciembre de 2026 |
| **Fecha de este documento** | 18 de diciembre de 2026, reconstruido a partir de GitHub y de la experiencia del equipo |
| **Incremento / Release** | Integrado en `develop`. Sin PR `develop` → `main` ni tag. |
| **Participantes** | **Diana Estephan Ferreras Feliz** (Scrum Master / Frontend & UI)<br>**Deurys Mercedes Batista** (Security, Base de Datos & Backend) |

---

## 1. Sprint Review (Revisión del Incremento)

### 1.1 Objetivo del Sprint 2 (*Sprint Goal*)

El sprint no tuvo documento de planificación ni un objetivo formal. La hoja de ruta (`docs/03-equipo-scrum-y-github.md`, sección 3) le asignaba la publicación de convocatorias por instituciones verificadas, que no se construyó. En la práctica se terminaron tareas del Sprint 1 y se avanzó en documentación, decisiones de arquitectura e identidad visual.

### 1.2 Entregables completados en el Milestone `Sprint 2` (8/8)

| Issue | Entregable | PR | Estado |
| :--- | :--- | :--- | :---: |
| `#53` | Variantes del logo: sin eslogan, SVG e íconos de la app. El favicon simplificado se marcó "no aplica" | `#57`, `#102` | Cerrado |
| `#54` | PDF de la guía de identidad visual v1.3 | `#105` | Cerrado |
| `#68` | Registro de decisiones de arquitectura (ADR-0001 a ADR-0006) | `#81` | Cerrado |
| `#69` | Plantillas de Issue para Task y Feature | `#80` (Milestone `Sprint 1`) | Cerrado |
| `#87` | Decisiones C-3, C-7 y C-8 en `requerimientos.md` | `#90` | Cerrado |
| `#92` | Plantillas de Issue en `.github/ISSUE_TEMPLATE` | `#93` | Cerrado |
| `#101` | Ícono de notificación de Android | `#104` | Cerrado |
| `#103` | `.gitattributes` para normalizar los saltos de línea | `#106` | Cerrado |

> **Cómo leer el 8/8:** el Milestone aparece completo porque los Issues sin terminar están hoy en `Sprint 3`. No significa que se haya cumplido el objetivo de la hoja de ruta.

**Otros avances de estos días**
- Deurys terminó las tareas del Sprint 1 que habían quedado pendientes: Supabase y RLS (`#37`), países, carreras y reglas de tutor (`#47`) y avisos de los asesores de Supabase (`#97`).
- También se integraron las migraciones versionadas (PR `#94`, de `#74`), el ajuste del seed (PR `#96`, de `#95`) y el documento de consultas legales (PR `#85`, parte de `#42`).

### 1.3 Elementos previstos para el Sprint 2 que hoy están en el Sprint 3

| Issue | Elemento | Responsable(s) | Dónde constaba el Sprint 2 |
| :--- | :--- | :--- | :--- |
| `#41` | Flujo backend de confirmación del tutor legal | Diana y Deurys | Planificación del Sprint 1, sección 4 |
| `#42` | Consulta legal | Diana y Deurys | Planificación del Sprint 1, sección 4 |
| `#67` | Arquitectura de la app móvil | Diana | Sprint sugerido en el Issue |
| `#73` | Contrato de datos entre la app y Supabase | Deurys | Sprint sugerido en el Issue |
| `#74` | Migraciones versionadas (PR `#94` fusionado; Issue en revisión) | Deurys | Sprint sugerido en el Issue |
| `#75` | Inventario de datos personales | Deurys | Sprint sugerido en el Issue |

Del Sprint 1 siguen abiertos `#15`, `#17` y `#39`, hoy en `Sprint 3`, y `#20`, hoy en `Backlog`.

### 1.4 Evidencia de cierre del incremento

- 10 PR del Milestone `Sprint 2` fusionados en `develop`; el último, `#105`, el 9 de diciembre.
- No hubo PR de cierre hacia `main` ni tag. `main` sigue en `v0.1.0-sprint-0`.
- No se hizo una demostración a una persona externa al equipo.

---

## 2. Sprint Retrospective (Retrospectiva)

### 2.1 Qué funcionó bien

- **Recuperación del trabajo de base de datos:** Deurys completó lo pendiente del Sprint 1 y adelantó tareas previstas para el Sprint 2.
- **Revisión rápida:** 9 de los 10 PR se fusionaron en menos de 24 horas. El `#81` tardó 36 horas.
- **Revisiones con contenido:** en `#81`, `#85` y `#90` se pidieron ajustes concretos antes de fusionar.
- **Arquitectura acordada antes de construir pantallas:** ADR-0003 a ADR-0006, aprobados por ambos.

### 2.2 Qué debemos mejorar

1. **La carga superó la capacidad real.** Por carga académica y situaciones personales, Diana no pudo completar lo previsto. No hay PR nuevos entre el 10 y el 16 de diciembre, y lo pendiente pasó al Sprint 3.
2. **El sprint no se planificó por escrito.** Sin objetivo ni compromisos registrados, no se puede medir si se cumplió.
3. **Los Issues no se cerraron al fusionar.** Los PR de `#53`, `#54`, `#101` y `#103` se fusionaron el 9 de diciembre y los Issues se cerraron el 17. Se repite un punto de la retrospectiva del Sprint 0. GitHub solo cierra los Issues automáticamente cuando el PR se fusiona en la rama predeterminada (`main`); como los PR van a `develop`, hay que cerrarlos a mano.
4. **Faltaron ceremonias y la entrega a `main`.** No hubo Daily escrito, demostración externa, PR de cierre ni tag.

### 2.3 Seguimiento de las acciones de la retrospectiva del Sprint 0

| Acción | Resultado al cierre del Sprint 2 |
| :--- | :--- |
| Separar la base técnica de las pantallas | Cumplida: `#37` y `#38` terminados; `#39` sin interfaz final |
| Usar siempre las plantillas de Issue y PR | No se verificó PR por PR |
| Revisar PR en menos de 24 horas y mantener el Daily escrito | Revisión: 9 de 10 PR. Daily: no se hizo |

### 2.4 Acciones concretas de mejora

| # | Acción concreta | Responsable | Cómo se verifica |
| :---: | :--- | :--- | :--- |
| 1 | Comprometer solo lo que cada uno puede sostener, según sus horas reales y su carga académica. | Diana y Deurys | Cada planificación indica la capacidad por persona, y los compromisos se ajustan a ella. |
| 2 | Extender los sprints a 14 días desde el Sprint 4. | Diana y Deurys | El Milestone `Sprint 4` va del 22 de diciembre de 2026 al 4 de enero de 2027. |
| 3 | Usar lo que queda del Sprint 3 y el Sprint 4 para las bases, la configuración y la documentación que necesita la construcción de la app. | Diana y Deurys | Ningún Issue de construcción del MVP se compromete antes del Sprint 5. |
| 4 | Reemplazar el Daily por un seguimiento semanal escrito, con aviso el mismo día si hay un bloqueo (DEC-51, pendiente de aprobación). | Diana y Deurys | El Issue de seguimiento del Sprint 4 tiene los comentarios semanales de ambos. |
