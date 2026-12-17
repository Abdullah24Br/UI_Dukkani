import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum ExchangeRateMode { auto, manual }

/// Exchange rate settings bottom sheet (`09.01/تلقائي.png` & `09.02/يدوي.png`).
class ExchangeRateSheet extends StatefulWidget {
  const ExchangeRateSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showDukkaniBottomSheet<void>(
      context: context,
      builder: (_) => const ExchangeRateSheet(),
    );
  }

  @override
  State<ExchangeRateSheet> createState() => _ExchangeRateSheetState();
}

class _ExchangeRateSheetState extends State<ExchangeRateSheet> {
  ExchangeRateMode _mode = ExchangeRateMode.auto;
  final TextEditingController _manualRateController =
      TextEditingController(text: '152.50');

  @override
  void dispose() {
    _manualRateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isAuto = _mode == ExchangeRateMode.auto;

    return DukkaniBottomSheetScaffold(
      title: 'سعر الصرف',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'سعر الدولار المعتمد',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onPrimary.withValues(alpha: 0.85),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            _manualRateController.text.isEmpty
                                ? '152.50'
                                : _manualRateController.text,
                            style: textTheme.headlineLarge?.copyWith(
                              color: colors.onPrimary,
                              fontSize: 26,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'ل.س',
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.onPrimary.withValues(alpha: 0.85),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isAuto
                            ? 'آخر تحديث: 10:40 · Liraty'
                            : 'آخر تحديث: 10:40 · يدوي',
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.onPrimary.withValues(alpha: 0.78),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  ),
                  child: Icon(
                    Icons.swap_horiz_rounded,
                    color: colors.textPrimary,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'طريقة تحديد السعر',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: AppSpacing.xs),
          DukkaniSegmentedControl<ExchangeRateMode>(
            selectedValue: _mode,
            onChanged: (value) => setState(() => _mode = value),
            segments: const [
              DukkaniSegment(value: ExchangeRateMode.auto, label: 'تلقائي'),
              DukkaniSegment(value: ExchangeRateMode.manual, label: 'يدوي'),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          if (isAuto) ...[
            Material(
              color: colors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                side: BorderSide(color: colors.border, width: 0.75),
              ),
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm + 2,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.refresh_rounded,
                        size: 19,
                        color: colors.textPrimary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'تحديث السعر الآن',
                        style: textTheme.titleMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'يُحدّث كل ساعة عند توفر الإنترنت.\nعند الانقطاع يُستخدم آخر سعر صالح.',
              style: textTheme.bodySmall,
            ),
          ] else ...[
            Container(
              height: 54,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(color: colors.primary, width: 1.25),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _manualRateController,
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                      onChanged: (_) => setState(() {}),
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  Text(
                    'ل.س / 1\$',
                    textDirection: TextDirection.rtl,
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'يبقى السعر ثابتًا حتى تعدّله يدويًا.',
              style: textTheme.bodySmall,
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          DukkaniPrimaryButton(
            label: 'حفظ الإعدادات',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
