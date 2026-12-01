import 'package:material_ui/material_ui.dart';

import 'package:becify/core/config/env_config.dart';
import 'package:becify/core/theme/app_semantics.dart';

/// Pantalla inicial base para validar la configuración de tema y activos
/// de marca en la etapa de inicialización del proyecto (#38).
class BootstrapScreen extends StatelessWidget {
  const BootstrapScreen({
    super.key,
    required this.themeMode,
    required this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final semantics = context.semantics;
    final isDark = theme.brightness == Brightness.dark;
    final logoAsset = isDark
        ? 'assets/branding/becify_logo_dark.png'
        : 'assets/branding/becify_logo_horizontal.png';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Becify · Base técnica'),
        actions: [
          IconButton(
            key: const Key('theme-toggle-button'),
            tooltip: isDark ? 'Cambiar a modo claro' : 'Cambiar a modo oscuro',
            onPressed: onToggleTheme,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Image.asset(
                          logoAsset,
                          height: 64,
                          fit: BoxFit.contain,
                          semanticLabel: 'Logotipo oficial de Becify',
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Tu talento. Más oportunidades.',
                        style: theme.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Proyecto Flutter inicializado con la Guía de Identidad Visual v1.2 y manejo seguro de entorno.',
                        style: theme.textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _SemanticBadge(
                            icon: Icons.verified_outlined,
                            label: 'Institución verificada',
                            background: semantics.verifiedContainer,
                            foreground: semantics.verifiedOnContainer,
                          ),
                          _SemanticBadge(
                            icon: Icons.notifications_active_outlined,
                            label: 'Recordatorio · 7 días',
                            background: semantics.reminderContainer,
                            foreground: semantics.reminderOnContainer,
                          ),
                          _SemanticBadge(
                            icon: Icons.schedule_outlined,
                            label: 'Alerta · 24 horas',
                            background: semantics.urgentAlertContainer,
                            foreground: semantics.urgentAlertOnContainer,
                          ),
                          _SemanticBadge(
                            icon: Icons.bookmark_added_outlined,
                            label: 'Ya apliqué',
                            background: semantics.appliedContainer,
                            foreground: semantics.appliedOnContainer,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/branding/becify_icon_1x.png',
                        width: 40,
                        height: 40,
                        semanticLabel: 'Isotipo Becify',
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Entorno: ${EnvConfig.appEnv}',
                              style: theme.textTheme.titleMedium,
                            ),
                            Text(
                              EnvConfig.hasSupabaseCredentials
                                  ? 'Variables locales cargadas de forma segura.'
                                  : 'Sin .env local cargado (copia .env.example a .env).',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onToggleTheme,
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                label: Text(
                  isDark ? 'Probar Light Mode' : 'Probar Dark Mode (Carbón)',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SemanticBadge extends StatelessWidget {
  const _SemanticBadge({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: foreground),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: foreground,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
