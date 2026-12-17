import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// Top header for the Home screen featuring title, notification bell, and date pill.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    required this.dateLabel,
    this.hasUnreadNotifications = true,
    this.onNotificationsTap,
    this.onDateTap,
    super.key,
  });

  final String dateLabel;
  final bool hasUnreadNotifications;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onDateTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            'الرئيسية',
            style: textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        _HeaderChip(
          onTap: onNotificationsTap,
          padding: EdgeInsets.zero,
          width: 34,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              SvgPicture.asset(
                'assets/home/icon_bell.svg',
                width: 19,
                height: 19,
                colorFilter: ColorFilter.mode(
                  colors.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
              if (hasUnreadNotifications)
                PositionedDirectional(
                  top: -1,
                  start: -1,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration: BoxDecoration(
                      color: colors.notificationDot,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        _HeaderChip(
          onTap: onDateTap,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/home/icon_calendar.svg',
                width: 15,
                height: 15,
                colorFilter: ColorFilter.mode(
                  colors.textPrimary,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                dateLabel,
                style: textTheme.bodySmall?.copyWith(
                  color: colors.textPrimary,
                  fontWeight: FontWeight.w500,
                  fontSize: 11.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeaderChip extends StatelessWidget {
  const _HeaderChip({
    required this.child,
    required this.padding,
    this.width,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double? width;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: isDark
            ? BorderSide(color: colors.border, width: 0.75)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: width,
          height: 32,
          padding: padding,
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}
