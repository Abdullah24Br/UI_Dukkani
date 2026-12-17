import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';

/// New return & exchange wizard (`06.26`, `06.12`, `06.13`, `06.14`, `06.24`).
class NewReturnScreen extends StatefulWidget {
  const NewReturnScreen({super.key});

  @override
  State<NewReturnScreen> createState() => _NewReturnScreenState();
}

class _NewReturnScreenState extends State<NewReturnScreen> {
  int _step = 0; // 0=type, 1=invoice, 2=items, 3=settlement, 4=success
  int _returnQty = 1;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    if (_step == 4) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                Row(
                  children: [
                    DukkaniIconCircleButton(
                      icon: Icons.arrow_back_rounded,
                      onTap: () => context.pop(),
                    ),
                    Expanded(
                      child: Text(
                        'تم اعتماد المرتجع',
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
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: colors.successBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check_rounded,
                    color: colors.successText,
                    size: 32,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'تم تسجيل المرتجع #88',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                _RowSummary('قيمة الرد', '${_returnQty * 35} ل.س'),
                _RowSummary('الكمية المرتجعة', '$_returnQty قطعة'),
                const _RowSummary('وسيلة الرد', 'نقدًا'),
                const Spacer(),
                DukkaniPrimaryButton(
                  label: 'عرض المرتجعات',
                  onPressed: () => context.pop(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final title = switch (_step) {
      0 => 'مرتجع جديد',
      1 => 'اختيار الفاتورة',
      2 => 'تحديد المنتجات',
      _ => 'تسوية المرتجع',
    };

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
                    onTap: () => _step > 0
                        ? setState(() => _step -= 1)
                        : context.pop(),
                  ),
                  Expanded(
                    child: Text(
                      title,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 42),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: AppSpacing.pagePadding,
                children: switch (_step) {
                  0 => [
                      const SizedBox(height: AppSpacing.md),
                      Text('نوع المرتجع', style: textTheme.titleLarge),
                      const SizedBox(height: AppSpacing.sm),
                      _TypeOption(
                        title: 'مرتجع بيع',
                        subtitle: 'إرجاع منتج من فاتورة مبيعات',
                        icon: Icons.receipt_long_outlined,
                        onTap: () => setState(() => _step = 1),
                      ),
                      _TypeOption(
                        title: 'مرتجع شراء',
                        subtitle: 'إرجاع بضاعة إلى المورّد',
                        icon: Icons.local_shipping_outlined,
                        onTap: () => setState(() => _step = 1),
                      ),
                      _TypeOption(
                        title: 'مرتجع مستقل',
                        subtitle: 'عند تعذر تحديد فاتورة البيع',
                        icon: Icons.undo_rounded,
                        onTap: () => setState(() => _step = 2),
                      ),
                    ],
                  1 => [
                      const SizedBox(height: AppSpacing.xs),
                      const DukkaniSearchBar(hintText: 'رقم الفاتورة أو المنتج'),
                      const SizedBox(height: AppSpacing.md),
                      Text('الفواتير المطابقة', style: textTheme.titleMedium),
                      const SizedBox(height: AppSpacing.xs),
                      _InvoicePickTile(
                        '#1042 · بيع مباشر',
                        '450 ل.س',
                        onTap: () => setState(() => _step = 2),
                      ),
                      _InvoicePickTile(
                        '#1041 · أبو سامر الحلبي',
                        '1,285 ل.س',
                        onTap: () => setState(() => _step = 2),
                      ),
                    ],
                  2 => [
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.surface,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                          border: Border.all(color: colors.primary, width: 1.25),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('حليب كامل الدسم',
                                    style: textTheme.titleMedium),
                                Text('قابل للإرجاع: 6 قطع · 35 ل.س',
                                    style: textTheme.bodySmall),
                              ],
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    if (_returnQty > 1) {
                                      setState(() => _returnQty -= 1);
                                    }
                                  },
                                  icon: const Icon(Icons.remove_rounded),
                                ),
                                Text(
                                  '$_returnQty',
                                  style: textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () =>
                                      setState(() => _returnQty += 1),
                                  icon: const Icon(Icons.add_rounded),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  _ => [
                      const SizedBox(height: AppSpacing.sm),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.primary,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusXl),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('قيمة المرتجع', style: textTheme.bodySmall),
                            Text(
                              '${_returnQty * 35} ل.س',
                              style: textTheme.headlineLarge?.copyWith(
                                color: colors.onPrimary,
                                fontSize: 28,
                              ),
                            ),
                            Text('فاتورة بيع #1042', style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _RowSummary('قيمة الرد', '${_returnQty * 35} ل.س'),
                      _RowSummary(
                          'المبلغ المسترد نقدًا', '${_returnQty * 35} ل.س'),
                      const _RowSummary('تعديل الدين', '0 ل.س'),
                    ],
                },
              ),
            ),
            if (_step > 0)
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: DukkaniPrimaryButton(
                  label: _step == 3 ? 'اعتماد المرتجع' : 'متابعة التسوية',
                  onPressed: () => setState(() => _step += 1),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TypeOption extends StatelessWidget {
  const _TypeOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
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
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Icon(icon, color: colors.textPrimary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: textTheme.titleMedium),
                      Text(subtitle, style: textTheme.bodySmall),
                    ],
                  ),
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

class _InvoicePickTile extends StatelessWidget {
  const _InvoicePickTile(this.title, this.amount, {required this.onTap});

  final String title;
  final String amount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs + 2),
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
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: textTheme.titleSmall),
                Text(
                  amount,
                  style: textTheme.titleSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RowSummary extends StatelessWidget {
  const _RowSummary(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: colors.border, width: 0.75),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: textTheme.bodySmall),
            Text(
              value,
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}
