# ADR-0004: Gestionar el estado de la app con Riverpod

- **Estado:** Propuesto
- **Fecha:** 2026-12-06
- **Responsable:** Diana Estephan Ferreras Feliz
- **Aprobaciones:** Diana ☑ · Deurys ☐
- **Issue / PR:** #68

## Contexto
El "estado" son los datos que cambian mientras se usa la app (cargando, lista de becas, error, becas guardadas). Varias pantallas necesitan los mismos datos, y hoy la app solo usa `setState`, que sirve para estado local de un widget pero no para compartir datos entre pantallas.

## Opciones consideradas
1. **`setState`:** incluido en Flutter / solo sirve para estado local; compartir datos se vuelve frágil.
2. **Provider:** simple de aprender / depende del `BuildContext` y escala peor.
3. **Riverpod:** detecta errores al compilar, no depende del `context`, fácil de probar / curva de aprendizaje.
4. **Bloc/Cubit:** muy ordenado y predecible / más código repetitivo por cada funcionalidad.

## Decisión
Riverpod como única forma de gestionar el estado compartido. `setState` se permite solo para estado puramente visual dentro de un widget (por ejemplo, mostrar u ocultar una contraseña).

## Consecuencias
- **Positivas:** una sola forma de manejar el estado en toda la app; los ViewModels (ADR-0005) se escriben como proveedores de Riverpod y se pueden probar sin abrir pantallas.
- **Negativas o riesgos:** curva de aprendizaje; hay que agregar la dependencia y verificar su publicador y licencia antes de añadirla.
- **Qué cambia:** el cambio de tema claro/oscuro, que hoy vive en `main.dart` con `setState`, pasa a un proveedor.
