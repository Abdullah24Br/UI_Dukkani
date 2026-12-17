import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Pending invoices screen (`03.09` فواتير معلّقة).
class PendingInvoicesScreen extends StatelessWidget {
  const PendingInvoicesScreen({super.key});

  static const List<(String, String, String)> _pending = [
    ('بيع مباشر', '3 قطع · 10:15', '112 ل.س'),
    ('بيع مباشر', '8 قطع · 09:40', '280 ل.س'),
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
                    'فواتير معلّقة',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Center(
              child: Text(
                'فواتير بانتظار الاستئناف',
                style: textTheme.bodySmall,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ..._pending.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    border: Border.all(color: colors.border, width: 0.75),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.$1, style: textTheme.titleMedium),
                              Text(item.$2, style: textTheme.bodySmall),
                            ],
                          ),
                          Text(
                            item.$3,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: DukkaniPrimaryButton(
                              label: 'استئناف البيع',
                              height: 44,
                              onPressed: () =>
                                  context.push(AppRoutes.manualSale),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Expanded(
                            child: DukkaniPrimaryButton(
                              label: 'إلغاء',
                              backgroundColor: colors.dangerBg,
                              foregroundColor: colors.dangerStrong,
                              height: 44,
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
