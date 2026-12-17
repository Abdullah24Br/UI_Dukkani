import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import 'dukkani_status_badge.dart';

/// Reusable RTL row for recent invoices, sales, purchases, returns, and debtor items.
class DukkaniTransactionTile extends StatelessWidget {
  const DukkaniTransactionTile({
    required this.title,
    required this.subtitle,
    required this.amountText,
    this.icon,
    this.svgAsset,
    this.badgeLabel,
    this.badgeTone,
    this.badgeBorderRadius,
    this.badgeMinWidth,
    this.iconTileSize,
    this.iconTileRadius,
    this.iconBackgroundColor,
    this.iconColor,
    this.amountColor,
    this.onTap,
    super.key,
  }) : assert(icon != null || svgAsset != null);

  final String title;
  final String subtitle;
  final String amountText;
  final IconData? icon;
  final String? svgAsset;
  final String? badgeLabel;
  final DukkaniBadgeTone? badgeTone;
  final double? badgeBorderRadius;
  final double? badgeMinWidth;
  final double? iconTileSize;
  final double? iconTileRadius;
  final Color? iconBackgroundColor;
  final Color? iconColor;
  final Color? amountColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final resolvedIconColor = iconColor ?? colors.textPrimary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: [
            Container(
              width: iconTileSize ?? AppSpacing.iconTileSize,
              height: iconTileSize ?? AppSpacing.iconTileSize,
              decoration: BoxDecoration(
                color: iconBackgroundColor ?? colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(
                  iconTileRadius ?? AppSpacing.radiusMd,
                ),
              ),
              alignment: Alignment.center,
              child: svgAsset != null
                  ? SvgPicture.asset(
                      svgAsset!,
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        resolvedIconColor,
                        BlendMode.srcIn,
                      ),
                    )
                  : Icon(
                      icon,
                      color: resolvedIconColor,
                      size: 20,
                    ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amountText,
                  style: textTheme.titleSmall?.copyWith(
                    color: amountColor ?? colors.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (badgeLabel != null && badgeTone != null) ...[
                  const SizedBox(height: 4),
                  DukkaniStatusBadge(
                    label: badgeLabel!,
                    tone: badgeTone!,
                    borderRadius: badgeBorderRadius,
                    minWidth: badgeMinWidth,
                  ),
                ] else if (badgeLabel != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    badgeLabel!,
                    style: textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
