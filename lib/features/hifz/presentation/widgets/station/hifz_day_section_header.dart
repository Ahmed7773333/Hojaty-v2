import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';
import 'package:material_ui/material_ui.dart';

class HifzDaySectionHeader extends StatelessWidget {
  final DaySlice day;
  final bool isCompleted;
  final bool isPlaying;
  final bool isLoading;
  final int repeatCount;
  final bool isHidden;
  final int recordingCount;
  final VoidCallback onTogglePlay;
  final VoidCallback onCycleRepeat;
  final VoidCallback onToggleHide;
  final VoidCallback onOpenRecordings;
  final VoidCallback onToggleCompleted;
  final VoidCallback? onStartSmartRecite;

  const HifzDaySectionHeader({
    super.key,
    required this.day,
    required this.isCompleted,
    required this.isPlaying,
    required this.isLoading,
    required this.repeatCount,
    required this.isHidden,
    required this.recordingCount,
    required this.onTogglePlay,
    required this.onCycleRepeat,
    required this.onToggleHide,
    required this.onOpenRecordings,
    required this.onToggleCompleted,
    this.onStartSmartRecite,
  });

  String _repeatLabel(BuildContext context) {
    switch (repeatCount) {
      case 3:
        return context.strings.hifzLoopThree;
      case 5:
        return context.strings.hifzLoopFive;
      case -1:
        return context.strings.hifzLoopInfinity;
      default:
        return context.strings.hifzLoopOff;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.centerStart,
          end: AlignmentDirectional.centerEnd,
          colors: isDark
              ? [AppColors.primaryDarkHeader, AppColors.primaryDarkSurface]
              : [AppColors.primaryDark, AppColors.primaryDarkSurface],
        ),
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: AppColors.accentGold.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          InkWell(
            onTap: onToggleCompleted,
            borderRadius: BorderRadius.circular(16.r),
            child: Icon(
              isCompleted
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: isCompleted
                  ? AppColors.accentGold
                  : AppColors.white.withValues(alpha: 0.65),
              size: 22.r,
            ),
          ),
          8.hor,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.strings.hifzDayTitle(day.dayNumber),
                  style: context.textTheme.titleSmall?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  context.strings.hifzDayRangeSummary(
                    day.startAyah,
                    day.endAyah,
                    day.ayahCount,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelSmall?.copyWith(
                    color: AppColors.storyEmeraldSubText,
                  ),
                ),
              ],
            ),
          ),
          if (onStartSmartRecite != null)
            Tooltip(
              message: context.strings.hifzSmartReciteTooltip,
              child: InkWell(
                onTap: onStartSmartRecite,
                borderRadius: BorderRadius.circular(20.r),
                child: Padding(
                  padding: EdgeInsets.all(6.r),
                  child: Icon(
                    Icons.record_voice_over_rounded,
                    color: AppColors.accentGold,
                    size: 20.r,
                  ),
                ),
              ),
            ),
          InkWell(
            onTap: onOpenRecordings,
            borderRadius: BorderRadius.circular(20.r),
            child: Padding(
              padding: EdgeInsets.all(6.r),
              child: Badge(
                isLabelVisible: recordingCount > 0,
                backgroundColor: AppColors.accentGold,
                textColor: AppColors.primaryDarkHeader,
                label: Text('$recordingCount'),
                child: Icon(
                  Icons.mic_none_rounded,
                  color: AppColors.white,
                  size: 20.r,
                ),
              ),
            ),
          ),
          InkWell(
            onTap: onToggleHide,
            borderRadius: BorderRadius.circular(20.r),
            child: Padding(
              padding: EdgeInsets.all(6.r),
              child: Icon(
                isHidden
                    ? Icons.visibility_off_rounded
                    : Icons.visibility_outlined,
                color: isHidden ? AppColors.accentGold : AppColors.white,
                size: 20.r,
              ),
            ),
          ),
          InkWell(
            onTap: onCycleRepeat,
            borderRadius: BorderRadius.circular(14.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: repeatCount != 1
                    ? AppColors.accentGold
                    : AppColors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                _repeatLabel(context),
                style: context.textTheme.labelSmall?.copyWith(
                  color: repeatCount != 1
                      ? AppColors.primaryDarkHeader
                      : AppColors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          6.hor,
          InkWell(
            onTap: onTogglePlay,
            borderRadius: BorderRadius.circular(22.r),
            child: Container(
              width: 34.r,
              height: 34.r,
              decoration: const BoxDecoration(
                color: AppColors.accentGold,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: isLoading
                  ? SizedBox(
                      width: 16.r,
                      height: 16.r,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primaryDarkHeader,
                      ),
                    )
                  : Icon(
                      isPlaying
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                      color: AppColors.primaryDarkHeader,
                      size: 22.r,
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

