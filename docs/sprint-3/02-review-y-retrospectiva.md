# Sprint 3 — Review y Retrospectiva

**Proyecto:** **Becify** — Plataforma Móvil Centralizada de Becas y Oportunidades Académicas

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-S3-02-REV-RETRO` |
| **Sprint** | Sprint 3 (Pendientes y bases) |
| **Fecha de cierre** | 21 de diciembre de 2026 |
| **Incremento / Release** | Sin cambios en `develop` durante el sprint. Sin PR `develop` → `main` ni tag. |
| **Participantes** | **Diana Estephan Ferreras Feliz** (Scrum Master / Frontend & UI)<br>**Deurys Mercedes Batista** (Security, Base de Datos & Backend) |

---

## 1. Sprint Review (Revisión del Incremento)

### 1.1 Objetivo del Sprint 3

No hubo un objetivo al iniciar (ver `01-planificacion-sprint-3.md`). Durante el sprint, el equipo acordó usar los Sprints 3 y 4 para pendientes y bases (DEC-02), y Diana priorizó el correo oficial (`#52`) y la arquitectura de la app (`#67`).

**Resultado:** el correo oficial funciona, pero su PR no se fusionó. La arquitectura de la app no se empezó.

### 1.2 Resultado del Milestone `Sprint 3` (1/23 cerrados)

Al cierre, **ningún PR se fusionó en `develop`** durante el sprint. El único Issue cerrado es `#95`, cuyo PR (`#96`) se había fusionado el 8 de diciembre.

| Estado al cierre | Issues | Cantidad |
| :--- | :--- | :---: |
| **Cerrado** | `#95` | 1 |
| **En revisión: PR abierto sin revisar** | `#15`, `#17`, `#52`, `#83`, `#84`, `#107`, `#114`, `#115`, `#118`, `#128` | 10 |
| **En revisión: PR con cambios pedidos** | `#73`, `#74`, `#75`, `#121` | 4 |
| **Sin PR** | `#42`, `#67`, `#70`, `#71`, `#99`, `#130` | 6 |
| **Construcción, fuera de alcance (DEC-02)** | `#39`, `#41` | 2 |

### 1.3 Avances que no se reflejan en `develop`

- **Correo oficial `contacto@becify.app`** con Zoho Mail: recibe y envía, con SPF, DKIM y DMARC configurados (`#52`, PR `#120`).
- **Revisiones con pruebas:** los PR `#123`, `#124` y `#125` se probaron en una base de datos temporal antes de pedir cambios.
- **Documento para la consulta legal** (`#42`) revisado y aprobado por ambos, listo para enviar a un abogado.
- **Identificador de la app `app.becify`** (`#128`, PR `#129`), probado en un teléfono Android.
- **Reconstrucción de los Sprints 1 y 2:** reviews y retrospectivas (`#114`, `#115`) y registro de decisiones (`#107`).
- **Sprint 4 planificado** antes de empezar, con la capacidad de cada integrante (`#131`).

### 1.4 Destino de los Issues sin terminar

| Destino | Issues |
| :--- | :--- |
| **Sprint 4** | Todos los que siguen abiertos, salvo los de construcción |
| **Sprint 5** | `#39` y `#41`, de construcción |

### 1.5 Evidencia de cierre del incremento

- Ningún PR fusionado en el sprint. 13 PR abiertos al cierre: 9 de Diana y 4 de Deurys.
- No hubo PR de cierre hacia `main` ni tag. `main` sigue en `v0.1.0-sprint-0`.
- No se hizo una demostración a una persona externa al equipo.

---

## 2. Sprint Retrospective (Retrospectiva)

### 2.0 Opinión del equipo

- **Diana:** lo más conflictivo fue la falta de tiempo para revisar los PR. Además, la cantidad de Issues fue inmanejable para el contexto de cada uno.
- **Deurys:** el sprint estuvo algo cargado por la cantidad de Issues, aunque no está seguro de cuánto trabajo requiere cada uno, porque algunos son cortos.

Los puntos siguientes completan esa opinión con lo que muestra GitHub.

### 2.1 Qué funcionó bien

- **Revisiones con contenido:** los cambios pedidos en `#119`, `#123`, `#124` y `#125` señalan errores concretos, con la corrección propuesta.
- **Capacidad registrada:** por primera vez, la planificación del sprint siguiente indica las horas de cada integrante.
- **Bases fuera del código:** el correo oficial, el identificador de la app y el documento legal quedaron listos.

### 2.2 Qué debemos mejorar

1. **Nada llegó a `develop`.** Se abrieron más PR de los que el equipo pudo revisar y corregir con unas 13 horas. El trabajo terminado quedó esperando.
2. **PR que dependen de otros.** `#109` y `#113` esperan a `#108`, y `#124` y `#125` esperan a `#123`. Un retraso bloquea a varios.
3. **El Milestone superó la capacidad.** Se cargaron 23 Issues para unas 13 horas, y el sprint empezó sin planificación escrita.
4. **Las correcciones pedidas no se atendieron en el sprint.** `#119` espera desde el 19 de diciembre.
5. **No se sabe cuánto trabajo requiere cada Issue.** Sin una estimación, no se puede saber si la carga cabe en las horas disponibles.

### 2.3 Seguimiento de las acciones de la retrospectiva del Sprint 2

| Acción | Resultado al cierre del Sprint 3 |
| :--- | :--- |
| 1. Comprometer solo lo que cada uno puede sostener | Parcial: el Sprint 3 no lo hizo; el Sprint 4 registra la capacidad, pero decide incluir más de lo que cabe y revisarlo el 27 de diciembre |
| 2. Sprints de 14 días desde el Sprint 4 | Cumplida: el Milestone `Sprint 4` va del 22 de diciembre al 4 de enero |
| 3. Sprints 3 y 4 para bases, sin construcción | Cumplida en el Sprint 3: `#39` y `#41` pasan al Sprint 5 |
| 4. Seguimiento semanal escrito (DEC-51) | Pendiente: DEC-51 sigue sin aprobar en `#113` |

### 2.4 Acciones concretas de mejora

| # | Acción concreta | Responsable | Cómo se verifica |
| :---: | :--- | :--- | :--- |
| 1 | Al empezar cada sesión de trabajo, revisar primero los PR que bloquean a otros (hoy, `#108` y `#123`) y después seguir con el resto. Se pueden abrir PR nuevos. | Diana y Deurys | Al 27 de diciembre, `#108` y `#123` están fusionados. |
| 2 | Atender los cambios pedidos en un PR antes de empezar otro Issue. | Diana y Deurys | Ningún PR con cambios pedidos queda más de una semana sin respuesta. |
| 3 | Aprobar o descartar DEC-51 al inicio del Sprint 4. | Deurys | DEC-51 tiene estado *Aprobada* o *Descartada* en `docs/decisiones.md`. |
| 4 | No estimar el tamaño de cada Issue: las horas disponibles ya son una estimación. En su lugar, revisar el avance a mitad de cada sprint y mover lo que no quepa. | Diana | La revisión del 27 de diciembre está registrada en el PR del Sprint 4 (`#131`). |
