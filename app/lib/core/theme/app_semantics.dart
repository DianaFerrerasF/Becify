import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Extensión de tema para los colores semánticos de Becify.
///
/// Regla de accesibilidad (v1.2): estos estados deben combinarse siempre con
/// icono y etiqueta de texto, nunca depender únicamente del color.
@immutable
class AppSemantics extends ThemeExtension<AppSemantics> {
  const AppSemantics({
    required this.verified,
    required this.verifiedContainer,
    required this.verifiedOnContainer,
    required this.reminder,
    required this.reminderContainer,
    required this.reminderOnContainer,
    required this.urgentAlert,
    required this.urgentAlertContainer,
    required this.urgentAlertOnContainer,
    required this.applied,
    required this.appliedContainer,
    required this.appliedOnContainer,
    required this.meritGold,
  });

  final Color verified;
  final Color verifiedContainer;
  final Color verifiedOnContainer;

  final Color reminder;
  final Color reminderContainer;
  final Color reminderOnContainer;

  final Color urgentAlert;
  final Color urgentAlertContainer;
  final Color urgentAlertOnContainer;

  final Color applied;
  final Color appliedContainer;
  final Color appliedOnContainer;

  final Color meritGold;

  static const AppSemantics light = AppSemantics(
    verified: AppColors.verified,
    verifiedContainer: Color(0xFFECFDF5),
    verifiedOnContainer: Color(0xFF15803D),
    reminder: AppColors.reminder,
    reminderContainer: Color(0xFFFFFBEB),
    reminderOnContainer: Color(0xFFB45309),
    urgentAlert: AppColors.urgentAlert,
    urgentAlertContainer: Color(0xFFFEF2F2),
    urgentAlertOnContainer: Color(0xFFB91C1C),
    applied: AppColors.applied,
    appliedContainer: Color(0xFFFDF2F8),
    appliedOnContainer: Color(0xFFBE185D),
    meritGold: AppColors.gold,
  );

  static const AppSemantics dark = AppSemantics(
    verified: AppColors.verified,
    verifiedContainer: Color(0x2916A34A),
    verifiedOnContainer: Color(0xFF86EFAC),
    reminder: AppColors.reminder,
    reminderContainer: Color(0x29F59E0B),
    reminderOnContainer: Color(0xFFFDE68A),
    urgentAlert: AppColors.urgentAlert,
    urgentAlertContainer: Color(0x29DC2626),
    urgentAlertOnContainer: Color(0xFFFCA5A5),
    applied: AppColors.applied,
    appliedContainer: Color(0x29EC4899),
    appliedOnContainer: Color(0xFFF9A8D4),
    meritGold: AppColors.gold,
  );

  @override
  AppSemantics copyWith({
    Color? verified,
    Color? verifiedContainer,
    Color? verifiedOnContainer,
    Color? reminder,
    Color? reminderContainer,
    Color? reminderOnContainer,
    Color? urgentAlert,
    Color? urgentAlertContainer,
    Color? urgentAlertOnContainer,
    Color? applied,
    Color? appliedContainer,
    Color? appliedOnContainer,
    Color? meritGold,
  }) {
    return AppSemantics(
      verified: verified ?? this.verified,
      verifiedContainer: verifiedContainer ?? this.verifiedContainer,
      verifiedOnContainer: verifiedOnContainer ?? this.verifiedOnContainer,
      reminder: reminder ?? this.reminder,
      reminderContainer: reminderContainer ?? this.reminderContainer,
      reminderOnContainer: reminderOnContainer ?? this.reminderOnContainer,
      urgentAlert: urgentAlert ?? this.urgentAlert,
      urgentAlertContainer: urgentAlertContainer ?? this.urgentAlertContainer,
      urgentAlertOnContainer:
          urgentAlertOnContainer ?? this.urgentAlertOnContainer,
      applied: applied ?? this.applied,
      appliedContainer: appliedContainer ?? this.appliedContainer,
      appliedOnContainer: appliedOnContainer ?? this.appliedOnContainer,
      meritGold: meritGold ?? this.meritGold,
    );
  }

  @override
  AppSemantics lerp(covariant ThemeExtension<AppSemantics>? other, double t) {
    if (other is! AppSemantics) return this;
    return AppSemantics(
      verified: Color.lerp(verified, other.verified, t)!,
      verifiedContainer: Color.lerp(
        verifiedContainer,
        other.verifiedContainer,
        t,
      )!,
      verifiedOnContainer: Color.lerp(
        verifiedOnContainer,
        other.verifiedOnContainer,
        t,
      )!,
      reminder: Color.lerp(reminder, other.reminder, t)!,
      reminderContainer: Color.lerp(
        reminderContainer,
        other.reminderContainer,
        t,
      )!,
      reminderOnContainer: Color.lerp(
        reminderOnContainer,
        other.reminderOnContainer,
        t,
      )!,
      urgentAlert: Color.lerp(urgentAlert, other.urgentAlert, t)!,
      urgentAlertContainer: Color.lerp(
        urgentAlertContainer,
        other.urgentAlertContainer,
        t,
      )!,
      urgentAlertOnContainer: Color.lerp(
        urgentAlertOnContainer,
        other.urgentAlertOnContainer,
        t,
      )!,
      applied: Color.lerp(applied, other.applied, t)!,
      appliedContainer: Color.lerp(
        appliedContainer,
        other.appliedContainer,
        t,
      )!,
      appliedOnContainer: Color.lerp(
        appliedOnContainer,
        other.appliedOnContainer,
        t,
      )!,
      meritGold: Color.lerp(meritGold, other.meritGold, t)!,
    );
  }
}

extension AppSemanticsContext on BuildContext {
  AppSemantics get semantics =>
      Theme.of(this).extension<AppSemantics>() ?? AppSemantics.light;
}
