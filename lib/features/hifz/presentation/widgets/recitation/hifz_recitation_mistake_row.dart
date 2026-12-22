import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_aligned_word.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_mistake.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_error_formatter.dart';
import 'package:hojaty/features/hifz/domain/utils/tilawa_word_aligner.dart';
import 'package:material_ui/material_ui.dart';

/// Detailed report card for a single mistake, showing the exact Uthmani word
/// inside its surrounding ayah snippet, coaching tip, and one-tap audio playback.
class HifzRecitationMistakeRow extends StatelessWidget {
  final TilawaMistake mistake;
  final HifzAyahContent? ayah;
  final bool isPlaying;
  final bool isLoadingAudio;
  final VoidCallback? onPlayAyah;

  const HifzRecitationMistakeRow({
    super.key,
    required this.mistake,
    this.ayah,
    this.isPlaying = false,
    this.isLoadingAudio = false,
    this.onPlayAyah,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isTajweed = TilawaErrorFormatter.isPronunciation(mistake.errorClass);
    final accentColor = isTajweed
        ? AppColors.accentGold
        : Theme.of(context).colorScheme.error;
    final baseTextColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    final snippet = ayah != null
        ? TilawaWordAligner.extractWindow(
            TilawaWordAligner.alignAyah(
              surahId: ayah!.surahId,
              ayahNumber: ayah!.ayahNumber,
              uthmaniText: ayah!.uthmaniText,
            ),
            mistake.location,
          )
        : const <TilawaAlignedWord>[];

    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkCardUnselected
            : AppColors.lightCardSelected,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: accentColor.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Text(
                  TilawaErrorFormatter.label(context, mistake.errorClass),
                  style: context.textTheme.labelSmall?.copyWith(
                    color: accentColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              6.hor,
              Text(
                context.strings.ayahNumber(mistake.location.ayah),
                style: context.textTheme.labelSmall?.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (mistake.confidence < 0.75) ...[
                6.hor,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkBorderUnselected
                        : AppColors.lightBorderUnselected,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    context.strings.hifzSmartReciteLowConfidence,
                    style: context.textTheme.labelSmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              if (onPlayAyah != null)
                Tooltip(
                  message: context.strings.hifzSmartRecitePlayAyahTooltip,
                  child: IconButton(
                    onPressed: onPlayAyah,
                    visualDensity: VisualDensity.compact,
                    constraints: BoxConstraints.tightFor(
                      width: 34.r,
                      height: 34.r,
                    ),
                    padding: EdgeInsets.zero,
                    icon: isLoadingAudio
                        ? SizedBox(
                            width: 16.r,
                            height: 16.r,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: accentColor,
                            ),
                          )
                        : Icon(
                            isPlaying
                                ? Icons.stop_circle_rounded
                                : Icons.volume_up_rounded,
                            size: 20.r,
                            color: isPlaying
                                ? accentColor
                                : AppColors.accentGold,
                          ),
                  ),
                ),
            ],
          ),
          if (snippet.isNotEmpty) ...[
            8.ver,
            Text.rich(
              TextSpan(
                children: [
                  for (final token in snippet)
                    TextSpan(
                      text: '${token.text} ',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontFamily: 'Hafs Smart',
                        fontSize: 19.sp,
                        height: 1.7,
                        color: token.ref == mistake.location
                            ? accentColor
                            : baseTextColor,
                        backgroundColor: token.ref == mistake.location
                            ? accentColor.withValues(alpha: 0.14)
                            : AppColors.transparent,
                        decoration: token.ref == mistake.location
                            ? TextDecoration.underline
                            : TextDecoration.none,
                        decorationColor: accentColor,
                      ),
                    ),
                ],
              ),
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
            ),
          ],
          6.ver,
          Text(
            TilawaErrorFormatter.tip(context, mistake.errorClass),
            style: context.textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
