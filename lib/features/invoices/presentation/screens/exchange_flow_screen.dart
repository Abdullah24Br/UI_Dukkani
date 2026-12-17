import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

/// Product exchange 3-step wizard (`06.04`, `06.05`, `06.11`, `06.20`–`06.23`).
class ExchangeFlowScreen extends StatefulWidget {
  const ExchangeFlowScreen({super.key});

  @override
  State<ExchangeFlowScreen> createState() => _ExchangeFlowScreenState();
}

class _ExchangeFlowScreenState extends State<ExchangeFlowScreen> {
  int _step = 0; // 0=SelectInvoice, 1=ReturnItem, 2=PickReplacement, 3=Confirm
  int _condition = 0; // 0=سليم, 1=تالف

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
                    onTap: () =>
                        _step > 0 ? setState(() => _step -= 1) : context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      _step == 2 ? 'اختيار المنتج البديل' : 'استبدال منتج',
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
            Padding(
              padding: AppSpacing.pagePadding,
              child: Row(
                children: List.generate(3, (i) {
                  final active = i <= (_step > 2 ? 2 : _step);
                  return Expanded(
                    child: Container(
                      height: 4,
                      margin: EdgeInsets.only(left: i < 2 ? 6 : 0),
                      decoration: BoxDecoration(
                        color: active ? colors.primary : colors.surfaceSubtle,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  );
                }),
              ),
            ),
            Expanded(
              child: ListView(
                padding: AppSpacing.pagePadding,
                children: switch (_step) {
                  0 => [
                      const SizedBox(height: AppSpacing.sm),
                      const DukkaniSearchBar(
                          hintText: 'رقم الفاتورة أو باركود المنتج'),
                      const SizedBox(height: AppSpacing.md),
                      Text('فواتير البيع', style: textTheme.titleMedium),
                      const SizedBox(height: AppSpacing.xs),
                      _PickTile('#1042 · بيع مباشر', '450 ل.س',
                          onTap: () => setState(() => _step = 1)),
                      _PickTile('#1041 · أبو سامر الحلبي', '1,285 ل.س',
                          onTap: () => setState(() => _step = 1)),
                      _PickTile('#1040 · خالد المنجد', '820 ل.س',
                          onTap: () => setState(() => _step = 1)),
                    ],
                  1 => [
                      const SizedBox(height: AppSpacing.sm),
                      _PickTile('فاتورة البيع #1042', '450 ل.س', onTap: () {}),
                      const SizedBox(height: AppSpacing.sm),
                      Text('حالة المنتج المرتجع', style: textTheme.titleSmall),
                      const SizedBox(height: AppSpacing.xs),
                      DukkaniSegmentedControl<int>(
                        selectedValue: _condition,
                        onChanged: (v) => setState(() => _condition = v),
                        segments: const [
                          DukkaniSegment(value: 0, label: 'سليم'),
                          DukkaniSegment(value: 1, label: 'تالف'),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _PickTile('حليب كامل الدسم · 1 قطعة', '35 ل.س',
                          onTap: () {}),
                    ],
                  2 => [
                      const SizedBox(height: AppSpacing.sm),
                      const DukkaniSearchBar(hintText: 'ابحث عن منتج أو باركود'),
                      const SizedBox(height: AppSpacing.md),
                      _PickTile('حليب خالي الدسم · المخزون 16', '40 ل.س',
                          onTap: () => setState(() => _step = 3)),
                      _PickTile('حليب كامل الدسم · المخزون 24', '35 ل.س',
                          onTap: () => setState(() => _step = 3)),
                    ],
                  _ => [
                      const SizedBox(height: AppSpacing.sm),
                      _PickTile('المنتج المرتجع: حليب كامل الدسم', '35 ل.س',
                          onTap: () {}),
                      _PickTile('المنتج البديل: حليب خالي الدسم', '40 ل.س',
                          onTap: () {}),
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusXl),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('الفرق المستحق على الزبون',
                                style: textTheme.bodySmall),
                            Text(
                              '5 ل.س',
                              style: textTheme.headlineLarge?.copyWith(
                                color: colors.onPrimary,
                                fontSize: 28,
                              ),
                            ),
                            Text('طريقة التسوية: نقدًا — ليرة سورية',
                                style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: switch (_step) {
                  0 => 'متابعة',
                  1 => 'اختيار المنتج البديل',
                  2 => 'اعتماد المنتج',
                  _ => 'تأكيد الاستبدال',
                },
                onPressed: () {
                  if (_step == 3) {
                    context.pop();
                  } else {
                    setState(() => _step += 1);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickTile extends StatelessWidget {
  const _PickTile(this.left, this.right, {required this.onTap});

  final String left;
  final String right;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: BorderSide(color: colors.border, width: 0.75),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(left, style: textTheme.titleSmall),
                Text(
                  right,
                  style: textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
