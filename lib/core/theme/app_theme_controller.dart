import 'package:material_ui/material_ui.dart';

/// Simple theme mode notifier for previewing Light and Dark modes across screens.
class AppThemeController extends ValueNotifier<ThemeMode> {
  AppThemeController() : super(ThemeMode.light);

  void toggle() {
    value = value == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }
}

/// Global instance shared between [DukkaniApp] and [MoreScreen].
final AppThemeController appThemeController = AppThemeController();
