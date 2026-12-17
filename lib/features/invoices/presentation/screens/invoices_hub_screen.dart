import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_barcode_icon.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';
import '../../../../core/widgets/dukkani_status_badge.dart';
import '../../../../core/widgets/dukkani_transaction_tile.dart';
import '../widgets/date_range_filter_sheet.dart';
import '../widgets/option_filter_sheet.dart';

enum InvoicesTab { sales, purchases, returns }

/// Invoices hub covering Sales (`03.01`/`90.119`), Purchases (`05.01`), and Returns (`06.01`).
class InvoicesHubScreen extends StatefulWidget {
  const InvoicesHubScreen({this.initialTab, super.key});

  final String? initialTab;

  @override
  State<InvoicesHubScreen> createState() => _InvoicesHubScreenState();
}

class _InvoicesHubScreenState extends State<InvoicesHubScreen> {
  late InvoicesTab _activeTab = switch (widget.initialTab) {
    'purchases' => InvoicesTab.purchases,
    'returns' => InvoicesTab.returns,
    _ => InvoicesTab.sales,
  };

  String _selectedDate = 'اليوم';
  String _selectedFilter = 'كل الحالات';

  static const List<_InvoiceRowData> _salesItems = [
    _InvoiceRowData(
      title: 'بيع مباشر',
      subtitle: '#1042 · 10:45 ص',
      amount: '450 ل.س',
      badge: 'مدفوع',
      tone: DukkaniBadgeTone.success,
    ),
    _InvoiceRowData(
      title: 'أبو سامر الحلبي',
      subtitle: '#1041 · 10:12 ص',
      amount: '1,285 ل.س',
      badge: 'جزئي',
      tone: DukkaniBadgeTone.warning,
    ),
    _InvoiceRowData(
      title: 'خالد المنجد',
      subtitle: '#1040 · 09:30 ص',
      amount: '820 ل.س',
      badge: 'دين',
      tone: DukkaniBadgeTone.danger,
    ),
    _InvoiceRowData(
      title: 'بيع مباشر',
      subtitle: '#1039 · 09:15 ص',
      amount: '350 ل.س',
      badge: 'مدفوع',
      tone: DukkaniBadgeTone.success,
    ),
    _InvoiceRowData(
      title: 'بيع مباشر',
      subtitle: '#1038 · 08:40 ص',
      amount: '625 ل.س',
      badge: 'مدفوع',
      tone: DukkaniBadgeTone.success,
    ),
  ];

  static const List<_InvoiceRowData> _purchaseItems = [
    _InvoiceRowData(
      title: 'توريد أغذية',
      subtitle: '#208 · 10:45 ص',
      amount: '2,400 ل.س',
      badge: 'مدفوع',
      tone: DukkaniBadgeTone.success,
    ),
    _InvoiceRowData(
      title: 'توريد مشروبات',
      subtitle: '#207 · 10:12 ص',
      amount: '1,750 ل.س',
      badge: 'جزئي',
      tone: DukkaniBadgeTone.warning,
    ),
    _InvoiceRowData(
      title: 'توريد منظفات',
      subtitle: '#206 · 09:30 ص',
      amount: '3,200 ل.س',
      badge: 'آجل',
      tone: DukkaniBadgeTone.danger,
    ),
    _InvoiceRowData(
      title: 'توريد ألبان',
      subtitle: '#205 · 09:15 ص',
      amount: '850 ل.س',
      badge: 'مدفوع',
      tone: DukkaniBadgeTone.success,
    ),
    _InvoiceRowData(
      title: 'توريد حلويات',
      subtitle: '#204 · 08:40 ص',
      amount: '1,250 ل.س',
      badge: 'جزئي',
      tone: DukkaniBadgeTone.warning,
    ),
  ];

