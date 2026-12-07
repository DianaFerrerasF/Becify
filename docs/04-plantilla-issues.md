# Plantilla de Issues

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-04-PLANTILLA-ISSUES` |
| **Versión** | `1.1` |
| **Aplica a** | Todo Issue nuevo, creado a mano o con ayuda de un asistente de IA |

Este documento tiene las reglas obligatorias para crear Issues. La estructura de cada tipo está en las plantillas de `.github/ISSUE_TEMPLATE/` (sección 4): úsala y completa todas sus secciones.

---

## 1. Campos del panel lateral (obligatorios siempre)

Ningún Issue se crea sin estos cinco campos:

| Campo | Qué poner |
| :--- | :--- |
| **Type** | `Feature`, `Task` o `Bug` (ver la sección 2). |
| **Assignees** | La persona responsable, según su rol (ver `03-equipo-scrum-y-github.md`). |
| **Labels** | Al menos una de área: `frontend`, `database`, `security` o `docs`. Los bugs llevan además `bug`. |
| **Milestone** | Siempre, para la trazabilidad. El sprint en el que se hará (`Sprint N`); si todavía no está planificado, `Backlog`. |
| **Projects** | El tablero del proyecto, en la columna que corresponda (`Backlog` o `Sprint`). |

## 2. Qué tipo usar

| Tipo | Cuándo |
| :--- | :--- |
| **Feature** | Funcionalidad que ve y usa el estudiante o la institución. |
| **Task** | Trabajo técnico, de configuración, de investigación o de documentación. |
| **Bug** | Algo que ya existe y no funciona como debería. |

El título describe el resultado con un verbo en infinitivo, sin prefijo (el tipo ya lo indica el campo Type). Ejemplo: `Realizar benchmark de plataformas de becas`.

## 3. Reglas para todos los tipos

- **Todas las secciones se completan.** Si una no aplica, se escribe "No aplica" o "Ninguna"; nunca se borra.
- **Los criterios de aceptación son verificables:** alguien que no hizo el trabajo puede comprobarlos. Incluyen los casos límite (datos faltantes, errores, sin conexión).
- **Un Issue, un resultado.** Si hay dos entregables independientes, son dos Issues.
- **Trazabilidad:** se citan los IDs de `docs/requerimientos.md` (RF, RN, RNF) que el Issue cumple.
- **Issues afectados:** si el Issue cambia una decisión, un requerimiento, el esquema o el trabajo de otro Issue, la sección "Issues afectados" lista cada uno con `#N` (para que GitHub lo enlace) y explica en una línea cómo lo afecta. Solo se listan consecuencias de decisiones o cambios **aprobados**. Antes de cerrar el Issue se deja un comentario en cada Issue afectado abierto; su responsable decide cómo actualizarlo. Si el Issue afectado ya está cerrado, no se reabre: se crea un Issue nuevo que haga el ajuste y cite el Issue afectado en "Antecedentes".
- **Issues cerrados no se reabren para trabajo nuevo.** Si un Issue ya se cerró con su PR y después hay que agregar o corregir algo de ese trabajo, se crea un Issue nuevo que cita el Issue y el PR anteriores en la sección "Antecedentes", al inicio del Issue.
- **Coordinación:** si afecta la base de datos, el backend o los datos personales, se indica en "Impacto" para coordinar con Deurys. Si afecta pantallas o la experiencia de uso, para coordinar con Diana.
- **Seguridad:** no se pegan claves, tokens, correos privados ni capturas con datos personales reales.

---

## 4. Plantillas por tipo

La estructura de cada tipo está en un solo lugar: `.github/ISSUE_TEMPLATE/`. GitHub la carga al crear un Issue desde la web (una vez que llega a `main`). Si el Issue se crea a mano o con un asistente de IA, se copia la plantilla desde estos archivos:

| Tipo | Plantilla |
| :--- | :--- |
| Feature | [`1-feature.md`](../.github/ISSUE_TEMPLATE/1-feature.md) |
| Task | [`2-task.md`](../.github/ISSUE_TEMPLATE/2-task.md) |
| Bug | [`3-bug.md`](../.github/ISSUE_TEMPLATE/3-bug.md) |

Las plantillas fijan **Type** (y `bug` en Labels para los bugs). **Assignees, Labels de área, Milestone y Projects** se asignan siempre a mano (sección 1).

---

## 5. Checklist antes de crear el Issue

- [ ] El tipo es el correcto y el título empieza con un verbo en infinitivo.
- [ ] Todas las secciones de la plantilla están completas o dicen "No aplica".
- [ ] Type, Assignees, Labels, Milestone y Projects están asignados en el panel lateral.
- [ ] Si continúa un trabajo cerrado, la sección "Antecedentes" cita el Issue y el PR anteriores.
- [ ] "Issues afectados" lista cada Issue con `#N` y cómo lo afecta, o dice "Ninguno".
- [ ] No hay datos personales, claves ni tokens.
