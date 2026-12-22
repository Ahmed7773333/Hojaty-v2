import 'package:hojaty/features/quran/data/models/surah_info_model.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';

class QuranTextHelper {
  static const Map<String, String> _arabicDigits = {
    '0': '٠',
    '1': '١',
    '2': '٢',
    '3': '٣',
    '4': '٤',
    '5': '٥',
    '6': '٦',
    '7': '٧',
    '8': '٨',
    '9': '٩',
  };

  static String convertToArabicJuzs(int number) {
    if (number < 1 || number > QuranConstants.arabicOrdinalsJuzs.length) {
      return '';
    }
    return QuranConstants.arabicOrdinalsJuzs[number - 1];
  }

  static String convertToArabicHizbs(int number) {
    if (number < 1 || number > QuranConstants.arabicOrdinalsHezbs.length) {
      return '';
    }
    return QuranConstants.arabicOrdinalsHezbs[number - 1];
  }

  static String getSurahName(int pageNum) {
    final p = pageNum - 1;
    if (p < 0 || p >= QuranConstants.pageInfo.length) return '';
    final pages = QuranConstants.pageInfo[p];
    if (pages.isEmpty) return '';
    final surahNum = pages.length >= 2 ? pages.last.surah : pages.first.surah;
    return QuranConstants.surahMap[surahNum]?.name ?? '';
  }

  static int getSurahNumber(int pageNum) {
    final p = pageNum - 1;
    if (p < 0 || p >= QuranConstants.pageInfo.length) return 1;
    final pages = QuranConstants.pageInfo[p];
    if (pages.isEmpty) return 1;
    return pages.length >= 2 ? pages.last.surah : pages.first.surah;
  }

  static SurahInfoModel? getSurahByPage(int pageNum) {
    final surahNum = getSurahNumber(pageNum);
    return QuranConstants.surahMap[surahNum];
  }

  static String toArabicDigits(int number) {
    return number
        .toString()
        .split('')
        .map((d) => _arabicDigits[d] ?? d)
        .join();
  }

  static String getVerseEndSymbol(int verseNumber, {bool arabicNumeral = true}) {
    if (!arabicNumeral) return '\u06dd$verseNumber';

    final arabicNumeric = toArabicDigits(verseNumber);

    return '\u06dd$arabicNumeric';
  }

  static int getPageNumber(int surahNum, int verseNum) {
    for (int i = 0; i < QuranConstants.pageInfo.length; i++) {
      for (int j = 0; j < QuranConstants.pageInfo[i].length; j++) {
        final info = QuranConstants.pageInfo[i][j];
        if (info.surah == surahNum && info.start <= verseNum && info.end >= verseNum) {
          return i + 1; // 1-based page number
        }
      }
    }
    return 1;
  }

  static int getJuzNumber(int surahNumber, int verseNumber) {
    for (final juz in QuranConstants.juz) {
      if (juz.verses.containsKey(surahNumber)) {
        final range = juz.verses[surahNumber];
        if (range != null && range.length >= 2) {
          if (verseNumber >= range[0] && verseNumber <= range[1]) {
            return juz.id;
          }
        }
      }
    }
    return 1;
  }

  static final RegExp _diacriticRegex = RegExp(
    r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]',
  );
  static final RegExp _whitespaceRegex = RegExp(r'\s+');

  /// Converts localized numeral systems (Arabic-Indic, Persian/Urdu, Fullwidth,
  /// Devanagari, Bengali) to ASCII digits `0`-`9`.
  static String normalizeDigits(String text) {
    if (text.isEmpty) return '';
    final buffer = StringBuffer();
    for (final rune in text.runes) {
      final int? digit = switch (rune) {
        >= 0x0660 && <= 0x0669 => rune - 0x0660, // Arabic-Indic ٠-٩
        >= 0x06F0 && <= 0x06F9 => rune - 0x06F0, // Extended Arabic-Indic ۰-۹
        >= 0xFF10 && <= 0xFF19 => rune - 0xFF10, // Fullwidth ０-９
        >= 0x0966 && <= 0x096F => rune - 0x0966, // Devanagari ०-९
        >= 0x09E6 && <= 0x09EF => rune - 0x09E6, // Bengali ০-৯
        _ => null,
      };
      if (digit != null) {
        buffer.write(digit);
      } else {
        buffer.writeCharCode(rune);
      }
    }
    return buffer.toString();
  }

  static String normalizeArabic(String text) {
    if (text.isEmpty) return '';
    String normalized = normalizeDigits(text).replaceAll(_diacriticRegex, '');
    normalized = normalized
        .replaceAll('ٱ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ئ', 'ي')
        .replaceAll('ؤ', 'و')
        .replaceAll('ة', 'ه')
        .replaceAll('ـ', '');

    return normalized.replaceAll(_whitespaceRegex, ' ').trim();
  }

  static int countOccurrences(String normalizedText, String normalizedQuery) {
    if (normalizedText.isEmpty || normalizedQuery.isEmpty) return 0;
    int count = 0;
    int start = 0;
    while (true) {
      final index = normalizedText.indexOf(normalizedQuery, start);
      if (index == -1) break;
      count++;
      start = index + normalizedQuery.length;
    }
    return count;
  }
}
