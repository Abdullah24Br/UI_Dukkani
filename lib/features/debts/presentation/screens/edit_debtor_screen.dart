import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../widgets/debtor_form_field.dart';

/// Edit Debtor screen (`90.112/تعديل المدين.png`).
class EditDebtorScreen extends StatefulWidget {
  const EditDebtorScreen({required this.debtorId, super.key});

  final String debtorId;

  @override
  State<EditDebtorScreen> createState() => _EditDebtorScreenState();
}

class _EditDebtorScreenState extends State<EditDebtorScreen> {
  final _nameController = TextEditingController(text: 'أبو سامر الحلبي');
  final _phoneController = TextEditingController(text: '099 000 0000');
  final _addressController = TextEditingController(text: 'حي الميدان');
  final _notesController =
      TextEditingController(text: 'يفضل التسديد نهاية الأسبوع');

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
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
                      'تعديل المدين',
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
                        Icons.manage_accounts_outlined,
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
                    isRequired: true,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DebtorFormField(
                    label: 'رقم الهاتف',
                    icon: Icons.phone_outlined,
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DebtorFormField(
                    label: 'العنوان',
                    icon: Icons.location_on_outlined,
                    controller: _addressController,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  DebtorFormField(
                    label: 'الملاحظات',
                    icon: Icons.article_outlined,
                    controller: _notesController,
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
                    label: 'حفظ التعديلات',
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
