import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';

/// Record damaged stock screen (`04.22` تسجيل تالف).
class RecordDamagedScreen extends StatefulWidget {
  const RecordDamagedScreen({required this.productId, super.key});

  final String productId;

  @override
  State<RecordDamagedScreen> createState() => _RecordDamagedScreenState();
}

class _RecordDamagedScreenState extends State<RecordDamagedScreen> {
  final _qtyController = TextEditingController(text: '2');

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final qty = int.tryParse(_qtyController.text.trim()) ?? 0;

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
                      'تسجيل تالف',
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
                  const SizedBox(height: AppSpacing.xs),
                  _Tile('حليب كامل الدسم', '24 قطعة'),
                  const SizedBox(height: AppSpacing.md),
                  Text('الكمية التالفة', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _qtyController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text('السبب', style: textTheme.titleSmall),
                  const SizedBox(height: 6),
                  TextField(
                    controller: TextEditingController(text: 'تلف العبوة'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _Tile('آخر تكلفة شراء', '28 ل.س'),
                  const SizedBox(height: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colors.dangerBg,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'الخسارة',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.dangerText,
                          ),
                        ),
                        Text(
                          '${qty * 28} ل.س',
                          style: textTheme.headlineLarge?.copyWith(
                            color: colors.dangerStrong,
                            fontSize: 28,
                          ),
                        ),
                        Text(
                          'المخزون بعد العملية: ${(24 - qty).clamp(0, 24)}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colors.dangerText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: DukkaniPrimaryButton(
                label: 'اعتماد التالف',
                onPressed: () => context.pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.left, this.right);

  final String left;
  final String right;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    return Container(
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
    );
  }
}
