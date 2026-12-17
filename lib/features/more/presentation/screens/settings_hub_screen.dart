import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_theme_controller.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';
import '../widgets/exchange_rate_sheet.dart';

/// Settings & licensing hub screen (`10.01`–`10.20`).
class SettingsHubScreen extends StatelessWidget {
  const SettingsHubScreen({super.key});

  void _showAppearanceSheet(BuildContext context) {
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => ValueListenableBuilder<ThemeMode>(
        valueListenable: appThemeController,
        builder: (context, mode, _) {
          return DukkaniBottomSheetScaffold(
            title: 'المظهر',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'مظهر التطبيق',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                DukkaniSegmentedControl<ThemeMode>(
                  selectedValue: mode,
                  onChanged: (selected) => appThemeController.value = selected,
                  segments: const [
                    DukkaniSegment(value: ThemeMode.light, label: 'فاتح'),
                    DukkaniSegment(value: ThemeMode.dark, label: 'داكن'),
                    DukkaniSegment(value: ThemeMode.system, label: 'النظام'),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                DukkaniPrimaryButton(
                  label: 'حفظ المظهر',
                  onPressed: () => Navigator.of(ctx).pop(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showLicenseSheet(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    showDukkaniBottomSheet<void>(
      context: context,
      builder: (ctx) => DukkaniBottomSheetScaffold(
        title: 'الترخيص والتفعيل',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('الفترة التجريبية', style: textTheme.bodySmall),
                  Text(
                    '4 أيام متبقية',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.onPrimary,
                      fontSize: 26,
                    ),
                  ),
                  Text('مدة التجربة الكاملة: 7 أيام',
                      style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'تفعيل التطبيق',
              onPressed: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                    'الإعدادات',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'البيع والمخزون',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _SettingTile('إعدادات البيع', 'العملات والأسعار والديون', onTap: () {}),
            _SettingTile('إعدادات الباركود', 'المسح والصوت والاهتزاز', onTap: () {}),
            _SettingTile(
              'العملات وسعر الصرف',
              'التسعير والتحديث',
              onTap: () => ExchangeRateSheet.show(context),
            ),
            _SettingTile(
              'المخزون والصلاحية',
              'التنبيهات والنواقص والصلاحية',
              onTap: () => context.push(AppRoutes.batchesExpiryPath),
            ),
            _SettingTile(
              'وحدات التعبئة',
              'القطعة والباكيت والكرتونة',
              onTap: () => context.push(AppRoutes.packagingUnitsPath),
            ),
            _SettingTile(
              'استيراد المنتجات Excel',
              'استيراد وربط الأعمدة',
              onTap: () => context.push(AppRoutes.excelImportPath),
            ),
            _SettingTile(
              'معاينة شاشات التشغيل الأول',
              'البداية وإعداد المحل',
              onTap: () => context.push(AppRoutes.onboarding),
            ),
            _SettingTile(
              'الدوام والجرد',
              'ساعات العمل وإعدادات الجرد',
              onTap: () => context.push(AppRoutes.stocktakingPath),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              'التطبيق',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            _SettingTile(
              'المظهر',
              isDark ? 'داكن' : 'فاتح',
              onTap: () => _showAppearanceSheet(context),
            ),
            _SettingTile('الإشعارات', 'التنبيهات ورسائل السوق', onTap: () {}),
            _SettingTile(
              'النسخ الاحتياطي',
              'الحفظ والاستعادة',
              onTap: () => context.push(AppRoutes.backupPath),
            ),
            _SettingTile(
              'الترخيص والتفعيل',
              'نسخة تجريبية · 4 أيام',
              onTap: () => _showLicenseSheet(context),
            ),
            const SizedBox(height: AppSpacing.xs),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Text(
                'جميع الإعدادات تُحفظ محليًا على الجهاز.',
                style: textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile(this.title, this.subtitle, {required this.onTap});

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Material(
        color: colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          side: BorderSide(color: colors.border, width: 0.75),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: textTheme.titleSmall),
                    Text(subtitle, style: textTheme.bodySmall),
                  ],
                ),
                Icon(Icons.chevron_left_rounded, color: colors.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
