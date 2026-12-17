import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum ProductHistoryTab { stock, prices }

/// Product stock & price history (`04.18` سجل حركات المخزون & `04.19` سجل الأسعار).
class ProductHistoryScreen extends StatefulWidget {
  const ProductHistoryScreen({required this.productId, super.key});

  final String productId;

  @override
  State<ProductHistoryScreen> createState() => _ProductHistoryScreenState();
}

class _ProductHistoryScreenState extends State<ProductHistoryScreen> {
  ProductHistoryTab _tab = ProductHistoryTab.stock;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isStock = _tab == ProductHistoryTab.stock;

    final rows = isStock
        ? const [
            ('فاتورة شراء #207', '11 ديسمبر', '+30', true),
            ('فاتورة بيع #1042', '11 ديسمبر', '-6', false),
            ('مرتجع بيع #87', '11 ديسمبر', '+2', true),
            ('تسجيل تالف', '9 ديسمبر', '-2', false),
          ]
        : const [
            ('تعديل سعر بيع', '11 ديسمبر', '35 ← 38', true),
            ('تحديث تكلفة شراء', '10 ديسمبر', '26 ← 28', false),
            ('تعديل سعر بيع', '7 ديسمبر', '32 ← 35', true),
          ];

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
                    isStock ? 'سجل حركات المخزون' : 'سجل الأسعار',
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
            DukkaniSegmentedControl<ProductHistoryTab>(
              selectedValue: _tab,
              onChanged: (v) => setState(() => _tab = v),
              segments: const [
                DukkaniSegment(
                  value: ProductHistoryTab.stock,
                  label: 'حركات المخزون',
                ),
                DukkaniSegment(
                  value: ProductHistoryTab.prices,
                  label: 'سجل الأسعار',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            ...rows.map(
              (r) => Padding(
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(r.$1, style: textTheme.titleSmall),
                          Text(r.$2, style: textTheme.bodySmall),
                        ],
                      ),
                      Text(
                        r.$3,
                        style: textTheme.titleSmall?.copyWith(
                          color: isStock
                              ? (r.$4 ? colors.successText : colors.dangerText)
                              : colors.textPrimary,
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
    );
  }
}
