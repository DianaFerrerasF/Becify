import 'package:material_ui/material_ui.dart';

/// Logotipo horizontal adaptativo de Becify según la Guía de Identidad v1.3.
///
/// - Si [width] es menor a `200 px`, usa la variante **sin eslogan**.
/// - Si [width] es `200 px` o mayor, usa la variante **con eslogan**.
class BecifyLogo extends StatelessWidget {
  const BecifyLogo({
    super.key,
    required this.width,
    this.semanticLabel = 'Logotipo oficial de Becify',
  });

  /// Ancho lógico en pantalla; determina automáticamente si se incluye eslogan.
  final double width;
  final String semanticLabel;

  static const double sloganMinWidth = 200.0;

  /// Devuelve la ruta del asset correspondiente según [width] y [isDark].
  static String resolveAsset({required double width, required bool isDark}) {
    final withSlogan = width >= sloganMinWidth;
    if (withSlogan) {
      return isDark
          ? 'assets/branding/becify_logo_dark.png'
          : 'assets/branding/becify_logo_horizontal.png';
    }
    return isDark
        ? 'assets/branding/becify_logo_sin_eslogan_dark.png'
        : 'assets/branding/becify_logo_sin_eslogan.png';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final assetPath = resolveAsset(width: width, isDark: isDark);

    return Image.asset(
      assetPath,
      width: width,
      fit: BoxFit.contain,
      semanticLabel: semanticLabel,
    );
  }
}
