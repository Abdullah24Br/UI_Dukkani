import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import 'category_form_screen.dart';

/// Categories management screen (`04.08 _ إدارة التصنيفات`, `04.10`, `04.11`, `04.12`).
class CategoriesManagementScreen extends StatefulWidget {
  const CategoriesManagementScreen({super.key});

  @override
  State<CategoriesManagementScreen> createState() =>
      _CategoriesManagementScreenState();
}

class _CategoriesManagementScreenState
    extends State<CategoriesManagementScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  final List<_CustomCategoryEntry> _customCategories = [
    const _CustomCategoryEntry(
      name: 'مستلزمات المطبخ',
      countText: '0 منتج',
      svgAsset: 'assets/category_icons/tag.svg',
    ),
  ];

  static const List<(String, String, String, String)> _builtIn = [
    ('food', 'الأغذية', '126 منتج', 'assets/categories/food.svg'),
    ('drinks', 'المشروبات', '84 منتج', 'assets/categories/drinks.svg'),
    ('dairy', 'الألبان', '56 منتج', 'assets/categories/dairy.svg'),
    ('sweets', 'الحلويات', '72 منتج', 'assets/categories/sweets.svg'),
    ('cleaning', 'المنظفات', '43 منتج', 'assets/categories/cleaning.svg'),
    ('produce', 'الخضار والفواكه', '38 منتج', 'assets/categories/produce.svg'),
    ('frozen', 'المجمدات', '34 منتج', 'assets/categories/frozen.svg'),
    ('personal', 'العناية الشخصية', '27 منتج', 'assets/categories/personal.svg'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _openAddCategory() async {
    final result = await Navigator.of(context, rootNavigator: true)
        .push<CategoryFormResult>(
      MaterialPageRoute(builder: (_) => const CategoryFormScreen()),
    );
    if (result != null && result.name.trim().isNotEmpty && mounted) {
      setState(() {
        _customCategories.insert(
          0,
          _CustomCategoryEntry(
            name: result.name.trim(),
            countText: '0 منتج',
            svgAsset: result.svgAsset,
          ),
        );
      });
    }
  }

  void _showCategoryOptions(int index) {
    final colors = context.dukkaniColors;
    final current = _customCategories[index];
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: current.name,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DukkaniPrimaryButton(
              label: 'تعديل التصنيف',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () async {
                Navigator.of(ctx).pop();
                final updated = await Navigator.of(context, rootNavigator: true)
                    .push<CategoryFormResult>(
                  MaterialPageRoute(
                    builder: (_) => CategoryFormScreen(
                      initialName: current.name,
                      initialSvgAsset: current.svgAsset,
                    ),
                  ),
                );
                if (updated != null &&
                    updated.name.trim().isNotEmpty &&
                    mounted) {
                  setState(() {
                    _customCategories[index] = _CustomCategoryEntry(
                      name: updated.name.trim(),
                      countText: current.countText,
                      svgAsset: updated.svgAsset,
                    );
                  });
                }
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'أرشفة التصنيف',
              backgroundColor: colors.dangerBg,
              foregroundColor: colors.dangerStrong,
              onPressed: () {
                Navigator.of(ctx).pop();
                setState(() => _customCategories.removeAt(index));
              },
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
    final trimmed = _query.trim();

    final filteredCustom = trimmed.isEmpty
        ? _customCategories
        : _customCategories.where((c) => c.name.contains(trimmed)).toList();
    final filteredBuiltIn = trimmed.isEmpty
        ? _builtIn
        : _builtIn.where((c) => c.$2.contains(trimmed)).toList();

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
                    'إدارة التصنيفات',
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
            DukkaniSearchBar(
              controller: _searchController,
              hintText: 'ابحث عن تصنيف',
              onChanged: (v) => setState(() => _query = v),
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'تصنيفاتك',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Material(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: InkWell(
                    onTap: _openAddCategory,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 6,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.add_rounded,
                            size: 16,
                            color: colors.onPrimary,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'تصنيف جديد',
                            style: textTheme.labelSmall?.copyWith(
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
            const SizedBox(height: AppSpacing.xs),
            ...filteredCustom.asMap().entries.map((entry) {
              final idx = entry.key;
              final cat = entry.value;
              final isIllustration =
                  cat.svgAsset.startsWith('assets/categories/');
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
                child: Material(
                  color: colors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    side: BorderSide(color: colors.border, width: 0.75),
                  ),
                  child: InkWell(
                    onTap: () =>
                        context.push(AppRoutes.categoryProductsPath('food')),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm + 2),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                            child: SvgPicture.asset(
                              cat.svgAsset,
                              width: isIllustration ? 48 : 40,
                              height: isIllustration ? 38 : 40,
                              fit: isIllustration
                                  ? BoxFit.cover
                                  : BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(cat.name, style: textTheme.titleSmall),
                                Text(cat.countText, style: textTheme.bodySmall),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _showCategoryOptions(idx),
                            icon: Icon(
                              Icons.more_horiz_rounded,
                              color: colors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'التصنيفات الجاهزة',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '${filteredBuiltIn.length} تصنيفات',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            ...filteredBuiltIn.map(
              (c) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
                child: Material(
                  color: colors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    side: BorderSide(color: colors.border, width: 0.75),
                  ),
                  child: InkWell(
                    onTap: () =>
                        context.push(AppRoutes.categoryProductsPath(c.$1)),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.sm + 2),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                            child: SvgPicture.asset(
                              c.$4,
                              width: 48,
                              height: 38,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(c.$2, style: textTheme.titleSmall),
                                Text(c.$3, style: textTheme.bodySmall),
                              ],
                            ),
                          ),
                          Icon(
                            Icons.chevron_left_rounded,
                            color: colors.textSecondary,
                          ),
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
  }
}

class _CustomCategoryEntry {
  const _CustomCategoryEntry({
    required this.name,
    required this.countText,
    required this.svgAsset,
  });

  final String name;
  final String countText;
  final String svgAsset;
}
