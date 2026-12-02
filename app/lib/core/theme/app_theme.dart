import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_semantics.dart';
import 'app_typography.dart';

/// Temas oficiales de Becify (Light Mode y Dark Mode Carbón neutro, Guía v1.2).
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.burgundy,
      onPrimary: Colors.white,
      secondary: AppColors.crimson,
      onSecondary: Colors.white,
      error: AppColors.urgentAlert,
      onError: Colors.white,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightTextPrimary,
      surfaceContainerHighest: AppColors.lightElevated,
      onSurfaceVariant: AppColors.lightTextSecondary,
      outline: AppColors.lightBorder,
    );

    final textTheme = AppTypography.buildTextTheme(
      primaryTextColor: AppColors.lightTextPrimary,
      secondaryTextColor: AppColors.lightTextSecondary,
    );

    return _buildBaseTheme(
      colorScheme: colorScheme,
      scaffoldBackground: AppColors.lightBackground,
      cardBackground: AppColors.lightSurface,
      elevatedBackground: AppColors.lightElevated,
      borderColor: AppColors.lightBorder,
      textTheme: textTheme,
      semantics: AppSemantics.light,
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme(
      brightness: Brightness.dark,
      // En Dark Mode, Borgoña (#7A0F1F) se usa únicamente como relleno de botones/chips
      // con texto blanco (#FFFFFF), nunca como texto suelto sobre superficies oscuras.
      primary: AppColors.burgundy,
      onPrimary: Colors.white,
      secondary: AppColors.crimson,
      onSecondary: Colors.white,
      error: AppColors.urgentAlert,
      onError: Colors.white,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkTextPrimary,
      surfaceContainerHighest: AppColors.darkElevated,
      onSurfaceVariant: AppColors.darkTextSecondary,
      outline: AppColors.darkBorder,
    );

    final textTheme = AppTypography.buildTextTheme(
      primaryTextColor: AppColors.darkTextPrimary,
      secondaryTextColor: AppColors.darkTextSecondary,
    );

    return _buildBaseTheme(
      colorScheme: colorScheme,
      scaffoldBackground: AppColors.darkBackground,
      cardBackground: AppColors.darkSurface,
      elevatedBackground: AppColors.darkElevated,
      borderColor: AppColors.darkBorder,
      textTheme: textTheme,
      semantics: AppSemantics.dark,
    );
  }

  static ThemeData _buildBaseTheme({
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required Color cardBackground,
    required Color elevatedBackground,
    required Color borderColor,
    required TextTheme textTheme,
    required AppSemantics semantics,
  }) {
    final isDark = colorScheme.brightness == Brightness.dark;

    return ThemeData(
      useMaterial3: true,
      brightness: colorScheme.brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: textTheme,
      dividerColor: borderColor,
      extensions: <ThemeExtension<dynamic>>[semantics],
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBackground,
        foregroundColor: colorScheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: cardBackground,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.burgundy,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          elevation: 0,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: isDark ? AppColors.warmWhite : AppColors.burgundy,
          minimumSize: const Size(double.infinity, 48),
          side: BorderSide(color: borderColor),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: elevatedBackground,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.crimson, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.urgentAlert),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: elevatedBackground,
        selectedColor: AppColors.burgundy,
        labelStyle: textTheme.labelMedium,
        side: BorderSide(color: borderColor),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
    );
  }
}
