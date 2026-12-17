import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum ExpenseScope { store, personal }

/// Expenses screen (`09.17`, `09.18`, `09.23`, `09.26`).
class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  ExpenseScope _scope = ExpenseScope.store;

  void _showNewExpenseSheet() {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'مصروف جديد',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('اسم المصروف *',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(controller: TextEditingController(text: 'أجور النقل')),
            const SizedBox(height: AppSpacing.sm),
            Text('المبلغ *', style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 6),
            TextField(
              controller: TextEditingController(text: '350'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'حفظ المصروف',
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
    final isStore = _scope == ExpenseScope.store;

    final items = isStore
        ? const [
            ('إيجار المحل', 'إيجار · نقد', '1,500'),
            ('كهرباء', 'كهرباء وأمبيرات · نقد', '800'),
            ('أجور النقل', 'نقل · نقد', '350'),
            ('مواد تنظيف', 'تنظيف · شام كاش', '200'),
          ]
        : const [
            ('مشتريات المنزل', 'المنزل · مال شخصي', '300'),
            ('مواصلات', 'المواصلات · مال المحل', '150'),
            ('طعام', 'الطعام · مال شخصي', '200'),
          ];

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
                      'المصروفات',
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
                  DukkaniSegmentedControl<ExpenseScope>(
                    selectedValue: _scope,
                    onChanged: (v) => setState(() => _scope = v),
                    segments: const [
                      DukkaniSegment(
                          value: ExpenseScope.store, label: 'مصروفات المحل'),
                      DukkaniSegment(
                          value: ExpenseScope.personal, label: 'شخصية'),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm + 2),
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
                          isStore
                              ? 'إجمالي مصروفات المحل'
                              : 'إجمالي المصروفات الشخصية',
                          style: textTheme.bodySmall,
                        ),
                        Text(
                          isStore ? '2,850 ل.س' : '650 ل.س',
                          style: textTheme.headlineLarge?.copyWith(
                            color: colors.onPrimary,
                            fontSize: 28,
                          ),
                        ),
                        Text(
                          isStore ? '4 مصروفات' : '3 مصروفات',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const DukkaniSearchBar(hintText: 'ابحث عن مصروف'),
                  const SizedBox(height: AppSpacing.sm),
                  ...items.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                          border: Border.all(color: colors.border, width: 0.75),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(e.$1, style: textTheme.titleSmall),
                                Text(e.$2, style: textTheme.bodySmall),
                              ],
                            ),
                            Text(
                              e.$3,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: 'مصروف جديد',
                onPressed: _showNewExpenseSheet,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
