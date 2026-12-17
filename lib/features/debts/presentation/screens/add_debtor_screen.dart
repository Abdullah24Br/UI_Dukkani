import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../widgets/debtor_form_field.dart';

/// Add Debtor screen (`90.110/إضافة مدين.png`).
class AddDebtorScreen extends StatefulWidget {
  const AddDebtorScreen({super.key});

  @override
  State<AddDebtorScreen> createState() => _AddDebtorScreenState();
}

class _AddDebtorScreenState extends State<AddDebtorScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _openingBalanceController = TextEditingController(text: '0.00');
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _openingBalanceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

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
                      'إضافة مدين',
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
                children: [
                  const SizedBox(height: AppSpacing.sm),
                  Center(
                    child: Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: colors.primarySoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person_add_alt_1_outlined,
                        color: colors.textPrimary,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  DebtorFormField(
                    label: 'الاسم الكامل',
                    icon: Icons.person_outline_rounded,
                    controller: _nameController,
                    hintText: 'أدخل اسم المدين',
                    isRequired: true,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DebtorFormField(
                    label: 'رقم الهاتف',
                    icon: Icons.phone_outlined,
                    controller: _phoneController,
                    hintText: '09XX XXX XXX',
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DebtorFormField(
                    label: 'العنوان',
                    icon: Icons.location_on_outlined,
                    controller: _addressController,
                    hintText: 'أدخل العنوان',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DebtorFormField(
                    label: 'الرصيد الافتتاحي',
                    icon: Icons.account_balance_wallet_outlined,
                    controller: _openingBalanceController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    trailingWidget: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        border: Border(
                          right: BorderSide(color: colors.border, width: 1),
                        ),
                      ),
                      child: Text(
                        'ل.س',
                        style: textTheme.bodyMedium?.copyWith(
                          color: colors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 15,
                        color: colors.textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'الديون السابقة غير المسجلة في التطبيق',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DebtorFormField(
                    label: 'الملاحظات',
                    icon: Icons.article_outlined,
                    controller: _notesController,
                    hintText: 'أضف ملاحظاتك هنا...',
                    maxLines: 3,
                  ),
                  const SizedBox(height: AppSpacing.lg),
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
              child: Column(
                children: [
                  DukkaniPrimaryButton(
                    label: 'حفظ المدين',
                    icon: Icons.check_rounded,
                    onPressed: () => context.pop(),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '* الاسم الكامل حقل إلزامي',
                    style: textTheme.bodySmall,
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
