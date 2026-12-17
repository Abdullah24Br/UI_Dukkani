import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Date range filter sheet (`03.02`, `05.02`, `06.02` / `90.71`, `90.75`, `90.80`).
class DateRangeFilterSheet extends StatefulWidget {
  const DateRangeFilterSheet({
    this.initialSelection = 'اليوم',
    super.key,
  });

  final String initialSelection;

  static Future<String?> show(
    BuildContext context, {
    String initialSelection = 'اليوم',
  }) {
    return showDukkaniBottomSheet<String>(
      context: context,
      builder: (_) => DateRangeFilterSheet(initialSelection: initialSelection),
    );
  }

  @override
  State<DateRangeFilterSheet> createState() => _DateRangeFilterSheetState();
}

class _DateRangeFilterSheetState extends State<DateRangeFilterSheet> {
  late String _selected = widget.initialSelection;

  static const List<String> _presets = [
    'اليوم',
    'أمس',
    'آخر 7 أيام',
    'هذا الشهر',
    'كل التواريخ',
    'فترة مخصصة',
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      title: 'الفترة الزمنية',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _presets.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
              mainAxisExtent: 46,
            ),
            itemBuilder: (context, index) {
              final label = _presets[index];
              final isSelected = _selected == label;
              return Material(
                color: isSelected ? colors.primary : colors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  side: BorderSide(
                    color: isSelected ? colors.primary : colors.border,
                    width: 0.75,
                  ),
                ),
                child: InkWell(
                  onTap: () => setState(() => _selected = label),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  child: Center(
                    child: Text(
                      label,
                      style: textTheme.bodyLarge?.copyWith(
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        color:
                            isSelected ? colors.onPrimary : colors.textPrimary,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _DateFieldBox(
                  label: 'من تاريخ',
                  value: '01/12/2026',
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _DateFieldBox(
                  label: 'إلى تاريخ',
                  value: '11/12/2026',
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'اختر الفترة التي تريد عرض فواتيرها.',
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: AppSpacing.lg),
          DukkaniPrimaryButton(
            label: 'عرض النتائج',
            onPressed: () => Navigator.of(context).pop(_selected),
          ),
        ],
      ),
    );
  }
}

class _DateFieldBox extends StatelessWidget {
  const _DateFieldBox({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(
            color: colors.textPrimary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          height: 46,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: colors.border, width: 0.75),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: colors.textSecondary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
