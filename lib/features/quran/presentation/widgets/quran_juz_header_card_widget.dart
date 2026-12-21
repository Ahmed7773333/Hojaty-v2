import 'package:material_ui/material_ui.dart';
import 'package:hojaty/config/theme/liquid_glass_surface_variant.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/quran/constants/quran_text_helper.dart';
import 'package:hojaty/features/quran/data/models/quran_juz_section_model.dart';

class QuranJuzHeaderCardWidget extends StatelessWidget {
  final QuranJuzSectionModel juz;
  final bool isExpanded;
  final bool isCurrentJuz;
  final VoidCallback onToggleExpand;
  final ValueChanged<int> onOpenJuz;

  const QuranJuzHeaderCardWidget({
    super.key,
    required this.juz,
    required this.isExpanded,
    required this.isCurrentJuz,
    required this.onToggleExpand,
    required this.onOpenJuz,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final accentColor = isDark ? AppColors.accentGold : AppColors.primaryDark;
    final juzTitle = isArabic
        ? QuranTextHelper.convertToArabicJuzs(juz.juzNumber)
        : context.strings.juzNumber(juz.juzNumber);
    final startSurahName = isArabic
        ? juz.startSurahArabicName
        : juz.startSurahEnglishName;
    final isHighlighted = isCurrentJuz || isExpanded;

    return LiquidGlassContainer(
      variant: LiquidGlassSurfaceVariant.card,
      borderRadius: BorderRadius.circular(20.r),
      customTintColor: isCurrentJuz
          ? Color.alphaBlend(
              accentColor.withValues(alpha: isDark ? 0.14 : 0.08),
              context
                  .liquidGlassStyle(LiquidGlassSurfaceVariant.card)
                  .tintColor,
            )
          : null,
      customBorderColor: isHighlighted ? accentColor : null,
      customBorderWidth: isCurrentJuz ? 1.6 : (isExpanded ? 1.2 : null),
      fallbackDecoration: BoxDecoration(
        color: isCurrentJuz
            ? (isDark ? AppColors.darkCardSelected : AppColors.lightCardSelected)
            : (isDark ? AppColors.darkSurface : AppColors.lightSurface),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isHighlighted
              ? accentColor
              : (isDark
                    ? AppColors.darkBorderUnselected
                    : AppColors.lightBorderUnselected),
          width: isCurrentJuz ? 1.6 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: isDark ? 0.18 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onToggleExpand,
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            child: Row(
              children: [
                Container(
                  width: 44.r,
                  height: 44.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.primaryDarkSurface
                        : AppColors.lightCardSelected,
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(
                      color: accentColor.withValues(alpha: 0.6),
                      width: 1.2,
                    ),
                  ),
                  child: Text(
                    '${juz.juzNumber}',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: accentColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                12.hor,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              juzTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.titleMedium?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextPrimary
                                    : AppColors.lightTextPrimary,
                                fontWeight: FontWeight.w800,
                                fontSize: 15.sp,
                              ),
                            ),
                          ),
                          if (isCurrentJuz) ...[
                            8.hor,
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.w,
                                vertical: 2.h,
                              ),
                              decoration: BoxDecoration(
                                color: accentColor.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                context.strings.currentReadingPosition,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: accentColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      4.ver,
                      Text(
                        '$startSurahName • ${context.strings.pageRangeLabel(juz.startPage, juz.endPage)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
                8.hor,
                InkWell(
                  onTap: () => onOpenJuz(juz.startPage),
                  borderRadius: BorderRadius.circular(10.r),
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: isDark ? 0.18 : 0.10),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Text(
                      context.strings.openJuz,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: accentColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),
                6.hor,
                AnimatedRotation(
                  turns: isExpanded ? 0.5 : 0.0,
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeInOut,
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                    size: 22.r,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
