import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_journey_summary.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class HifzActiveJourneyBanner extends StatelessWidget {
  final SurahJourneySummary summary;
  final int globalDueReviewsCount;
  final VoidCallback onOpenSurahRoad;

  const HifzActiveJourneyBanner({
    super.key,
    required this.summary,
    required this.globalDueReviewsCount,
    required this.onOpenSurahRoad,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final surahInfo = QuranConstants.surahMap[summary.surahId];
    final surahName = isArabic
        ? (surahInfo?.name ?? '')
        : (surahInfo?.englishName ?? '');
    final nextDay = summary.nextUncompletedDay;
    final nextStation =
        nextDay != null ? summary.road.stationForDay(nextDay) : null;
    final retention = summary.retentionPercentAsOf(DateTime.now());

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(24.r),
      padding: EdgeInsets.all(18.w),
      customTintColor: (isDark
              ? AppColors.primaryDarkHeader
              : AppColors.primaryDark)
          .withValues(alpha: 0.88),
      customBorderColor: AppColors.accentGold,
      fallbackDecoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: isDark
              ? [AppColors.primaryDarkHeader, AppColors.primaryDarkSurface]
              : [AppColors.primaryDark, AppColors.primaryDarkSurface],
        ),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: AppColors.accentGold.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: AppColors.accentGold.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color: AppColors.accentGold.withValues(alpha: 0.5),
                  ),
                ),
                child: Text(
                  context.strings.hifzActiveJourneyBadge,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: AppColors.accentGoldLight,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              if (globalDueReviewsCount > 0)
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: AppColors.accentGold,
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${context.strings.hifzTodayReviewTitle} ($globalDueReviewsCount)',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: AppColors.primaryDarkHeader,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
          14.ver,
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.strings.hifzMemorizeSurahHeading(surahName),
                      style: context.textTheme.titleLarge?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    4.ver,
                    Text(
                      nextStation != null && nextDay != null
                          ? '${nextStation.localizedTitle(isArabic)} • ${context.strings.hifzDayTitle(nextDay)}'
                          : context.strings.hifzSurahPlanSubtitle(
                              summary.totalDays,
                            ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: AppColors.storyEmeraldSubText,
                      ),
                    ),
                    6.ver,
                    Text(
                      context.strings.hifzRetentionLabel(retention),
                      style: context.textTheme.labelMedium?.copyWith(
                        color: AppColors.accentGoldLight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              12.hor,
              SizedBox(
                width: 64.r,
                height: 64.r,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: summary.progressFraction,
                      strokeWidth: 5.r,
                      backgroundColor: AppColors.white.withValues(alpha: 0.16),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.accentGold,
                      ),
                    ),
                    Text(
                      '${summary.progressPercent}%',
                      style: context.textTheme.titleSmall?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          14.ver,
          CustomElevatedButton(
            text: summary.isStarted && nextDay != null
                ? context.strings.hifzContinueDayAction(nextDay)
                : context.strings.hifzStartSurahAction,
            backgroundColor: AppColors.accentGold,
            textStyle: const TextStyle(color: AppColors.primaryDarkHeader),
            height: 44.h,
            borderRadius: 16.r,
            onPressed: onOpenSurahRoad,
          ),
        ],
      ),
    );
  }
}

