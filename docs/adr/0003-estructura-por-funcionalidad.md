# ADR-0003: Organizar la app por funcionalidad (monolito modular)

- **Estado:** Aceptado
- **Fecha:** 2026-12-06
- **Responsable:** Diana Estephan Ferreras Feliz
- **Aprobaciones:** Diana ☑ · Deurys ☑
- **Issue / PR:** #68

## Contexto
`app/lib/src` agrupa hoy el código por capa (`data/`, `presentation/`, `helpers/`). A medida que crezcan las funcionalidades (registro, feed, publicación, guardados, notificaciones), cada carpeta mezclaría código de temas distintos, y sería más difícil encontrar y cambiar las cosas.

## Opciones consideradas
1. **Por capa (actual):** simple al inicio / escala mal y mezcla funcionalidades.
2. **Por funcionalidad, con capas dentro de cada una:** módulos independientes y fáciles de probar / requiere disciplina con las importaciones.
3. **Paquetes separados (multi-package):** máximo aislamiento / demasiada complejidad para un equipo de 2 personas.

## Decisión
Opción 2. Una sola app (monolito modular) con esta estructura de primer nivel:

| Carpeta | Propósito |
| :--- | :--- |
| `lib/core/` | Base común (configuración, tema, navegación, errores, cliente de Supabase). No conoce ninguna funcionalidad. |
| `lib/shared/` | Componentes y validaciones reutilizables entre funcionalidades. |
| `lib/features/<funcionalidad>/` | Un módulo por funcionalidad, con sus capas `data/`, `domain/` (opcional) y `presentation/`. |

El propósito de cada subcarpeta y archivo se detalla en `docs/arquitectura-app.md` (pendiente, #67).

## Consecuencias
- **Positivas:** límites claros, menos conflictos al trabajar en paralelo, pruebas por módulo, y errores más fáciles de rastrear porque cada fallo queda acotado a su funcionalidad.
- **Negativas o riesgos:** hay que mover el código actual. Se hará de forma gradual, empezando por el registro e inicio de sesión (#39).
- **Qué cambia:** `app/lib/src/` se reorganiza; las funcionalidades deben coincidir con `docs/requerimientos.md`.
