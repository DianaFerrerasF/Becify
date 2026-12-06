# Registro de Decisiones de Arquitectura (ADR)

Un ADR (*Architecture Decision Record*) documenta **una** decisión técnica importante: qué se decidió, por qué, y qué alternativas se descartaron.

## Cuándo escribir un ADR
- Al elegir o cambiar una tecnología, una librería principal o un servicio.
- Al definir una estructura o un patrón que afecta a todo el proyecto.
- Al tomar una decisión de seguridad o de datos difícil de revertir.

Las decisiones pequeñas o fáciles de cambiar (nombres, colores, textos) no necesitan ADR.

## Reglas
1. Un archivo por decisión, numerado: `NNNN-titulo-corto.md`, a partir de [`plantilla.md`](./plantilla.md).
2. Un ADR **aceptado no se edita**. Si la decisión cambia, se crea uno nuevo y el anterior pasa a "Reemplazado por ADR-NNNN".
3. Estados posibles: `Propuesto` → `Aceptado` o `Rechazado` → `Reemplazado`.
4. Un ADR queda `Aceptado` solo cuando lo aprueban ambas personas del equipo en el Pull Request.
5. El detalle que cambia con frecuencia (por ejemplo, la lista de carpetas y archivos) va en `docs/arquitectura-app.md`, no en el ADR.

## Índice
| ADR | Título | Estado | Fecha |
| :--- | :--- | :--- | :--- |
| [0001](./0001-flutter-nativo-frente-a-pwa.md) | Flutter nativo frente a PWA | Aceptado | Sprint 0 |
| [0002](./0002-supabase-postgresql-frente-a-firestore.md) | Supabase (PostgreSQL) frente a Firestore | Aceptado | Sprint 0 |
| [0003](./0003-estructura-por-funcionalidad.md) | Estructura de la app por funcionalidad (monolito modular) | Propuesto · aprobado por Diana | 2026-12-06 |
| [0004](./0004-gestion-de-estado-riverpod.md) | Gestión de estado con Riverpod | Propuesto · aprobado por Diana | 2026-12-06 |
| [0005](./0005-patron-mvvm-repositorio.md) | Patrón MVVM + Repositorio | Propuesto · aprobado por Diana | 2026-12-06 |
| [0006](./0006-navegacion-go-router.md) | Navegación con go_router | Propuesto · aprobado por Diana | 2026-12-06 |
