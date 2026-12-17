import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Backup & Restore hub screen (`09.53`–`09.59`).
class BackupRestoreScreen extends StatelessWidget {
  const BackupRestoreScreen({super.key});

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
                    'النسخ الاحتياطي',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.successBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('آخر نسخة احتياطية', style: textTheme.bodySmall),
                  Text(
                    'اليوم 03:00',
                    style: textTheme.headlineLarge?.copyWith(
                      color: colors.successText,
                      fontSize: 28,
                    ),
                  ),
                  Text('صالح · 8.4 MB', style: textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            _BackupOption('تصدير نسخة', 'حفظ الملف خارج التطبيق'),
            _BackupOption('استعادة البيانات', 'تحميل ملف نسخة احتياطية'),
            _BackupOption('سجل النسخ', 'النسخ اليدوية والتلقائية'),
            _BackupOption('النسخ التلقائي', 'يوميًا الساعة 03:00'),
            const SizedBox(height: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.warningBg,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Text(
                'النسخة المحفوظة داخل الهاتف لا تحمي البيانات عند فقدان الهاتف؛ احتفظ بنسخة خارج الجهاز.',
                style: textTheme.bodySmall?.copyWith(color: colors.warningText),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            DukkaniPrimaryButton(
              label: 'إنشاء نسخة الآن',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _BackupOption extends StatelessWidget {
  const _BackupOption(this.title, this.subtitle);

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 2,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: colors.border, width: 0.75),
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
    );
  }
}
