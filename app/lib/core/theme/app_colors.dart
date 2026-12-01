import 'package:material_ui/material_ui.dart';

/// Paleta oficial de Becify basada en la Guía de Identidad Visual v1.2.
///
/// La paleta de marca permanece constante en ambos temas; las superficies
/// se adaptan entre Light Mode y Dark Mode (Carbón neutro).
class AppColors {
  AppColors._();

  // ---------------------------------------------------------------------------
  // Colores oficiales de marca (constantes en Light y Dark)
  // ---------------------------------------------------------------------------
  static const Color burgundy = Color(0xFF7A0F1F);
  static const Color burgundyHover = Color(0xFF5E0B18);
  static const Color crimson = Color(0xFFE63946);
  static const Color gold = Color(0xFFD4A23A);
  static const Color warmWhite = Color(0xFFFFFCFA);

  // ---------------------------------------------------------------------------
  // Light Mode (Diseño base aprobado)
  // ---------------------------------------------------------------------------
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFF9FAFB);
  static const Color lightElevated = Color(0xFFF3F4F6);
  static const Color lightTextPrimary = Color(0xFF0B0B0F);
  static const Color lightTextSecondary = Color(0xFF4B5563);
  static const Color lightBorder = Color(0xFFE5E7EB);

  // ---------------------------------------------------------------------------
  // Dark Mode — Carbón neutro (3 niveles tonales sin negro puro)
  // ---------------------------------------------------------------------------
  static const Color darkBackground = Color(0xFF18191D);
  static const Color darkSurface = Color(0xFF25272D);
  static const Color darkElevated = Color(0xFF30333A);
  static const Color darkBorder = Color(0xFF3B3E46);
  static const Color darkTextPrimary = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFFC4C6CC);

  // ---------------------------------------------------------------------------
  // Colores semánticos oficiales
  // ---------------------------------------------------------------------------
  static const Color verified = Color(0xFF16A34A);
  static const Color reminder = Color(0xFFF59E0B);
  static const Color urgentAlert = Color(0xFFDC2626);
  static const Color applied = Color(0xFFEC4899);
}
