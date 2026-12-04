import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_journey_summary.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';
import 'package:material_ui/material_ui.dart';

class HifzSurahDirectoryTile extends StatelessWidget {
  final SurahJourneySummary summary;
  final VoidCallback onTap;

  const HifzSurahDirectoryTile({
    super.key,
    required this.summary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final info = QuranConstants.surahMap[summary.surahId];
    final name = isArabic ? (info?.name ?? '') : (info?.englishName ?? '');
    final revType = isArabic
        ? (info?.arabicRevelationType ?? '')
        : (info?.revelationType ?? '');

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(18.r),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: summary.isActive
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
          borderRadius: BorderRadius.circular(18.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            child: Row(
              children: [
                Container(
                  width: 40.r,
                  height: 40.r,
                  decoration: BoxDecoration(
                    color: summary.isCompleted
                        ? AppColors.accentGold
                        : (isDark
                            ? AppColors.darkBadgeOuter
                            : AppColors.lightCardSelected),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  alignment: Alignment.center,
                  child: summary.isCompleted
                      ? Icon(
                          Icons.check_rounded,
                          color: AppColors.primaryDarkHeader,
                          size: 20.r,
                        )
                      : Text(
                          '${summary.surahId}',
                          style: context.textTheme.labelLarge?.copyWith(
                            color: isDark
                                ? AppColors.accentGoldLight
                                : AppColors.primaryDark,
                            fontWeight: FontWeight.w800,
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
                          Expanded(
                            child: Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.titleMedium?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextPrimary
                                    : AppColors.lightTextPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            '${summary.progressPercent}%',
                            style: context.textTheme.labelMedium?.copyWith(
                              color: summary.progressPercent > 0
                                  ? AppColors.accentGold
                                  : (isDark
                                      ? AppColors.darkTextMuted
                                      : AppColors.lightTextMuted),
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      4.ver,
                      Text(
                        '${context.strings.hifzStationsAndDays(summary.road.stationCount, summary.totalDays)} • $revType',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                      8.ver,
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6.r),
                        child: LinearProgressIndicator(
                          value: summary.progressFraction,
                          minHeight: 5.h,
                          backgroundColor: isDark
                              ? AppColors.darkCardUnselected
                              : AppColors.lightBorderUnselected,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            summary.isCompleted
                                ? AppColors.accentGold
                                : (isDark
                                    ? AppColors.accentGold
                                    : AppColors.primaryDark),
                          ),
                        ),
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

