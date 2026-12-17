import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Account Statement PDF preview screen (`90.114/كشف الحساب.png`).
class AccountStatementScreen extends StatelessWidget {
  const AccountStatementScreen({required this.debtorId, super.key});

  final String debtorId;

  static const List<List<String>> _rows = [
    ['07/12', 'رصيد افتتاحي', '+3,000', '3,000'],
    ['08/12', 'دين يدوي', '+1,200', '4,200'],
    ['09/12', 'بيع #1028', '+2,600', '6,800'],
    ['09/12', 'تسديد نقدي', '-1,000', '5,800'],
    ['09/12', 'إعفاء جزئي', '-200', '5,600'],
    ['10/12', 'مرتجع بيع', '-300', '5,300'],
    ['10/12', 'بيع #1050', '+3,100', '8,400'],
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.sm,
                AppSpacing.md,
                AppSpacing.xs,
              ),
              child: Row(
                children: [
                  DukkaniIconCircleButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      'كشف الحساب',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  DukkaniIconCircleButton(
                    icon: Icons.download_outlined,
                    onTap: () {},
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: AppSpacing.pagePadding,
                children: [
                  const SizedBox(height: AppSpacing.xs),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                      border: Border.all(color: colors.border, width: 0.75),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 18,
                              color: colors.textPrimary,
                            ),
                            const SizedBox(width: AppSpacing.xs),
                            Expanded(
                              child: Text(
                                'كل الحركات',
                                style: textTheme.titleMedium,
                              ),
                            ),
                            Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: colors.textSecondary,
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Divider(color: colors.border, height: 1),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('من تاريخ', style: textTheme.bodySmall),
                                  Text(
                                    '07/12/2026',
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: 1,
                              height: 30,
                              color: colors.border,
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('إلى تاريخ', style: textTheme.bodySmall),
                                  Text(
                                    '10/12/2026',
                                    style: textTheme.titleSmall?.copyWith(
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
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'معاينة الكشف',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: colors.surfaceSubtle,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusPill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.description_outlined,
                              size: 14,
                              color: colors.textPrimary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'PDF · A4',
                              textDirection: TextDirection.ltr,
                              style: textTheme.labelSmall?.copyWith(
                                color: colors.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  // White A4 Paper Sheet Preview
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: AppColors.lightSurface,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                      border: Border.all(
                        color: AppColors.lightBorder,
                        width: 1,
                      ),
                    ),
                    child: Column(
                      children: [
                        SvgPicture.asset(
                          'Dukkani/Logo/Primary/Arabic.svg',
                          height: 28,
                          colorFilter: const ColorFilter.mode(
                            AppColors.lightTextPrimary,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'سوبر ماركت الحي',
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.lightTextSecondary,
                          ),
                        ),
                        Text(
                          'كشف حساب مدين',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.lightTextPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        const Divider(color: AppColors.lightBorder),
                        const SizedBox(height: AppSpacing.xs),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'أبو سامر الحلبي',
                            style: textTheme.titleSmall?.copyWith(
                              color: AppColors.lightTextPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'الفترة: 07/12/2026 — 10/12/2026',
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.lightTextSecondary,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Container(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          decoration: BoxDecoration(
                            color: AppColors.lightBackground,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                          ),
                          child: Column(
                            children: const [
                              _PaperSummaryRow('رصيد بداية الفترة', '0 ل.س'),
                              _PaperSummaryRow('الديون المضافة', '9,900 ل.س'),
                              _PaperSummaryRow('إجمالي التسديدات', '1,000 ل.س'),
                              _PaperSummaryRow('المرتجعات', '300 ل.س'),
                              _PaperSummaryRow('الإعفاءات', '200 ل.س'),
                              Divider(color: AppColors.lightBorder),
                              _PaperSummaryRow(
                                'الرصيد النهائي',
                                '8,400 ل.س',
                                bold: true,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.xs,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.lightSurfaceSubtle,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Row(
                            children: [
                              Expanded(flex: 2, child: _TableHeaderCell('التاريخ')),
                              Expanded(flex: 3, child: _TableHeaderCell('الحركة')),
                              Expanded(flex: 2, child: _TableHeaderCell('المبلغ')),
                              Expanded(flex: 2, child: _TableHeaderCell('الرصيد')),
                            ],
                          ),
                        ),
                        ..._rows.asMap().entries.map((entry) {
                          final idx = entry.key;
                          final r = entry.value;
                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.xs,
                              vertical: 5,
                            ),
                            color: idx.isOdd
                                ? AppColors.lightBackground
                                : Colors.transparent,
                            child: Row(
                              children: [
                                Expanded(flex: 2, child: _TableCell(r[0])),
                                Expanded(flex: 3, child: _TableCell(r[1])),
                                Expanded(flex: 2, child: _TableCell(r[2])),
                                Expanded(
                                  flex: 2,
                                  child: _TableCell(r[3], bold: true),
                                ),
                              ],
                            ),
                          );
                        }),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'تم إنشاء الكشف بواسطة دكاني',
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.lightTextMuted,
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              '1 / 1',
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.lightTextMuted,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.xs,
                AppSpacing.md,
                AppSpacing.md,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: DukkaniPrimaryButton(
                      label: 'مشاركة كشف الحساب PDF',
                      icon: Icons.share_outlined,
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  DukkaniIconCircleButton(
                    size: AppSpacing.buttonHeight,
                    icon: Icons.download_outlined,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaperSummaryRow extends StatelessWidget {
  const _PaperSummaryRow(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.lightTextPrimary,
          fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
          fontSize: bold ? 13 : 11,
        );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}

class _TableHeaderCell extends StatelessWidget {
  const _TableHeaderCell(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.lightTextPrimary,
            fontWeight: FontWeight.w800,
            fontSize: 10.5,
          ),
    );
  }
}

class _TableCell extends StatelessWidget {
  const _TableCell(this.text, {this.bold = false});

  final String text;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: AppColors.lightTextPrimary,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            fontSize: 10.5,
          ),
    );
  }
}
