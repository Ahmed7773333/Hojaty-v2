import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class HifzRecitationSummarySheet extends StatelessWidget {
  final int wordsReached;
  final Map<String, int> mistakeCountsByClass;
  final VoidCallback onRetry;
  final VoidCallback onClose;

  const HifzRecitationSummarySheet({
    super.key,
    required this.wordsReached,
    required this.mistakeCountsByClass,
    required this.onRetry,
    required this.onClose,
  });

  String _classLabel(BuildContext context, String errorClass) {
    switch (errorClass) {
      case 'wrong_word':
        return context.strings.hifzSmartReciteMistakeWrongWord;
      case 'omitted_word':
        return context.strings.hifzSmartReciteMistakeOmittedWord;
      case 'added_word':
        return context.strings.hifzSmartReciteMistakeAddedWord;
      case 'skipped_passage':
        return context.strings.hifzSmartReciteMistakeSkippedPassage;
      default:
        return context.strings.hifzSmartReciteMistakePronunciation;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final totalMistakes = mistakeCountsByClass.values.fold<int>(
      0,
      (sum, count) => sum + count,
    );

    return Container(
      padding: EdgeInsets.fromLTRB(
        20.w,
        16.h,
        20.w,
        24.h + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 42.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.darkBorderUnselected
                    : AppColors.lightBorderUnselected,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
          ),
          14.ver,
          Text(
            context.strings.hifzSmartReciteSummaryTitle,
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge?.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          10.ver,
          Text(
            context.strings.hifzSmartReciteSummaryWordsReached(wordsReached),
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: AppColors.accentGold,
              fontWeight: FontWeight.w700,
            ),
          ),
          12.ver,
          if (totalMistakes == 0)
            Text(
              context.strings.hifzSmartReciteSummaryNoMistakes,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary,
              ),
            )
          else ...[
            Text(
              context.strings.hifzSmartReciteSummaryMistakesCount(
                totalMistakes,
              ),
              textAlign: TextAlign.center,
              style: context.textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.w700,
              ),
            ),
            10.ver,
            for (final entry in mistakeCountsByClass.entries)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        _classLabel(context, entry.key),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                        ),
                      ),
                    ),
                    Text(
                      '${entry.value}',
                      style: context.textTheme.titleSmall?.copyWith(
                        color: Theme.of(context).colorScheme.error,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
          ],
          18.ver,
          CustomElevatedButton(
            text: context.strings.hifzSmartReciteRetry,
            backgroundColor: isDark
                ? AppColors.accentGold
                : AppColors.primaryDark,
            foregroundColor: isDark
                ? AppColors.primaryDarkHeader
                : AppColors.white,
            height: 48.h,
            borderRadius: 16.r,
            onPressed: onRetry,
          ),
          8.ver,
          TextButton(
            onPressed: onClose,
            child: Text(context.strings.close),
          ),
        ],
      ),
    );
  }
}

