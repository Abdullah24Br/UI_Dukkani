import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Packaging units & measurement units screen (`90.90`–`90.93`).
class PackagingUnitsScreen extends StatelessWidget {
  const PackagingUnitsScreen({super.key});

  void _showAddUnitSheet(BuildContext context) {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'إضافة وحدة تعبئة',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('اسم الوحدة', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: 'كرتونة')),
            const SizedBox(height: AppSpacing.sm),
            Text('عدد الوحدات الأساسية',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(
              controller: TextEditingController(text: '24'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text('سعر بيع الوحدة',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(
              controller: TextEditingController(text: '760'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'حفظ الوحدة',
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
                      'وحدات التعبئة',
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
                  _UnitCard('الوحدة الأساسية', 'قطعة'),
                  _UnitCard('قطعة · معامل التحويل: 1', '35 ل.س'),
                  _UnitCard('باكيت · 6 قطع', '200 ل.س'),
                  _UnitCard('كرتونة · 24 قطعة', '760 ل.س'),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Text(
                      'تحفظ معاملات التحويل المستخدمة في الفواتير السابقة.',
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: 'إضافة وحدة',
                onPressed: () => _showAddUnitSheet(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UnitCard extends StatelessWidget {
  const _UnitCard(this.left, this.right);

  final String left;
  final String right;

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
