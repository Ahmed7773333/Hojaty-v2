import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_mistake.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_word_aligner.dart';
import 'package:material_ui/material_ui.dart';

class HifzRecitationAyahCard extends StatelessWidget {
  final HifzAyahContent ayah;
  final TilawaWordRef? currentWord;
  final Set<String> reachedWords;
  final Map<String, TilawaMistake> activeMistakes;
  final bool isBlindMode;

  const HifzRecitationAyahCard({
    super.key,
    required this.ayah,
    required this.reachedWords,
    required this.activeMistakes,
    required this.isBlindMode,
    this.currentWord,
  });

  bool _isFlagged(TilawaWordRef? ref) {
    if (ref == null) return false;
    for (final mistake in activeMistakes.values) {
      if (mistake.location == ref) return true;
    }
    return false;
  }

  bool _isRevealed(TilawaWordRef? ref) {
    if (!isBlindMode || ref == null) return true;
    if (reachedWords.contains(ref.key)) return true;
    final active = currentWord;
    if (active == null) return false;
    return TilawaWordAligner.compareRefs(ref, active) <= 0;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final errorColor = Theme.of(context).colorScheme.error;
    final baseTextColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;
    final hiddenColor = isDark
        ? AppColors.darkBorderUnselected
        : AppColors.lightBorderUnselected;

    final aligned = TilawaWordAligner.alignAyah(
      surahId: ayah.surahId,
      ayahNumber: ayah.ayahNumber,
      uthmaniText: ayah.uthmaniText,
    );
    final isActiveAyah = currentWord?.ayah == ayah.ayahNumber &&
        currentWord?.surah == ayah.surahId;

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(18.r),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isActiveAyah
              ? AppColors.accentGold
              : (isDark
                  ? AppColors.darkBorderUnselected
                  : AppColors.lightBorderUnselected),
          width: isActiveAyah ? 1.5 : 1.0,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                decoration: BoxDecoration(
                  color: isActiveAyah
                      ? AppColors.accentGold.withValues(alpha: 0.2)
                      : (isDark
                          ? AppColors.darkBadgeOuter
                          : AppColors.lightCardSelected),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Text(
                  context.strings.ayahNumber(ayah.ayahNumber),
                  style: context.textTheme.labelSmall?.copyWith(
                    color: isDark
                        ? AppColors.accentGoldLight
                        : AppColors.primaryDark,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            12.ver,
            Text.rich(
              TextSpan(
                children: [
                  for (final token in aligned) ...[
                    TextSpan(
                      text: '${token.text} ',
                      style: _spanStyle(
                        context: context,
                        isCurrent: token.ref != null && token.ref == currentWord,
                        isFlagged: _isFlagged(token.ref),
                        isRevealed: _isRevealed(token.ref),
                        baseTextColor: baseTextColor,
                        hiddenColor: hiddenColor,
                        errorColor: errorColor,
                      ),
                    ),
                  ],
                ],
              ),
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }

  TextStyle? _spanStyle({
    required BuildContext context,
    required bool isCurrent,
    required bool isFlagged,
    required bool isRevealed,
    required Color baseTextColor,
    required Color hiddenColor,
    required Color errorColor,
  }) {
    final base = context.textTheme.headlineSmall?.copyWith(
      fontFamily: 'Hafs Smart',
      fontSize: 23.sp,
      height: 1.9,
    );
    if (isFlagged) {
      return base?.copyWith(
        color: errorColor,
        backgroundColor: errorColor.withValues(alpha: 0.14),
        decoration: TextDecoration.underline,
        decorationColor: errorColor,
      );
    }
    if (isCurrent) {
      return base?.copyWith(
        color: AppColors.accentGold,
        backgroundColor: AppColors.accentGold.withValues(alpha: 0.16),
      );
    }
    if (!isRevealed) {
      return base?.copyWith(
        color: AppColors.transparent,
        backgroundColor: hiddenColor.withValues(alpha: 0.65),
      );
    }
    return base?.copyWith(color: baseTextColor);
  }
}

