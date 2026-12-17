import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Semantic tone options for [DukkaniStatusBadge].
enum DukkaniBadgeTone {
  success,
  warning,
  danger,
  neutral,
}

/// Pill-shaped semantic status badge used across invoices, returns, and debts.
class DukkaniStatusBadge extends StatelessWidget {
  const DukkaniStatusBadge({
    required this.label,
    required this.tone,
    this.leadingIcon,
    this.borderRadius,
    this.minWidth,
    super.key,
  });

  final String label;
  final DukkaniBadgeTone tone;
  final IconData? leadingIcon;
  final double? borderRadius;
  final double? minWidth;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final (bg, fg) = switch (tone) {
      DukkaniBadgeTone.success => (colors.successBg, colors.successText),
      DukkaniBadgeTone.warning => (colors.warningBg, colors.warningText),
      DukkaniBadgeTone.danger => (colors.dangerBg, colors.dangerText),
      DukkaniBadgeTone.neutral => (colors.surfaceSubtle, colors.textSecondary),
    };

    return Container(
      constraints: minWidth != null ? BoxConstraints(minWidth: minWidth!) : null,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius:
            BorderRadius.circular(borderRadius ?? AppSpacing.radiusPill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leadingIcon != null) ...[
            Icon(leadingIcon, size: 12, color: fg),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fg,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
