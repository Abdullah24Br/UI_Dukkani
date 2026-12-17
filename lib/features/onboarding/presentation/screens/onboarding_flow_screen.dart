import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

/// Full first-launch onboarding flow (`90.01` Splash -> `90.02` Welcome -> `90.03` Store -> `90.06` Sale Setup -> `90.10` Ready).
class OnboardingFlowScreen extends StatefulWidget {
  const OnboardingFlowScreen({super.key});

  @override
  State<OnboardingFlowScreen> createState() => _OnboardingFlowScreenState();
}

class _OnboardingFlowScreenState extends State<OnboardingFlowScreen> {
  int _step = 0; // 0=Splash, 1=Welcome, 2=StoreData, 3=SaleSettings, 4=Ready
  int _currencyMode = 0;
  int _rateMode = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;

    // 90.01 Full Gold Splash
    if (_step == 0) {
      return Scaffold(
        backgroundColor: colors.primary,
        body: SafeArea(
          child: InkWell(
            onTap: () => setState(() => _step = 1),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                children: [
                  const Spacer(),
                  SvgPicture.asset(
                    'Dukkani/Logo/Primary/Arabic.svg',
                    height: 62,
                    colorFilter: ColorFilter.mode(
                      colors.onPrimary,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'DUKKANI',
                    style: textTheme.labelLarge?.copyWith(
                      color: colors.onPrimary,
                      letterSpacing: 3,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'إدارة محلك بكل بساطة',
                    style: textTheme.bodyMedium?.copyWith(
                      color: colors.onPrimary.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    // 90.02 Welcome Screen
    if (_step == 1) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
                const SizedBox(height: AppSpacing.md),
                SvgPicture.asset(
                  'Dukkani/Logo/Primary/Arabic.svg',
                  height: 32,
                  colorFilter: ColorFilter.mode(
                    colors.textPrimary,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Icon(
                    Icons.storefront_outlined,
                    size: 76,
                    color: colors.onPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'أهلاً بك في دكاني',
                  style: textTheme.displaySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'مبيعاتك ومنتجاتك وحسابات محلك بمكان واحد.',
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.lg),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.surfaceSubtle,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'بياناتك محفوظة على جهازك',
                        style: textTheme.titleSmall,
                      ),
                      Text(
                        'بدون حساب أو اتصال دائم بالإنترنت.',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                DukkaniPrimaryButton(
                  label: 'إنشاء محل جديد',
                  onPressed: () => setState(() => _step = 2),
                ),
                const SizedBox(height: AppSpacing.xs + 2),
                DukkaniPrimaryButton(
                  label: 'استعادة نسخة سابقة',
                  backgroundColor: colors.surface,
                  foregroundColor: colors.textPrimary,
                  borderColor: colors.border,
                  onPressed: () => context.push(AppRoutes.backupPath),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // 90.10 Ready Screen
    if (_step == 4) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              children: [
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
                  'محلك جاهز!',
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 24,
                  ),
                ),
                const SizedBox(height: 4),
                Text('تم حفظ إعداداتك محليًا', style: textTheme.bodySmall),
                const SizedBox(height: AppSpacing.lg),
                Container(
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
                      Text('اسم المحل', style: textTheme.bodySmall),
                      Text('محل النمر', style: textTheme.titleSmall),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: colors.primary,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('حالة الإعداد', style: textTheme.bodySmall),
                      Text(
                        'جاهز للعمل',
                        style: textTheme.headlineSmall?.copyWith(
                          color: colors.onPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                DukkaniPrimaryButton(
                  label: 'ابدأ باستخدام دكاني',
                  onPressed: () => context.go(AppRoutes.home),
                ),
              ],
            ),
          ),
        ),
      );
    }

    // 90.03 Store Data (step 2) & 90.06 Sale Settings (step 3)
    final isStep1 = _step == 2;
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
                    onTap: () => setState(() => _step -= 1),
                  ),
                  Expanded(
                    child: Text(
                      isStep1 ? 'بيانات محلك' : 'إعدادات البيع',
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
            Padding(
              padding: AppSpacing.pagePadding,
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Container(
                      height: 4,
                      decoration: BoxDecoration(
                        color:
                            isStep1 ? colors.surfaceSubtle : colors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: AppSpacing.pagePadding,
                children: isStep1
                    ? [
                        const SizedBox(height: AppSpacing.md),
                        Text('اسم المحل *', style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller: TextEditingController(text: 'محل النمر'),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('اسم المالك — اختياري',
                            style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller:
                              TextEditingController(text: 'رائد الجلاب'),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('رقم الهاتف — اختياري',
                            style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller:
                              TextEditingController(text: '09XX XXX XXX'),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('العنوان — اختياري', style: textTheme.titleSmall),
                        const SizedBox(height: 6),
                        TextField(
                          controller: TextEditingController(text: 'حمص'),
                        ),
                      ]
                    : [
                        const SizedBox(height: AppSpacing.md),
                        Text('عملات البيع', style: textTheme.titleSmall),
                        const SizedBox(height: AppSpacing.xs),
                        DukkaniSegmentedControl<int>(
                          selectedValue: _currencyMode,
                          onChanged: (v) => setState(() => _currencyMode = v),
                          segments: const [
                            DukkaniSegment(value: 0, label: 'الليرة فقط'),
                            DukkaniSegment(value: 1, label: 'الليرة والدولار'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('سعر الصرف', style: textTheme.titleSmall),
                        const SizedBox(height: AppSpacing.xs),
                        DukkaniSegmentedControl<int>(
                          selectedValue: _rateMode,
                          onChanged: (v) => setState(() => _rateMode = v),
                          segments: const [
                            DukkaniSegment(value: 0, label: 'تلقائي'),
                            DukkaniSegment(value: 1, label: 'يدوي'),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.md),
                        Text('إعدادات المسح', style: textTheme.titleSmall),
                        const SizedBox(height: AppSpacing.xs),
                        _SwitchTile('المسح المتتابع', true),
                        _SwitchTile('صوت المسح', true),
                        _SwitchTile('الاهتزاز', true),
                      ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: isStep1 ? 'متابعة' : 'إكمال الإعداد',
                onPressed: () => setState(() => _step += 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile(this.title, this.initial);

  final String title;
  final bool initial;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: colors.border, width: 0.75),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: Theme.of(context).textTheme.bodyLarge),
            Switch(value: initial, onChanged: (_) {}),
          ],
        ),
      ),
    );
  }
}
