import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum RestockPricePolicy { keepPrevious, newPrice }

/// Restock product screen (`04.17` تزويد المخزون).
class RestockProductScreen extends StatefulWidget {
  const RestockProductScreen({required this.productId, super.key});

  final String productId;

  @override
  State<RestockProductScreen> createState() => _RestockProductScreenState();
}

class _RestockProductScreenState extends State<RestockProductScreen> {
  RestockPricePolicy _policy = RestockPricePolicy.keepPrevious;
  final _qtyController = TextEditingController(text: '12');
  final _costController = TextEditingController(text: '30');

  @override
  void dispose() {
    _qtyController.dispose();
    _costController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final qty = int.tryParse(_qtyController.text.trim()) ?? 0;
    final cost = int.tryParse(_costController.text.trim()) ?? 0;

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
                      'تزويد المخزون',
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
                  _InfoRow('حليب كامل الدسم', '24 قطعة'),
                  const SizedBox(height: AppSpacing.md),
                  Text('الكمية المضافة', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _qtyController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('تكلفة الوحدة الجديدة', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _costController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('سياسة سعر البيع', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  DukkaniSegmentedControl<RestockPricePolicy>(
                    selectedValue: _policy,
                    onChanged: (v) => setState(() => _policy = v),
                    segments: const [
                      DukkaniSegment(
                        value: RestockPricePolicy.keepPrevious,
                        label: 'السعر السابق',
                      ),
                      DukkaniSegment(
                        value: RestockPricePolicy.newPrice,
                        label: 'سعر جديد',
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow('إجمالي الشراء', '${qty * cost} ل.س'),
                  const SizedBox(height: AppSpacing.xs),
                  _InfoRow('المخزون بعد الشراء', '${24 + qty} قطعة'),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colors.surfaceSubtle,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                    child: Text(
                      'يُسجل التزويد كشراء فعلي، ويمكنك الدفع الآن أو تسجيل فاتورة آجل.',
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: 'متابعة الشراء',
                onPressed: () => context.pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.left, this.right);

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
