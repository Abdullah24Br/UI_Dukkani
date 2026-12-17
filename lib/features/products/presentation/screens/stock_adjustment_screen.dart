import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Stock adjustment & confirmation screen (`04.20` تسوية المخزون -> `04.21` اعتماد التسوية).
class StockAdjustmentScreen extends StatefulWidget {
  const StockAdjustmentScreen({required this.productId, super.key});

  final String productId;

  @override
  State<StockAdjustmentScreen> createState() => _StockAdjustmentScreenState();
}

class _StockAdjustmentScreenState extends State<StockAdjustmentScreen> {
  bool _isConfirmStep = false;
  final _correctQtyController = TextEditingController(text: '22');

  @override
  void dispose() {
    _correctQtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final correctQty = int.tryParse(_correctQtyController.text.trim()) ?? 22;
    final diff = correctQty - 24;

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
                    onTap: () => _isConfirmStep
                        ? setState(() => _isConfirmStep = false)
                        : context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      _isConfirmStep ? 'اعتماد تسوية المخزون' : 'تسوية المخزون',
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
                children: _isConfirmStep
                    ? [
                        const SizedBox(height: AppSpacing.sm),
                        _BoxRow('الرصيد السابق', '24'),
                        const SizedBox(height: AppSpacing.xs),
                        _BoxRow('الرصيد المصحح', '$correctQty'),
                        const SizedBox(height: AppSpacing.md),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: colors.primarySoft,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusXl),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('فرق التسوية', style: textTheme.bodySmall),
                              Text(
                                '$diff',
                                style: textTheme.headlineLarge?.copyWith(
                                  fontSize: 28,
                                ),
                              ),
                              Text('حركة مخزنية موثقة',
                                  style: textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ]
                    : [
                        const SizedBox(height: AppSpacing.xs),
                        _BoxRow('حليب كامل الدسم · الرصيد المسجل', '24'),
                        const SizedBox(height: AppSpacing.md),
                        Text('الكمية الصحيحة', style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _correctQtyController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _BoxRow(
                          'فرق التسوية',
                          '$diff',
                          valueColor: colors.dangerText,
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('سبب التسوية *', style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller:
                              TextEditingController(text: 'فرق عد فعلي'),
                        ),
                      ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: _isConfirmStep ? 'اعتماد التسوية' : 'مراجعة التسوية',
                onPressed: () {
                  if (_isConfirmStep) {
                    context.pop();
                  } else {
                    setState(() => _isConfirmStep = true);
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

class _BoxRow extends StatelessWidget {
  const _BoxRow(this.left, this.right, {this.valueColor});

  final String left;
  final String right;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Container(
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
            style: textTheme.titleSmall?.copyWith(
              color: valueColor ?? colors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
