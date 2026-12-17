import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';

/// Stocktaking & workdays hub screen (`09.29`–`09.48`).
class StocktakingScreen extends StatelessWidget {
  const StocktakingScreen({super.key});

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
                    'الجرد',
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
                  Text('يوم العمل الحالي', style: textTheme.bodySmall),
                  Text(
                    '11 ديسمبر',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 28,
                    ),
                  ),
                  Text('مفتوح · 08:00 — 22:00', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'بدء جرد',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _StockRow('جرد الصندوق', 'مطابقة الأرصدة المالية'),
            _StockRow('جرد المنتجات', 'مطابقة الكميات الفعلية'),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'الجلسات والسجلات',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _StockRow('جلسة جرد معلّقة', 'المشروبات · 12 من 30 منتج'),
            _StockRow('سجل الجرد المالي', 'الجلسات والتسويات السابقة'),
            _StockRow('سجل جرد المنتجات', 'الجلسات والفروق'),
            _StockRow('أيام العمل', 'سجل الأيام والإغلاق'),
          ],
        ),
      ),
    );
  }
}

class _StockRow extends StatelessWidget {
  const _StockRow(this.title, this.subtitle);

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleSmall),
                Text(subtitle, style: textTheme.bodySmall),
              ],
            ),
            Icon(Icons.chevron_left_rounded, color: colors.textSecondary),
          ],
        ),
      ),
    );
  }
}