  static const List<_InvoiceRowData> _returnItems = [
    _InvoiceRowData(
      title: 'مرتجع مواد غذائية',
      subtitle: '#87 · بيع #1042 · 10:40 ص',
      amount: '250 ل.س',
      badge: 'مرتجع بيع',
      tone: DukkaniBadgeTone.neutral,
      icon: Icons.undo_rounded,
    ),
    _InvoiceRowData(
      title: 'مرتجع مشروبات',
      subtitle: '#86 · شراء #207 · 10:15 ص',
      amount: '800 ل.س',
      badge: 'مرتجع شراء',
      tone: DukkaniBadgeTone.neutral,
      icon: Icons.undo_rounded,
    ),
    _InvoiceRowData(
      title: 'استبدال منتج',
      subtitle: '#85 · بيع #1040 · 09:50 ص',
      amount: '120 ل.س',
      badge: 'استبدال',
      tone: DukkaniBadgeTone.success,
      icon: Icons.swap_horiz_rounded,
    ),
    _InvoiceRowData(
      title: 'مرتجع حلويات',
      subtitle: '#84 · دون فاتورة · 09:30 ص',
      amount: '100 ل.س',
      badge: 'مرتجع مستقل',
      tone: DukkaniBadgeTone.warning,
      icon: Icons.undo_rounded,
    ),
    _InvoiceRowData(
      title: 'مرتجع ألبان تالفة',
      subtitle: '#83 · بيع #1039 · 09:10 ص',
      amount: '180 ل.س',
      badge: 'مرتجع بيع',
      tone: DukkaniBadgeTone.neutral,
      icon: Icons.undo_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final isPurchases = _activeTab == InvoicesTab.purchases;
    final isReturns = _activeTab == InvoicesTab.returns;

    final topCtaLabel = isPurchases ? 'شراء جديد' : 'مرتجع جديد';
    final topCtaIcon = isPurchases ? Icons.add_rounded : Icons.undo_rounded;
    final searchHint = switch (_activeTab) {
      InvoicesTab.sales => 'رقم الفاتورة، المدين أو المنتج',
      InvoicesTab.purchases => 'رقم فاتورة الشراء أو المنتج',
      InvoicesTab.returns => 'رقم المرتجع، الفاتورة أو المنتج',
    };
    final quickChipLabel = switch (_activeTab) {
      InvoicesTab.sales => 'معلّقة (2)',
      InvoicesTab.purchases => 'المستحقات',
      InvoicesTab.returns => 'استبدال',
    };
    final quickChipIcon =
        isReturns ? Icons.swap_horiz_rounded : Icons.access_time_rounded;

    final (metricLabel, metricValue, countValue, countUnit, summaryIcon) =
        switch (_activeTab) {
      InvoicesTab.sales => (
          'صافي مبيعات اليوم',
          '85.5',
          '18',
          'فاتورة',
          Icons.receipt_long_outlined,
        ),
      InvoicesTab.purchases => (
          'إجمالي المشتريات',
          '11,000',
          '7',
          'فاتورة',
          Icons.receipt_long_outlined,
        ),
      InvoicesTab.returns => (
          'قيمة المرتجعات',
          '1,980',
          '7',
          'عمليات',
          Icons.undo_rounded,
        ),
    };

    final items = switch (_activeTab) {
      InvoicesTab.sales => _salesItems,
      InvoicesTab.purchases => _purchaseItems,
      InvoicesTab.returns => _returnItems,
    };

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
                Text('الفواتير', style: textTheme.displaySmall),
                Material(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                  child: InkWell(
                    onTap: () => context.push(
                      isPurchases
                          ? AppRoutes.newPurchasePath
                          : AppRoutes.newReturnPath,
                    ),
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.xs + 2,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(topCtaIcon, size: 17, color: colors.onPrimary),
                          const SizedBox(width: 6),
                          Text(
                            topCtaLabel,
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
            DukkaniSegmentedControl<InvoicesTab>(
              selectedValue: _activeTab,
              onChanged: (tab) {
                setState(() {
                  _activeTab = tab;
                  _selectedFilter =
                      tab == InvoicesTab.returns ? 'كل الأنواع' : 'كل الحالات';
                });
              },
              segments: const [
                DukkaniSegment(value: InvoicesTab.sales, label: 'المبيعات'),
                DukkaniSegment(value: InvoicesTab.purchases, label: 'المشتريات'),
                DukkaniSegment(value: InvoicesTab.returns, label: 'المرتجعات'),
              ],
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            DukkaniSearchBar(
              hintText: searchHint,
              trailingAction: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: colors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                alignment: Alignment.center,
                child: DukkaniBarcodeIcon(
                  size: 19,
                  color: colors.textPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: _FilterPillButton(
                    icon: Icons.calendar_today_outlined,
                    label: _selectedDate,
                    onTap: () async {
                      final result = await DateRangeFilterSheet.show(
                        context,
                        initialSelection: _selectedDate,
                      );
                      if (result != null) {
                        setState(() => _selectedDate = result);
                      }
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: _FilterPillButton(
                    icon: Icons.tune_rounded,
                    label: _selectedFilter,
                    onTap: () async {
                      final result = isReturns
                          ? await OptionFilterSheet.showReturnType(
                              context,
                              initialSelection: _selectedFilter,
                            )
                          : await OptionFilterSheet.showPaymentStatus(
                              context,
                              isPurchase: isPurchases,
                              initialSelection: _selectedFilter,
                            );
                      if (result != null) {
                        setState(() => _selectedFilter = result);
                      }
                    },
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                _HighlightChip(
                  icon: quickChipIcon,
                  label: quickChipLabel,
                  isDark: isDark,
                  onTap: () {
                    if (_activeTab == InvoicesTab.sales) {
                      context.push(AppRoutes.pendingInvoicesPath);
                    } else if (isPurchases) {
                      context.push(AppRoutes.payablesPath);
                    } else {
                      context.push(AppRoutes.exchangeProductPath);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(color: colors.border, width: 0.75),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: colors.primarySoft,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                    child: Icon(
                      summaryIcon,
                      color: isDark ? colors.primary : colors.textPrimary,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(metricLabel, style: textTheme.bodySmall),
                        const SizedBox(height: 2),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              metricValue,
                              style: textTheme.headlineLarge?.copyWith(
                                fontSize: 24,
                                color: isDark
                                    ? colors.primary
                                    : colors.textPrimary,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text('ل.س', style: textTheme.bodySmall),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 40,
                    color: colors.border,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Column(
                      children: [
                        Text(
                          countValue,
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(countUnit, style: textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'اليوم',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  isReturns
                      ? '$countValue $countUnit'
                      : '$countValue ${countValue == '18' ? 'فاتورة' : 'فواتير'}',
                  style: textTheme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (context, index) => Divider(
                color: colors.border,
                height: 1,
              ),
              itemBuilder: (context, index) {
                final item = items[index];
                final iconBg = isReturns && item.tone == DukkaniBadgeTone.success
                    ? colors.successBg
                    : isReturns && item.tone == DukkaniBadgeTone.warning
                        ? colors.warningBg
                        : colors.surfaceSubtle;
                final iconFg = isReturns && item.tone == DukkaniBadgeTone.success
                    ? colors.successText
                    : colors.textPrimary;

                return DukkaniTransactionTile(
                  title: item.title,
                  subtitle: item.subtitle,
                  amountText: item.amount,
                  badgeLabel: item.badge,
                  badgeTone: item.tone,
                  icon: item.icon,
                  iconBackgroundColor: iconBg,
                  iconColor: iconFg,
                  onTap: () {
                    if (_activeTab == InvoicesTab.sales) {
                      context.push(AppRoutes.saleDetailsPath('1042'));
                    } else if (isPurchases) {
                      context.push(AppRoutes.purchaseDetailsPath('207'));
                    } else {
                      context.push(AppRoutes.returnDetailsPath('87'));
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterPillButton extends StatelessWidget {
  const _FilterPillButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        side: BorderSide(color: colors.border, width: 0.75),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        child: Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15, color: colors.textPrimary),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightChip extends StatelessWidget {
  const _HighlightChip({
    required this.icon,
    required this.label,
    required this.isDark,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isDark;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: colors.warningBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        side: isDark
            ? BorderSide(color: colors.primary, width: 0.9)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        child: Container(
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 15,
                color: isDark ? colors.primary : colors.textPrimary,
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: textTheme.bodySmall?.copyWith(
                  color: isDark ? colors.primary : colors.textPrimary,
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

class _InvoiceRowData {
  const _InvoiceRowData({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.badge,
    required this.tone,
    this.icon = Icons.receipt_long_outlined,
  });

  final String title;
  final String subtitle;
  final String amount;
  final String badge;
  final DukkaniBadgeTone tone;
  final IconData icon;
}
