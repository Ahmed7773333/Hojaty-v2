import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/presentation/widgets/mushaf_overlay_view.dart';
import 'package:hojaty/features/hifz/presentation/widgets/station/hifz_smart_recite_launch_button.dart';
import 'package:material_ui/material_ui.dart';

class HifzScopedMushafView extends StatelessWidget {
  final DaySlice day;
  final int dayIndex;
  final int totalDaysInStation;
  final List<HifzAyahContent> ayahs;
  final int? activeGlobalAyahId;
  final bool isHidden;
  final Set<int> revealedGlobalAyahs;
  final bool isPlaying;
  final VoidCallback onPreviousDay;
  final VoidCallback onNextDay;
  final VoidCallback onTogglePlay;
  final VoidCallback onToggleHide;
  final ValueChanged<int> onTapAyah;
  final VoidCallback? onStartSmartRecite;

  const HifzScopedMushafView({
    super.key,
    required this.day,
    required this.dayIndex,
    required this.totalDaysInStation,
    required this.ayahs,
    required this.activeGlobalAyahId,
    required this.isHidden,
    required this.revealedGlobalAyahs,
    required this.isPlaying,
    required this.onPreviousDay,
    required this.onNextDay,
    required this.onTogglePlay,
    required this.onToggleHide,
    required this.onTapAyah,
    this.onStartSmartRecite,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18.r),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.mushafNightBackground
                      : AppColors.mushafLightBackground,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(
                    color: AppColors.accentGold.withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: MushafOverlayView(
                        ayahs: ayahs,
                        activeGlobalAyahId: activeGlobalAyahId??0,
                        isTestingMode: isHidden,
                        revealedAyahs: revealedGlobalAyahs,
                        onTapAyah: onTapAyah,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 6.h,
                      ),
                      color: isDark
                          ? AppColors.primaryDarkHeader
                          : AppColors.accentGoldExtraLight,
                      child: Text(
                        '${context.strings.hifzDayTitle(day.dayNumber)} • ${context.strings.hifzDayRangeSummary(day.startAyah, day.endAyah, day.ayahCount)}',
                        textAlign: TextAlign.center,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? AppColors.accentGoldLight
                              : AppColors.primaryDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        10.ver,
        if (onStartSmartRecite != null) ...[
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: HifzSmartReciteLaunchButton(onPressed: onStartSmartRecite),
          ),
          10.ver,
        ],
        Container(
          margin: EdgeInsets.fromLTRB(
            16.w,
            0,
            16.w,
            14.h + MediaQuery.paddingOf(context).bottom,
          ),
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: isDark
                  ? AppColors.darkBorderUnselected
                  : AppColors.lightBorderUnselected,
            ),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: dayIndex > 0 ? onPreviousDay : null,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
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
                    Text(
                      '${dayIndex + 1} / $totalDaysInStation',
                      style: context.textTheme.labelSmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onToggleHide,
                icon: Icon(
                  isHidden
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_outlined,
                  color: AppColors.accentGold,
                ),
              ),
              IconButton(
                onPressed: onTogglePlay,
                icon: Icon(
                  isPlaying
                      ? Icons.pause_circle_filled_rounded
                      : Icons.play_circle_filled_rounded,
                  color: AppColors.accentGold,
                  size: 30.r,
                ),
              ),
              IconButton(
                onPressed:
                    dayIndex + 1 < totalDaysInStation ? onNextDay : null,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

