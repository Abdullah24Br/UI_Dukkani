import 'package:material_ui/material_ui.dart';

/// Raw color tokens extracted from the Dukkani UI mockups and brand assets.
abstract final class AppColors {
  // Brand & Accent
  static const Color primary = Color(0xFFFCD24F);
  static const Color primaryPressed = Color(0xFFEFC84D);
  static const Color onPrimary = Color(0xFF292C30);
  static const Color notificationDot = Color(0xFFFF0004);

  // Light Mode Surfaces & Borders
  static const Color lightBackground = Color(0xFFF7F6F2);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceSubtle = Color(0xFFEAE8E2);
  static const Color lightSurfaceElevated = Color(0xFFE8E3D8);
  static const Color lightBorder = Color(0xFFE8E3D8);

  // Light Mode Text
  static const Color lightTextPrimary = Color(0xFF292C30);
  static const Color lightTextSecondary = Color(0xFF858580);
  static const Color lightTextMuted = Color(0xFF909191);

  // Dark Mode Surfaces & Borders
  static const Color darkBackground = Color(0xFF111111);
  static const Color darkSurface = Color(0xFF1D1D1D);
  static const Color darkSurfaceSubtle = Color(0xFF262626);
  static const Color darkSurfaceElevated = Color(0xFF303030);
  static const Color darkBorder = Color(0xFF2E2E2E);

  // Dark Mode Text
  static const Color darkTextPrimary = Color(0xFFF5F5F5);
  static const Color darkTextSecondary = Color(0xFF8E8E8E);
  static const Color darkTextMuted = Color(0xFF797979);

  // Semantic Status — Light
  static const Color lightPrimarySoft = Color(0xFFFBF1CF);
  static const Color lightSuccessBg = Color(0xFFE5EFE5);
  static const Color lightSuccessText = Color(0xFF39734D);
  static const Color lightWarningBg = Color(0xFFFBF1CF);
  static const Color lightWarningText = Color(0xFF93701C);
  static const Color lightDangerBg = Color(0xFFF8E7E5);
  static const Color lightDangerText = Color(0xFFA94D49);
  static const Color lightDangerStrong = Color(0xFF9E2A2B);

  // Semantic Status — Dark
  static const Color darkPrimarySoft = Color(0xFF30281A);
  static const Color darkSuccessBg = Color(0xFF192D21);
  static const Color darkSuccessText = Color(0xFFA0DBB5);
  static const Color darkWarningBg = Color(0xFF30281A);
  static const Color darkWarningText = Color(0xFFF2D28B);
  static const Color darkDangerBg = Color(0xFF352323);
  static const Color darkDangerText = Color(0xFFF5B0AE);
  static const Color darkDangerStrong = Color(0xFFF5B0AE);
}

/// Theme-aware semantic colors for Dukkani surfaces, text, and status badges.
@immutable
class DukkaniColors extends ThemeExtension<DukkaniColors> {
  const DukkaniColors({
    required this.background,
    required this.surface,
    required this.surfaceSubtle,
    required this.surfaceElevated,
    required this.border,
    required this.primary,
    required this.primarySoft,
    required this.onPrimary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.successBg,
    required this.successText,
    required this.warningBg,
    required this.warningText,
    required this.dangerBg,
    required this.dangerText,
    required this.dangerStrong,
    required this.notificationDot,
    required this.navBarShadow,
  });

  final Color background;
  final Color surface;
  final Color surfaceSubtle;
  final Color surfaceElevated;
  final Color border;
  final Color primary;
  final Color primarySoft;
  final Color onPrimary;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color successBg;
  final Color successText;
  final Color warningBg;
  final Color warningText;
  final Color dangerBg;
  final Color dangerText;
  final Color dangerStrong;
  final Color notificationDot;
  final Color navBarShadow;

