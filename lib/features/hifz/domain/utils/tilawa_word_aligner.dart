import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_aligned_word.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_word_ref.dart';

/// Tokenizes Uthmani ayah text into display tokens aligned with Tilawa's
/// 1-based word references while leaving standalone waqf/pause marks untagged.
class TilawaWordAligner {
  const TilawaWordAligner._();

  static final RegExp _whitespaceRegex = RegExp(r'\s+');
  static final RegExp _arabicLetterRegex = RegExp(r'[\u0621-\u064A\u066E-\u06D3\u06FA-\u06FC\u0671]');
  static final RegExp _standaloneMarkRegex = RegExp(
    r'^[\u06D6-\u06ED\u0600-\u0605\u06DD\u06DE\u06E9\u08D4-\u08E1\u0640\s]+$',
  );

  /// Splits [uthmaniText] for ([surahId], [ayahNumber]) into aligned tokens.
  ///
  /// Standalone waqf/rub'/sajdah marks are kept for faithful Mushaf rendering
  /// with `isMarkOnly = true` and `ref = null` so they do not shift word indices.
  static List<TilawaAlignedWord> alignAyah({
    required int surahId,
    required int ayahNumber,
    required String uthmaniText,
  }) {
    final trimmed = uthmaniText.trim();
    if (trimmed.isEmpty) return const <TilawaAlignedWord>[];

    final rawTokens = trimmed.split(_whitespaceRegex);
    final aligned = <TilawaAlignedWord>[];
    int wordIndex = 0;

    for (final token in rawTokens) {
      if (token.isEmpty) continue;
      final isMark = _isStandaloneMark(token);
      if (isMark) {
        aligned.add(TilawaAlignedWord(text: token, isMarkOnly: true));
      } else {
        wordIndex++;
        aligned.add(
          TilawaAlignedWord(
            text: token,
            isMarkOnly: false,
            ref: TilawaWordRef(
              surah: surahId,
              ayah: ayahNumber,
              word: wordIndex,
            ),
          ),
        );
      }
    }
    return aligned;
  }

  /// Resolves a Tilawa [wordRef] safely against [alignedWords] without throwing.
  static TilawaAlignedWord? lookup(
    List<TilawaAlignedWord> alignedWords,
    TilawaWordRef wordRef,
  ) {
    for (final token in alignedWords) {
      if (token.ref == wordRef) return token;
    }
    return null;
  }

  /// Returns a small window of tokens around [wordRef] for summary context.
  static List<TilawaAlignedWord> extractWindow(
    List<TilawaAlignedWord> alignedWords,
    TilawaWordRef wordRef, {
    int radius = 3,
  }) {
    if (alignedWords.isEmpty) return const <TilawaAlignedWord>[];
    final targetIdx = alignedWords.indexWhere((token) => token.ref == wordRef);
    if (targetIdx == -1) return alignedWords;
    final start = (targetIdx - radius).clamp(0, alignedWords.length);
    final end = (targetIdx + radius + 1).clamp(0, alignedWords.length);
    return alignedWords.sublist(start, end);
  }

  /// Compares two 1-based [TilawaWordRef]s in Quran order.
  static int compareRefs(TilawaWordRef a, TilawaWordRef b) {
    if (a.surah != b.surah) return a.surah.compareTo(b.surah);
    if (a.ayah != b.ayah) return a.ayah.compareTo(b.ayah);
    return a.word.compareTo(b.word);
  }

  static bool _isStandaloneMark(String token) {
    if (_standaloneMarkRegex.hasMatch(token)) return true;
    return !_arabicLetterRegex.hasMatch(token);
  }
}

