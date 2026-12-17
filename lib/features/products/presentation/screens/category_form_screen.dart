import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Result returned when creating or editing a category.
class CategoryFormResult {
  const CategoryFormResult({
    required this.name,
    required this.svgAsset,
  });

  final String name;
  final String svgAsset;
}

/// New / Edit category screen (`04.11` تصنيف جديد & `04.12` تعديل التصنيف).
class CategoryFormScreen extends StatefulWidget {
  const CategoryFormScreen({
    this.initialName,
    this.initialSvgAsset,
    super.key,
  });

  final String? initialName;
  final String? initialSvgAsset;

  bool get isEdit => initialName != null;

  @override
  State<CategoryFormScreen> createState() => _CategoryFormScreenState();
}

class _CategoryFormScreenState extends State<CategoryFormScreen> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.initialName ?? '',
  );

  late String _selectedAsset =
      widget.initialSvgAsset ?? 'assets/category_icons/tag.svg';

  static const List<String> _iconAssets = [
    'assets/category_icons/tag.svg',
    'assets/category_icons/box.svg',
    'assets/category_icons/bag.svg',
    'assets/category_icons/basket.svg',
    'assets/category_icons/star.svg',
    'assets/category_icons/grid.svg',
    'assets/category_icons/leaf.svg',
    'assets/category_icons/bottle.svg',
  ];

  static const List<String> _illustrationAssets = [
    'assets/categories/food.svg',
    'assets/categories/drinks.svg',
    'assets/categories/dairy.svg',
    'assets/categories/sweets.svg',
    'assets/categories/cleaning.svg',
    'assets/categories/produce.svg',
    'assets/categories/frozen.svg',
    'assets/categories/personal.svg',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final previewName = _nameController.text.trim().isEmpty
        ? 'تصنيف جديد'
        : _nameController.text.trim();
    final isIllustration = _selectedAsset.startsWith('assets/categories/');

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
                      widget.isEdit ? 'تعديل التصنيف' : 'تصنيف جديد',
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
                  const SizedBox(height: AppSpacing.sm),
                  Center(
                    child: Container(
                      width: 112,
                      padding: const EdgeInsets.all(AppSpacing.sm),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                        border: Border.all(color: colors.border, width: 0.75),
                      ),
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SvgPicture.asset(
                              _selectedAsset,
                              width: isIllustration ? 66 : 50,
                              height: 50,
                              fit: isIllustration
                                  ? BoxFit.cover
                                  : BoxFit.contain,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            previewName,
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text('0 منتج', style: textTheme.labelSmall),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Center(
                    child: Text('معاينة التصنيف', style: textTheme.bodySmall),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('اسم التصنيف', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nameController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'مثال: مستلزمات المطبخ',
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('أيقونة التصنيف', style: textTheme.titleSmall),
                      Text('اختياري', style: textTheme.bodySmall),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _iconAssets.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: AppSpacing.xs + 2,
                      mainAxisSpacing: AppSpacing.xs + 2,
                      mainAxisExtent: 72,
                    ),
                    itemBuilder: (context, index) {
                      final asset = _iconAssets[index];
                      final isSelected = _selectedAsset == asset;
                      return Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Material(
                            color: colors.surface,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusLg),
                              side: BorderSide(
                                color: isSelected
                                    ? const Color(0xFFD9B65D)
                                    : colors.border,
                                width: isSelected ? 1.5 : 0.75,
                              ),
                            ),
                            child: InkWell(
                              onTap: () =>
                                  setState(() => _selectedAsset = asset),
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusLg),
                              child: Center(
                                child: SvgPicture.asset(
                                  asset,
                                  width: 50,
                                  height: 50,
                                ),
                              ),
                            ),
                          ),
                          if (isSelected)
                            Positioned(
                              top: 4,
                              left: 4,
                              child: Container(
                                width: 18,
                                height: 18,
                                decoration: BoxDecoration(
                                  color: colors.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.check_rounded,
                                  size: 12,
                                  color: colors.onPrimary,
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('الرسومات الجاهزة', style: textTheme.titleSmall),
                  const SizedBox(height: AppSpacing.xs),
                  SizedBox(
                    height: 76,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _illustrationAssets.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(width: AppSpacing.xs + 2),
                      itemBuilder: (context, index) {
                        final asset = _illustrationAssets[index];
                        final selected = _selectedAsset == asset;
                        return Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Material(
                              color: colors.surface,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusLg),
                                side: BorderSide(
                                  color: selected
                                      ? const Color(0xFFD9B65D)
                                      : colors.border,
                                  width: selected ? 1.5 : 0.75,
                                ),
                              ),
                              child: InkWell(
                                onTap: () =>
                                    setState(() => _selectedAsset = asset),
                                borderRadius:
                                    BorderRadius.circular(AppSpacing.radiusLg),
                                child: Padding(
                                  padding: const EdgeInsets.all(6),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(9),
                                    child: SvgPicture.asset(
                                      asset,
                                      width: 66,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (selected)
                              Positioned(
                                top: 4,
                                left: 4,
                                child: Container(
                                  width: 18,
                                  height: 18,
                                  decoration: BoxDecoration(
                                    color: colors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.check_rounded,
                                    size: 12,
                                    color: colors.onPrimary,
                                  ),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: widget.isEdit ? 'حفظ التعديل' : 'حفظ التصنيف',
                backgroundColor: _nameController.text.trim().isNotEmpty
                    ? colors.primary
                    : colors.surfaceElevated,
                foregroundColor: _nameController.text.trim().isNotEmpty
                    ? colors.onPrimary
                    : colors.textSecondary,
                onPressed: () {
                  final name = _nameController.text.trim();
                  Navigator.of(context).pop(
                    CategoryFormResult(
                      name: name.isEmpty ? 'تصنيف جديد' : name,
                      svgAsset: _selectedAsset,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
