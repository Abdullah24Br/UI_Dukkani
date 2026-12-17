import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum CheckoutSaleType { paid, partial, debt }

enum CheckoutMethod { cash, shamCash }

/// Checkout screen (`90.49` إتمام البيع, `90.51` شام كاش, `90.53` بيع بالدين, `90.54` بيع جزئي).
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  CheckoutSaleType _saleType = CheckoutSaleType.paid;
  CheckoutMethod _method = CheckoutMethod.cash;
  String _selectedDebtor = 'أبو سامر الحلبي';
  final TextEditingController _receivedController =
      TextEditingController(text: '150');

  @override
  void dispose() {
    _receivedController.dispose();
    super.dispose();
  }

  Future<void> _selectDebtor() async {
    final chosen = await showDukkaniBottomSheet<String>(
      context: context,
      builder: (_) => DukkaniBottomSheetScaffold(
        title: 'اختيار مدين',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...[
              ('أبو سامر الحلبي', '8,400 ل.س'),
              ('خالد المنجد', '3,250 ل.س'),
              ('رائد الحطاب', '850 ل.س'),
            ].map(
              (d) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
                child: Material(
                  color: context.dukkaniColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    side: BorderSide(
                      color: context.dukkaniColors.border,
                      width: 0.75,
                    ),
                  ),
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(d.$1),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(d.$1, style: Theme.of(context).textTheme.titleMedium),
                          Text(d.$2, style: Theme.of(context).textTheme.titleSmall),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    if (chosen != null) {
      setState(() => _selectedDebtor = chosen);
    }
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
                      'إتمام البيع',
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
                          ),
                        ),
                        Text(
                          '112 ل.س',
                          style: textTheme.headlineLarge?.copyWith(
                            color: colors.onPrimary,
                            fontSize: 28,
                          ),
                        ),
                        Text(
                          'فاتورة جديدة',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onPrimary.withValues(alpha: 0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('نوع البيع', style: textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.xs),
                  DukkaniSegmentedControl<CheckoutSaleType>(
                    selectedValue: _saleType,
                    onChanged: (v) => setState(() => _saleType = v),
                    segments: const [
                      DukkaniSegment(
                        value: CheckoutSaleType.paid,
                        label: 'مدفوع',
                      ),
                      DukkaniSegment(
                        value: CheckoutSaleType.partial,
                        label: 'جزئي',
                      ),
                      DukkaniSegment(
                        value: CheckoutSaleType.debt,
                        label: 'دين',
                      ),
                    ],
                  ),
                  if (_saleType != CheckoutSaleType.paid) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text('المدين', style: textTheme.titleSmall),
                    const SizedBox(height: AppSpacing.xs),
                    Container(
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
                              Text(_selectedDebtor, style: textTheme.titleMedium),
                              Text('الرصيد السابق', style: textTheme.bodySmall),
                            ],
                          ),
                          Text(
                            '8,400 ل.س',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    DukkaniPrimaryButton(
                      label: 'تغيير المدين',
                      backgroundColor: colors.surface,
                      foregroundColor: colors.textPrimary,
                      borderColor: colors.border,
                      height: 44,
                      onPressed: _selectDebtor,
                    ),
                  ],
                  if (_saleType != CheckoutSaleType.debt) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text('وسيلة القبض', style: textTheme.titleSmall),
                    const SizedBox(height: AppSpacing.xs),
                    DukkaniSegmentedControl<CheckoutMethod>(
                      selectedValue: _method,
                      onChanged: (v) => setState(() => _method = v),
                      segments: const [
                        DukkaniSegment(
                          value: CheckoutMethod.cash,
                          label: 'نقدًا',
                        ),
                        DukkaniSegment(
                          value: CheckoutMethod.shamCash,
                          label: 'شام كاش',
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text('المبلغ المستلم', style: textTheme.titleSmall),
                    const SizedBox(height: AppSpacing.xs),
                    TextField(
                      controller: _receivedController,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: _saleType == CheckoutSaleType.partial
                            ? colors.dangerBg
                            : colors.successBg,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _saleType == CheckoutSaleType.partial
                                ? 'الدين الناتج'
                                : 'الباقي للزبون',
                            style: textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            _saleType == CheckoutSaleType.partial
                                ? '42 ل.س'
                                : '38 ل.س',
                            style: textTheme.titleMedium?.copyWith(
                              color: _saleType == CheckoutSaleType.partial
                                  ? colors.dangerText
                                  : colors.successText,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: colors.primarySoft,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('رصيد المدين بعد البيع', style: textTheme.bodySmall),
                          Text(
                            '8,512 ل.س',
                            style: textTheme.headlineLarge?.copyWith(
                              fontSize: 26,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: 'اعتماد الفاتورة',
                onPressed: () => context.pushReplacement(AppRoutes.saleSuccess),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
