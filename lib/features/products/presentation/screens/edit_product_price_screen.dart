import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Edit product price & confirmation screen (`04.26` تعديل سعر المنتج -> `04.27` مراجعة تعديل السعر).
class EditProductPriceScreen extends StatefulWidget {
  const EditProductPriceScreen({required this.productId, super.key});

  final String productId;

  @override
  State<EditProductPriceScreen> createState() => _EditProductPriceScreenState();
}

class _EditProductPriceScreenState extends State<EditProductPriceScreen> {
  bool _reviewStep = false;
  final _priceController = TextEditingController(text: '38');

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final newPrice = int.tryParse(_priceController.text.trim()) ?? 38;
    final diff = newPrice - 35;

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
                    onTap: () => _reviewStep
                        ? setState(() => _reviewStep = false)
                        : context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      _reviewStep ? 'مراجعة تعديل السعر' : 'تعديل سعر المنتج',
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
                children: _reviewStep
                    ? [
                        const SizedBox(height: AppSpacing.sm),
                        _PriceRow('السعر السابق', '35 ل.س'),
                        const SizedBox(height: AppSpacing.xs),
                        _PriceRow('السعر الجديد', '$newPrice ل.س'),
                        const SizedBox(height: AppSpacing.xs),
                        _PriceRow('الفرق', '${diff >= 0 ? '+' : ''}$diff ل.س'),
                        const SizedBox(height: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.md),
                          decoration: BoxDecoration(
                            color: colors.surfaceSubtle,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusLg),
                          ),
                          child: Text(
                            'تُعتمد المبيعات وفق السعر الجديد، بينما تبقى الفواتير المعتمدة بالقيمة الأصلية.',
                            style: textTheme.bodySmall,
                          ),
                        ),
                      ]
                    : [
                        const SizedBox(height: AppSpacing.xs),
                        _PriceRow('حليب كامل الدسم', 'سعر البيع السابق: 35 ل.س'),
                        const SizedBox(height: AppSpacing.xs),
                        _PriceRow('آخر تكلفة شراء', '28 ل.س'),
                        const SizedBox(height: AppSpacing.md),
                        Text('سعر البيع الجديد', style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _priceController,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        _PriceRow('الربح التقديري', '${newPrice - 28} ل.س'),
                      ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: _reviewStep ? 'اعتماد السعر' : 'مراجعة السعر',
                onPressed: () {
                  if (_reviewStep) {
                    context.pop();
                  } else {
                    setState(() => _reviewStep = true);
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

class _PriceRow extends StatelessWidget {
  const _PriceRow(this.left, this.right);

  final String left;
  final String right;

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
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
