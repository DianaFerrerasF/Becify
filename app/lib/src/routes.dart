import 'package:material_ui/material_ui.dart';

import 'presentation/screens/bootstrap/views/bootstrap_screen.dart';

/// Nombres de rutas centralizados para la navegación de Becify.
class AppRoutes {
  AppRoutes._();

  static const String bootstrap = '/';

  /// Construye el mapa de rutas conectado al estado de tema actual.
  static Map<String, WidgetBuilder> buildRoutes({
    required ThemeMode themeMode,
    required VoidCallback onToggleTheme,
  }) {
    return <String, WidgetBuilder>{
      bootstrap: (_) => BootstrapScreen(
        themeMode: themeMode,
        onToggleTheme: onToggleTheme,
      ),
    };
  }
}
