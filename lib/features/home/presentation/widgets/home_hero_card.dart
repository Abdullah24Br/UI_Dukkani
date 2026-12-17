import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

/// Hero banner displaying store greeting and the primary barcode scan action.
///
/// Adapts between Light (`#FCD24F` container + white CTA) and Dark (`#1D1D1D`
/// container + `#FCD24F` CTA) matching `01.01/V2.png` and `90.117/Dark.png`.
class HomeHeroCard extends StatelessWidget {
  const HomeHeroCard({
    required this.ownerName,
    required this.storeName,
    required this.onScanBarcodeTap,
    super.key,
  });

  final String ownerName;
  final String storeName;
  final VoidCallback onScanBarcodeTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final outerColor = isDark ? colors.surface : colors.primary;
    final innerColor = isDark ? colors.primary : colors.surface;
    final greetingColor = isDark
        ? colors.textSecondary
        : colors.onPrimary.withValues(alpha: 0.85);
    final storeColor = isDark ? colors.textPrimary : colors.onPrimary;
    final ctaSubtitleColor = isDark
        ? colors.onPrimary.withValues(alpha: 0.78)
        : colors.onPrimary.withValues(alpha: 0.82);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 12),
      decoration: BoxDecoration(
        color: outerColor,
        borderRadius: BorderRadius.circular(20),
        border: isDark
            ? Border.all(color: colors.border, width: 0.75)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'مرحبا ، $ownerName',
                  style: textTheme.bodyMedium?.copyWith(
                    color: greetingColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  storeName,
                  style: textTheme.headlineSmall?.copyWith(
                    color: storeColor,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Material(
            color: innerColor,
            borderRadius: BorderRadius.circular(15),
            child: InkWell(
              onTap: onScanBarcodeTap,
              borderRadius: BorderRadius.circular(15),
              child: Container(
                height: 70,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isDark
                            ? colors.onPrimary.withValues(alpha: 0.08)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        'assets/home/icon_barcode.svg',
                        width: 26,
                        height: 26,
                        colorFilter: ColorFilter.mode(
                          colors.onPrimary,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'مسح الباركود',
                            style: textTheme.titleMedium?.copyWith(
                              color: colors.onPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'ابدأ عملية بيع جديدة',
                            style: textTheme.bodySmall?.copyWith(
                              color: ctaSubtitleColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SvgPicture.asset(
                      'assets/home/icon_chevron_left.svg',
                      width: 16,
                      height: 16,
                      colorFilter: ColorFilter.mode(
                        colors.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
