import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// Standardized labeled text field shared by AddDebtorScreen and EditDebtorScreen.
class DebtorFormField extends StatelessWidget {
  const DebtorFormField({
    required this.label,
    required this.icon,
    this.controller,
    this.hintText,
    this.isRequired = false,
    this.keyboardType,
    this.maxLines = 1,
    this.trailingWidget,
    super.key,
  });

  final String label;
  final IconData icon;
  final TextEditingController? controller;
  final String? hintText;
  final bool isRequired;
  final TextInputType? keyboardType;
  final int maxLines;
  final Widget? trailingWidget;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            if (isRequired) ...[
              const SizedBox(width: 4),
              Text(
                '*',
                style: textTheme.titleSmall?.copyWith(
                  color: colors.dangerStrong,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: colors.border, width: 0.75),
          ),
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: maxLines > 1 ? AppSpacing.sm : 4,
          ),
          child: Row(
            crossAxisAlignment: maxLines > 1
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(top: maxLines > 1 ? 6 : 0),
                child: Icon(icon, size: 19, color: colors.textSecondary),
              ),
              const SizedBox(width: AppSpacing.xs + 2),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: keyboardType,
                  maxLines: maxLines,
                  style: textTheme.bodyLarge,
                  decoration: InputDecoration(
                    hintText: hintText,
                    hintStyle: textTheme.bodyMedium?.copyWith(
                      color: colors.textMuted,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                ),
              ),
              if (trailingWidget != null) ...[
                const SizedBox(width: AppSpacing.xs),
                trailingWidget!,
              ],
            ],
          ),
        ),
      ],
    );
  }
}
