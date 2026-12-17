import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_status_badge.dart';
import '../../../../core/widgets/dukkani_transaction_tile.dart';
import '../../../more/presentation/widgets/exchange_rate_sheet.dart';
import '../widgets/home_header.dart';
import '../widgets/home_hero_card.dart';
import '../widgets/home_quick_actions_row.dart';

/// Home screen (`01.01 _ الرئيسية/V2.png` & Dark `90.117`).
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const List<_RecentInvoicePreview> _recentInvoices = [
    _RecentInvoicePreview(
      title: 'بيع مباشر',
      invoiceNumber: '#1042',
      time: '10:45 ص',
      amount: '450 ل.س',
      statusLabel: 'مدفوع',
      statusTone: DukkaniBadgeTone.success,
    ),
    _RecentInvoicePreview(
      title: 'أبو سامر الحلبي',
      invoiceNumber: '#1041',
      time: '10:12 ص',
      amount: '1,285 ل.س',
      statusLabel: 'جزئي',
      statusTone: DukkaniBadgeTone.warning,
    ),
    _RecentInvoicePreview(
      title: 'خالد المنجد',
      invoiceNumber: '#1040',
      time: '09:30 ص',
      amount: '820 ل.س',
      statusLabel: 'دين',
      statusTone: DukkaniBadgeTone.danger,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showComingSoon(String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(label),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final trimmed = _query.trim();
    final filtered = trimmed.isEmpty
        ? _recentInvoices
        : _recentInvoices.where((item) {
            return item.title.contains(trimmed) ||
                item.invoiceNumber.contains(trimmed) ||
                item.statusLabel.contains(trimmed);
          }).toList();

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
            HomeHeader(
              dateLabel: 'الأربعاء، 9 ديسمبر',
              onNotificationsTap: () => context.push(AppRoutes.notifications),
              onDateTap: () => _showComingSoon('تاريخ اليوم: الأربعاء، 9 ديسمبر'),
            ),
            const SizedBox(height: AppSpacing.md),
            HomeHeroCard(
              ownerName: 'رائد الجلاب',
              storeName: 'محل النمر',
              onScanBarcodeTap: () => context.push(AppRoutes.barcodeScanner),
            ),
            const SizedBox(height: AppSpacing.sm + 2),
            HomeQuickActionsRow(
              exchangeRateText: '152.50',
              lastUpdatedTime: '10:40',
              onManualInvoiceTap: () => context.push(AppRoutes.manualSale),
              onExchangeRateTap: () => ExchangeRateSheet.show(context),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'آخر الفواتير',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextButton(
                  onPressed: () => context.go(AppRoutes.invoices),
                  style: TextButton.styleFrom(
                    foregroundColor: colors.textSecondary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.xxs,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'عرض الكل',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 4),
                      SvgPicture.asset(
                        'assets/home/icon_chevron_left.svg',
                        width: 14,
                        height: 14,
                        colorFilter: ColorFilter.mode(
                          colors.textPrimary.withValues(alpha: 0.73),
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Container(
              height: 48,
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(15),
                border: isDark
                    ? Border.all(color: colors.border, width: 0.75)
                    : null,
              ),
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/home/icon_search.svg',
                    width: 20,
                    height: 20,
                    colorFilter: ColorFilter.mode(
                      colors.textPrimary,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs + 2),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) => setState(() => _query = value),
                      style: textTheme.bodyLarge,
                      decoration: InputDecoration(
                        hintText: 'ابحث عن فاتورة',
                        hintStyle: textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            if (filtered.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
                child: Center(
                  child: Text(
                    'لا توجد فواتير مطابقة لـ "$trimmed"',
                    style: textTheme.bodyMedium,
                  ),
                ),
              )
            else ...[
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                separatorBuilder: (context, index) => Divider(
                  color: isDark ? colors.border : colors.surfaceSubtle,
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final item = filtered[index];
                  return DukkaniTransactionTile(
                    title: item.title,
                    subtitle: '${item.invoiceNumber} · ${item.time}',
                    amountText: item.amount,
                    badgeLabel: item.statusLabel,
                    badgeTone: item.statusTone,
                    badgeBorderRadius: 7,
                    badgeMinWidth: 48,
                    iconTileSize: 42,
                    iconTileRadius: 13,
                    iconBackgroundColor:
                        isDark ? colors.surfaceSubtle : colors.surfaceElevated,
                    svgAsset: 'assets/home/icon_receipt.svg',
                    onTap: () => context.go(AppRoutes.invoices),
                  );
                },
              ),
              Divider(
                color: isDark ? colors.border : colors.surfaceSubtle,
                height: 1,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _RecentInvoicePreview {
  const _RecentInvoicePreview({
    required this.title,
    required this.invoiceNumber,
    required this.time,
    required this.amount,
    required this.statusLabel,
    required this.statusTone,
  });

  final String title;
  final String invoiceNumber;
  final String time;
  final String amount;
  final String statusLabel;
  final DukkaniBadgeTone statusTone;
}
