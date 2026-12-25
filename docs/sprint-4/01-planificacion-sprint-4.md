# Sprint 4 — Planificación del Sprint

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S4-01-PLANNING` |
| **Sprint** | Sprint 4 (Cierre de análisis y configuraciones) |
| **Duración** | 2 semanas — del **22 de diciembre de 2026** al **4 de enero de 2027** |
| **Milestone GitHub** | `Sprint 4` (cierra el `2027-01-04`) |
| **Participantes** | **Diana Estephan Ferreras Feliz** (Scrum Master / Frontend & UI)<br>**Deurys Mercedes Batista** (Security, Base de Datos & Backend) |

---

## 1. Objetivo del Sprint (*Sprint Goal*)

**Cerrar la etapa de análisis y configuraciones**, para empezar a construir el MVP en el Sprint 5 (DEC-02).

**Regla del sprint:** solo entran Issues que no sean de construcción. Si durante el sprint surge un Issue nuevo que no sea de construcción, se trabaja en este sprint. Los de construcción pasan al Sprint 5.

**Alcance:** entran todos los Issues pendientes de análisis y configuración, aunque superen la capacidad. Los que no se terminen se planifican para el Sprint 5.

---

## 2. Capacidad del Equipo

| Integrante | Horas por semana | Horas en el sprint | Observaciones |
| :--- | :---: | :---: | :--- |
| **Diana Estephan Ferreras Feliz** | 8 a 12 h | 16 a 24 h | Vacaciones: horario flexible, sin asegurar más horas. |
| **Deurys Mercedes Batista** | Unas 8 h | Unas 16 h | **Pendiente de confirmar por Deurys.** Disponible los días de semana desde las 7:00 p. m. |
| **Total del equipo** | | **32 a 40 h** | |

> Los días festivos (24, 25 y 31 de diciembre, y 1 de enero) pueden reducir esta capacidad.

---

## 3. Sprint Backlog

El Sprint 3 cerró sin PR fusionados. Todos sus Issues abiertos, salvo los de construcción, pasan a este sprint.

### 3.1 Trasladados del Sprint 3, solo revisión y fusión

| Issue | Título | Responsable(s) | PR |
| :--- | :--- | :--- | :--- |
| `#15` | Levantar y documentar los requerimientos del MVP | Diana | `#109` |
| `#17` | Elaborar Product Backlog priorizado | Diana | `#113` |
| `#52` | Configurar correo oficial contacto@becify.app | Diana | `#120` |
| `#83` | Enlazar Visión y alcance con requerimientos.md | Diana | `#127` |
| `#84` | Registrar como Issue las correcciones pendientes de una revisión | Diana | `#126` |
| `#107` | Crear el registro de decisiones del proyecto | Diana | `#108` |
| `#114` | Documentar la Review y Retrospectiva del Sprint 1 | Diana | `#116` |
| `#115` | Documentar la Review y Retrospectiva del Sprint 2 | Diana | `#117` |
| `#128` | Cambiar el identificador de la app a app.becify | Diana | `#129` |
| `#73` | Documentar el contrato de datos | Deurys | `#124` (con cambios pedidos) |
| `#74` | Versionar las migraciones de base de datos | Deurys | `#119` (con cambios pedidos) |
| `#75` | Elaborar el inventario de datos personales | Deurys | `#125` (con cambios pedidos) |
| `#121` | Exponer la institución propia y dejar de exponer el id del admin | Deurys | `#123` (con cambios pedidos) |

### 3.2 Trasladados del Sprint 3, con trabajo pendiente

| Issue | Título | Responsable(s) |
| :--- | :--- | :--- |
| `#67` | Documentar la arquitectura de la app móvil | Diana |
| `#70` | Actualizar README y hoja de ruta de sprints | Diana |
| `#130` | Corregir el fondo del logo con eslogan y el isotipo en modo oscuro | Diana |
| `#99` | Configurar inicio de sesión con Google en Supabase Auth | Deurys |
| `#71` | Elaborar el plan de pruebas | Diana y Deurys |
| `#42` | Realizar la consulta legal | Diana y Deurys |

### 3.3 Asignados al Sprint 4 antes de planificar

| Issue | Título | Responsable(s) |
| :--- | :--- | :--- |
| `#72` | Crear checklist de lanzamiento | Diana y Deurys |
| `#76` | Crear checklist de seguridad y política de reporte de vulnerabilidades | Deurys |
| `#77` | Documentar copias de seguridad y restauración | Deurys |
| `#82` | Ajustar niveles y fechas de la oportunidad en el esquema | Deurys (se considera configuración) |

### 3.4 No entran: construcción

`#39` y `#41` pasan al Sprint 5.

### 3.5 Traídos del Backlog

| Issue | Título | Responsable |
| :--- | :--- | :--- |
| `#20` | Definir las pantallas prioritarias del MVP | Diana |
| `#110` | Contactar entre 3 y 5 instituciones | Diana |
| `#111` | Evaluar los costos de publicar en iOS y Google Play | Diana |
| `#112` | Redactar el ADR de publicación asistida | Diana |
| `#86` | Enlazar 02-stack-y-seguridad.md con requerimientos.md | Deurys |
| `#88` | Actualizar el modelo de amenazas | Deurys |
| `#89` | Planificar los cambios del esquema que faltan | Deurys |
| `#91` | Actualizar las reglas de negocio RN-14, RN-19, RN-29 y RN-31 | Deurys |
| `#122` | Alinear la Política de Privacidad con el esquema de datos | Deurys |
| Nuevo | Redactar las historias de usuario HU-01 a HU-04 como Issues | Diana |

### 3.6 Creados durante el sprint

| Issue | Título | Responsable |
| :--- | :--- | :--- |
| `#131` | Documentar la planificación y el cierre del Sprint 4 | Diana |
| `#134` | Exigir tutor validado para reportar y un correo de tutor distinto del propio | Deurys (se considera configuración del servidor) |
| `#135` | Validar en el servidor los enlaces oficiales (DEC-22) | Deurys (se considera configuración del servidor) |

---

## 4. Riesgos y Dependencias

| Riesgo | Impacto | Respuesta |
| :--- | :---: | :--- |
| **El sprint supera la capacidad.** Deurys tiene 16 Issues, entre corregir y por hacer, para unas 16 horas. | Alto | Revisar el avance el domingo 27 de diciembre. Lo que no quepa se planifica para el Sprint 5. Deurys confirma su carga. |
| **La consulta legal depende del abogado** (`#42`). | Medio | Documento enviado el 21 de diciembre. Si no hay respuesta al cierre, pasa al Sprint 5. |
| **Fiestas de fin de año.** | Medio | Avisar el mismo día si cambia la disponibilidad. |
| **Revisiones cruzadas.** Cada PR lo revisa la otra persona. | Medio | Revisar primero los PR que bloquean a otros: `#108` y `#123`. |

---

## 5. Revisión de mitad de sprint

**Domingo 27 de diciembre de 2026.** El equipo revisa el avance de la primera semana y decide qué Issues pasan al Sprint 5.

---

## 6. Criterios de Cierre del Sprint 4

Al `2027-01-04`:
- La etapa de análisis y configuraciones queda cerrada, o lo que falte tiene su Issue en el Sprint 5.
- Ningún Issue de construcción se trabajó en este sprint.
- Ningún Issue se cierra con trabajo pendiente sin otro Issue que lo continúe.
- La review y la retrospectiva están en `docs/sprint-4/02-review-y-retrospectiva.md`.
