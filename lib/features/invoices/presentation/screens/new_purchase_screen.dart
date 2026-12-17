import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_barcode_icon.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum _PurchasePayType { full, partial, deferred }

/// New purchase multi-step flow (`05.17–05.20` شراء جديد -> اعتماد الشراء -> `05.16` تم الاعتماد).
class NewPurchaseScreen extends StatefulWidget {
  const NewPurchaseScreen({super.key});

  @override
  State<NewPurchaseScreen> createState() => _NewPurchaseScreenState();
}

class _NewPurchaseScreenState extends State<NewPurchaseScreen> {
  int _step = 0; // 0 = items, 1 = payment confirm, 2 = success
  _PurchasePayType _payType = _PurchasePayType.partial;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    if (_step == 2) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Row(
                  children: [
                    DukkaniIconCircleButton(
                      icon: Icons.arrow_back_rounded,
                      onTap: () => context.pop(),
                    ),
                    Expanded(
                      child: Text(
                        'تم اعتماد الشراء',
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 42),
                  ],
                ),
                const Spacer(),
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: colors.successBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    color: colors.successText,
                    size: 32,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'تم تسجيل الشراء #209',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Column(
                    children: [
                      Text('إجمالي الشراء', style: textTheme.bodySmall),
                      Text(
                        '1,000 ل.س',
                        style: textTheme.headlineLarge?.copyWith(
                          color: colors.onPrimary,
                          fontSize: 28,
                        ),
                      ),
                      Text('20 قطعة', style: textTheme.bodySmall),
                    ],
                  ),
                ),
                const Spacer(),
                DukkaniPrimaryButton(
                  label: 'عرض الفواتير',
                  onPressed: () => context.pop(),
                ),
              ],
            ),
          ),
        ),
      );
    }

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
                    onTap: () => _step == 1
                        ? setState(() => _step = 0)
                        : context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      _step == 0 ? 'شراء جديد' : 'اعتماد الشراء',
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
                children: _step == 0
                    ? [
                        const SizedBox(height: AppSpacing.xs),
                        DukkaniSearchBar(
                          hintText: 'ابحث عن منتج أو باركود',
                          trailingAction: Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: colors.primarySoft,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusSm),
                            ),
                            alignment: Alignment.center,
                            child: DukkaniBarcodeIcon(
                              size: 19,
                              color: colors.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text(
                          'بنود الشراء',
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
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
                                  Text('عصير برتقال',
                                      style: textTheme.titleMedium),
                                  Text('20 قطعة × 50 ل.س',
                                      style: textTheme.bodySmall),
                                ],
                              ),
                              Text(
                                '1,000 ل.س',
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        DukkaniPrimaryButton(
                          label: '+ إضافة منتج',
                          backgroundColor: colors.surface,
                          foregroundColor: colors.textPrimary,
                          borderColor: colors.border,
                          height: 46,
                          onPressed: () {},
                        ),
                      ]
                    : [
                        const SizedBox(height: AppSpacing.xs),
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
                              Text('إجمالي فاتورة الشراء',
                                  style: textTheme.bodySmall),
                              Text(
                                '1,000 ل.س',
                                style: textTheme.headlineLarge?.copyWith(
                                  color: colors.onPrimary,
                                  fontSize: 28,
                                ),
                              ),
                              Text('بند واحد · 20 قطعة',
                                  style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('حالة الدفع', style: textTheme.titleSmall),
                        const SizedBox(height: AppSpacing.xs),
                        DukkaniSegmentedControl<_PurchasePayType>(
                          selectedValue: _payType,
                          onChanged: (v) => setState(() => _payType = v),
                          segments: const [
                            DukkaniSegment(
                                value: _PurchasePayType.full, label: 'كامل'),
                            DukkaniSegment(
                                value: _PurchasePayType.partial, label: 'جزئي'),
                            DukkaniSegment(
                                value: _PurchasePayType.deferred, label: 'آجل'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('المبلغ المدفوع', style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller: TextEditingController(text: '750'),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: colors.dangerBg,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusLg),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('المتبقي من الفاتورة',
                                  style: textTheme.bodyLarge),
                              Text(
                                '250 ل.س',
                                style: textTheme.titleMedium?.copyWith(
                                  color: colors.dangerText,
                                  fontWeight: FontWeight.w800,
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
                label: _step == 0 ? 'متابعة الدفع' : 'اعتماد فاتورة الشراء',
                onPressed: () => setState(() => _step += 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
