# ADR-0001: Elección de Flutter Nativo frente a Progressive Web App (PWA)

- **Estado:** Aceptado
- **Fecha:** Sprint 0
- **Responsables:** Diana Estephan Ferreras Feliz y Deurys Mercedes Batista
- **Origen:** trasladado sin cambios desde `docs/02-stack-y-seguridad.md` §4 (ADR-01)

## Contexto
Se evaluó construir una PWA para evitar la compilación móvil nativa.

## Decisión
Construir una aplicación móvil compilada nativamente con **Flutter**.

## Justificación Técnica
1. En **iOS (iPhone)**, las notificaciones Web Push de una PWA solo funcionan si el usuario instala manualmente la página en su pantalla de inicio, lo cual degrada severamente la tasa de recepción de alertas de vencimiento de becas.
2. Flutter compila a código nativo ARM, ofreciendo notificaciones push de primer nivel en Android e iOS, mejor rendimiento en listas y filtros, y acceso seguro al llavero del sistema operativo para resguardar tokens de sesión.
