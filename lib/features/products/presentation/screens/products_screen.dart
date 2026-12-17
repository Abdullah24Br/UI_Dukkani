import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_barcode_icon.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import 'category_form_screen.dart';

/// Products main hub (`04.07 _ الواجهة الرئيسية للمنتجات`).
class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  static const List<_CategoryCardData> _categories = [
    _CategoryCardData(
      id: 'food',
      name: 'الأغذية',
      countText: '126 منتج',
      svgAsset: 'assets/categories/food.svg',
    ),
    _CategoryCardData(
      id: 'drinks',
      name: 'المشروبات',
      countText: '84 منتج',
      svgAsset: 'assets/categories/drinks.svg',
    ),
    _CategoryCardData(
      id: 'dairy',
      name: 'الألبان',
      countText: '56 منتج',
      svgAsset: 'assets/categories/dairy.svg',
    ),
    _CategoryCardData(
      id: 'sweets',
      name: 'الحلويات',
      countText: '72 منتج',
      svgAsset: 'assets/categories/sweets.svg',
    ),
    _CategoryCardData(
      id: 'cleaning',
      name: 'المنظفات',
      countText: '43 منتج',
      svgAsset: 'assets/categories/cleaning.svg',
    ),
    _CategoryCardData(
      id: 'produce',
      name: 'الخضار والفواكه',
      countText: '38 منتج',
      svgAsset: 'assets/categories/produce.svg',
    ),
    _CategoryCardData(
      id: 'frozen',
      name: 'المجمدات',
      countText: '34 منتج',
      svgAsset: 'assets/categories/frozen.svg',
    ),
    _CategoryCardData(
      id: 'personal',
      name: 'العناية الشخصية',
      countText: '27 منتج',
      svgAsset: 'assets/categories/personal.svg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            108,
          ),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('المنتجات', style: textTheme.displaySmall),
                Material(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: InkWell(
                    onTap: () => context.push(AppRoutes.addProductPath),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs + 2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.add_rounded,
                            size: 18,
                            color: colors.onPrimary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'إضافة منتج',
                            style: textTheme.titleSmall?.copyWith(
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
            DukkaniSearchBar(
              hintText: 'ابحث عن منتج',
              trailingAction: InkWell(
                onTap: () => context.push(AppRoutes.barcodeScanner),
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                child: Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: colors.primarySoft,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  alignment: Alignment.center,
                  child: DukkaniBarcodeIcon(
                    size: 19,
                    color: isDark ? colors.primary : colors.textPrimary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Row(
              children: [
                Expanded(
                  child: _StockStatCard(
                    count: '12',
                    label: 'نواقص المحل',
                    accentColor: colors.primary,
                    onTap: () => context.push(
                      '${AppRoutes.stockAlertsPath}?type=shortage',
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _StockStatCard(
                    count: '5',
                    label: 'منتجات نافدة',
                    accentColor: colors.surfaceSubtle,
                    onTap: () => context.push(
                      '${AppRoutes.stockAlertsPath}?type=out',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'التصنيفات',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextButton(
                  onPressed: () => context.push(AppRoutes.categoriesPath),
                  style: TextButton.styleFrom(
                    foregroundColor: colors.textSecondary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.xxs,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'إدارة التصنيفات',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.chevron_left_rounded,
                        size: 17,
                        color: colors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _categories.length + 1,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) {
                if (index == _categories.length) {
                  return Material(
                    color: colors.background,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      side: BorderSide(
                        color: colors.border,
                        width: 1.2,
                      ),
                    ),
                    child: InkWell(
                      onTap: () => Navigator.of(context, rootNavigator: true)
                          .push<String>(
                        MaterialPageRoute(
                          builder: (_) => const CategoryFormScreen(),
                        ),
                      ),
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: colors.surfaceSubtle,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(
                              Icons.add_rounded,
                              color: colors.textSecondary,
                              size: 22,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            'تصنيف جديد',
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final cat = _categories[index];
                return Material(
                  color: colors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    side: BorderSide(color: colors.border, width: 0.75),
                  ),
                  child: InkWell(
                    onTap: () =>
                        context.push(AppRoutes.categoryProductsPath(cat.id)),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xs + 2),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: SvgPicture.asset(
                                cat.svgAsset,
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            cat.name,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 12.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                          ),
                          Text(
                            cat.countText,
                            style: textTheme.labelSmall?.copyWith(
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StockStatCard extends StatelessWidget {
  const _StockStatCard({
    required this.count,
    required this.label,
    required this.accentColor,
    required this.onTap,
  });

  final String count;
  final String label;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg + 2),
        side: BorderSide(color: colors.border, width: 0.75),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              right: BorderSide(color: accentColor, width: 4),
            ),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + 2,
            vertical: AppSpacing.sm + 2,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      count,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      label,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_left_rounded,
                size: 18,
                color: colors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryCardData {
  const _CategoryCardData({
    required this.id,
    required this.name,
    required this.countText,
    required this.svgAsset,
  });

  final String id;
  final String name;
  final String countText;
  final String svgAsset;
}
