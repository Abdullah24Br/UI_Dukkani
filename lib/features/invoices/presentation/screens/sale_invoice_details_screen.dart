import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_status_badge.dart';
import '../widgets/confirm_cancel_sheet.dart';

/// Sale invoice details screen (`03.14` / `03.15` PDF preview & operation menu).
class SaleInvoiceDetailsScreen extends StatelessWidget {
  const SaleInvoiceDetailsScreen({required this.invoiceId, super.key});

  final String invoiceId;

  void _showOperationMenu(BuildContext context) {
    final colors = context.dukkaniColors;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (sheetCtx) => DukkaniBottomSheetScaffold(
        title: 'خيارات العملية',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DukkaniPrimaryButton(
              label: 'تعديل الفاتورة',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () => Navigator.of(sheetCtx).pop(),
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'مشاركة PDF',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () {
                Navigator.of(sheetCtx).pop();
                _showPdfPreview(context);
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'إلغاء الفاتورة',
              backgroundColor: colors.dangerBg,
              foregroundColor: colors.dangerStrong,
              onPressed: () {
                Navigator.of(sheetCtx).pop();
                ConfirmCancelSheet.show(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showPdfPreview(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (sheetCtx) => DukkaniBottomSheetScaffold(
        title: 'معاينة الفاتورة PDF',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('محل النمر', style: textTheme.bodySmall),
                  Text(
                    'فاتورة #1042',
                    style: textTheme.headlineSmall?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text('11/12/2026', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            const _DetailRow(label: 'حليب كامل الدسم (6 × 35)', value: '210 ل.س'),
            const _DetailRow(label: 'أرز 1 كغ (3 × 80)', value: '240 ل.س'),
            const _DetailRow(label: 'الإجمالي', value: '450 ل.س', bold: true),
            const _DetailRow(label: 'المدفوع', value: '450 ل.س'),
            const _DetailRow(label: 'الدين', value: '0 ل.س'),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'مشاركة PDF',
              onPressed: () => Navigator.of(sheetCtx).pop(),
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
                    'فاتورة بيع',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                DukkaniIconCircleButton(
                  icon: Icons.more_horiz_rounded,
                  onTap: () => _showOperationMenu(context),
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
                      Text(
                        '#1042 · 11/12/2026',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onPrimary.withValues(alpha: 0.8),
                        ),
                      ),
                      const DukkaniStatusBadge(
                        label: 'مدفوع',
                        tone: DukkaniBadgeTone.success,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '450 ل.س',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 28,
                    ),
                  ),
                  Text(
                    'بيع مباشر',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onPrimary.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'المنتجات',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            const _DetailRow(
              label: 'حليب كامل الدسم',
              subtitle: '6 قطع × 35',
              value: '210 ل.س',
            ),
            const _DetailRow(
              label: 'أرز 1 كغ',
              subtitle: '3 قطع × 80',
              value: '240 ل.س',
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'الملخص المالي',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(color: colors.border, width: 0.75),
              ),
              child: Column(
                children: [
                  const _SummaryLine('المجموع قبل الخصم', '450 ل.س'),
                  const _SummaryLine('الخصم', '0 ل.س'),
                  const _SummaryLine('المقبوض الأصلي', '450 ل.س'),
                  const _SummaryLine('الدين', '0 ل.س'),
                  const _SummaryLine('مرتجع مرتبط', '250 ل.س'),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'مرتجع جديد',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              height: 48,
              onPressed: () => context.push(AppRoutes.newReturnPath),
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'مشاركة PDF',
              onPressed: () => _showPdfPreview(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.subtitle,
    this.bold = false,
  });

  final String label;
  final String value;
  final String? subtitle;
  final bool bold;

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
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
                  ),
                ),
                if (subtitle != null) Text(subtitle!, style: textTheme.bodySmall),
              ],
            ),
            Text(
              value,
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryLine extends StatelessWidget {
  const _SummaryLine(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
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
