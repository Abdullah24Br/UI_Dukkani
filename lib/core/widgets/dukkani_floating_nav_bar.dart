import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Item metadata for [DukkaniFloatingNavBar].
class DukkaniNavItem {
  const DukkaniNavItem({
    required this.svgAsset,
    required this.label,
  });

  final String svgAsset;
  final String label;
}

/// Floating pill bottom navigation bar matching the Dukkani Light and Dark mockups.
class DukkaniFloatingNavBar extends StatelessWidget {
  const DukkaniFloatingNavBar({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const List<DukkaniNavItem> items = [
    DukkaniNavItem(
      svgAsset: 'assets/home/nav_home.svg',
      label: 'الرئيسية',
    ),
    DukkaniNavItem(
      svgAsset: 'assets/home/nav_products.svg',
      label: 'المنتجات',
    ),
    DukkaniNavItem(
      svgAsset: 'assets/home/nav_invoices.svg',
      label: 'الفواتير',
    ),
    DukkaniNavItem(
      svgAsset: 'assets/home/nav_debts.svg',
      label: 'الديون',
    ),
    DukkaniNavItem(
      svgAsset: 'assets/home/nav_more.svg',
      label: 'المزيد',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          AppSpacing.sm,
        ),
        child: Container(
          height: 58,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
            border: Border.all(color: colors.border, width: 0.75),
            boxShadow: AppSpacing.floatingNavShadows(colors.navBarShadow),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = index == currentIndex;

              return Semantics(
                label: item.label,
                selected: isSelected,
                button: true,
                child: Tooltip(
                  message: item.label,
                  child: InkResponse(
                    onTap: () => onTap(index),
                    radius: 26,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOutCubic,
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color:
                            isSelected ? colors.primary : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        item.svgAsset,
                        width: 20,
                        height: 20,
                        colorFilter: ColorFilter.mode(
                          isSelected ? colors.onPrimary : colors.textPrimary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
