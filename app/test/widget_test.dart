import 'package:becify/core/theme/app_colors.dart';
import 'package:becify/core/theme/app_semantics.dart';
import 'package:becify/core/theme/app_theme.dart';
import 'package:becify/main.dart';
import 'package:becify/src/presentation/widgets/becify_logo.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('Los temas Light y Dark respetan la paleta oficial Becify v1.2', () {
    final light = AppTheme.lightTheme;
    final dark = AppTheme.darkTheme;

    expect(light.brightness, Brightness.light);
    expect(light.scaffoldBackgroundColor, AppColors.lightBackground);
    expect(light.colorScheme.primary, AppColors.burgundy);
    expect(light.extension<AppSemantics>()?.verified, AppColors.verified);

    expect(dark.brightness, Brightness.dark);
    expect(dark.scaffoldBackgroundColor, AppColors.darkBackground);
    expect(dark.colorScheme.surface, AppColors.darkSurface);
    expect(dark.colorScheme.primary, AppColors.burgundy);
    expect(dark.extension<AppSemantics>()?.applied, AppColors.applied);
  });

  test('BecifyLogo elige variante sin eslogan por debajo de 200 px', () {
    expect(
      BecifyLogo.resolveAsset(width: 120, isDark: false),
      'assets/branding/becify_logo_sin_eslogan.png',
    );
    expect(
      BecifyLogo.resolveAsset(width: 120, isDark: true),
      'assets/branding/becify_logo_sin_eslogan_dark.png',
    );
    expect(
      BecifyLogo.resolveAsset(width: 200, isDark: false),
      'assets/branding/becify_logo_horizontal.png',
    );
    expect(
      BecifyLogo.resolveAsset(width: 220, isDark: true),
      'assets/branding/becify_logo_dark.png',
    );
  });

  testWidgets('BecifyApp renderiza la base técnica y alterna Light/Dark Mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BecifyApp());
    await tester.pumpAndSettle();

    expect(find.text('Tu talento. Más oportunidades.'), findsOneWidget);
    expect(find.text('Probar Dark Mode (Carbón)'), findsOneWidget);

    await tester.tap(find.byKey(const Key('theme-toggle-button')));
    await tester.pumpAndSettle();

    expect(find.text('Probar Light Mode'), findsOneWidget);
  });
}
