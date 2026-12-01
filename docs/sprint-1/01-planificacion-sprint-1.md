# Sprint 1 — Planificación del Sprint

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas  

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S1-01-PLANNING` |
| **Sprint** | Sprint 1 (Requerimientos, Diseño Base, Infraestructura Segura y Autenticación) |
| **Duración** | 1 semana — del **30 de noviembre** al **7 de diciembre de 2026** |
| **Milestone GitHub** | `Sprint 1` (vence `2026-12-07`) |
| **Participantes** | **Diana Estephan Ferreras Feliz** (Scrum Master / Frontend & UI)<br>**Deurys Mercedes Batista** (Security, Base de Datos & Backend) |

---

## 1. Objetivo del Sprint (*Sprint Goal*)

> **Cerrar el levantamiento de requerimientos, el Product Backlog priorizado y los wireframes clave en Figma; dejar lista la base técnica segura (Supabase con RLS, proyecto Flutter base y páginas legales provisionales); e iniciar la implementación de registro e inicio de sesión con roles.**

---

## 2. Capacidad Real del Equipo

Considerando la carga académica universitaria de ambos integrantes, la disponibilidad real estimada para el Sprint 1 es:

| Integrante | Días de semana (Lun–Vie) | Fin de semana (Sáb–Dom) | Observaciones |
| :--- | :---: | :---: | :--- |
| **Diana Estephan Ferreras Feliz** | 2 – 4 h / día *(variable según estudios)* | 3 – 5 h / día | Prioriza cierre de requerimientos, Figma, proyecto Flutter base y documentación Scrum. |
| **Deurys Mercedes Batista** | 2 – 4 h / día *(variable según estudios)* | 3 – 5 h / día | Prioriza configuración de Supabase, Auth, políticas RLS y revisión de seguridad de PRs. |

> **Criterio de planificación:** debido a las variaciones por clases y entregas académicas, las tareas se priorizan en bloques independientes y pequeños para evitar bloqueos cruzados entre ambos integrantes.

---

## 3. Compromisos del Sprint Backlog

### 3.1 Elementos ya cerrados o en fase final de integración

| Issue | Título | Responsable(s) | Estado al inicio del Sprint 1 |
| :--- | :--- | :--- | :--- |
| `#18` | Diseñar el modelo de datos | `DEURYS0989` | Cerrado |
| `#22` | Crear plantillas de Issue y Pull Request | `DianaFerrerasF` | Cerrado (PR `#40` fusionado a `develop`) |
| `#26` | Verificar disponibilidad del nombre Becify | `DEURYS0989`, `DianaFerrerasF` | Cerrado |
| `#34` | Configurar certificado SSL/TLS para el dominio `becify.app` | `DEURYS0989` | Cerrado |
| `#43` | Publicar páginas provisionales de Privacidad y Términos | `DianaFerrerasF` | En revisión (PR `#44` aprobado, pendiente de merge) |

### 3.2 Compromisos activos del Sprint 1 (ordenados por prioridad)

| Prioridad | Issue | Título | Tipo | Responsable(s) | Dependencias |
| :---: | :--- | :--- | :---: | :--- | :--- |
| 1 | `#36` | Documentar Review y Retrospectiva del Sprint 0 y Planificación del Sprint 1 | `Task` | `DianaFerrerasF`, `DEURYS0989` | Ninguna |
| 2 | `#14` | Recolectar respuestas de la encuesta | `Task` | `DianaFerrerasF` | Encuesta activa (`#13`) |
| 3 | `#15` | Levantamiento de requerimientos | `Task` | `DianaFerrerasF` | `#14` |
| 4 | `#17` | Elaborar Product Backlog priorizado | `Task` | `DianaFerrerasF` | `#15` |
| 5 | `#24` | Revisar plataformas de becas existentes (benchmark) | `Task` | `DianaFerrerasF` | Ninguna |
| 6 | `#20` | Diseñar pantallas clave en Figma | `Task` | `DianaFerrerasF` | `#15`, `#17`, `#12` |
| 7 | `#37` | Configurar proyecto Supabase, políticas RLS y Supabase Auth | `Task` | `DEURYS0989` | `#18` (completado) |
| 8 | `#38` | Inicializar proyecto Flutter, variables `.env` y sistema de temas Becify | `Task` | `DianaFerrerasF` | `#12` (completado) |
| 9 | `#39` | Implementar registro e inicio de sesión con roles y validación de edad/tutor | `Feature` | `DianaFerrerasF`, `DEURYS0989` | `#20`, `#37`, `#38`, `#43` |

---

## 4. Riesgos, Dependencias y Estrategia de Mitigación

| Riesgo | Impacto | Mitigación acordada |
| :--- | :---: | :--- |
| **Iniciar pantallas de `#39` antes de cerrar `#15` y `#20`** (riesgo de retrabajo si la encuesta ajusta reglas provisionales). | Alto | Ejecutar primero la infraestructura que no depende de la encuesta (`#37` Supabase/RLS y `#38` Flutter base) y comenzar la UI de `#39` únicamente con `#15` y `#20` validados. |
| **Alcance del flujo backend del tutor legal (`RN-38`)** (envío de correo con enlace de un solo uso, expiración de 7 días, estado pendiente). | Medio | Acotado explícitamente al **Sprint 2** en el Issue `#41`; en el Sprint 1 (`#39`) solo se cubren los campos base y el registro inicial. |
| **Versión definitiva de páginas legales y consulta con abogado.** | Medio | Aislado al **Sprint 2** en el Issue `#42`. Durante desarrollo y pruebas se utilizan las páginas `v0.1 (provisional)` del Issue `#43` y la app no se abre a usuarios reales hasta contar con la versión definitiva. |
| **Variaciones de tiempo por carga universitaria.** | Medio | Mantener PRs pequeños y atómicos, Daily escrito breve y priorización estricta: si la capacidad se reduce, `#39` puede completarse parcialmente sin comprometer `#15`, `#17`, `#20`, `#37` ni `#38`. |

---

## 5. Criterios de Cierre del Sprint 1 (*Definition of Done*)

Para considerar el **Sprint 1** cerrado al `2026-12-07`:
- Todos los cambios completados integrados en `develop` mediante Pull Request revisado por el otro integrante.
- Cero secretos, archivos `.env`, llaves de API o datos personales en el repositorio.
- Revisión de seguridad y políticas RLS validadas por el líder de seguridad (`DEURYS0989`) en las tareas de backend (`#37`, `#39`).
- PR de cierre `develop` → `main` aprobado y etiquetado con el tag de release del Sprint 1 (`v0.2.0-sprint-1`).
