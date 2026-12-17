import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_barcode_icon.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';

/// Manual sale / new invoice screen (`90.40`, `90.41`).
class ManualSaleScreen extends StatefulWidget {
  const ManualSaleScreen({super.key});

  @override
  State<ManualSaleScreen> createState() => _ManualSaleScreenState();
}

class _ManualSaleScreenState extends State<ManualSaleScreen> {
  String _selectedCategory = 'الكل';

  static const List<String> _categories = [
    'الكل',
    'الأغذية',
    'الألبان',
    'المشروبات',
  ];

  final List<_ManualProductRow> _products = [
    _ManualProductRow(name: 'حليب كامل الدسم', unitPrice: 35, qty: 2),
    _ManualProductRow(name: 'سكر أبيض 1 كغ', unitPrice: 42, qty: 1),
    _ManualProductRow(name: 'أرز 1 كغ', unitPrice: 55, qty: 0),
    _ManualProductRow(name: 'شاي أسود', unitPrice: 48, qty: 0),
    _ManualProductRow(name: 'مياه معدنية', unitPrice: 8, qty: 0),
    _ManualProductRow(name: 'زيت نباتي', unitPrice: 90, qty: 0),
  ];

  void _showInvoiceOptions() {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (_) => DukkaniBottomSheetScaffold(
        title: 'خيارات الفاتورة',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DukkaniPrimaryButton(
              label: 'تعليق الفاتورة',
              backgroundColor: context.dukkaniColors.surface,
              foregroundColor: context.dukkaniColors.textPrimary,
              borderColor: context.dukkaniColors.border,
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'متابعة البيع',
              backgroundColor: context.dukkaniColors.surface,
              foregroundColor: context.dukkaniColors.textPrimary,
              borderColor: context.dukkaniColors.border,
              onPressed: () => Navigator.of(context).pop(),
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'إلغاء المسودة',
              backgroundColor: context.dukkaniColors.dangerBg,
              foregroundColor: context.dukkaniColors.dangerStrong,
              onPressed: () => Navigator.of(context).pop(),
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

    final addedCount = _products.where((p) => p.qty > 0).length;
    final totalQty = _products.fold<int>(0, (sum, p) => sum + p.qty);
    final totalPrice =
        _products.fold<int>(0, (sum, p) => sum + p.qty * p.unitPrice);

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
                      'فاتورة جديدة',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  DukkaniIconCircleButton(
                    icon: Icons.more_horiz_rounded,
                    onTap: _showInvoiceOptions,
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: AppSpacing.pagePadding,
                children: [
                  const SizedBox(height: AppSpacing.xs),
                  DukkaniSearchBar(
                    hintText: 'ابحث عن منتج أو باركود',
                    trailingAction: InkWell(
                      onTap: () => context.push(AppRoutes.barcodeScanner),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                      child: Container(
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
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    height: 36,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: AppSpacing.xs),
                      itemBuilder: (context, index) {
                        final cat = _categories[index];
                        final selected = cat == _selectedCategory;
                        return Material(
                          color: selected ? colors.primary : colors.surface,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusPill),
                            side: BorderSide(
                              color: selected ? colors.primary : colors.border,
                              width: 0.75,
                            ),
                          ),
                          child: InkWell(
                            onTap: () =>
                                setState(() => _selectedCategory = cat),
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusPill),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.md,
                              ),
                              child: Center(
                                child: Text(
                                  cat,
                                  style: textTheme.bodySmall?.copyWith(
                                    color: selected
                                        ? colors.onPrimary
                                        : colors.textPrimary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'المنتجات',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusPill),
                          border: Border.all(color: colors.border, width: 0.75),
                        ),
                        child: Text(
                          'المضافة ($addedCount)',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ..._products.map((product) {
                    final isAdded = product.qty > 0;
                    return Padding(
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
                          border: Border.all(
                            color: isAdded ? colors.primary : colors.border,
                            width: isAdded ? 1.25 : 0.75,
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    product.name,
                                    style: textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${product.unitPrice} ل.س / قطعة',
                                    style: textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            if (isAdded)
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _QtyButton(
                                    icon: Icons.remove_rounded,
                                    color: colors.surfaceSubtle,
                                    onTap: () =>
                                        setState(() => product.qty -= 1),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: AppSpacing.sm,
                                    ),
                                    child: Text(
                                      '${product.qty}',
                                      style: textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  _QtyButton(
                                    icon: Icons.add_rounded,
                                    color: colors.primarySoft,
                                    onTap: () =>
                                        setState(() => product.qty += 1),
                                  ),
                                ],
                              )
                            else
                              _QtyButton(
                                icon: Icons.add_rounded,
                                color: colors.primary,
                                onTap: () => setState(() => product.qty = 1),
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppSpacing.radiusXl),
                ),
                border: Border(
                  top: BorderSide(color: colors.border, width: 0.75),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('إجمالي الفاتورة', style: textTheme.bodySmall),
                          Text(
                            '$totalQty قطعة · $addedCount أصناف',
                            style: textTheme.labelSmall,
                          ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            '$totalPrice',
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 22,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text('ل.س', style: textTheme.bodySmall),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  DukkaniPrimaryButton(
                    label: 'متابعة البيع',
                    icon: Icons.arrow_back_rounded,
                    backgroundColor: totalPrice > 0
                        ? colors.primary
                        : colors.surfaceSubtle,
                    foregroundColor: totalPrice > 0
                        ? colors.onPrimary
                        : colors.textMuted,
                    onPressed: totalPrice > 0
                        ? () => context.push(AppRoutes.invoiceReview)
                        : null,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(AppSpacing.radiusSm + 2),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm + 2),
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(
            icon,
            size: 18,
            color: context.dukkaniColors.onPrimary,
          ),
        ),
      ),
    );
  }
}

class _ManualProductRow {
  _ManualProductRow({
    required this.name,
    required this.unitPrice,
    required this.qty,
  });

  final String name;
  final int unitPrice;
  int qty;
}
