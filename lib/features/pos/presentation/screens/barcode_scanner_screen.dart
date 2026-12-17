import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_barcode_icon.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Barcode Scanner POS screen (`02.01` Compact, `02.02` Expanded, `02.03` Unknown, `02.04` Manual).
class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  bool _isExpanded = false;
  bool _flashOn = false;

  static const List<_ScannedItem> _items = [
    _ScannedItem(name: 'حليب كامل الدسم', price: '35 ل.س / قطعة', qty: 2),
    _ScannedItem(name: 'سكر أبيض 1 كغ', price: '42 ل.س / قطعة', qty: 1),
    _ScannedItem(name: 'أرز 1 كغ', price: '55 ل.س / قطعة', qty: 3),
    _ScannedItem(name: 'شاي أسود', price: '48 ل.س / قطعة', qty: 2),
    _ScannedItem(name: 'مياه معدنية', price: '8 ل.س / قطعة', qty: 6),
    _ScannedItem(name: 'زيت نباتي', price: '90 ل.س / قطعة', qty: 1),
  ];

  void _showManualBarcodeSheet() {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (_) => const _ManualBarcodeEntrySheet(),
    );
  }

  void _showUnknownBarcodeSheet() {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (_) => const _UnknownBarcodeSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: const Color(0xFF1D1D1D),
      body: Stack(
        children: [
          // Simulated shelf camera backdrop SVG (Replace with live preview)
          Positioned.fill(
            child: SvgPicture.asset(
              'assets/scanner/camera_preview_bg.svg',
              fit: BoxFit.cover,
            ),
          ),

          // Header + Viewfinder + Guidance + Added Toast
          Positioned.fill(
            child: SafeArea(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.lg,
                      AppSpacing.sm,
                      AppSpacing.lg,
                      AppSpacing.xs,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _DarkOverlayButton(
                          onTap: () => context.pop(),
                          borderRadius: 14,
                          child: SvgPicture.asset(
                            'assets/scanner/icon_back.svg',
                            width: 24,
                            height: 24,
                          ),
                        ),
                        Text(
                          'مسح الباركود',
                          style: textTheme.headlineSmall?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        _DarkOverlayButton(
                          onTap: () => setState(() => _flashOn = !_flashOn),
                          borderRadius: 14,
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'فلاش',
                                style: textTheme.bodySmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 6),
                              SvgPicture.asset(
                                'assets/scanner/icon_flash.svg',
                                width: 22,
                                height: 22,
                                colorFilter: ColorFilter.mode(
                                  _flashOn ? colors.primary : Colors.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: _isExpanded ? 280 : 270,
                        left: AppSpacing.md,
                        right: AppSpacing.md,
                      ),
                      child: Center(
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_isExpanded)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: AppSpacing.md,
                                    vertical: AppSpacing.xs,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2C2C2C),
                                    borderRadius: BorderRadius.circular(
                                      AppSpacing.radiusPill,
                                    ),
                                  ),
                                  child: Text(
                                    'المسح متوقف مؤقتًا',
                                    style: textTheme.bodySmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                )
                              else ...[
                                GestureDetector(
                                  onTap: _showUnknownBarcodeSheet,
                                  child: SvgPicture.asset(
                                    'assets/scanner/viewfinder.svg',
                                    width: 294,
                                    height: 167,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'وجّه الكاميرا نحو الباركود',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.92),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Container(
                                  height: 34,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE3F2EA),
                                    borderRadius: BorderRadius.circular(17),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/scanner/icon_check.svg',
                                        width: 15,
                                        height: 15,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        'تمت إضافة المنتج',
                                        style: textTheme.labelMedium?.copyWith(
                                          color: const Color(0xFF1F6B43),
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Scanner Tray (Compact or Expanded)
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!_isExpanded)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _DarkOverlayButton(
                          onTap: _showUnknownBarcodeSheet,
                          borderRadius: 13,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SvgPicture.asset(
                                'assets/scanner/icon_undo.svg',
                                width: 20,
                                height: 20,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'تراجع عن آخر مسح',
                                style: textTheme.bodySmall?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        _DarkOverlayButton(
                          onTap: _showManualBarcodeSheet,
                          borderRadius: 14,
                          child: SvgPicture.asset(
                            'assets/scanner/icon_keyboard.svg',
                            width: 22,
                            height: 22,
                          ),
                        ),
                      ],
                    ),
                  ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: colors.background,
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(AppSpacing.radiusSheet),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    10,
                    AppSpacing.lg,
                    AppSpacing.lg,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: AppSpacing.sheetHandleWidth,
                        height: AppSpacing.sheetHandleHeight,
                        decoration: BoxDecoration(
                          color: isDark
                              ? colors.surfaceElevated
                              : const Color(0xFFD1CEC5),
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusPill),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _isExpanded ? 'المنتجات الممسوحة' : 'آخر منتج',
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '20 قطعة · 8 أصناف',
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                          Material(
                            color: isDark
                                ? colors.surfaceElevated
                                : const Color(0xFFE8E3D8),
                            borderRadius: BorderRadius.circular(12),
                            child: InkWell(
                              onTap: () =>
                                  setState(() => _isExpanded = !_isExpanded),
                              borderRadius: BorderRadius.circular(12),
                              child: Container(
                                height: 42,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      _isExpanded ? 'تصغير' : 'عرض الكل',
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colors.textPrimary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Transform.rotate(
                                      angle: _isExpanded ? 3.14159 : 0,
                                      child: SvgPicture.asset(
                                        'assets/scanner/icon_chevron_up.svg',
                                        width: 16,
                                        height: 16,
                                        colorFilter: ColorFilter.mode(
                                          colors.textPrimary,
                                          BlendMode.srcIn,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (_isExpanded)
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxHeight: 280),
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: _items.length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: AppSpacing.xs),
                            itemBuilder: (context, index) => _ScannedItemCard(
                              item: _items[index],
                              highlighted: index == 0,
                            ),
                          ),
                        )
                      else
                        _ScannedItemCard(item: _items.first, highlighted: true),
                      const SizedBox(height: 14),
                      Divider(
                        height: 1,
                        thickness: 1,
                        color: colors.border,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'إجمالي الفاتورة',
                            style: textTheme.bodyLarge?.copyWith(
                              color: colors.textSecondary,
                            ),
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.baseline,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Text(
                                '624',
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'ل.س',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: colors.textPrimary,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () => context.push(AppRoutes.invoiceReview),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colors.primary,
                            foregroundColor: colors.onPrimary,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusLg),
                            ),
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Center(
                                child: Text(
                                  'متابعة البيع',
                                  style: textTheme.titleSmall?.copyWith(
                                    color: colors.onPrimary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional.centerEnd,
                                child: SvgPicture.asset(
                                  'assets/scanner/icon_arrow_left.svg',
                                  width: 20,
                                  height: 20,
                                  colorFilter: ColorFilter.mode(
                                    colors.onPrimary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScannedItemCard extends StatelessWidget {
  const _ScannedItemCard({
    required this.item,
    this.highlighted = false,
  });

  final _ScannedItem item;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: highlighted ? colors.primary : colors.border,
          width: highlighted ? 1.5 : 0.75,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(item.price, style: textTheme.bodySmall),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _StepperButton(
                svgAsset: 'assets/scanner/icon_minus.svg',
                backgroundColor:
                    isDark ? colors.surfaceSubtle : const Color(0xFFE8E3D8),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  '${item.qty}',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              _StepperButton(
                svgAsset: 'assets/scanner/icon_plus.svg',
                backgroundColor: colors.primarySoft,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.svgAsset,
    required this.backgroundColor,
  });

  final String svgAsset;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final textColor = context.dukkaniColors.textPrimary;
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      alignment: Alignment.center,
      child: SvgPicture.asset(
        svgAsset,
        width: 20,
        height: 20,
        colorFilter: ColorFilter.mode(textColor, BlendMode.srcIn),
      ),
    );
  }
}

class _DarkOverlayButton extends StatelessWidget {
  const _DarkOverlayButton({
    required this.child,
    required this.onTap,
    this.padding,
    this.borderRadius = 14,
  });

  final Widget child;
  final VoidCallback onTap;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xEB292C30),
      borderRadius: BorderRadius.circular(borderRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: Container(
          height: 44,
          constraints: const BoxConstraints(minWidth: 44),
          padding: padding,
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}

class _ManualBarcodeEntrySheet extends StatelessWidget {
  const _ManualBarcodeEntrySheet();

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      title: 'إدخال الباركود',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'أدخل رقم الباركود للبحث عن المنتج.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.sm),
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: colors.primary, width: 1.25),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '6291041500213',
                    textDirection: TextDirection.ltr,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                DukkaniBarcodeIcon(size: 20, color: colors.textPrimary),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          DukkaniPrimaryButton(
            label: 'بحث عن المنتج',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _UnknownBarcodeSheet extends StatelessWidget {
  const _UnknownBarcodeSheet();

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      title: 'باركود غير معروف',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: colors.border, width: 0.75),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('الباركود', style: textTheme.bodySmall),
                Text(
                  '6291041500220',
                  textDirection: TextDirection.ltr,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: colors.warningBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Text(
              'المنتج غير مسجل في قاعدة البيانات المحلية.',
              style: textTheme.bodySmall?.copyWith(
                color: colors.warningText,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          DukkaniPrimaryButton(
            label: 'البحث اليدوي عن المنتج',
            backgroundColor: colors.surface,
            foregroundColor: colors.textPrimary,
            borderColor: colors.border,
            onPressed: () => Navigator.of(context).pop(),
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          DukkaniPrimaryButton(
            label: 'إضافة منتج جديد',
            onPressed: () {
              Navigator.of(context).pop();
              context.push(AppRoutes.addProductPath);
            },
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          DukkaniPrimaryButton(
            label: 'متابعة المسح',
            backgroundColor: colors.surface,
            foregroundColor: colors.textPrimary,
            borderColor: colors.border,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _ScannedItem {
  const _ScannedItem({
    required this.name,
    required this.price,
    required this.qty,
  });

  final String name;
  final String price;
  final int qty;
}
