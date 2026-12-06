# ADR-0005: Patrón MVVM + Repositorio

- **Estado:** Propuesto
- **Fecha:** 2026-12-06
- **Responsable:** Diana Estephan Ferreras Feliz
- **Aprobaciones:** Diana ☑ · Deurys ☐
- **Issue / PR:** #68

## Contexto
Hace falta una regla común sobre quién hace qué dentro de cada funcionalidad, para separar presentación, lógica y datos.

> **Nota:** en este documento, "repositorio" es una **clase de datos dentro de la app**, no el repositorio de GitHub.

## Opciones consideradas
1. **MVC:** separa vista, controlador y modelo / no encaja bien con Flutter, donde los widgets ya mezclan vista y control.
2. **MVVM + Repositorio:** separación clara y fácil de probar / se siente pesado en pantallas muy simples.
3. **Clean Architecture completa (con casos de uso):** separación más estricta / demasiados archivos intermedios para un MVP de 2 personas.
4. **Bloc:** choca con Riverpod (ADR-0004).
5. **MVI / Redux:** muy predecible / mucha ceremonia y poco común en Flutter.

## Decisión
MVVM + Repositorio:
- **View:** la pantalla; solo dibuja y avisa las acciones del usuario.
- **ViewModel:** guarda el estado de la pantalla y decide qué hacer con cada acción (proveedor de Riverpod).
- **Repositorio (clase de datos):** única puerta hacia Supabase; devuelve modelos listos para usar.
- **Modelo:** la clase Dart que representa los datos (por ejemplo, `Opportunity`).

Se agrega una capa de **servicios** solo cuando una lógica la necesitan dos o más funcionalidades (por ejemplo, guardar una beca y programar su recordatorio).

## Consecuencias
- **Positivas:** cada fallo se localiza en una capa; los cambios en Supabase solo afectan al repositorio; es lo que recomienda la guía oficial de arquitectura de Flutter.
- **Negativas o riesgos:** la regla "servicios solo cuando hagan falta" requiere criterio; lógica copiada en dos ViewModels es una señal de deuda técnica.
- **Qué cambia:** cada funcionalidad tendrá al menos un repositorio en su carpeta `data/`.
