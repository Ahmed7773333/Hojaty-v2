import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/station_road.dart';
import 'package:material_ui/material_ui.dart';

class HifzStationRoadCard extends StatelessWidget {
  final StationRoad station;
  final int completedDays;
  final VoidCallback onTap;

  const HifzStationRoadCard({
    super.key,
    required this.station,
    required this.completedDays,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final total = station.totalDays;
    final isDone = total > 0 && completedDays >= total;
    final fraction = total <= 0 ? 0.0 : (completedDays / total).clamp(0.0, 1.0);

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(20.r),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isDone
              ? AppColors.accentGold
              : (isDark
                  ? AppColors.darkBorderUnselected
                  : AppColors.lightBorderUnselected),
        ),
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Row(
              children: [
                Container(
                  width: 42.r,
                  height: 42.r,
                  decoration: BoxDecoration(
                    color: isDone
                        ? AppColors.accentGold
                        : (isDark
                            ? AppColors.darkBadgeOuter
                            : AppColors.lightCardSelected),
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: isDone
                      ? Icon(
                          Icons.check_rounded,
                          color: AppColors.primaryDarkHeader,
                          size: 22.r,
                        )
                      : Text(
                          '${station.index}',
                          style: context.textTheme.titleSmall?.copyWith(
                            color: isDark
                                ? AppColors.accentGoldLight
                                : AppColors.primaryDark,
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
                        context.strings.hifzStationHeaderTitle(
                          station.index,
                          station.localizedTitle(isArabic),
                        ),
                        style: context.textTheme.titleSmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      4.ver,
                      Text(
                        context.strings.hifzStationSubtitle(
                          station.startAyah,
                          station.endAyah,
                          station.firstDayNumber,
                          station.lastDayNumber,
                        ),
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                      8.ver,
                      Row(
                        children: [
                          Text(
                            context.strings.hifzStationDaysProgress(
                              completedDays,
                              total,
                            ),
                            style: context.textTheme.labelSmall?.copyWith(
                              color: isDone
                                  ? AppColors.accentGold
                                  : (isDark
                                      ? AppColors.darkTextMuted
                                      : AppColors.lightTextMuted),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          10.hor,
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6.r),
                              child: LinearProgressIndicator(
                                value: fraction,
                                minHeight: 5.h,
                                backgroundColor: isDark
                                    ? AppColors.darkCardUnselected
                                    : AppColors.lightBorderUnselected,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  isDone
                                      ? AppColors.accentGold
                                      : (isDark
                                          ? AppColors.accentGold
                                          : AppColors.primaryDark),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                8.hor,
                Icon(
                  Icons.chevron_right_rounded,
                  color: isDark
                      ? AppColors.darkTextMuted
                      : AppColors.lightTextMuted,
                  size: 22.r,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

