import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_transaction_tile.dart';
import '../widgets/record_debt_sheet.dart';
import '../widgets/record_payment_sheet.dart';

/// Debts overview screen (`07.01 _ الديون/الديون.png` & Dark `90.120`).
class DebtsScreen extends StatelessWidget {
  const DebtsScreen({super.key});

  static const List<_DebtorItem> _debtors = [
    _DebtorItem(
      id: 'abu-samer',
      name: 'أبو سامر الحلبي',
      lastActivity: 'بيع بالدين · اليوم',
      amount: '8,400 ل.س',
    ),
    _DebtorItem(
      id: 'khalid-almunajjid',
      name: 'خالد المنجد',
      lastActivity: 'تسديد · اليوم',
      amount: '6,250 ل.س',
    ),
    _DebtorItem(
      id: 'mohammad-alali',
      name: 'محمد العلي',
      lastActivity: 'بيع بالدين · الأمس',
      amount: '4,750 ل.س',
    ),
    _DebtorItem(
      id: 'ahmad-alhasan',
      name: 'أحمد الحسن',
      lastActivity: 'دين يدوي · الأمس',
      amount: '3,100 ل.س',
    ),
    _DebtorItem(
      id: 'omar-alkhateeb',
      name: 'عمر الخطيب',
      lastActivity: 'تسديد · 8 ديسمبر',
      amount: '1,850 ل.س',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final heroBg = isDark ? colors.surface : colors.primary;
    final heroTitleColor = isDark
        ? colors.textSecondary
        : colors.onPrimary.withValues(alpha: 0.8);
    final heroAmountColor = isDark ? colors.primary : colors.onPrimary;
    final heroSubColor = isDark ? colors.textPrimary : colors.onPrimary;
    final heroDividerColor = isDark
        ? colors.border
        : colors.onPrimary.withValues(alpha: 0.25);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            108,
          ),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('الديون', style: textTheme.displaySmall),
                Material(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: InkWell(
                    onTap: () => context.push(AppRoutes.addDebtorPath),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs + 2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.person_add_alt_1_outlined,
                            size: 17,
                            color: colors.onPrimary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'إضافة مدين',
                            style: textTheme.titleSmall?.copyWith(
                              color: colors.onPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniSearchBar(
              hintText: 'ابحث عن مدين',
              trailingAction: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: colors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                child: Icon(
                  Icons.tune_rounded,
                  size: 18,
                  color: colors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: heroBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: isDark
                    ? Border.all(color: colors.border, width: 0.75)
                    : null,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'إجمالي الديون المستحقة',
                              style: textTheme.bodySmall?.copyWith(
                                color: heroTitleColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(
                                  '24,850',
                                  style: textTheme.headlineLarge?.copyWith(
                                    color: heroAmountColor,
                                    fontSize: 28,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'ل.س',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: heroSubColor,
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
                          color: isDark ? colors.surfaceSubtle : colors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Icon(
                          Icons.account_balance_wallet_outlined,
                          color: isDark ? colors.primary : colors.textPrimary,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Divider(color: heroDividerColor, height: 1),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'عدد المديونين',
                              style: textTheme.bodySmall?.copyWith(
                                color: heroTitleColor,
                              ),
                            ),
                            Text(
                              '6',
                              style: textTheme.titleLarge?.copyWith(
                                color: heroSubColor,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 30,
                        color: heroDividerColor,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'تسديدات اليوم',
                              style: textTheme.bodySmall?.copyWith(
                                color: heroTitleColor,
                              ),
                            ),
                            Text(
                              '2,350 ل.س',
                              style: textTheme.titleLarge?.copyWith(
                                color: heroSubColor,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            Row(
              children: [
                Expanded(
                  child: _DebtQuickActionButton(
                    icon: Icons.post_add_rounded,
                    label: 'تسجيل دين',
                    onTap: () => RecordDebtSheet.show(context),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: _DebtQuickActionButton(
                    icon: Icons.check_circle_outline_rounded,
                    iconColor: colors.successText,
                    label: 'تسجيل تسديد',
                    onTap: () => RecordPaymentSheet.show(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'المديونون',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                InkWell(
                  onTap: () => context.push(AppRoutes.archivedDebtorsPath),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: Container(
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
                          'النشطون',
                          style: textTheme.bodySmall?.copyWith(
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
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _debtors.length,
              separatorBuilder: (context, index) => Divider(
                color: colors.border,
                height: 1,
              ),
              itemBuilder: (context, index) {
                final debtor = _debtors[index];
                return DukkaniTransactionTile(
                  title: debtor.name,
                  subtitle: debtor.lastActivity,
                  amountText: debtor.amount,
                  badgeLabel: 'الرصيد المستحق',
                  icon: Icons.person_outline_rounded,
                  onTap: () =>
                      context.push(AppRoutes.debtorDetailsPath(debtor.id)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DebtQuickActionButton extends StatelessWidget {
  const _DebtQuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        side: BorderSide(color: colors.border, width: 0.75),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 19, color: iconColor ?? colors.textPrimary),
              const SizedBox(width: AppSpacing.xs),
              Text(
                label,
                style: textTheme.titleSmall?.copyWith(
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

class _DebtorItem {
  const _DebtorItem({
    required this.id,
    required this.name,
    required this.lastActivity,
    required this.amount,
  });

  final String id;
  final String name;
  final String lastActivity;
  final String amount;
}
