import 'package:flutter/services.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_metal_item_model.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:material_ui/material_ui.dart';

class ZakatMetalItemCard extends StatelessWidget {
  const ZakatMetalItemCard({
    super.key,
    required this.item,
    required this.isExemptBySettings,
    required this.onDelete,
  });

  final ZakatMetalItemModel item;
  final bool isExemptBySettings;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final metalLabel = item.metal == ZakatMetalType.gold
        ? context.strings.zakatMetalGoldLabel
        : context.strings.zakatMetalSilverLabel;
    final karatLabel = item.metal == ZakatMetalType.gold
        ? '${item.karat}K'
        : '${item.karat}';
    final purposeLabel = item.isPersonalJewelry
        ? context.strings.zakatMetalPurposeJewelry
        : context.strings.zakatMetalPurposeSavings;

    return Card(
      margin: EdgeInsetsDirectional.zero,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(14.w, 10.h, 8.w, 10.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: AppColors.accentGold.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.diamond_outlined,
                color: isDark
                    ? AppColors.accentGoldLight
                    : AppColors.accentGoldDark,
                size: 20.r,
              ),
            ),
            12.hor,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$metalLabel • $purposeLabel',
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.colors.onSurface,
                    ),
                  ),
                  2.ver,
                  Text(
                    context.strings.zakatMetalItemSummary(
                      ZakatFormatters.formatNumber(item.weightGrams),
                      karatLabel,
                      ZakatFormatters.formatNumber(item.pureGrams),
                    ),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (isExemptBySettings) ...[
                    4.ver,
                    Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 8.w,
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.outline.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        context.strings.zakatMetalExemptTag,
                        style: context.textTheme.labelSmall?.copyWith(
                          fontSize: 10.sp,
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              tooltip: context.strings.zakatDeleteItemTooltip,
              onPressed: () {
                HapticFeedback.lightImpact();
                onDelete();
              },
              icon: Icon(
                Icons.delete_outline_rounded,
                color: context.colors.error,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
