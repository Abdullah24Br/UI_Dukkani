import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_transaction_tile.dart';
import '../widgets/debt_forgiveness_sheet.dart';
import '../widgets/debtor_options_sheet.dart';
import '../widgets/record_debt_sheet.dart';
import '../widgets/record_payment_sheet.dart';

/// Debtor Details screen (`90.111/تفاصيل المدين.png`).
class DebtorDetailsScreen extends StatelessWidget {
  const DebtorDetailsScreen({required this.debtorId, super.key});

  final String debtorId;

  static const List<_LedgerMovement> _movements = [
    _LedgerMovement(
      title: 'فاتورة بيع #1050',
      date: '10 ديسمبر · 10:12',
      amount: '+3,100 ل.س',
      balance: 'الرصيد: 8,400',
      isDebit: true,
      icon: Icons.receipt_long_outlined,
    ),
    _LedgerMovement(
      title: 'مرتجع بيع',
      date: '10 ديسمبر · 09:45',
      amount: '-300 ل.س',
      balance: 'الرصيد: 5,300',
      isDebit: false,
      icon: Icons.undo_rounded,
    ),
    _LedgerMovement(
      title: 'إعفاء جزئي',
      date: '9 ديسمبر · 17:20',
      amount: '-200 ل.س',
      balance: 'الرصيد: 5,600',
      isDebit: false,
      icon: Icons.favorite_border_rounded,
    ),
    _LedgerMovement(
      title: 'تسديد نقدي',
      date: '9 ديسمبر · 14:15',
      amount: '-1,000 ل.س',
      balance: 'الرصيد: 5,800',
      isDebit: false,
      icon: Icons.check_circle_outline_rounded,
    ),
    _LedgerMovement(
      title: 'فاتورة بيع #1028',
      date: '9 ديسمبر · 11:10',
      amount: '+2,600 ل.س',
      balance: 'الرصيد: 6,800',
      isDebit: true,
      icon: Icons.receipt_long_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xl,
          ),
          children: [
            Row(
              children: [
                DukkaniIconCircleButton(
                  icon: Icons.arrow_back_rounded,
                  onTap: () => context.pop(),
                ),
                Expanded(
                  child: Text(
                    'تفاصيل المدين',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                DukkaniIconCircleButton(
                  icon: Icons.more_horiz_rounded,
                  onTap: () async {
                    final action = await DebtorOptionsSheet.show(context);
                    if (!context.mounted) return;
                    if (action == DebtorMenuAction.edit) {
                      context.push(AppRoutes.editDebtorPath(debtorId));
                    } else if (action == DebtorMenuAction.statement) {
                      context.push(AppRoutes.accountStatementPath(debtorId));
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: colors.surfaceSubtle,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Icon(
                    Icons.person_outline_rounded,
                    color: colors.textPrimary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'أبو سامر الحلبي',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text('مدين منذ 7 ديسمبر', style: textTheme.bodySmall),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الرصيد المستحق',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.onPrimary.withValues(alpha: 0.8),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '8,400',
                              style: textTheme.headlineLarge?.copyWith(
                                color: colors.onPrimary,
                                fontSize: 28,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'ل.س',
                              style: textTheme.bodyMedium?.copyWith(
                                color: colors.onPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(
                      Icons.account_balance_wallet_outlined,
                      color: colors.textPrimary,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Row(
              children: [
                Expanded(
                  child: _ActionTileButton(
                    icon: Icons.check_circle_outline_rounded,
                    label: 'تسجيل تسديد',
                    isPrimary: true,
                    onTap: () => RecordPaymentSheet.show(context),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _ActionTileButton(
                    icon: Icons.post_add_rounded,
                    label: 'تسجيل دين',
                    onTap: () => RecordDebtSheet.show(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs + 2),
            Row(
              children: [
                Expanded(
                  child: _ActionTileButton(
                    icon: Icons.description_outlined,
                    label: 'كشف الحساب',
                    onTap: () =>
                        context.push(AppRoutes.accountStatementPath(debtorId)),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _ActionTileButton(
                    icon: Icons.favorite_border_rounded,
                    label: 'إعفاء من الدين',
                    onTap: () => DebtForgivenessSheet.show(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'سجل الحركات',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.sm,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    border: Border.all(color: colors.border, width: 0.75),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'كل الحركات',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        Icons.tune_rounded,
                        size: 15,
                        color: colors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _movements.length,
              separatorBuilder: (context, index) => Divider(
                color: colors.border,
                height: 1,
              ),
              itemBuilder: (context, index) {
                final item = _movements[index];
                return DukkaniTransactionTile(
                  title: item.title,
                  subtitle: item.date,
                  amountText: item.amount,
                  amountColor:
                      item.isDebit ? colors.dangerText : colors.successText,
                  badgeLabel: item.balance,
                  icon: item.icon,
                  onTap: () => context.push(
                    AppRoutes.debtMovementDetailsPath(debtorId, 'm-$index'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionTileButton extends StatelessWidget {
  const _ActionTileButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: isPrimary ? colors.primary : colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        side: isPrimary
            ? BorderSide.none
            : BorderSide(color: colors.border, width: 0.75),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: SizedBox(
          height: 46,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                color: isPrimary ? colors.onPrimary : colors.textPrimary,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                label,
                style: textTheme.titleSmall?.copyWith(
                  color: isPrimary ? colors.onPrimary : colors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LedgerMovement {
  const _LedgerMovement({
    required this.title,
    required this.date,
    required this.amount,
    required this.balance,
    required this.isDebit,
    required this.icon,
  });

  final String title;
  final String date;
  final String amount;
  final String balance;
  final bool isDebit;
  final IconData icon;
}
