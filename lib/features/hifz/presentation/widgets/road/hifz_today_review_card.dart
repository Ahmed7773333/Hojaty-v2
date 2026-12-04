import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/completed_day_entry.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_road.dart';
import 'package:material_ui/material_ui.dart';

class HifzTodayReviewCard extends StatelessWidget {
  final SurahRoad road;
  final List<CompletedDayEntry> dueReviews;
  final ValueChanged<CompletedDayEntry> onOpenReviewDay;
  final ValueChanged<CompletedDayEntry> onMarkReviewed;

  const HifzTodayReviewCard({
    super.key,
    required this.road,
    required this.dueReviews,
    required this.onOpenReviewDay,
    required this.onMarkReviewed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(20.r),
      padding: EdgeInsets.all(16.w),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: dueReviews.isNotEmpty
              ? AppColors.accentGold.withValues(alpha: 0.6)
              : (isDark
                  ? AppColors.darkBorderUnselected
                  : AppColors.lightBorderUnselected),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.event_available_rounded,
                color: AppColors.accentGold,
                size: 20.r,
              ),
              8.hor,
              Text(
                context.strings.hifzTodayReviewTitle,
                style: context.textTheme.titleMedium?.copyWith(
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.lightTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          12.ver,
          if (dueReviews.isEmpty)
            Row(
              children: [
                Container(
                  width: 48.r,
                  height: 48.r,
                  decoration: BoxDecoration(
                    color: AppColors.accentGold.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.verified_rounded,
                    color: AppColors.accentGold,
                    size: 26.r,
                  ),
                ),
                12.hor,
                Expanded(
                  child: Text(
                    context.strings.hifzNoDueReviewsToday,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            )
          else
            Column(
              children: [
                for (final item in dueReviews.take(4))
                  Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: _DueReviewRow(
                      entry: item,
                      road: road,
                      onOpen: () => onOpenReviewDay(item),
                      onConfirmReviewed: () => onMarkReviewed(item),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

class _DueReviewRow extends StatelessWidget {
  final CompletedDayEntry entry;
  final SurahRoad road;
  final VoidCallback onOpen;
  final VoidCallback onConfirmReviewed;

  const _DueReviewRow({
    required this.entry,
    required this.road,
    required this.onOpen,
    required this.onConfirmReviewed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final day = road.dayByNumber(entry.dayNumber);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCardUnselected
            : AppColors.lightBackground,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onOpen,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.strings.hifzDayTitle(entry.dayNumber),
                    style: context.textTheme.titleSmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.lightTextPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (day != null) ...[
                    2.ver,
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
                ],
              ),
            ),
          ),
          TextButton(
            onPressed: onConfirmReviewed,
            child: Text(
              context.strings.hifzReviewCompletedAction,
              style: context.textTheme.labelMedium?.copyWith(
                color: AppColors.accentGold,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

