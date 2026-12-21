import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_mistake.dart';
import 'package:material_ui/material_ui.dart';

class HifzRecitationMistakeBanner extends StatelessWidget {
  final TilawaMistake mistake;

  const HifzRecitationMistakeBanner({
    super.key,
    required this.mistake,
  });

  String _label(BuildContext context) {
    switch (mistake.errorClass) {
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
    final errorColor = Theme.of(context).colorScheme.error;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: errorColor.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: errorColor.withValues(alpha: 0.45)),
      ),
      child: Row(
        children: [
          Icon(Icons.error_outline_rounded, color: errorColor, size: 18.r),
          8.hor,
          Expanded(
            child: Text(
              '${_label(context)} • ${context.strings.ayahNumber(mistake.location.ayah)}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelMedium?.copyWith(
                color: errorColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

