import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';
import 'debtor_preview_banner.dart';

enum PaymentKind { partial, full }

enum PaymentMethod { cash, shamCash }

/// Record Payment bottom sheet (`07.03 _ الديون/تسجيل تسديد.png`).
class RecordPaymentSheet extends StatefulWidget {
  const RecordPaymentSheet({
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
      builder: (_) => RecordPaymentSheet(
        debtorName: debtorName,
        currentBalance: currentBalance,
      ),
    );
  }

  @override
  State<RecordPaymentSheet> createState() => _RecordPaymentSheetState();
}

class _RecordPaymentSheetState extends State<RecordPaymentSheet> {
  PaymentKind _kind = PaymentKind.partial;
  PaymentMethod _method = PaymentMethod.cash;
  final TextEditingController _amountController =
      TextEditingController(text: '1,500');

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return DukkaniBottomSheetScaffold(
      title: 'تسجيل تسديد',
      titleIcon: Icons.check_circle_outline_rounded,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DebtorPreviewBanner(
            name: widget.debtorName,
            currentBalance: widget.currentBalance,
          ),
          const SizedBox(height: AppSpacing.md),
          Text('نوع التسديد', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          DukkaniSegmentedControl<PaymentKind>(
            selectedValue: _kind,
            showCheckOnSelected: true,
            onChanged: (v) => setState(() => _kind = v),
            segments: const [
              DukkaniSegment(value: PaymentKind.partial, label: 'تسديد جزئي'),
              DukkaniSegment(value: PaymentKind.full, label: 'تسديد كامل'),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Text('مبلغ التسديد', style: textTheme.titleSmall),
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
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'ل.س',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 16,
                        color: colors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text('وسيلة الدفع', style: textTheme.titleSmall),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: _PaymentMethodTile(
                  label: 'نقدي',
                  icon: Icons.payments_outlined,
                  isSelected: _method == PaymentMethod.cash,
                  onTap: () => setState(() => _method = PaymentMethod.cash),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _PaymentMethodTile(
                  label: 'شام كاش',
                  icon: Icons.account_balance_wallet_outlined,
                  isSelected: _method == PaymentMethod.shamCash,
                  onTap: () => setState(() => _method = PaymentMethod.shamCash),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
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
                  'يُحتسب التسديد بالعملة وسعر الصرف المطبق.',
                  style: textTheme.bodySmall,
                ),
              ),
            ],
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
                  '6,900 ل.س',
                  style: textTheme.titleLarge?.copyWith(
                    color: colors.successText,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          DukkaniPrimaryButton(
            label: 'تأكيد التسديد',
            icon: Icons.check_rounded,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

class _PaymentMethodTile extends StatelessWidget {
  const _PaymentMethodTile({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: isSelected ? colors.primarySoft : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        side: BorderSide(
          color: isSelected ? colors.primary : colors.border,
          width: isSelected ? 1.25 : 0.75,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Row(
            children: [
              Icon(icon, size: 19, color: colors.textPrimary),
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (isSelected)
                Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: colors.textPrimary,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
