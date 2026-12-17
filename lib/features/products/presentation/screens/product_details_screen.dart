import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_barcode_icon.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Product details screen (`04.13` تفاصيل المنتج + `04.16` خيارات المنتج).
class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({required this.productId, super.key});

  final String productId;

  void _showOptions(BuildContext context) {
    final colors = context.dukkaniColors;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (sheetCtx) => DukkaniBottomSheetScaffold(
        title: 'خيارات المنتج',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DukkaniPrimaryButton(
              label: 'تعديل بيانات المنتج',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () {
                Navigator.of(sheetCtx).pop();
                context.push(AppRoutes.editProductPath(productId));
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'تعديل سعر البيع',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () {
                Navigator.of(sheetCtx).pop();
                context.push(AppRoutes.editProductPricePath(productId));
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'تسجيل تالف',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () {
                Navigator.of(sheetCtx).pop();
                context.push(AppRoutes.recordDamagedPath(productId));
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'تسوية المخزون',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () {
                Navigator.of(sheetCtx).pop();
                context.push(AppRoutes.adjustStockPath(productId));
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'أرشفة أو حذف المنتج',
              backgroundColor: colors.dangerBg,
              foregroundColor: colors.dangerStrong,
              onPressed: () {
                Navigator.of(sheetCtx).pop();
                context.push(AppRoutes.productArchivePath);
              },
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
                    'تفاصيل المنتج',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                DukkaniIconCircleButton(
                  icon: Icons.more_horiz_rounded,
                  onTap: () => _showOptions(context),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(color: colors.border, width: 0.75),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      color: colors.textPrimary,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'حليب كامل الدسم',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text('الألبان · 1 لتر', style: textTheme.bodySmall),
                        Text(
                          '6291041500213',
                          textDirection: TextDirection.ltr,
                          style: textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الكمية المتوفرة',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onPrimary.withValues(alpha: 0.8),
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '24',
                              style: textTheme.headlineLarge?.copyWith(
                                color: colors.onPrimary,
                                fontSize: 28,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'قطعة',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.onPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        Text(
                          'الحد الأدنى: 5 قطع',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onPrimary.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      color: colors.textPrimary,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Row(
              children: [
                Expanded(
                  child: _MetricTile(label: 'سعر البيع', value: '35 ل.س'),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child:
                      _MetricTile(label: 'آخر تكلفة شراء', value: '28 ل.س'),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Row(
              children: [
                Expanded(
                  child: DukkaniPrimaryButton(
                    label: 'تزويد المخزون',
                    icon: Icons.add_rounded,
                    height: 46,
                    onPressed: () =>
                        context.push(AppRoutes.restockProductPath(productId)),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: DukkaniPrimaryButton(
                    label: 'تعديل المنتج',
                    icon: Icons.edit_outlined,
                    backgroundColor: colors.surface,
                    foregroundColor: colors.textPrimary,
                    borderColor: colors.border,
                    height: 46,
                    onPressed: () =>
                        context.push(AppRoutes.editProductPath(productId)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'بيانات المنتج',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            Container(
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(color: colors.border, width: 0.75),
              ),
              child: Column(
                children: [
                  _SpecRow(label: 'وحدة القياس', value: 'قطعة'),
                  Divider(color: colors.border, height: 1),
                  _SpecRow(label: 'الربح التقديري', value: '7 ل.س'),
                  Divider(color: colors.border, height: 1),
                  _SpecRow(label: 'الباركود', value: '6291041500213'),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Material(
              color: colors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                side: BorderSide(color: colors.border, width: 0.75),
              ),
              child: InkWell(
                onTap: () =>
                    context.push(AppRoutes.productHistoryPath(productId)),
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm + 2,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.history_rounded,
                            size: 19,
                            color: colors.textPrimary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            'سجل الحركات والأسعار',
                            style: textTheme.titleSmall,
                          ),
                        ],
                      ),
                      Icon(
                        Icons.chevron_left_rounded,
                        color: colors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Material(
              color: colors.surfaceSubtle,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              child: InkWell(
                onTap: () => context.push(AppRoutes.barcodeScanner),
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: SizedBox(
                  height: 50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      DukkaniBarcodeIcon(size: 19, color: colors.textPrimary),
                      const SizedBox(width: AppSpacing.xs),
                      Text('مسح منتج آخر', style: textTheme.titleSmall),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: colors.border, width: 0.75),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(
            value,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 2,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: textTheme.bodySmall),
          Text(
            value,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
