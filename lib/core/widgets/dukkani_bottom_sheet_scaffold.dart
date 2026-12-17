import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Standard modal bottom sheet shell with drag handle, header, and optional close button.
class DukkaniBottomSheetScaffold extends StatelessWidget {
  const DukkaniBottomSheetScaffold({
    required this.child,
    this.title,
    this.titleIcon,
    this.showHeader = true,
    super.key,
  });

  final Widget child;
  final String? title;
  final IconData? titleIcon;
  final bool showHeader;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: AppSpacing.sheetPadding,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: AppSpacing.sheetHandleWidth,
                  height: AppSpacing.sheetHandleHeight,
                  decoration: BoxDecoration(
                    color: colors.surfaceElevated,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  ),
                ),
              ),
              if (showHeader && title != null) ...[
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    if (titleIcon != null) ...[
                      Icon(titleIcon, color: colors.textPrimary, size: 22),
                      const SizedBox(width: AppSpacing.xs),
                    ],
                    Expanded(
                      child: Text(
                        title!,
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Material(
                      color: colors.surface,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        side: BorderSide(color: colors.border, width: 0.75),
                      ),
                      child: InkWell(
                        onTap: () => Navigator.of(context).pop(),
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusMd),
                        child: SizedBox(
                          width: 38,
                          height: 38,
                          child: Icon(
                            Icons.close_rounded,
                            color: colors.textPrimary,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
              ] else
                const SizedBox(height: AppSpacing.md),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

/// Helper to present a [DukkaniBottomSheetScaffold] with consistent theme styling.
Future<T?> showDukkaniBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useRootNavigator: true,
    builder: builder,
  );
}
