import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Excel import wizard (`90.98`–`90.106` استيراد المنتجات Excel).
class ExcelImportScreen extends StatefulWidget {
  const ExcelImportScreen({super.key});

  @override
  State<ExcelImportScreen> createState() => _ExcelImportScreenState();
}

class _ExcelImportScreenState extends State<ExcelImportScreen> {
  int _step = 0; // 0=Select, 1=ColumnMap, 2=Preview, 3=Result

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    if (_step == 3) {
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
                        'نتيجة الاستيراد',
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
                  'اكتمل الاستيراد',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text('products.xlsx', style: textTheme.bodySmall),
                const SizedBox(height: AppSpacing.md),
                _Row('منتجات مضافة', '104'),
                _Row('منتجات محدثة', '6'),
                _Row('صفوف مرفوضة', '10'),
                const Spacer(),
                DukkaniPrimaryButton(
                  label: 'عرض المنتجات',
                  onPressed: () => context.pop(),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final title = switch (_step) {
      0 => 'استيراد المنتجات',
      1 => 'ربط أعمدة Excel',
      _ => 'معاينة الاستيراد',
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
                    onTap: () =>
                        _step > 0 ? setState(() => _step -= 1) : context.pop(),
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
                      const SizedBox(height: AppSpacing.xs),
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
                            Text('استيراد محلي', style: textTheme.bodySmall),
                            Text(
                              'Excel',
                              style: textTheme.headlineLarge?.copyWith(
                                color: colors.onPrimary,
                                fontSize: 28,
                              ),
                            ),
                            Text('ملفات XLSX', style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: colors.surfaceSubtle,
                          borderRadius:
                              BorderRadius.circular(AppSpacing.radiusLg),
                        ),
                        child: Text(
                          'يمكنك استخدام ملفك الخاص وربط أعمدته دون الالتزام بقالب واحد.',
                          style: textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      DukkaniPrimaryButton(
                        label: 'تحميل القالب الاختياري',
                        backgroundColor: colors.surface,
                        foregroundColor: colors.textPrimary,
                        borderColor: colors.border,
                        height: 46,
                        onPressed: () {},
                      ),
                    ],
                  1 => [
                      const SizedBox(height: AppSpacing.xs),
                      _Row('اسم المنتج *', 'Product name'),
                      _Row('تكلفة الشراء *', 'Cost'),
                      _Row('سعر البيع *', 'Price'),
                      _Row('وحدة القياس *', 'قطعة — افتراضية'),
                      _Row('الباركود', 'Barcode'),
                      _Row('الكمية', 'Stock'),
                    ],
                  _ => [
                      const SizedBox(height: AppSpacing.xs),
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
                            Text('صفوف الملف', style: textTheme.bodySmall),
                            Text(
                              '120',
                              style: textTheme.headlineLarge?.copyWith(
                                color: colors.onPrimary,
                                fontSize: 28,
                              ),
                            ),
                            Text('110 صالحة · 10 مرفوضة',
                                style: textTheme.bodySmall),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      _Row('حليب كامل الدسم · صالح', '35 ل.س'),
                      _Row('أرز 1 كغ · تطابق مع منتج موجود', '55 ل.س'),
                      _Row('الصف 18 · اسم المنتج فارغ', 'مرفوض'),
                    ],
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: switch (_step) {
                  0 => 'اختيار ملف Excel',
                  1 => 'معاينة البيانات',
                  _ => 'اعتماد الاستيراد',
                },
                onPressed: () => setState(() => _step += 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row(this.left, this.right);

  final String left;
  final String right;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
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
            Text(left, style: textTheme.titleSmall),
            Text(
              right,
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}
