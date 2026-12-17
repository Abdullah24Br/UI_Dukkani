import 'package:material_ui/material_ui.dart';

/// Standard spacing, border radii, component dimensions, and shadows.
abstract final class AppSpacing {
  // Spacing Scale
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;

  // Standard Edge Insets
  static const EdgeInsets pagePadding = EdgeInsets.symmetric(horizontal: md);
  static const EdgeInsets cardPadding = EdgeInsets.all(md);
  static const EdgeInsets compactCardPadding = EdgeInsets.symmetric(
    horizontal: md,
    vertical: sm,
  );
  static const EdgeInsets sheetPadding = EdgeInsets.fromLTRB(md, sm, md, xl);

  // Border Radii
  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radiusSheet = 28;
  static const double radiusPill = 999;

  // Component Dimensions
  static const double buttonHeight = 54;
  static const double compactButtonHeight = 44;
  static const double searchBarHeight = 50;
  static const double iconTileSize = 44;
  static const double headerIconSize = 42;
  static const double floatingNavHeight = 68;
  static const double sheetHandleWidth = 40;
  static const double sheetHandleHeight = 4;

  // Shadows
  static List<BoxShadow> floatingNavShadows(Color shadowColor) => [
        BoxShadow(
          color: shadowColor,
          blurRadius: 20,
          offset: const Offset(0, 6),
        ),
      ];
}
