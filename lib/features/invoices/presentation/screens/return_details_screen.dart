import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_status_badge.dart';
import '../widgets/confirm_cancel_sheet.dart';

/// Return operation details screen (`06.25`, `06.27`).
class ReturnDetailsScreen extends StatelessWidget {
  const ReturnDetailsScreen({required this.returnId, super.key});

  final String returnId;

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
                    'تفاصيل المرتجع',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                DukkaniIconCircleButton(
                  icon: Icons.more_horiz_rounded,
                  onTap: () => ConfirmCancelSheet.show(context),
                ),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('#87 · 11/12/2026', style: textTheme.bodySmall),
                      const DukkaniStatusBadge(
                        label: 'معتمد',
                        tone: DukkaniBadgeTone.success,
                      ),
                    ],
                  ),
                  Text(
                    '250 ل.س',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 28,
                    ),
                  ),
                  Text('مرتجع بيع · فاتورة #1042', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'المنتجات',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _LineCard('حليب كامل الدسم · 2 قطعة', '70 ل.س'),
            _LineCard('أرز 1 كغ · 3 قطع', '180 ل.س'),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'التسوية',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _LineCard('قيمة المرتجع', '250 ل.س'),
            _LineCard('وسيلة الرد', 'نقدًا — ليرة'),
            _LineCard('حالة المخزون', 'أُعيدت 5 قطع'),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'عرض الفاتورة الأصلية',
              onPressed: () => context.push(AppRoutes.saleDetailsPath('1042')),
            ),
          ],
        ),
      ),
    );
  }
}

class _LineCard extends StatelessWidget {
  const _LineCard(this.left, this.right);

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
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: colors.border, width: 0.75),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(left, style: textTheme.titleSmall),
            Text(
              right,
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}
