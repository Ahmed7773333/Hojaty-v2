import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';
import 'package:material_ui/material_ui.dart';

class HifzDayChecklistTile extends StatelessWidget {
  final DaySlice day;
  final bool isCompleted;
  final VoidCallback onToggleCompleted;
  final VoidCallback onOpenDay;

  const HifzDayChecklistTile({
    super.key,
    required this.day,
    required this.isCompleted,
    required this.onToggleCompleted,
    required this.onOpenDay,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(18.r),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isCompleted
              ? AppColors.accentGold
              : (isDark
                  ? AppColors.darkBorderUnselected
                  : AppColors.lightBorderUnselected),
        ),
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onOpenDay,
          borderRadius: BorderRadius.circular(18.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            child: Row(
              children: [
                Container(
                  width: 38.r,
                  height: 38.r,
                  decoration: BoxDecoration(
                    color: isCompleted
                        ? AppColors.accentGold
                        : (isDark
                            ? AppColors.darkBadgeOuter
                            : AppColors.lightCardSelected),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '${day.dayNumber}',
                    style: context.textTheme.titleSmall?.copyWith(
                      color: isCompleted
                          ? AppColors.primaryDarkHeader
                          : (isDark
                              ? AppColors.accentGoldLight
                              : AppColors.primaryDark),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                14.hor,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.strings.hifzDayTitle(day.dayNumber),
                        style: context.textTheme.titleSmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      4.ver,
                      Text(
                        context.strings.hifzDayRangeSummary(
                          day.startAyah,
                          day.endAyah,
                          day.ayahCount,
                        ),
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onToggleCompleted,
                  icon: Icon(
                    isCompleted
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: isCompleted
                        ? AppColors.accentGold
                        : (isDark
                            ? AppColors.darkTextMuted
                            : AppColors.lightTextMuted),
                    size: 28.r,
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

