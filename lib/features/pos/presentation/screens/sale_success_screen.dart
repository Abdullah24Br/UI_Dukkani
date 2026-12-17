import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Sale completion screen (`90.62` تم البيع بنجاح).
class SaleSuccessScreen extends StatelessWidget {
  const SaleSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.md,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  DukkaniIconCircleButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => context.go(AppRoutes.home),
                  ),
                  Expanded(
                    child: Text(
                      'تم البيع بنجاح',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 42),
                ],
              ),
              const Spacer(),
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  color: colors.successBg,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.check_rounded,
                  color: colors.successText,
                  size: 34,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'تم اعتماد الفاتورة',
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text('#1043', style: textTheme.bodySmall),
              const SizedBox(height: AppSpacing.md),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                ),
                child: Column(
                  children: [
                    Text(
                      'إجمالي الفاتورة',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onPrimary.withValues(alpha: 0.8),
                      ),
                    ),
                    Text(
                      '112 ل.س',
                      style: textTheme.headlineLarge?.copyWith(
                        color: colors.onPrimary,
                        fontSize: 28,
                      ),
                    ),
                    Text(
                      'مدفوع بالكامل',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onPrimary.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              DukkaniPrimaryButton(
                label: 'مشاركة الفاتورة PDF',
                backgroundColor: colors.surface,
                foregroundColor: colors.textPrimary,
                borderColor: colors.border,
                height: 48,
                onPressed: () {},
              ),
              const SizedBox(height: AppSpacing.xs + 2),
              DukkaniPrimaryButton(
                label: 'عرض تفاصيل الفاتورة',
                backgroundColor: colors.surface,
                foregroundColor: colors.textPrimary,
                borderColor: colors.border,
                height: 48,
                onPressed: () => context.go(AppRoutes.invoices),
              ),
              const SizedBox(height: AppSpacing.xs + 2),
              DukkaniPrimaryButton(
                label: 'العودة إلى الرئيسية',
                backgroundColor: colors.surface,
                foregroundColor: colors.textPrimary,
                borderColor: colors.border,
                height: 48,
                onPressed: () => context.go(AppRoutes.home),
              ),
              const Spacer(),
              DukkaniPrimaryButton(
                label: 'بيع جديد',
                onPressed: () => context.pushReplacement(AppRoutes.manualSale),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
