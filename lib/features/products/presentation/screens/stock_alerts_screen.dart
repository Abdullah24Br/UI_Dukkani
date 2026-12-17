import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum StockAlertFilter { shortage, outOfStock }

/// Stock alerts screen (`90.88` نواقص المحل & `90.89` منتجات نافدة).
class StockAlertsScreen extends StatefulWidget {
  const StockAlertsScreen({this.initialFilter, super.key});

  final StockAlertFilter? initialFilter;

  @override
  State<StockAlertsScreen> createState() => _StockAlertsScreenState();
}

class _StockAlertsScreenState extends State<StockAlertsScreen> {
  late StockAlertFilter _filter =
      widget.initialFilter ?? StockAlertFilter.shortage;

  static const List<(String, String, int)> _shortages = [
    ('سكر أبيض 1 كغ', 'الأغذية · الحد الأدنى: 10', -2),
    ('حليب كامل الدسم', 'الألبان · الحد الأدنى: 5', 0),
    ('زيت نباتي', 'الأغذية · الحد الأدنى: 6', 0),
    ('مياه معدنية', 'المشروبات · الحد الأدنى: 12', 0),
    ('أرز 1 كغ', 'الأغذية · الحد الأدنى: 10', 2),
    ('شاي أسود', 'المشروبات · الحد الأدنى: 8', 2),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isShortage = _filter == StockAlertFilter.shortage;

    final visible = isShortage
        ? _shortages
        : _shortages.where((e) => e.$3 <= 0).toList();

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
                    isShortage ? 'نواقص المحل' : 'منتجات نافدة',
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
            DukkaniSegmentedControl<StockAlertFilter>(
              selectedValue: _filter,
              onChanged: (v) => setState(() => _filter = v),
              segments: const [
                DukkaniSegment(
                  value: StockAlertFilter.shortage,
                  label: 'نواقص المحل',
                ),
                DukkaniSegment(
                  value: StockAlertFilter.outOfStock,
                  label: 'منتجات نافدة',
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            const DukkaniSearchBar(hintText: 'ابحث عن منتج'),
            const SizedBox(height: AppSpacing.sm),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: isShortage ? colors.primarySoft : colors.surfaceSubtle,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isShortage ? 'إجمالي نواقص المحل' : 'المنتجات النافدة',
                          style: textTheme.bodySmall,
                        ),
                        Text(
                          isShortage ? '12' : '5',
                          style: textTheme.headlineLarge?.copyWith(
                            fontSize: 28,
                          ),
                        ),
                        Text('صنف يحتاج للتزويد', style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              isShortage ? 'قائمة النواقص' : 'المنتجات النافدة',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: AppSpacing.xs),
            ...visible.map((p) {
              final isCritical = p.$3 <= 0;
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
                child: Material(
                  color: colors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    side: BorderSide(color: colors.border, width: 0.75),
                  ),
                  child: InkWell(
                    onTap: () =>
                        context.push(AppRoutes.productDetailsPath('milk-full')),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm + 2,
                        vertical: AppSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: colors.surfaceSubtle,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusMd),
                            ),
                            child: Icon(
                              Icons.inventory_2_outlined,
                              size: 19,
                              color: colors.textPrimary,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.$1, style: textTheme.titleSmall),
                                Text(p.$2, style: textTheme.bodySmall),
                              ],
                            ),
                          ),
                          Container(
                            width: 36,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isCritical
                                  ? colors.dangerBg
                                  : colors.warningBg,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusSm),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              '${p.$3}',
                              style: textTheme.titleSmall?.copyWith(
                                color: isCritical
                                    ? colors.dangerText
                                    : colors.warningText,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
