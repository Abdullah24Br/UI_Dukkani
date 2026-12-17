import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// Category product listing screen (`04.09 _ المنتجات / الأغذية`).
class CategoryProductsScreen extends StatelessWidget {
  const CategoryProductsScreen({required this.categoryId, super.key});

  final String categoryId;

  static const Map<String, String> _categoryTitles = {
    'food': 'الأغذية',
    'drinks': 'المشروبات',
    'dairy': 'الألبان',
    'sweets': 'الحلويات',
    'cleaning': 'المنظفات',
    'produce': 'الخضار والفواكه',
    'frozen': 'المجمدات',
    'personal': 'العناية الشخصية',
  };

  static const List<(String, String, int, bool)> _products = [
    ('أرز 1 كغ', '55 ل.س / قطعة', 2, true),
    ('زيت نباتي 1 لتر', '90 ل.س / قطعة', 18, false),
    ('سكر أبيض 1 كغ', '42 ل.س / قطعة', 0, true),
    ('معكرونة 500 غ', '25 ل.س / قطعة', 12, false),
    ('عدس أحمر 1 كغ', '48 ل.س / قطعة', 22, false),
    ('طحين 1 كغ', '32 ل.س / قطعة', 30, false),
    ('برغل ناعم 1 كغ', '29 ل.س / قطعة', 15, false),
    ('ملح طعام', '8 ل.س / قطعة', 45, false),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final categoryTitle = _categoryTitles[categoryId] ?? 'الأغذية';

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
                Tooltip(
                  message: 'رجوع',
                  child: Material(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(13),
                    child: InkWell(
                      onTap: () => context.pop(),
                      borderRadius: BorderRadius.circular(13),
                      child: SizedBox(
                        width: 44,
                        height: 44,
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/category_products/icon_back.svg',
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              colors.textPrimary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    categoryTitle,
                    style: textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.start,
                  ),
                ),
                Material(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(15),
                  child: InkWell(
                    onTap: () => context.push(AppRoutes.addProductPath),
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            'assets/category_products/icon_plus.svg',
                            width: 16,
                            height: 16,
                            colorFilter: ColorFilter.mode(
                              colors.onPrimary,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'إضافة منتج',
                            style: textTheme.labelLarge?.copyWith(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              height: 52,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: colors.border, width: 0.75),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  SvgPicture.asset(
                    'assets/category_products/icon_search.svg',
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      colors.textPrimary.withValues(alpha: 0.74),
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      style: textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: 'ابحث داخل التصنيف',
                        hintStyle: textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? colors.textMuted
                              : const Color(0xFF65615B),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Material(
                    color:
                        isDark ? colors.primarySoft : const Color(0xFFFFF1C5),
                    borderRadius: BorderRadius.circular(11),
                    child: InkWell(
                      onTap: () => context.push(AppRoutes.barcodeScanner),
                      borderRadius: BorderRadius.circular(11),
                      child: SizedBox(
                        width: 43,
                        height: 40,
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/category_products/icon_barcode_scan.svg',
                            width: 24,
                            height: 24,
                            colorFilter: ColorFilter.mode(
                              colors.textPrimary,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '126 منتج',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Row(
                  children: [
                    Material(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(11),
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(11),
                        child: Container(
                          height: 36,
                          constraints: const BoxConstraints(minWidth: 106),
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'آخر إضافة',
                                style: textTheme.bodySmall?.copyWith(
                                  color: colors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 10),
                              SvgPicture.asset(
                                'assets/category_products/icon_chevron_down.svg',
                                width: 16,
                                height: 16,
                                colorFilter: ColorFilter.mode(
                                  colors.textSecondary,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Material(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(11),
                      child: InkWell(
                        onTap: () {},
                        borderRadius: BorderRadius.circular(11),
                        child: SizedBox(
                          width: 44,
                          height: 36,
                          child: Center(
                            child: SvgPicture.asset(
                              'assets/category_products/icon_filter.svg',
                              width: 24,
                              height: 24,
                              colorFilter: ColorFilter.mode(
                                colors.textPrimary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            ..._products.map((p) {
              final isZero = p.$3 == 0;
              final isLow = p.$4 && !isZero;
              final badgeBg = isZero
                  ? (isDark ? colors.dangerBg : const Color(0xFFF9E6E6))
                  : isLow
                      ? (isDark ? colors.warningBg : const Color(0xFFF7EFE0))
                      : (isDark
                          ? colors.surfaceSubtle
                          : const Color(0xFFF7F6F2));
              final badgeFg = isZero
                  ? (isDark ? colors.dangerText : const Color(0xFF9E2A2B))
                  : isLow
                      ? (isDark ? colors.warningText : const Color(0xFF8C5A12))
                      : colors.textPrimary;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Material(
                  color: colors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: colors.border.withValues(alpha: isDark ? 1 : 0.4),
                      width: 0.5,
                    ),
                  ),
                  child: InkWell(
                    onTap: () =>
                        context.push(AppRoutes.productDetailsPath('milk-full')),
                    borderRadius: BorderRadius.circular(14),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? colors.surfaceSubtle
                                  : const Color(0xFFE8E3D8),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            alignment: Alignment.center,
                            child: SvgPicture.asset(
                              'assets/category_products/icon_product_box.svg',
                              width: 24,
                              height: 24,
                              colorFilter: ColorFilter.mode(
                                colors.textPrimary,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  p.$1,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(p.$2, style: textTheme.bodySmall),
                              ],
                            ),
                          ),
                          SvgPicture.asset(
                            'assets/category_products/icon_chevron_left.svg',
                            width: 16,
                            height: 16,
                            colorFilter: ColorFilter.mode(
                              colors.textSecondary,
                              BlendMode.srcIn,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Container(
                            width: 56,
                            height: 36,
                            decoration: BoxDecoration(
                              color: badgeBg,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${p.$3}',
                              style: textTheme.titleSmall?.copyWith(
                                color: badgeFg,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
