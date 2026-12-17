import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum ExpiryFilter { soon, expired }

/// Product batches & expiry alerts screen (`90.94` دفعات المنتج & `90.95` صلاحية المنتجات & `90.96` إضافة دفعة).
class BatchesExpiryScreen extends StatefulWidget {
  const BatchesExpiryScreen({super.key});

  @override
  State<BatchesExpiryScreen> createState() => _BatchesExpiryScreenState();
}

class _BatchesExpiryScreenState extends State<BatchesExpiryScreen> {
  ExpiryFilter _filter = ExpiryFilter.soon;

  void _showAddBatchSheet() {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'إضافة دفعة',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('مرجع الدفعة', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: 'B-016')),
            const SizedBox(height: AppSpacing.sm),
            Text('الكمية', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(
              controller: TextEditingController(text: '12'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('تاريخ الصلاحية',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: '15/01/2027')),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'حفظ الدفعة',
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
                      'صلاحية المنتجات',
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
                  const SizedBox(height: AppSpacing.xs),
                  Text('الحالة', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  DukkaniSegmentedControl<ExpiryFilter>(
                    selectedValue: _filter,
                    onChanged: (v) => setState(() => _filter = v),
                    segments: const [
                      DukkaniSegment(
                        value: ExpiryFilter.soon,
                        label: 'قرب الانتهاء',
                      ),
                      DukkaniSegment(
                        value: ExpiryFilter.expired,
                        label: 'منتهية',
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const DukkaniSearchBar(hintText: 'ابحث عن منتج'),
                  const SizedBox(height: AppSpacing.sm),
                  _BatchCard('حليب كامل الدسم · دفعة B-014', 'ينتهي 20 ديسمبر', '8'),
                  _BatchCard('لبن زبادي · دفعة B-015', 'ينتهي 14 ديسمبر', '5'),
                  _BatchCard('عصير برتقال · دفعة B-012', 'ينتهي 25 ديسمبر', '12'),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Text(
                      'تُخصم الدفعات الأقرب انتهاءً أولًا، وتأتي الدفعات بلا تاريخ أخيرًا.',
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: 'إضافة دفعة',
                onPressed: _showAddBatchSheet,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BatchCard extends StatelessWidget {
  const _BatchCard(this.title, this.subtitle, this.qty);

  final String title;
  final String subtitle;
  final String qty;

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
            Text(
              qty,
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}
