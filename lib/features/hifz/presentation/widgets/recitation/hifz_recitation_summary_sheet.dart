import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_mistake.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_error_formatter.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_word_aligner.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_recitation_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_recitation_state.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_mistake_row.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_summary_stats_row.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

enum _SummaryFilter { all, memorization, tajweed }

class HifzRecitationSummarySheet extends StatefulWidget {
  final List<HifzAyahContent> ayahs;
  final VoidCallback onRetry;
  final VoidCallback onClose;

  const HifzRecitationSummarySheet({
    super.key,
    required this.ayahs,
    required this.onRetry,
    required this.onClose,
  });

  @override
  State<HifzRecitationSummarySheet> createState() =>
      _HifzRecitationSummarySheetState();
}

class _HifzRecitationSummarySheetState
    extends State<HifzRecitationSummarySheet> {
  _SummaryFilter _filter = _SummaryFilter.all;

  int get _totalPassageWords {
    int count = 0;
    for (final ayah in widget.ayahs) {
      final aligned = TilawaWordAligner.alignAyah(
        surahId: ayah.surahId,
        ayahNumber: ayah.ayahNumber,
        uthmaniText: ayah.uthmaniText,
      );
      count += aligned.where((token) => !token.isMarkOnly).length;
    }
    return count;
  }

  HifzAyahContent? _findAyah(int ayahNumber) {
    for (final ayah in widget.ayahs) {
      if (ayah.ayahNumber == ayahNumber) return ayah;
    }
    return null;
  }

  List<TilawaMistake> _filteredMistakes(List<TilawaMistake> all) {
    switch (_filter) {
      case _SummaryFilter.memorization:
        return all
            .where((m) => !TilawaErrorFormatter.isPronunciation(m.errorClass))
            .toList(growable: false);
      case _SummaryFilter.tajweed:
        return all
            .where((m) => TilawaErrorFormatter.isPronunciation(m.errorClass))
            .toList(growable: false);
      case _SummaryFilter.all:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final totalWords = _totalPassageWords;

    return BlocBuilder<HifzRecitationCubit, HifzRecitationState>(
      builder: (context, state) {
        final cubit = context.read<HifzRecitationCubit>();
        final allMistakes = state.sortedMistakes;
        final visibleMistakes = _filteredMistakes(allMistakes);
        final showFilters = state.hasMemorizationMistakes &&
            state.hasPronunciationMistakes;

        return Container(
          constraints: BoxConstraints(maxHeight: 0.86.sh),
          padding: EdgeInsets.fromLTRB(
            20.w,
            14.h,
            20.w,
            18.h + MediaQuery.paddingOf(context).bottom,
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
              12.ver,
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
              14.ver,
              HifzRecitationSummaryStatsRow(
                accuracyPercent: state.accuracyPercent,
                wordsReached: state.reachedWords.length,
                totalPassageWords: totalWords,
                durationSeconds: state.sessionDurationSeconds,
                selfCorrectedCount: state.selfCorrectedMistakes.length,
              ),
              14.ver,
              if (allMistakes.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Column(
                    children: [
                      Icon(
                        Icons.verified_rounded,
                        size: 40.r,
                        color: AppColors.accentGold,
                      ),
                      8.ver,
                      Text(
                        context.strings.hifzSmartReciteSummaryNoMistakes,
                        textAlign: TextAlign.center,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                Text(
                  context.strings.hifzSmartReciteSummaryMistakesCount(
                    allMistakes.length,
                  ),
                  style: context.textTheme.labelLarge?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (showFilters) ...[
                  8.ver,
                  Wrap(
                    spacing: 8.w,
                    children: [
                      ChoiceChip(
                        selected: _filter == _SummaryFilter.all,
                        onSelected: (_) =>
                            setState(() => _filter = _SummaryFilter.all),
                        selectedColor: AppColors.accentGold,
                        label: Text(context.strings.hifzSmartReciteFilterAll),
                      ),
                      ChoiceChip(
                        selected: _filter == _SummaryFilter.memorization,
                        onSelected: (_) => setState(
                          () => _filter = _SummaryFilter.memorization,
                        ),
                        selectedColor: AppColors.accentGold,
                        label: Text(
                          context.strings.hifzSmartReciteFilterMemorization,
                        ),
                      ),
                      ChoiceChip(
                        selected: _filter == _SummaryFilter.tajweed,
                        onSelected: (_) =>
                            setState(() => _filter = _SummaryFilter.tajweed),
                        selectedColor: AppColors.accentGold,
                        label: Text(
                          context.strings.hifzSmartReciteFilterTajweed,
                        ),
                      ),
                    ],
                  ),
                ],
                10.ver,
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: visibleMistakes.length,
                    separatorBuilder: (_, _) => 8.ver,
                    itemBuilder: (context, index) {
                      final mistake = visibleMistakes[index];
                      final ayah = _findAyah(mistake.location.ayah);
                      final isPlaying = ayah != null &&
                          state.playingAyahNumber == ayah.ayahNumber;
                      return HifzRecitationMistakeRow(
                        mistake: mistake,
                        ayah: ayah,
                        isPlaying: isPlaying,
                        isLoadingAudio: isPlaying && state.isPlayingAyahLoading,
                        onPlayAyah: ayah != null
                            ? () => cubit.togglePlayAyah(
                                  ayah,
                                  isArabic: isArabic,
                                )
                            : null,
                      );
                    },
                  ),
                ),
              ],
              16.ver,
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
                onPressed: widget.onRetry,
              ),
              6.ver,
              TextButton(
                onPressed: widget.onClose,
                child: Text(context.strings.close),
              ),
            ],
          ),
        );
      },
    );
  }
}
