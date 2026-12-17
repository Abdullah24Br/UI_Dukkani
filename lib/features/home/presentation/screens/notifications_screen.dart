import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Notifications screen (`01.02 _ الإشعارات`).
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const List<_NotificationEntry> _items = [
    _NotificationEntry(
      title: 'منتجات نافدة',
      subtitle: 'مخزون',
      trailingText: '5',
      route: '${AppRoutes.stockAlertsPath}?type=out',
    ),
    _NotificationEntry(
      title: 'منتجات منخفضة المخزون',
      subtitle: 'مخزون',
      trailingText: '7',
      route: '${AppRoutes.stockAlertsPath}?type=shortage',
    ),
    _NotificationEntry(
      title: 'دفعات قريبة الانتهاء',
      subtitle: 'صلاحية',
      trailingText: '8',
      route: AppRoutes.batchesExpiryPath,
    ),
    _NotificationEntry(
      title: 'تعذر تحديث سعر الصرف',
      subtitle: 'آخر سعر صالح محفوظ',
      showChevron: true,
      route: AppRoutes.settingsPath,
    ),
    _NotificationEntry(
      title: 'فشل النسخ الاحتياطي',
      subtitle: 'راجع مساحة التخزين',
      showChevron: true,
      route: AppRoutes.backupPath,
    ),
    _NotificationEntry(
      title: 'الترخيص التجريبي',
      subtitle: 'متبقية',
      trailingText: '4 أيام',
      route: AppRoutes.settingsPath,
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
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'الإشعارات',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            ..._items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
                child: Material(
                  color: colors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    side: BorderSide(color: colors.border, width: 0.75),
                  ),
                  child: InkWell(
                    onTap: item.route != null
                        ? () => context.push(item.route!)
                        : () {},
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm + 2,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  item.subtitle,
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          if (item.trailingText != null)
                            Text(
                              item.trailingText!,
                              style: textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            )
                          else if (item.showChevron)
                            Icon(
                              Icons.chevron_left_rounded,
                              color: colors.textSecondary,
                              size: 20,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            DukkaniPrimaryButton(
              label: 'تحديد الكل كمقروء',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () => context.pop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationEntry {
  const _NotificationEntry({
    required this.title,
    required this.subtitle,
    this.trailingText,
    this.showChevron = false,
    this.route,
  });

  final String title;
  final String subtitle;
  final String? trailingText;
  final bool showChevron;
  final String? route;
}
