import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'src/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Usa solo las fuentes empaquetadas en assets/google_fonts/:
  // evita descargas en tiempo de ejecución (privacidad y uso sin conexión).
  GoogleFonts.config.allowRuntimeFetching = false;
  runApp(const BecifyApp());
}

/// Aplicación raíz de Becify con soporte de Light Mode y Dark Mode (Carbón neutro).
class BecifyApp extends StatefulWidget {
  const BecifyApp({super.key, this.initialThemeMode = ThemeMode.light});

  final ThemeMode initialThemeMode;

  @override
  State<BecifyApp> createState() => _BecifyAppState();
}

class _BecifyAppState extends State<BecifyApp> {
  late ThemeMode _themeMode = widget.initialThemeMode;

  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Becify',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      initialRoute: AppRoutes.bootstrap,
      routes: AppRoutes.buildRoutes(
        themeMode: _themeMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
