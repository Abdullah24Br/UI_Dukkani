import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

/// Pill-shaped segmented toggle matching Invoices tabs, Exchange Rate, and Debt sheets.
class DukkaniSegmentedControl<T> extends StatelessWidget {
  const DukkaniSegmentedControl({
    required this.segments,
    required this.selectedValue,
    required this.onChanged,
    this.showCheckOnSelected = false,
    super.key,
  });

  final List<DukkaniSegment<T>> segments;
  final T selectedValue;
  final ValueChanged<T> onChanged;
  final bool showCheckOnSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.surfaceSubtle,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        children: segments.map((segment) {
          final isSelected = segment.value == selectedValue;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(segment.value),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected
                      ? (isDark ? colors.primarySoft : colors.surface)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd - 2),
                  border: isSelected && isDark
                      ? Border.all(color: colors.primary, width: 1)
                      : null,
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (showCheckOnSelected && isSelected) ...[
                      Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: isDark ? colors.primary : colors.textPrimary,
                      ),
                      const SizedBox(width: 6),
                    ],
                    Text(
                      segment.label,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isSelected
                            ? (isDark ? colors.primary : colors.textPrimary)
                            : colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

/// Option item for [DukkaniSegmentedControl].
class DukkaniSegment<T> {
  const DukkaniSegment({
    required this.value,
    required this.label,
  });

  final T value;
  final String label;
}
