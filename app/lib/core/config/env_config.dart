import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Configuración segura de variables de entorno para Becify.
///
/// Lee primero desde `.env` (cuando existe en desarrollo local) y permite
/// respaldo mediante `--dart-define` sin hardcodear claves en el código fuente.
class EnvConfig {
  EnvConfig._();

  static bool _isLoaded = false;

  /// Carga `.env` de forma segura si está disponible en el entorno local.
  static Future<void> load() async {
    if (_isLoaded) return;
    try {
      await dotenv.load(fileName: '.env');
    } catch (_) {
      // En entornos sin archivo .env (por ejemplo CI o primera ejecución),
      // la app continúa usando valores vacíos o `--dart-define`.
    } finally {
      _isLoaded = true;
    }
  }

  static String get supabaseUrl => _read('SUPABASE_URL');

  static String get supabaseAnonKey => _read('SUPABASE_ANON_KEY');

  static String get appEnv =>
      _read('APP_ENV').isEmpty ? 'development' : _read('APP_ENV');

  static bool get hasSupabaseCredentials =>
      supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;

  static String _read(String key) {
    final fromDotenv = dotenv.isInitialized ? (dotenv.env[key] ?? '') : '';
    if (fromDotenv.trim().isNotEmpty) {
      return fromDotenv.trim();
    }
    return switch (key) {
      'SUPABASE_URL' => const String.fromEnvironment('SUPABASE_URL'),
      'SUPABASE_ANON_KEY' => const String.fromEnvironment('SUPABASE_ANON_KEY'),
      'APP_ENV' => const String.fromEnvironment('APP_ENV'),
      _ => '',
    };
  }
}
