import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum DiscountMode { fixed, percent }

/// Invoice review screen (`90.47` مراجعة الفاتورة + `90.48` خصم الفاتورة).
class InvoiceReviewScreen extends StatefulWidget {
  const InvoiceReviewScreen({super.key});

  @override
  State<InvoiceReviewScreen> createState() => _InvoiceReviewScreenState();
}

class _InvoiceReviewScreenState extends State<InvoiceReviewScreen> {
  int _discount = 0;

  Future<void> _openDiscountSheet() async {
    final result = await showDukkaniBottomSheet<int>(
      context: context,
      builder: (_) => const _DiscountSheet(),
    );
    if (result != null) {
      setState(() => _discount = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final netDue = (112 - _discount).clamp(0, 112);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.xs,
              ),
              child: Row(
                children: [
                  DukkaniIconCircleButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      'مراجعة الفاتورة',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 42),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: AppSpacing.pagePadding,
                children: [
                  const SizedBox(height: AppSpacing.sm),
                  _ReviewLineTile(
                    name: 'حليب كامل الدسم',
                    detail: '2 × 35 ل.س',
                    total: '70 ل.س',
                  ),
                  const SizedBox(height: AppSpacing.xs + 2),
                  _ReviewLineTile(
                    name: 'سكر أبيض 1 كغ',
                    detail: '1 × 42 ل.س',
                    total: '42 ل.س',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  DukkaniPrimaryButton(
                    label: 'إضافة منتجات أخرى',
                    backgroundColor: colors.surface,
                    foregroundColor: colors.textPrimary,
                    borderColor: colors.border,
                    height: 48,
                    onPressed: () => context.pop(),
                  ),
                  const SizedBox(height: AppSpacing.xs + 2),
                  DukkaniPrimaryButton(
                    label: 'إضافة خصم',
                    backgroundColor: colors.surface,
                    foregroundColor: colors.textPrimary,
                    borderColor: colors.border,
                    height: 48,
                    onPressed: _openDiscountSheet,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _SummaryPill(label: 'المجموع قبل الخصم', value: '112 ل.س'),
                  const SizedBox(height: AppSpacing.xs + 2),
                  _SummaryPill(label: 'الخصم', value: '$_discount ل.س'),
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
                        Text(
                          'صافي المستحق',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onPrimary.withValues(alpha: 0.8),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$netDue ل.س',
                          style: textTheme.headlineLarge?.copyWith(
                            color: colors.onPrimary,
                            fontSize: 28,
                          ),
                        ),
                        Text(
                          '3 قطع · منتجان',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onPrimary.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: 'متابعة للدفع',
                onPressed: () => context.push(AppRoutes.checkout),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewLineTile extends StatelessWidget {
  const _ReviewLineTile({
    required this.name,
    required this.detail,
    required this.total,
  });

  final String name;
  final String detail;
  final String total;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Container(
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
              Text(name, style: textTheme.titleMedium),
              Text(detail, style: textTheme.bodySmall),
            ],
          ),
          Text(
            total,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _SummaryPill extends StatelessWidget {
  const _SummaryPill({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Container(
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
          Text(label, style: textTheme.bodyLarge),
          Text(
            value,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _DiscountSheet extends StatefulWidget {
  const _DiscountSheet();

  @override
  State<_DiscountSheet> createState() => _DiscountSheetState();
}

class _DiscountSheetState extends State<_DiscountSheet> {
  DiscountMode _mode = DiscountMode.fixed;
  final TextEditingController _controller = TextEditingController(text: '12');

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final parsed = int.tryParse(_controller.text.trim()) ?? 0;

    return DukkaniBottomSheetScaffold(
      title: 'خصم الفاتورة',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('نوع الخصم', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          DukkaniSegmentedControl<DiscountMode>(
            selectedValue: _mode,
            onChanged: (m) => setState(() => _mode = m),
            segments: const [
              DukkaniSegment(value: DiscountMode.fixed, label: 'مبلغ ثابت'),
              DukkaniSegment(value: DiscountMode.percent, label: 'نسبة مئوية'),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text('قيمة الخصم', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            onChanged: (_) => setState(() {}),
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
                Text(
                  'الإجمالي بعد الخصم',
                  style: textTheme.bodySmall?.copyWith(color: colors.onPrimary),
                ),
                Text(
                  '${(112 - parsed).clamp(0, 112)} ل.س',
                  style: textTheme.headlineLarge?.copyWith(
                    color: colors.onPrimary,
                    fontSize: 24,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          DukkaniPrimaryButton(
            label: 'تطبيق الخصم',
            onPressed: () => Navigator.of(context).pop(parsed),
          ),
        ],
      ),
    );
  }
}
