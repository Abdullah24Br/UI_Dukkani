import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Filter option item for [OptionFilterSheet].
class FilterRadioOption {
  const FilterRadioOption({
    required this.label,
    this.textColor,
  });

  final String label;
  final Color? textColor;
}

/// Shared radio-selection filter sheet for Payment Status (`03.03`/`05.03`) and Return Type (`06.03`).
class OptionFilterSheet extends StatefulWidget {
  const OptionFilterSheet({
    required this.title,
    required this.options,
    required this.initialSelection,
    super.key,
  });

  final String title;
  final List<FilterRadioOption> options;
  final String initialSelection;

  static Future<String?> showPaymentStatus(
    BuildContext context, {
    required bool isPurchase,
    required String initialSelection,
  }) {
    final colors = context.dukkaniColors;
    return showDukkaniBottomSheet<String>(
      context: context,
      builder: (_) => OptionFilterSheet(
        title: 'حالة الدفع',
        initialSelection: initialSelection,
        options: [
          const FilterRadioOption(label: 'كل الحالات'),
          FilterRadioOption(label: 'مدفوع', textColor: colors.successText),
          FilterRadioOption(label: 'جزئي', textColor: colors.warningText),
          FilterRadioOption(
            label: isPurchase ? 'آجل' : 'دين',
            textColor: colors.dangerText,
          ),
        ],
      ),
    );
  }

  static Future<String?> showReturnType(
    BuildContext context, {
    required String initialSelection,
  }) {
    final colors = context.dukkaniColors;
    return showDukkaniBottomSheet<String>(
      context: context,
      builder: (_) => OptionFilterSheet(
        title: 'نوع المرتجع',
        initialSelection: initialSelection,
        options: [
          const FilterRadioOption(label: 'كل الأنواع'),
          const FilterRadioOption(label: 'مرتجع بيع'),
          const FilterRadioOption(label: 'مرتجع شراء'),
          FilterRadioOption(label: 'مرتجع مستقل', textColor: colors.warningText),
          FilterRadioOption(label: 'استبدال', textColor: colors.successText),
        ],
      ),
    );
  }

  @override
  State<OptionFilterSheet> createState() => _OptionFilterSheetState();
}

class _OptionFilterSheetState extends State<OptionFilterSheet> {
  late String _selected = widget.initialSelection;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      title: widget.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...widget.options.map((option) {
            final isSelected = option.label == _selected;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
              child: Material(
                color: colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  side: BorderSide(color: colors.border, width: 0.75),
                ),
                child: InkWell(
                  onTap: () => setState(() => _selected = option.label),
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
                          option.label,
                          style: textTheme.titleMedium?.copyWith(
                            color: option.textColor ?? colors.textPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? colors.primary
                                  : colors.surfaceElevated,
                              width: isSelected ? 2 : 1.5,
                            ),
                          ),
                          alignment: Alignment.center,
                          child: isSelected
                              ? Container(
                                  width: 11,
                                  height: 11,
                                  decoration: BoxDecoration(
                                    color: colors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
          const SizedBox(height: AppSpacing.sm),
          DukkaniPrimaryButton(
            label: 'عرض النتائج',
            onPressed: () => Navigator.of(context).pop(_selected),
          ),
        ],
      ),
    );
  }
}
