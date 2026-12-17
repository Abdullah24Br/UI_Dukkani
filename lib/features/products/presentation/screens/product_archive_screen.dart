import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/widgets/dukkani_icon_circle_button.dart';
import '../../../../core/widgets/dukkani_primary_button.dart';
import '../../../../core/widgets/dukkani_search_bar.dart';
import '../../../../core/widgets/dukkani_segmented_control.dart';

enum ArchiveTab { archived, trash }

/// Archived products & trash bin screen (`04.30` المنتجات المؤرشفة & `04.31` سلة المحذوفات).
class ProductArchiveScreen extends StatefulWidget {
  const ProductArchiveScreen({super.key});

  @override
  State<ProductArchiveScreen> createState() => _ProductArchiveScreenState();
}

class _ProductArchiveScreenState extends State<ProductArchiveScreen> {
  ArchiveTab _tab = ArchiveTab.archived;

  @override
  Widget build(BuildContext context) {
    final colors = context.dukkaniColors;
    final textTheme = Theme.of(context).textTheme;
    final isArchived = _tab == ArchiveTab.archived;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            AppSpacing.sm,
            AppSpacing.md,
            AppSpacing.xl,
          ),
          children: [
            Row(
              children: [
                DukkaniIconCircleButton(
                  icon: Icons.arrow_back_rounded,
                  onTap: () => context.pop(),
                ),
                Expanded(
                  child: Text(
                    isArchived ? 'المنتجات المؤرشفة' : 'سلة المحذوفات',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(width: 42),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            DukkaniSegmentedControl<ArchiveTab>(
              selectedValue: _tab,
              onChanged: (v) => setState(() => _tab = v),
              segments: const [
                DukkaniSegment(value: ArchiveTab.archived, label: 'الأرشيف'),
                DukkaniSegment(value: ArchiveTab.trash, label: 'المحذوفات'),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            const DukkaniSearchBar(hintText: 'ابحث في الأرشيف'),
            const SizedBox(height: AppSpacing.md),
            if (isArchived) ...[
              _ArchivedCard('سكر أبيض 1 كغ', 'تمت الأرشفة: 21 نوفمبر', '0'),
              const SizedBox(height: AppSpacing.xs),
              _ArchivedCard('عصير تفاح قديم', 'تمت الأرشفة: 5 ديسمبر', '0'),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                ),
                child: Text(
                  'المنتجات المحذوفة غير المرتبطة بعمليات تُحفظ لمدة 30 يومًا.',
                  style: textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              _ArchivedCard('منتج تجريبي', 'متبقي للاستعادة', '28 يومًا'),
            ],
            const SizedBox(height: AppSpacing.md),
            DukkaniPrimaryButton(
              label: 'استعادة المنتج',
              backgroundColor: colors.surface,
              foregroundColor: colors.textPrimary,
              borderColor: colors.border,
              onPressed: () => context.pop(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ArchivedCard extends StatelessWidget {
  const _ArchivedCard(this.title, this.subtitle, this.trailing);

  final String title;
  final String subtitle;
  final String trailing;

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
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.titleSmall),
              Text(subtitle, style: textTheme.bodySmall),
            ],
          ),
          Text(
            trailing,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}
