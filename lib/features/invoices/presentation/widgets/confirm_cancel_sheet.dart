import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Destructive operation cancellation confirmation sheet (`90.33/تأكيد إلغاء العملية.png`).
class ConfirmCancelSheet extends StatelessWidget {
  const ConfirmCancelSheet({super.key});

  static Future<bool?> show(BuildContext context) {
    return showDukkaniBottomSheet<bool>(
      context: context,
      builder: (_) => const ConfirmCancelSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      showHeader: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppSpacing.xs),
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: colors.dangerBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Icon(
              Icons.warning_amber_rounded,
              color: colors.dangerStrong,
              size: 28,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'تأكيد إلغاء العملية',
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 22,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'يعكس أثر العملية بعد التحقق من شروط الإلغاء والعمليات المرتبطة.',
            style: textTheme.bodyMedium?.copyWith(height: 1.5),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          DukkaniPrimaryButton(
            label: 'تأكيد الإلغاء',
            backgroundColor: colors.dangerBg,
            foregroundColor: colors.dangerStrong,
            onPressed: () => Navigator.of(context).pop(true),
          ),
          const SizedBox(height: AppSpacing.sm),
          DukkaniPrimaryButton(
            label: 'العودة',
            backgroundColor: colors.surface,
            foregroundColor: colors.textPrimary,
            borderColor: colors.border,
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    );
  }
}
