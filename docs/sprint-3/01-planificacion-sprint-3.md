# Sprint 3 — Planificación del Sprint

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas

> **Documento reconstruido.** El sprint empezó sin planificación escrita ni objetivo. Se redactó el 20 de diciembre de 2026, a partir del Milestone `Sprint 3` y de la experiencia del equipo.

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S3-01-PLANNING` |
| **Sprint** | Sprint 3 (Pendientes y bases) |
| **Duración** | 1 semana — del **15** al **21 de diciembre de 2026** |
| **Milestone GitHub** | `Sprint 3` (cierra el `2026-12-21`) |
| **Participantes** | **Diana Estephan Ferreras Feliz** (Scrum Master / Frontend & UI)<br>**Deurys Mercedes Batista** (Security, Base de Datos & Backend) |

---

## 1. Objetivo del Sprint (*Sprint Goal*)

**No hubo un objetivo al iniciar.** La hoja de ruta (`docs/03-equipo-scrum-y-github.md`, sección 3) le asignaba el feed con búsqueda y filtros, que no se construyó. El 17 de diciembre, el equipo acordó usar los Sprints 3 y 4 para terminar pendientes y preparar las bases, y construir el MVP desde el Sprint 5 (DEC-02).

Prioridades de Diana, definidas durante el sprint: el correo oficial (`#52`) y la arquitectura de la app (`#67`). Lo que no se complete pasa al Sprint 4.

---

## 2. Capacidad Real del Equipo

| Integrante | Horas en el sprint | Observaciones |
| :--- | :---: | :--- |
| **Diana Estephan Ferreras Feliz** | Unas 8 h | Estimación hecha durante el sprint. |
| **Deurys Mercedes Batista** | Unas 5 h | Informado por Deurys al cierre del sprint. |
| **Total del equipo** | **Unas 13 h** | |

> La capacidad no se calculó antes de llenar el Milestone. Con unas 13 horas entre ambos, el equipo no podía completar 23 Issues: Diana tenía 17 asignados (sola o compartidos) y Deurys, 10.

---

## 3. Sprint Backlog

Estado al 20 de diciembre de 2026. El resultado final va en la review del día 21.

### 3.1 Issues anteriores al sprint (16)

| Issue | Título | Responsable(s) | Estado |
| :--- | :--- | :--- | :--- |
| `#15` | Levantar y documentar los requerimientos del MVP | Diana | En revisión (PR `#109`) |
| `#17` | Elaborar Product Backlog priorizado | Diana | En revisión (PR `#113`) |
| `#39` | Implementar registro e inicio de sesión con roles y validación de edad/tutor | Diana y Deurys | Sin terminar (es construcción) |
| `#41` | Implementar flujo backend de confirmación de tutor legal | Diana y Deurys | Sin terminar (es construcción) |
| `#42` | Realizar la consulta legal | Diana y Deurys | Sin sesión con un abogado |
| `#52` | Configurar correo oficial contacto@becify.app | Diana | En revisión (PR `#120`) |
| `#67` | Documentar la arquitectura de la app móvil | Diana | Sin empezar |
| `#70` | Actualizar README y hoja de ruta de sprints | Diana | Sin empezar |
| `#71` | Elaborar el plan de pruebas | Diana y Deurys | Sin PR |
| `#73` | Documentar el contrato de datos | Deurys | En revisión (PR `#124`) |
| `#74` | Versionar las migraciones de base de datos | Deurys | En revisión (PR `#119`) |
| `#75` | Elaborar el inventario de datos personales | Deurys | En revisión (PR `#125`) |
| `#83` | Enlazar Visión y alcance con requerimientos.md | Diana | En revisión (PR `#127`) |
| `#84` | Registrar como Issue las correcciones pendientes de una revisión | Diana | En revisión (PR `#126`) |
| `#95` | Usar fechas relativas en el seed | Deurys | Cerrado |
| `#99` | Configurar inicio de sesión con Google en Supabase Auth | Deurys | Sin PR |

### 3.2 Issues agregados durante el sprint (7)

| Issue | Título | Responsable(s) | Estado |
| :--- | :--- | :--- | :--- |
| `#107` | Crear el registro de decisiones del proyecto | Diana | En revisión (PR `#108`) |
| `#114` | Documentar la Review y Retrospectiva del Sprint 1 | Diana | En revisión (PR `#116`) |
| `#115` | Documentar la Review y Retrospectiva del Sprint 2 | Diana | En revisión (PR `#117`) |
| `#118` | Documentar la planificación y el cierre del Sprint 3 | Diana | En curso |
| `#121` | Exponer la institución propia y dejar de exponer el id del admin | Deurys | En revisión (PR `#123`) |
| `#128` | Cambiar el identificador de la app a app.becify | Diana | En revisión (PR `#129`) |
| `#130` | Corregir el fondo del logo con eslogan y el isotipo en modo oscuro | Diana | Sin PR |

### 3.3 Trasladados al Sprint 4 durante el sprint

`#76` y `#82`, a propuesta de Deurys y con el acuerdo de Diana.

---

## 4. Riesgos y Dependencias

| Riesgo | Impacto | Respuesta |
| :--- | :---: | :--- |
| **Muchos PR abiertos al final.** El 20 de diciembre hay 13 PR abiertos: 9 de Diana y 4 de Deurys. | Alto | Revisar primero los que bloquean a otros: `#108` (antes de `#109` y `#113`) y `#123` (antes de `#124` y `#125`). |
| **Issues de construcción en un sprint de bases** (`#39` y `#41`). | Medio | Decidir su destino en el cierre, según DEC-02. |
| **Consulta legal sin realizar** (`#42`). Sus respuestas afectan el registro de menores. | Alto | Preparar el documento y enviarlo al abogado. No construir el flujo del tutor sin las respuestas prioritarias. |
| **Poco tiempo por carga académica y situaciones personales.** | Alto | Pasar al Sprint 4 lo que no se complete, ajustado a las horas reales. |

---

## 5. Criterios de Cierre del Sprint 3

Al `2026-12-21`:
- Cada Issue del Milestone figura como terminado, en revisión o trasladado, con su destino.
- Ningún Issue se cierra con trabajo pendiente sin otro Issue que lo continúe.
- Los cambios fusionados en `develop` fueron revisados por la otra persona.
- La review y la retrospectiva están en `docs/sprint-3/02-review-y-retrospectiva.md`.
