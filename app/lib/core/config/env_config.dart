/// Configuración de variables de entorno para Becify.
///
/// Los valores se inyectan en tiempo de compilación con `--dart-define`
/// o `--dart-define-from-file` (ver `app/README.md`). El archivo `.env`
/// nunca se empaqueta dentro de la app.
///
/// Importante: todo valor compilado en el cliente puede extraerse del
/// binario. Aquí solo deben ir valores públicos (URL y anon key de
/// Supabase). La protección real de los datos son las políticas RLS.
class EnvConfig {
  EnvConfig._();

  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');

  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );

  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'development',
  );

  static bool get hasSupabaseCredentials =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
}
