import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_status_badge.dart';

/// Purchase invoice details (`05.13`, `05.14`).
class PurchaseDetailsScreen extends StatelessWidget {
  const PurchaseDetailsScreen({required this.invoiceId, super.key});

  final String invoiceId;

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
                    'فاتورة شراء',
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('#207 · 11/12/2026', style: textTheme.bodySmall),
                      const DukkaniStatusBadge(
                        label: 'جزئي',
                        tone: DukkaniBadgeTone.warning,
                      ),
                    ],
                  ),
                  Text(
                    '1,750 ل.س',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 28,
                    ),
                  ),
                  Text('توريد مشروبات', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'المنتجات',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _BoxLine('عصير برتقال · 20 × 50', '1,000 ل.س'),
            _BoxLine('عصير تفاح · 15 × 50', '750 ل.س'),
            const SizedBox(height: AppSpacing.md),
            Text(
              'الملخص المالي',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _BoxLine('المدفوع', '750 ل.س'),
            _BoxLine('المستحق المتبقي', '1,000 ل.س'),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'مرتجع شراء',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              height: 48,
              onPressed: () => context.push(AppRoutes.newReturnPath),
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'تسديد المستحق',
              onPressed: () => context.push(AppRoutes.payablesPath),
            ),
          ],
        ),
      ),
    );
  }
}

class _BoxLine extends StatelessWidget {
  const _BoxLine(this.left, this.right);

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
