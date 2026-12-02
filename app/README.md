# Becify — App móvil (Flutter)

Cliente móvil de Becify para Android e iOS.

## Requisitos

- Flutter estable (canal `stable`) con Dart 3.
- Android Studio o Xcode con un emulador o dispositivo.

## Variables de entorno

La app recibe su configuración **al compilar** con `--dart-define-from-file`.
El archivo `.env` nunca se sube al repositorio ni se empaqueta dentro de la app.

1. Copia la plantilla:

   ```bash
   cp .env.example .env
   ```

2. Completa `.env` con los valores de desarrollo que te comparta el equipo
   por un canal seguro (nunca por el repositorio).
3. Ejecuta la app:

   ```bash
   flutter pub get
   flutter run --dart-define-from-file=.env
   ```

Si `.env` no se pasa al ejecutar, la pantalla inicial indica
"Sin variables de entorno".

> Todo valor compilado en la app puede extraerse del binario. Solo se usan
> valores públicos (URL y anon key de Supabase). Nunca uses la
> `service_role` key en el cliente: la protección de los datos depende de
> las políticas RLS.

## Tipografías

Inter y Manrope se incluyen en `assets/google_fonts/` y la descarga en tiempo
de ejecución está desactivada (`GoogleFonts.config.allowRuntimeFetching = false`).
Así la app no contacta servidores de terceros para cargar fuentes y funciona
sin conexión. Licencias: `OFL-Inter.txt` y `OFL-Manrope.txt`
(SIL Open Font License 1.1).

## Pruebas

```bash
flutter test
```
