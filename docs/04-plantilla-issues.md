# Plantilla de Issues

| Metadato | Detalle |
| :--- | :--- |
| **Código de Documento** | `DOC-04-PLANTILLA-ISSUES` |
| **Versión** | `1.0` |
| **Aplica a** | Todo Issue nuevo, creado a mano o con ayuda de un asistente de IA |

Esta es la plantilla obligatoria para crear Issues. No se carga sola en GitHub: antes de crear un Issue, copia la estructura del tipo que corresponda (secciones 4 a 6) y completa todas sus secciones.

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

## 4. Plantilla: Feature (historia de usuario)

```markdown
## Antecedentes
(Continúa #Issue, cerrado con el PR #N / No aplica)

## Historia de usuario
**Como** [estudiante / institución / administrador],
**quiero** [acción o funcionalidad],
**para** [beneficio o valor esperado].

## Qué hay que hacer
1. ...
2. ...

## Fuera de alcance
- Lo que esta historia NO hará (y en qué fase o Issue irá).

## Criterios de aceptación
- [ ] Criterio verificable 1
- [ ] Caso límite: ...
- [ ] Probado en dispositivo móvil o emulador

## Issues afectados
| Issue | Cómo lo afecta |
| :--- | :--- |
| #N | Qué cambia en ese Issue (una línea). Si está cerrado: Issue nuevo #M |

(o "Ninguno")

## Impacto técnico y de seguridad (Definition of Ready)
- **Requerimientos y reglas de negocio:** (ej. RF-13, RN-14 / No aplica)
- **Impacto en base de datos / RLS:** (No requiere cambios / Requiere ... → coordinar con Deurys)
- **Diseño:** (enlace o Issue de Figma / No aplica)
- **Dependencias:** (depende de #, bloquea a # / Ninguna)
- **Fase:** (MVP / 1.x / 2)
```

## 5. Plantilla: Task (tarea)

```markdown
## Antecedentes
(Continúa #Issue, cerrado con el PR #N / No aplica)

## Objetivo
Qué se debe lograr y por qué es necesario.

## Qué hay que hacer
1. ...
2. ...

## Entregables
- Archivo o resultado esperado y su ubicación (ej. `docs/sprint-1/02-benchmark.md`).

## Fuera de alcance
- Lo que esta tarea NO hará.

## Criterios de aceptación
- [ ] Criterio verificable 1
- [ ] Criterio verificable 2

## Issues afectados
| Issue | Cómo lo afecta |
| :--- | :--- |
| #N | Qué cambia en ese Issue (una línea). Si está cerrado: Issue nuevo #M |

(o "Ninguno")

## Impacto técnico y de seguridad (Definition of Ready)
- **Requerimientos y reglas de negocio:** (IDs / No aplica)
- **Impacto en base de datos / RLS:** (No requiere cambios / Requiere ... → coordinar con Deurys)
- **Dependencias:** (depende de #, bloquea a # / Ninguna)
- **Fase:** (MVP / 1.x / 2)
```

## 6. Plantilla: Bug

```markdown
## Antecedentes
(Continúa #Issue, cerrado con el PR #N / No aplica)

## Descripción del error
Qué falló.

## Pasos para reproducir
1. Ir a...
2. Hacer...
3. Observar...

## Resultado esperado vs. resultado actual
- **Esperado:** ...
- **Actual:** ...

## Severidad
(Crítica: bloquea el uso o expone datos / Alta: una función principal no sirve / Media: hay forma de evitarlo / Baja: visual o menor)

## ¿Afecta la seguridad o los datos personales?
(No / Sí → avisar a Deurys / No lo sé)

## Entorno
- **Dispositivo / SO:** (ej. Android 14, iOS 18, Web)
- **Rama o versión:** (ej. `develop`, `v0.1.0-sprint-0`)

## Qué hay que arreglar
Causa probable y qué cambiar, si se conoce. Si no: "Por investigar".

## Issues afectados
| Issue | Cómo lo afecta |
| :--- | :--- |
| #N | Qué cambia en ese Issue (una línea). Si está cerrado: Issue nuevo #M |

(o "Ninguno")

## Criterios de aceptación
- [ ] El error ya no ocurre siguiendo los pasos para reproducir
- [ ] Se agregó una prueba que lo detecta (o "No aplica" con el motivo)
- [ ] Probado en dispositivo móvil o emulador
```

---

## 7. Checklist antes de crear el Issue

- [ ] El tipo es el correcto y el título empieza con un verbo en infinitivo.
- [ ] Todas las secciones de la plantilla están completas o dicen "No aplica".
- [ ] Type, Assignees, Labels, Milestone y Projects están asignados en el panel lateral.
- [ ] Si continúa un trabajo cerrado, la sección "Antecedentes" cita el Issue y el PR anteriores.
- [ ] "Issues afectados" lista cada Issue con `#N` y cómo lo afecta, o dice "Ninguno".
- [ ] No hay datos personales, claves ni tokens.
