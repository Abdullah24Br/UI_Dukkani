import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_bottom_sheet_scaffold.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

enum DebtorMenuAction { edit, statement, archive }

/// Debtor options bottom sheet (`90.113/خيارات المدين.png`).
class DebtorOptionsSheet extends StatelessWidget {
  const DebtorOptionsSheet({super.key});

  static Future<DebtorMenuAction?> show(BuildContext context) {
    return showDukkaniBottomSheet<DebtorMenuAction>(
      context: context,
      builder: (_) => const DebtorOptionsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;

    return DukkaniBottomSheetScaffold(
      title: 'خيارات المدين',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DukkaniPrimaryButton(
            label: 'تعديل بيانات المدين',
            backgroundColor: colors.surface,
            foregroundColor: colors.textPrimary,
            borderColor: colors.border,
            onPressed: () => Navigator.of(context).pop(DebtorMenuAction.edit),
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          DukkaniPrimaryButton(
            label: 'كشف الحساب',
            backgroundColor: colors.surface,
            foregroundColor: colors.textPrimary,
            borderColor: colors.border,
            onPressed: () =>
                Navigator.of(context).pop(DebtorMenuAction.statement),
          ),
          const SizedBox(height: AppSpacing.xs + 2),
          DukkaniPrimaryButton(
            label: 'أرشفة المدين',
            backgroundColor: colors.dangerBg,
            foregroundColor: colors.dangerStrong,
            onPressed: () =>
                Navigator.of(context).pop(DebtorMenuAction.archive),
          ),
        ],
      ),
    );
  }
}
