import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

/// Shared labels, coaching tips, and category classification for Tilawa error classes.
class TilawaErrorFormatter {
  const TilawaErrorFormatter._();

  static const Set<String> _memorizationClasses = {
    'wrong_word',
    'omitted_word',
    'added_word',
    'skipped_passage',
  };

  static bool isPronunciation(String errorClass) =>
      !_memorizationClasses.contains(errorClass);

  static String label(BuildContext context, String errorClass) {
    final s = context.strings;
    switch (errorClass) {
      case 'wrong_word':
        return s.hifzSmartReciteMistakeWrongWord;
      case 'omitted_word':
        return s.hifzSmartReciteMistakeOmittedWord;
      case 'added_word':
        return s.hifzSmartReciteMistakeAddedWord;
      case 'skipped_passage':
        return s.hifzSmartReciteMistakeSkippedPassage;
      case 'short_vowel':
        return s.hifzSmartReciteMistakeShortVowel;
      case 'missing_shadda':
        return s.hifzSmartReciteMistakeMissingShadda;
      case 'madd_natural':
        return s.hifzSmartReciteMistakeMadd;
      case 'tafkheem':
        return s.hifzSmartReciteMistakeTafkheem;
      case 'ghunna':
        return s.hifzSmartReciteMistakeGhunna;
      case 'qalqalah':
        return s.hifzSmartReciteMistakeQalqalah;
      default:
        if (errorClass.startsWith('consonant_')) {
          return s.hifzSmartReciteMistakeConsonant;
        }
        return s.hifzSmartReciteMistakePronunciation;
    }
  }

  static String tip(BuildContext context, String errorClass) {
    final s = context.strings;
    switch (errorClass) {
      case 'wrong_word':
        return s.hifzSmartReciteTipWrongWord;
      case 'omitted_word':
        return s.hifzSmartReciteTipOmittedWord;
      case 'added_word':
        return s.hifzSmartReciteTipAddedWord;
      case 'skipped_passage':
        return s.hifzSmartReciteTipSkippedPassage;
      case 'short_vowel':
        return s.hifzSmartReciteTipShortVowel;
      case 'missing_shadda':
        return s.hifzSmartReciteTipMissingShadda;
      case 'madd_natural':
        return s.hifzSmartReciteTipMadd;
      case 'tafkheem':
        return s.hifzSmartReciteTipTafkheem;
      case 'ghunna':
        return s.hifzSmartReciteTipGhunna;
      case 'qalqalah':
        return s.hifzSmartReciteTipQalqalah;
      default:
        if (errorClass.startsWith('consonant_')) {
          return s.hifzSmartReciteTipConsonant;
        }
        return s.hifzSmartReciteTipWrongWord;
    }
  }

  static String formatDuration(int totalSeconds) {
    final safe = totalSeconds < 0 ? 0 : totalSeconds;
    final minutes = safe ~/ 60;
    final seconds = safe % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
