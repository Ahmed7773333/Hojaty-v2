import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_error_formatter.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_stat_chip.dart';
import 'package:material_ui/material_ui.dart';

/// Displays accuracy, word coverage, session duration, and self-correction badge.
class HifzRecitationSummaryStatsRow extends StatelessWidget {
  final int accuracyPercent;
  final int wordsReached;
  final int totalPassageWords;
  final int durationSeconds;
  final int selfCorrectedCount;

  const HifzRecitationSummaryStatsRow({
    super.key,
    required this.accuracyPercent,
    required this.wordsReached,
    required this.totalPassageWords,
    required this.durationSeconds,
    required this.selfCorrectedCount,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final primaryAccent = isDark
        ? AppColors.accentGoldLight
        : AppColors.primaryDark;
    final coverageText = totalPassageWords > 0
        ? '$wordsReached/$totalPassageWords'
        : '$wordsReached';

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: HifzRecitationStatChip(
                label: context.strings.hifzSmartReciteAccuracyLabel,
                value: '$accuracyPercent%',
                accentColor: accuracyPercent >= 90
                    ? AppColors.accentGold
                    : Theme.of(context).colorScheme.error,
              ),
            ),
            8.hor,
            Expanded(
              child: HifzRecitationStatChip(
                label: context.strings.hifzSmartReciteCoverageLabel,
                value: coverageText,
                accentColor: primaryAccent,
              ),
            ),
            8.hor,
            Expanded(
              child: HifzRecitationStatChip(
                label: context.strings.hifzSmartReciteDurationLabel,
                value: TilawaErrorFormatter.formatDuration(durationSeconds),
                accentColor: primaryAccent,
              ),
            ),
          ],
        ),
        if (selfCorrectedCount > 0) ...[
          10.ver,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            decoration: BoxDecoration(
              color: AppColors.accentGold.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.accentGold.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_circle_outline_rounded,
                  size: 16.r,
                  color: AppColors.accentGold,
                ),
                6.hor,
                Text(
                  context.strings.hifzSmartReciteSelfCorrected(
                    selfCorrectedCount,
                  ),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: AppColors.accentGold,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
