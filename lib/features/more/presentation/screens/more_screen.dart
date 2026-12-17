import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';

/// More & Settings hub screen (`09.03 _ الإعدادات والمزيد/المزيد.png` & Dark `90.121`).
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            Text('المزيد', style: textTheme.displaySmall),
            const SizedBox(height: AppSpacing.md),
            Material(
              color: isDark ? colors.surface : colors.primary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                side: isDark
                    ? BorderSide(color: colors.border, width: 0.75)
                    : BorderSide.none,
              ),
              child: InkWell(
                onTap: () => context.push(AppRoutes.storeInfoPath),
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isDark ? colors.surfaceSubtle : colors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Icon(
                          Icons.storefront_outlined,
                          color: isDark ? colors.primary : colors.textPrimary,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'سوبر ماركت الحي',
                              style: textTheme.titleLarge?.copyWith(
                                color: isDark
                                    ? colors.textPrimary
                                    : colors.onPrimary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'بيانات المحل',
                              style: textTheme.bodySmall?.copyWith(
                                color: isDark
                                    ? colors.textSecondary
                                    : colors.onPrimary.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_left_rounded,
                        color: isDark ? colors.textSecondary : colors.onPrimary,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'إدارة المحل',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.sm),
            _MoreMenuGroup(
              items: [
                _MoreMenuItem(
                  title: 'الصندوق والأرصدة',
                  subtitle: 'الأرصدة والحركات المالية',
                  icon: Icons.account_balance_wallet_outlined,
                  iconBg: isDark ? colors.surfaceSubtle : colors.primarySoft,
                  iconColor: isDark ? colors.primary : colors.textPrimary,
                  onTap: () => context.push(AppRoutes.cashBoxPath),
                ),
                _MoreMenuItem(
                  title: 'المصروفات',
                  subtitle: 'مصروفات المحل والشخصية',
                  icon: Icons.receipt_long_outlined,
                  iconBg: isDark ? colors.surfaceSubtle : colors.primarySoft,
                  iconColor: isDark ? colors.primary : colors.textPrimary,
                  onTap: () => context.push(AppRoutes.expensesPath),
                ),
                _MoreMenuItem(
                  title: 'الجرد',
                  subtitle: 'جرد الصندوق والمنتجات',
                  icon: Icons.fact_check_outlined,
                  iconBg: isDark ? colors.surfaceSubtle : colors.primarySoft,
                  iconColor: isDark ? colors.primary : colors.textPrimary,
                  onTap: () => context.push(AppRoutes.stocktakingPath),
                ),
                _MoreMenuItem(
                  title: 'التقارير والإحصائيات',
                  subtitle: 'أداء المحل والربحية',
                  icon: Icons.bar_chart_rounded,
                  iconBg: isDark ? colors.surfaceSubtle : colors.primarySoft,
                  iconColor: isDark ? colors.primary : colors.textPrimary,
                  onTap: () => context.push(AppRoutes.reportsPath),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'التطبيق والبيانات',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.sm),
            _MoreMenuGroup(
              items: [
                _MoreMenuItem(
                  title: 'النسخ الاحتياطي والاستعادة',
                  subtitle: 'حفظ بيانات المحل واستعادتها',
                  icon: Icons.storage_rounded,
                  iconBg: colors.surfaceSubtle,
                  iconColor: isDark ? colors.primary : colors.textPrimary,
                  onTap: () => context.push(AppRoutes.backupPath),
                ),
                _MoreMenuItem(
                  title: 'الإعدادات',
                  subtitle: 'تخصيص التطبيق والدعم',
                  icon: Icons.settings_outlined,
                  iconBg: colors.surfaceSubtle,
                  iconColor: isDark ? colors.primary : colors.textPrimary,
                  onTap: () => context.push(AppRoutes.settingsPath),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            Column(
              children: [
                SvgPicture.asset(
                  'Dukkani/Logo/Primary/Arabic.svg',
                  height: 30,
                  colorFilter: ColorFilter.mode(
                    colors.textPrimary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'الإصدار 1.0',
                  style: textTheme.bodySmall?.copyWith(color: colors.textMuted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MoreMenuGroup extends StatelessWidget {
  const _MoreMenuGroup({required this.items});

  final List<_MoreMenuItem> items;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: colors.border, width: 0.75),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          return Column(
            children: [
              InkWell(
                onTap: item.onTap,
                borderRadius: BorderRadius.vertical(
                  top: index == 0
                      ? const Radius.circular(AppSpacing.radiusXl)
                      : Radius.zero,
                  bottom: index == items.length - 1
                      ? const Radius.circular(AppSpacing.radiusXl)
                      : Radius.zero,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm + 2,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: AppSpacing.iconTileSize,
                        height: AppSpacing.iconTileSize,
                        decoration: BoxDecoration(
                          color: item.iconBg,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusMd),
                        ),
                        child: Icon(
                          item.icon,
                          color: item.iconColor,
                          size: 21,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              item.subtitle,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_left_rounded,
                        color: colors.textSecondary,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
              if (index < items.length - 1)
                Divider(
                  color: colors.border,
                  height: 1,
                  indent: AppSpacing.md,
                  endIndent: AppSpacing.md,
                ),
            ],
          );
        }),
      ),
    );
  }
}

class _MoreMenuItem {
  const _MoreMenuItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final VoidCallback onTap;
}
