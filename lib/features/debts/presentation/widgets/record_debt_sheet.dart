import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';
import 'debtor_preview_banner.dart';

enum DebtEntryType { previousDebt, newLoan }

/// Record Debt bottom sheet (`07.02 _ الديون/تسجيل دين.png`).
class RecordDebtSheet extends StatefulWidget {
  const RecordDebtSheet({
    this.debtorName = 'أبو سامر الحلبي',
    this.currentBalance = '8,400 ل.س',
    super.key,
  });

  final String debtorName;
  final String currentBalance;

  static Future<void> show(
    BuildContext context, {
    String debtorName = 'أبو سامر الحلبي',
    String currentBalance = '8,400 ل.س',
  }) {
    return showDukkaniBottomSheet<void>(
      context: context,
      builder: (_) => RecordDebtSheet(
        debtorName: debtorName,
        currentBalance: currentBalance,
      ),
    );
  }

  @override
  State<RecordDebtSheet> createState() => _RecordDebtSheetState();
}

class _RecordDebtSheetState extends State<RecordDebtSheet> {
  DebtEntryType _type = DebtEntryType.previousDebt;
  final TextEditingController _amountController =
      TextEditingController(text: '500');
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      title: 'تسجيل دين',
      titleIcon: Icons.post_add_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DebtorPreviewBanner(
            name: widget.debtorName,
            currentBalance: widget.currentBalance,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('نوع الدين', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          DukkaniSegmentedControl<DebtEntryType>(
            selectedValue: _type,
            showCheckOnSelected: true,
            onChanged: (v) => setState(() => _type = v),
            segments: const [
              DukkaniSegment(
                value: DebtEntryType.previousDebt,
                label: 'دين سابق',
              ),
              DukkaniSegment(
                value: DebtEntryType.newLoan,
                label: 'إقراض جديد',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 16,
                color: colors.textSecondary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'الدين السابق لا يؤثر على المبيعات أو الصندوق.',
                  style: textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text('مبلغ الدين', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: colors.border, width: 0.75),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    style: textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      filled: false,
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(horizontal: 6),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceSubtle,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  ),
                  child: Text(
                    'ل.س',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('الملاحظات (اختياري)', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            controller: _notesController,
            decoration: const InputDecoration(
              hintText: 'أضف تفاصيل الدين...',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            decoration: BoxDecoration(
              color: colors.surfaceSubtle,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الرصيد بعد العملية',
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '8,900 ل.س',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          DukkaniPrimaryButton(
            label: 'تسجيل الدين',
            icon: Icons.check_rounded,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
