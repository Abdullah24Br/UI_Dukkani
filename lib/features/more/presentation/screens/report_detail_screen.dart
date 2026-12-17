import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

/// Detailed report view & export sheet (`08.02`–`08.15`).
class ReportDetailScreen extends StatelessWidget {
  const ReportDetailScreen({required this.reportId, super.key});

  final String reportId;

  static _ReportPreset _presetFor(String id) {
    return switch (id) {
      'profit' => const _ReportPreset(
          title: 'الأرباح والخسائر',
          metricLabel: 'صافي الربح التقديري',
          metricValue: '1,450 ل.س',
          subtitle: 'يُظهر قبل تكلفة البضاعة',
          rows: [
            ('صافي المبيعات', '8,500'),
            ('تكلفة البضاعة المباعة', '5,000'),
            ('مجمل الربح', '3,500'),
            ('مصروفات التشغيل', '1,700'),
            ('خسائر التالف', '200'),
            ('إعفاءات الديون', '150'),
          ],
        ),
      'purchases' => const _ReportPreset(
          title: 'تقرير المشتريات',
          metricLabel: 'صافي المشتريات',
          metricValue: '10,500 ل.س',
          subtitle: '7 فواتير شراء',
          rows: [
            ('إجمالي المشتريات', '11,000'),
            ('مرتجعات الشراء', '500'),
            ('المدفوع', '5,800'),
            ('المستحق', '4,700'),
          ],
        ),
      'inventory' => const _ReportPreset(
          title: 'تقرير المخزون',
          metricLabel: 'قيمة المخزون التقديرية',
          metricValue: '125,000 ل.س',
          subtitle: 'حسب آخر تكلفة شراء',
          rows: [
            ('الأصناف المسجلة', '460'),
            ('أصناف منخفضة المخزون', '7'),
            ('أصناف نافدة', '5'),
            ('خسائر التالف', '200 ل.س'),
          ],
        ),
      'debts' => const _ReportPreset(
          title: 'تقرير الديون',
          metricLabel: 'إجمالي الدين المستحق',
          metricValue: '12,450 ل.س',
          subtitle: '14 مدينًا',
          rows: [
            ('الديون الافتتاحية', '9,000'),
            ('الديون الجديدة', '5,000'),
            ('التسديدات', '1,400'),
            ('الإعفاءات', '150'),
          ],
        ),
      'expenses' => const _ReportPreset(
          title: 'تقرير المصروفات',
          metricLabel: 'مصروفات المحل',
          metricValue: '2,850 ل.س',
          subtitle: 'مصروفات تشغيلية',
          rows: [
            ('إيجار', '1,500'),
            ('كهرباء وأمبيرات', '800'),
            ('نقل', '350'),
            ('تنظيف', '200'),
          ],
        ),
      'returns' => const _ReportPreset(
          title: 'تقرير المرتجعات',
          metricLabel: 'قيمة المرتجعات',
          metricValue: '1,980 ل.س',
          subtitle: '7 عمليات',
          rows: [
            ('مرتجعات البيع', '900'),
            ('مرتجعات الشراء', '800'),
            ('مرتجعات مستقلة', '160'),
            ('قيمة المنتجات المستبدلة', '120'),
          ],
        ),
      'liquidity' => const _ReportPreset(
          title: 'تقرير السيولة',
          metricLabel: 'إجمالي الأرصدة بالمعادل',
          metricValue: '17,400 ل.س',
          subtitle: 'سعر التقييم: 152.50 ل.س',
          rows: [
            ('نقد الليرة', '10,000 ل.س'),
            ('نقد الدولار', '\$40'),
            ('شام كاش', '1,300 ل.س'),
            ('الإيداعات', '1,000'),
            ('السحوبات', '200'),
          ],
        ),
      _ => const _ReportPreset(
          title: 'تقرير المبيعات',
          metricLabel: 'صافي المبيعات',
          metricValue: '8,500 ل.س',
          subtitle: '18 فاتورة بيع',
          rows: [
            ('إجمالي المبيعات', '9,000'),
            ('الخصومات', '200'),
            ('مرتجعات البيع', '300'),
            ('متوسط قيمة الفاتورة', '472.22'),
          ],
        ),
    };
  }

  void _showExportSheet(BuildContext context, String reportTitle) {
    int format = 0;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => DukkaniBottomSheetScaffold(
          title: 'تصدير التقرير',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(reportTitle, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: AppSpacing.sm),
              DukkaniSegmentedControl<int>(
                selectedValue: format,
                onChanged: (v) => setModalState(() => format = v),
                segments: const [
                  DukkaniSegment(value: 0, label: 'PDF'),
                  DukkaniSegment(value: 1, label: 'Excel'),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              DukkaniPrimaryButton(
                label: 'إنشاء الملف',
                onPressed: () => Navigator.of(ctx).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final preset = _presetFor(reportId);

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
                    preset.title,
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
                  Text(preset.metricLabel, style: textTheme.bodySmall),
                  Text(
                    preset.metricValue,
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 28,
                    ),
                  ),
                  Text(preset.subtitle, style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'تفاصيل التقرير',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            ...preset.rows.map(
              (r) => Padding(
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
                      Text(r.$1, style: textTheme.titleSmall),
                      Text(
                        r.$2,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'تصدير التقرير',
              onPressed: () => _showExportSheet(context, preset.title),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportPreset {
  const _ReportPreset({
    required this.title,
    required this.metricLabel,
    required this.metricValue,
    required this.subtitle,
    required this.rows,
  });

  final String title;
  final String metricLabel;
  final String metricValue;
  final String subtitle;
  final List<(String, String)> rows;
}
