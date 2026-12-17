import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum PricingBasis { fixedLira, linkedUsd }

/// Shared Add/Edit Product form screen (`04.01–04.06`, `04.14`, `04.15`).
class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({
    this.productId,
    super.key,
  });

  final String? productId;

  bool get isEdit => productId != null;

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends State<ProductFormScreen> {
  PricingBasis _pricingBasis = PricingBasis.fixedLira;
  late bool _hasImage = widget.isEdit;
  late String? _selectedCategory = widget.isEdit ? 'الألبان' : null;
  String _selectedUnit = 'قطعة';

  late final TextEditingController _nameController = TextEditingController(
    text: widget.isEdit ? 'حليب كامل الدسم' : '',
  );
  late final TextEditingController _barcodeController = TextEditingController(
    text: widget.isEdit ? '6291041500213' : '',
  );
  late final TextEditingController _sellPriceController = TextEditingController(
    text: widget.isEdit ? '35' : '',
  );
  late final TextEditingController _costPriceController = TextEditingController(
    text: widget.isEdit ? '28' : '',
  );

  static const List<String> _categories = [
    'الأغذية',
    'المشروبات',
    'الألبان',
    'الحلويات',
    'المنظفات',
    'الخضار والفواكه',
    'المجمدات',
    'العناية الشخصية',
  ];

  static const List<String> _units = [
    'قطعة',
    'كغ',
    'غ',
    'لتر',
    'باكيت',
    'كرتونة',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _barcodeController.dispose();
    _sellPriceController.dispose();
    _costPriceController.dispose();
    super.dispose();
  }

  void _showImageSourceSheet() {
    final colors = context.dukkaniColors;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: _hasImage ? 'تعديل الصورة' : 'إضافة صورة المنتج',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SheetOptionRow(
              svgAsset: 'assets/products/camera_option.svg',
              label: _hasImage ? 'التقاط صورة جديدة' : 'التقاط صورة',
              onTap: () {
                setState(() => _hasImage = true);
                Navigator.of(ctx).pop();
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            _SheetOptionRow(
              svgAsset: 'assets/products/gallery_option.svg',
              label: 'اختيار من المعرض',
              onTap: () {
                setState(() => _hasImage = true);
                Navigator.of(ctx).pop();
              },
            ),
            if (_hasImage) ...[
              const SizedBox(height: AppSpacing.xs + 2),
              DukkaniPrimaryButton(
                label: 'إزالة الصورة',
                icon: Icons.delete_outline_rounded,
                backgroundColor: colors.dangerBg,
                foregroundColor: colors.dangerStrong,
                onPressed: () {
                  setState(() => _hasImage = false);
                  Navigator.of(ctx).pop();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showBarcodeActionSheet() {
    final colors = context.dukkaniColors;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'الباركود',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SheetOptionRow(
              icon: Icons.qr_code_scanner_rounded,
              label: 'مسح بالكاميرا',
              onTap: () {
                Navigator.of(ctx).pop();
                context.push(AppRoutes.barcodeScanner);
              },
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            DukkaniPrimaryButton(
              label: 'توليد باركود داخلي',
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              onPressed: () {
                setState(() {
                  _barcodeController.text = '200000104288';
                });
                Navigator.of(ctx).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showPickerSheet({
    required String title,
    required List<String> options,
    required String? current,
    required ValueChanged<String> onSelected,
  }) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: title,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: options.map((option) {
            final isSelected = option == current;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: Material(
                color: isSelected ? colors.primarySoft : colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  side: BorderSide(
                    color: isSelected ? colors.primary : colors.border,
                    width: isSelected ? 1.25 : 0.75,
                  ),
                ),
                child: InkWell(
                  onTap: () {
                    onSelected(option);
                    Navigator.of(ctx).pop();
                  },
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: AppSpacing.sm + 2,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          option,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            Icons.check_rounded,
                            size: 18,
                            color: colors.textPrimary,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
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
                      widget.isEdit ? 'تعديل المنتج' : 'إضافة منتج',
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
                  Material(
                    color: colors.surface,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      side: BorderSide(color: colors.border, width: 0.75),
                    ),
                    child: InkWell(
                      onTap: _showImageSourceSheet,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            if (_hasImage)
                              Container(
                                width: 76,
                                height: 76,
                                decoration: BoxDecoration(
                                  color: colors.primarySoft,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: colors.primary,
                                    width: 1.2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.image_outlined,
                                  size: 32,
                                  color: colors.textPrimary,
                                ),
                              )
                            else
                              SvgPicture.asset(
                                'assets/products/add_product_image.svg',
                                width: 76,
                                height: 76,
                              ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'صورة المنتج',
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _hasImage ? 'تمت إضافة الصورة' : 'اختيارية',
                                    style: textTheme.bodySmall,
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _hasImage
                                        ? 'تغيير الصورة'
                                        : '+ إضافة صورة',
                                    style: textTheme.labelLarge?.copyWith(
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? colors.primary
                                          : const Color(0xFF95773C),
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_hasImage)
                              IconButton(
                                onPressed: () =>
                                    setState(() => _hasImage = false),
                                icon: Icon(
                                  Icons.delete_outline_rounded,
                                  color: colors.dangerText,
                                  size: 20,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('اسم المنتج *', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(hintText: 'أدخل القيمة'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('الباركود — اختياري', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _barcodeController,
                    decoration: const InputDecoration(hintText: 'أدخل القيمة'),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  DukkaniPrimaryButton(
                    label: 'مسح أو توليد باركود داخلي',
                    backgroundColor: colors.surface,
                    foregroundColor: colors.textPrimary,
                    borderColor: colors.border,
                    height: 44,
                    onPressed: _showBarcodeActionSheet,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DropdownFieldBox(
                    label: 'التصنيف',
                    value: _selectedCategory ?? 'اختر التصنيف',
                    isPlaceholder: _selectedCategory == null,
                    onTap: () => _showPickerSheet(
                      title: 'اختر التصنيف',
                      options: _categories,
                      current: _selectedCategory,
                      onSelected: (v) => setState(() => _selectedCategory = v),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DropdownFieldBox(
                    label: 'وحدة القياس *',
                    value: _selectedUnit,
                    onTap: () => _showPickerSheet(
                      title: 'وحدة القياس',
                      options: _units,
                      current: _selectedUnit,
                      onSelected: (v) => setState(() => _selectedUnit = v),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('أساس التسعير', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  DukkaniSegmentedControl<PricingBasis>(
                    selectedValue: _pricingBasis,
                    onChanged: (v) => setState(() => _pricingBasis = v),
                    segments: const [
                      DukkaniSegment(
                        value: PricingBasis.fixedLira,
                        label: 'ثابت بالليرة',
                      ),
                      DukkaniSegment(
                        value: PricingBasis.linkedUsd,
                        label: 'مرتبط بالدولار',
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('سعر البيع *', style: textTheme.titleSmall),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _sellPriceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: _pricingBasis == PricingBasis.fixedLira
                                    ? '0.00 ل.س'
                                    : '0.00 \$',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('تكلفة الشراء *', style: textTheme.titleSmall),
                            const SizedBox(height: 6),
                            TextField(
                              controller: _costPriceController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: _pricingBasis == PricingBasis.fixedLira
                                    ? '0.00 ل.س'
                                    : '0.00 \$',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: widget.isEdit ? 'حفظ التعديلات' : 'حفظ المنتج',
                onPressed: () => context.pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DropdownFieldBox extends StatelessWidget {
  const _DropdownFieldBox({
    required this.label,
    required this.value,
    required this.onTap,
    this.isPlaceholder = false,
  });

  final String label;
  final String value;
  final VoidCallback onTap;
  final bool isPlaceholder;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.titleSmall),
        const SizedBox(height: 6),
        Material(
          color: colors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            side: BorderSide(color: colors.border, width: 0.75),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    value,
                    style: textTheme.bodyLarge?.copyWith(
                      color: isPlaceholder
                          ? colors.textMuted
                          : colors.textPrimary,
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: colors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SheetOptionRow extends StatelessWidget {
  const _SheetOptionRow({
    this.icon,
    this.svgAsset,
    required this.label,
    required this.onTap,
  }) : assert(icon != null || svgAsset != null);

  final IconData? icon;
  final String? svgAsset;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        side: BorderSide(color: colors.border, width: 0.75),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: svgAsset != null ? 10 : AppSpacing.sm + 2,
          ),
          child: Row(
            children: [
              if (svgAsset != null)
                SvgPicture.asset(svgAsset!, width: 36, height: 36)
              else
                Icon(icon, color: colors.textPrimary, size: 20),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(label, style: textTheme.titleSmall),
              ),
              Icon(
                Icons.chevron_left_rounded,
                color: colors.textSecondary,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
