import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Purchase payables screen (`05.09` المستحقات + `05.10` تسديد المستحق).
class PayablesScreen extends StatelessWidget {
  const PayablesScreen({super.key});

  void _showPayDueSheet(BuildContext context, String title, String amount) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (sheetCtx) => DukkaniBottomSheetScaffold(
        title: 'تسديد المستحق',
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
                  Text(title, style: textTheme.bodySmall),
                  Text(
                    amount,
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 26,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text('مبلغ التسديد', style: textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(
              controller: TextEditingController(text: '400'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'تأكيد التسديد',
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
                    'المستحقات',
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
                  Text('إجمالي المبالغ المستحقة', style: textTheme.bodySmall),
                  Text(
                    '4,700 ل.س',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 28,
                    ),
                  ),
                  Text('3 فواتير شراء', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ...[
              ('توريد مشروبات', 'إجمالي الفاتورة: 1,750 · المدفوع: 750', '1,000 ل.س'),
              ('توريد منظفات', 'إجمالي الفاتورة: 3,200 · المدفوع: 0', '3,200 ل.س'),
              ('توريد حلويات', 'إجمالي الفاتورة: 1,250 · المدفوع: 750', '500 ل.س'),
            ].map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    border: Border.all(color: colors.border, width: 0.75),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.$1, style: textTheme.titleMedium),
                              Text(item.$2, style: textTheme.bodySmall),
                            ],
                          ),
                          Text(
                            item.$3,
                            style: textTheme.titleMedium?.copyWith(
                              color: colors.dangerText,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      DukkaniPrimaryButton(
                        label: 'تسديد المستحق',
                        backgroundColor: colors.surfaceSubtle,
                        foregroundColor: colors.textPrimary,
                        height: 42,
                        onPressed: () =>
                            _showPayDueSheet(context, item.$1, item.$3),
                      ),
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
