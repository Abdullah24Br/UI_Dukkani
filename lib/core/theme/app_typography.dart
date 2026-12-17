import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Typography system for Dukkani using Cairo Arabic typeface and tabular figures.
abstract final class AppTypography {
  static const List<FontFeature> _tabularFigures = [
    FontFeature.tabularFigures(),
  ];

  static TextStyle _cairo({
    required double fontSize,
    required FontWeight fontWeight,
    required Color color,
    double? height,
    bool tabular = false,
  }) {
    return GoogleFonts.cairo(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      fontFeatures: tabular ? _tabularFigures : null,
    );
  }

  /// Builds the Material [TextTheme] configured for the given text colors.
  static TextTheme buildTextTheme({
    required Color primaryColor,
    required Color secondaryColor,
    required Color mutedColor,
  }) {
    final base = GoogleFonts.cairoTextTheme();
    return base.copyWith(
      // Page header titles ("الرئيسية", "الفواتير", "الديون", "المزيد")
      displaySmall: _cairo(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        color: primaryColor,
        height: 1.2,
      ),
      // Hero metrics ("24,850", "8,400", "152.50")
      headlineLarge: _cairo(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        color: primaryColor,
        height: 1.15,
        tabular: true,
      ),
      // Modal / bottom sheet titles & sub-screen app bar titles
      headlineSmall: _cairo(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: primaryColor,
        height: 1.25,
      ),
      // Section headings ("آخر الفواتير", "المديونون", "إدارة المحل")
      titleLarge: _cairo(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: primaryColor,
        height: 1.3,
      ),
      // Card titles & primary CTA labels
      titleMedium: _cairo(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: primaryColor,
        height: 1.35,
      ),
      // Secondary card titles & tabular list amounts
      titleSmall: _cairo(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: primaryColor,
        height: 1.35,
        tabular: true,
      ),
      // Standard body copy & segmented labels
      bodyLarge: _cairo(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: primaryColor,
        height: 1.4,
      ),
      // Hints, filter chip text, and secondary descriptions
      bodyMedium: _cairo(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: secondaryColor,
        height: 1.4,
      ),
      // Row subtitles ("#1042 · 10:45 ص") and helper captions
      bodySmall: _cairo(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: secondaryColor,
        height: 1.35,
        tabular: true,
      ),
      // Button labels
      labelLarge: _cairo(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: primaryColor,
        height: 1.2,
      ),
      // Status pill badges ("مدفوع", "جزئي", "دين", "آجل")
      labelSmall: _cairo(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: mutedColor,
        height: 1.2,
      ),
    );
  }
}
