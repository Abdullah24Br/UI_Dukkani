import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Trial expired bottom sheet (`90.38 _ واجهات بحاجة للتصنيف/انتهت الفترة التجريبية.png`).
class TrialExpiredSheet extends StatelessWidget {
  const TrialExpiredSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showDukkaniBottomSheet<void>(
      context: context,
      builder: (_) => const TrialExpiredSheet(),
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
              color: colors.primarySoft,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Icon(
              Icons.lock_outline_rounded,
              color: colors.textPrimary,
              size: 28,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'انتهت الفترة التجريبية',
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 22,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'يمكن قراءة البيانات والتقارير والتصدير والنسخ الاحتياطي.\nفعّل الترخيص لإجراء العمليات الجديدة.',
            style: textTheme.bodyMedium?.copyWith(height: 1.5),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          DukkaniPrimaryButton(
            label: 'تفعيل دكاني',
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(height: AppSpacing.sm),
          DukkaniPrimaryButton(
            label: 'متابعة القراءة',
            backgroundColor: colors.surface,
            foregroundColor: colors.textPrimary,
            borderColor: colors.border,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
