import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';
import 'debtor_preview_banner.dart';

enum ForgivenessType { partial, full }

/// Debt Forgiveness bottom sheet (`07.04 _ الديون/إعفاء من الدين.png`).
class DebtForgivenessSheet extends StatefulWidget {
  const DebtForgivenessSheet({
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
      builder: (_) => DebtForgivenessSheet(
        debtorName: debtorName,
        currentBalance: currentBalance,
      ),
    );
  }

  @override
  State<DebtForgivenessSheet> createState() => _DebtForgivenessSheetState();
}

class _DebtForgivenessSheetState extends State<DebtForgivenessSheet> {
  ForgivenessType _type = ForgivenessType.partial;
  final TextEditingController _amountController =
      TextEditingController(text: '400');
  final TextEditingController _reasonController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      title: 'إعفاء من الدين',
      titleIcon: Icons.favorite_border_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DebtorPreviewBanner(
            name: widget.debtorName,
            currentBalance: widget.currentBalance,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('نوع الإعفاء', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          DukkaniSegmentedControl<ForgivenessType>(
            selectedValue: _type,
            showCheckOnSelected: true,
            onChanged: (v) => setState(() => _type = v),
            segments: const [
              DukkaniSegment(
                value: ForgivenessType.partial,
                label: 'إعفاء جزئي',
              ),
              DukkaniSegment(
                value: ForgivenessType.full,
                label: 'إعفاء كامل',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text('مبلغ الإعفاء', style: textTheme.titleSmall),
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
          Text('سبب الإعفاء (اختياري)', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          TextField(
            controller: _reasonController,
            decoration: const InputDecoration(
              hintText: 'اكتب سبب الإعفاء...',
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            decoration: BoxDecoration(
              color: colors.successBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'الدين المتبقي',
                  style: textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '8,000 ل.س',
                  style: textTheme.titleLarge?.copyWith(
                    color: colors.successText,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs + 2,
            ),
            decoration: BoxDecoration(
              color: colors.warningBg,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.warning_amber_rounded,
                  size: 16,
                  color: colors.warningText,
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    'الإعفاء يُسجل خسارة مستقلة ولا يُحتسب تحصيلًا نقديًا.',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.warningText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          DukkaniPrimaryButton(
            label: 'تأكيد الإعفاء',
            icon: Icons.check_rounded,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
