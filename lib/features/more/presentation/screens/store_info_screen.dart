import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Store details, receipt customization & edit screen (`09.04`, `09.05`, `09.06`).
class StoreInfoScreen extends StatelessWidget {
  const StoreInfoScreen({super.key});

  void _showEditStoreSheet(BuildContext context) {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'تعديل بيانات المحل',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('اسم المحل *', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: 'سوبر ماركت الحي')),
            const SizedBox(height: AppSpacing.sm),
            Text('اسم المالك', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: 'رائد الجلاب')),
            const SizedBox(height: AppSpacing.sm),
            Text('رقم الهاتف', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: '09XX XXX XXX')),
            const SizedBox(height: AppSpacing.sm),
            Text('العنوان', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: 'حمص')),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'حفظ التعديلات',
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      ),
    );
  }

  void _showCustomizeReceiptSheet(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'تخصيص الفاتورة',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SwitchRow('إظهار اسم المالك', true),
            _SwitchRow('إظهار رقم الهاتف', true),
            _SwitchRow('إظهار العنوان', false),
            const SizedBox(height: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(color: colors.border, width: 0.75),
              ),
              child: Column(
                children: [
                  Text('سوبر ماركت الحي', style: textTheme.titleMedium),
                  Text('فاتورة بيع · #1042', style: textTheme.bodySmall),
                  const Divider(),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [Text('حليب × 2'), Text('70 ل.س')],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'الإجمالي: 70 ل.س',
                    style: textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text('شكرًا لزيارتكم', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'حفظ الإعدادات',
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
                    'بيانات المحل',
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
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('بيانات المحل', style: textTheme.bodySmall),
                        Text(
                          'سوبر ماركت الحي',
                          style: textTheme.headlineSmall?.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text('محل دكاني', style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(Icons.storefront_outlined,
                        color: colors.textPrimary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _InfoCard('اسم المالك', 'رائد الجلاب'),
            _InfoCard('رقم الهاتف', '09XX XXX XXX'),
            _InfoCard('العنوان', 'حمص'),
            _InfoCard('عملة الحساب', 'ليرة سورية'),
            const SizedBox(height: AppSpacing.md),
            Text(
              'الفواتير',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            Material(
              color: colors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                side: BorderSide(color: colors.border, width: 0.75),
              ),
              child: InkWell(
                onTap: () => _showCustomizeReceiptSheet(context),
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('تخصيص الفاتورة', style: textTheme.titleSmall),
                          Text('بيانات الطباعة والعبارة الختامية',
                              style: textTheme.bodySmall),
                        ],
                      ),
                      Icon(Icons.chevron_left_rounded,
                          color: colors.textSecondary),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'تعديل البيانات',
              onPressed: () => _showEditStoreSheet(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard(this.label, this.value);

  final String label;
  final String value;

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
            Text(label, style: textTheme.bodySmall),
            Text(
              value,
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow(this.label, this.initial);

  final String label;
  final bool initial;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyLarge),
          Switch(value: initial, onChanged: (_) {}),
        ],
      ),
    );
  }
}