  static const DukkaniColors light = DukkaniColors(
    background: AppColors.lightBackground,
    surface: AppColors.lightSurface,
    surfaceSubtle: AppColors.lightSurfaceSubtle,
    surfaceElevated: AppColors.lightSurfaceElevated,
    border: AppColors.lightBorder,
    primary: AppColors.primary,
    primarySoft: AppColors.lightPrimarySoft,
    onPrimary: AppColors.onPrimary,
    textPrimary: AppColors.lightTextPrimary,
    textSecondary: AppColors.lightTextSecondary,
    textMuted: AppColors.lightTextMuted,
    successBg: AppColors.lightSuccessBg,
    successText: AppColors.lightSuccessText,
    warningBg: AppColors.lightWarningBg,
    warningText: AppColors.lightWarningText,
    dangerBg: AppColors.lightDangerBg,
    dangerText: AppColors.lightDangerText,
    dangerStrong: AppColors.lightDangerStrong,
    notificationDot: AppColors.notificationDot,
    navBarShadow: Color(0x14000000),
  );

  static const DukkaniColors dark = DukkaniColors(
    background: AppColors.darkBackground,
    surface: AppColors.darkSurface,
    surfaceSubtle: AppColors.darkSurfaceSubtle,
    surfaceElevated: AppColors.darkSurfaceElevated,
    border: AppColors.darkBorder,
    primary: AppColors.primary,
    primarySoft: AppColors.darkPrimarySoft,
    onPrimary: AppColors.onPrimary,
    textPrimary: AppColors.darkTextPrimary,
    textSecondary: AppColors.darkTextSecondary,
    textMuted: AppColors.darkTextMuted,
    successBg: AppColors.darkSuccessBg,
    successText: AppColors.darkSuccessText,
    warningBg: AppColors.darkWarningBg,
    warningText: AppColors.darkWarningText,
    dangerBg: AppColors.darkDangerBg,
    dangerText: AppColors.darkDangerText,
    dangerStrong: AppColors.darkDangerStrong,
    notificationDot: AppColors.notificationDot,
    navBarShadow: Color(0x59000000),
  );

  @override
  DukkaniColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceSubtle,
    Color? surfaceElevated,
    Color? border,
    Color? primary,
    Color? primarySoft,
    Color? onPrimary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? successBg,
    Color? successText,
    Color? warningBg,
    Color? warningText,
    Color? dangerBg,
    Color? dangerText,
    Color? dangerStrong,
    Color? notificationDot,
    Color? navBarShadow,
  }) {
    return DukkaniColors(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceSubtle: surfaceSubtle ?? this.surfaceSubtle,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      onPrimary: onPrimary ?? this.onPrimary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      successBg: successBg ?? this.successBg,
      successText: successText ?? this.successText,
      warningBg: warningBg ?? this.warningBg,
      warningText: warningText ?? this.warningText,
      dangerBg: dangerBg ?? this.dangerBg,
      dangerText: dangerText ?? this.dangerText,
      dangerStrong: dangerStrong ?? this.dangerStrong,
      notificationDot: notificationDot ?? this.notificationDot,
      navBarShadow: navBarShadow ?? this.navBarShadow,
    );
  }

  @override
  DukkaniColors lerp(ThemeExtension<DukkaniColors>? other, double t) {
    if (other is! DukkaniColors) return this;
    return DukkaniColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceSubtle: Color.lerp(surfaceSubtle, other.surfaceSubtle, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      successBg: Color.lerp(successBg, other.successBg, t)!,
      successText: Color.lerp(successText, other.successText, t)!,
      warningBg: Color.lerp(warningBg, other.warningBg, t)!,
      warningText: Color.lerp(warningText, other.warningText, t)!,
      dangerBg: Color.lerp(dangerBg, other.dangerBg, t)!,
      dangerText: Color.lerp(dangerText, other.dangerText, t)!,
      dangerStrong: Color.lerp(dangerStrong, other.dangerStrong, t)!,
      notificationDot: Color.lerp(notificationDot, other.notificationDot, t)!,
      navBarShadow: Color.lerp(navBarShadow, other.navBarShadow, t)!,
    );
  }
}

/// Convenience accessor for [DukkaniColors] from any [BuildContext].
extension DukkaniColorsContext on BuildContext {
  DukkaniColors get dukkaniColors =>
      Theme.of(this).extension<DukkaniColors>() ?? DukkaniColors.light;
}
