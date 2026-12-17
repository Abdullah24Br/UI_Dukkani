import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Debt movement details, correction & reversal screen (`07.05`–`07.09`).
class DebtMovementDetailsScreen extends StatelessWidget {
  const DebtMovementDetailsScreen({
    required this.debtorId,
    required this.movementId,
    super.key,
  });

  final String debtorId;
  final String movementId;

  void _showCorrectionSheet(BuildContext context) {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'تصحيح التسديد',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('التسديد الصحيح', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(
              controller: TextEditingController(text: '1,200'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'اعتماد التصحيح',
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      ),
    );
  }

  void _showReverseSheet(BuildContext context) {
    final colors = context.dukkaniColors;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'عكس حركة الدين',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.warningBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Text(
                'يعكس مبلغ القبض ويعيد رصيد المدين دون تغيير الفواتير.',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: colors.warningText),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'تأكيد العكس',
              backgroundColor: colors.dangerBg,
              foregroundColor: colors.dangerStrong,
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xl,
          ),
          children: [
            Row(
              children: [
                DukkaniIconCircleButton(
                  icon: Icons.arrow_back_rounded,
                  onTap: () => context.pop(),
                ),
                Expanded(
                  child: Text(
                    'تفاصيل حركة الدين',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('تسديد نقدي', style: textTheme.bodySmall),
                  Text(
                    '1,500 ل.س',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 28,
                    ),
                  ),
                  Text('الحركة #D-0104', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _SpecTile('المدين', 'أبو سامر الحلبي'),
            _SpecTile('الرصيد السابق', '8,400'),
            _SpecTile('الرصيد بعد العملية', '6,900'),
            _SpecTile('وسيلة القبض', 'نقدًا'),
            _SpecTile('العملة', 'ليرة سورية'),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'تصحيح التسديد',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              height: 46,
              onPressed: () => _showCorrectionSheet(context),
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'عكس الحركة',
              backgroundColor: colors.dangerBg,
              foregroundColor: colors.dangerStrong,
              height: 46,
              onPressed: () => _showReverseSheet(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile(this.left, this.right);

  final String left;
  final String right;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 2,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: colors.border, width: 0.75),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(left, style: textTheme.bodySmall),
            Text(
              right,
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
