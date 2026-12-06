# ADR-0006: Navegación con go_router

- **Estado:** Propuesto
- **Fecha:** 2026-12-06
- **Responsable:** Diana Estephan Ferreras Feliz
- **Aprobaciones:** Diana ☑ · Deurys ☐
- **Issue / PR:** #68

## Contexto
La app usa hoy un mapa de rutas con nombre (`app/lib/src/routes.dart`, clase `AppRoutes`), que centraliza los nombres de las rutas. Sirve para ir de una pantalla a otra, pero no permite redirigir de forma central según la sesión o el rol, ni abrir una pantalla concreta desde una notificación.

## Opciones consideradas
1. **Navigator con rutas con nombre (actual):** incluido en Flutter / las redirecciones por sesión o rol terminarían repetidas en cada pantalla.
2. **go_router:** redirecciones centrales y enlaces profundos / hay que reescribir `routes.dart` y `main.dart`.

## Decisión
go_router, conservando la idea actual de centralizar los nombres de las rutas:
- `core/router/app_routes.dart`: nombres de todas las rutas (sucesor de `routes.dart`).
- `core/router/app_router.dart`: definición de rutas y redirecciones según sesión y rol.

## Consecuencias
- **Positivas:** una sola regla central decide a dónde va cada usuario; las notificaciones pueden abrir el detalle de una beca.
- **Negativas o riesgos:** reescribir la navegación actual (hoy solo existe la pantalla de arranque, así que el costo es bajo y crece si se pospone); verificar publicador y licencia del paquete antes de agregarlo.
- **Seguridad:** las redirecciones son solo experiencia de usuario. **La seguridad real la imponen las políticas RLS en Supabase**; si alguien modifica la app, igual no puede leer ni escribir lo que no le corresponde.
