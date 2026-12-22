import 'package:hojaty/features/quran/constants/quran_constants.dart';
import 'package:hojaty/features/quran/constants/quran_text_helper.dart';
import 'package:hojaty/features/quran/data/models/hezb_info_model.dart';
import 'package:hojaty/features/quran/data/models/quran_hizb_group_model.dart';
import 'package:hojaty/features/quran/data/models/quran_juz_section_model.dart';
import 'package:hojaty/features/quran/data/models/quran_quarter_item_model.dart';

/// Precomputes and caches the 30 Juzs, 60 Hizbs, and 240 Quarters once
/// so sliver scrolling performs zero linear page lookups on the UI thread.
class QuranJuzCatalog {
  const QuranJuzCatalog._();

  static final List<QuranJuzSectionModel> sections = _buildSections();

  static final List<QuranQuarterItemModel> allQuarters = List.unmodifiable([
    for (final section in sections)
      for (final hizb in section.hizbs) ...hizb.quarters,
  ]);

  static final Map<int, List<QuranQuarterItemModel>> _quartersByPage =
      _buildQuartersByPage();

  static Map<int, List<QuranQuarterItemModel>> _buildQuartersByPage() {
    final map = <int, List<QuranQuarterItemModel>>{};
    for (final quarter in allQuarters) {
      map.putIfAbsent(quarter.pageNumber, () => []).add(quarter);
    }
    return Map.unmodifiable({
      for (final entry in map.entries)
        entry.key: List<QuranQuarterItemModel>.unmodifiable(entry.value),
    });
  }

  static List<QuranQuarterItemModel> quartersForPage(int pageNumber) {
    return _quartersByPage[pageNumber] ?? const [];
  }

  static final RegExp _juzPrefixRegex = RegExp(
    r'^(?:juz|j|جزء|الجزء|ج)\s*(\d+)$',
    caseSensitive: false,
  );
  static final RegExp _hizbPrefixRegex = RegExp(
    r'^(?:hizb|h|حزب|الحزب|ح)\s*(\d+)$',
    caseSensitive: false,
  );
  static final RegExp _pagePrefixRegex = RegExp(
    r'^(?:page|pg|p|صفحه|صفحة|ص)\s*(\d+)$',
    caseSensitive: false,
  );
  static final RegExp _stripJuzWordRegex = RegExp(
    r'^(?:juz|جزء|الجزء)\s+',
    caseSensitive: false,
  );
  static final RegExp _latinSeparatorsRegex = RegExp(r'[\u2010-\u2015\-_]+');
  static final RegExp _latinMarksRegex = RegExp("[ʼʻ’'`‘]+");
  static final RegExp _whitespaceRegex = RegExp(r'\s+');

  static const Map<int, List<String>> _juzAliases = {
    29: ['tabarak', 'تبارك'],
    30: ['amma', 'عم'],
  };

  static const Map<String, String> _transliterationMap = {
    'ā': 'a',
    'ī': 'i',
    'ū': 'u',
    'ē': 'e',
    'ō': 'o',
    'ṣ': 's',
    'ḍ': 'd',
    'ṭ': 't',
    'ẓ': 'z',
    'ḥ': 'h',
  };

  static List<QuranJuzSectionModel> _buildSections() {
    final result = <QuranJuzSectionModel>[];

    for (int index = 0; index < QuranConstants.juz.length; index++) {
      final juzNumber = index + 1;
      final juzInfo = QuranConstants.juz[index];
      final hizb1 = _buildHizb(
        juzNumber: juzNumber,
        model: QuranConstants.hezbs[index * 2],
      );
      final hizb2 = _buildHizb(
        juzNumber: juzNumber,
        model: QuranConstants.hezbs[(index * 2) + 1],
      );

      final startPage = hizb1.startPage;
      final lastSurah = juzInfo.surahs.last;
      final lastVerseRange = juzInfo.verses[lastSurah];
      final lastVerse = (lastVerseRange != null && lastVerseRange.isNotEmpty)
          ? lastVerseRange.last
          : 1;
      final computedEndPage = QuranTextHelper.getPageNumber(
        lastSurah,
        lastVerse,
      );
      final endPage = computedEndPage >= startPage
          ? computedEndPage
          : startPage;

      final firstSurahNumber = juzInfo.surahs.first;
      final firstSurah = QuranConstants.surahMap[firstSurahNumber];

      result.add(
        QuranJuzSectionModel(
          juzNumber: juzNumber,
          hizbs: List.unmodifiable([hizb1, hizb2]),
          startPage: startPage,
          endPage: endPage,
          startSurahNumber: firstSurahNumber,
          startSurahArabicName: firstSurah?.name ?? '',
          startSurahEnglishName: firstSurah?.englishName ?? '',
          surahNumbers: List.unmodifiable(juzInfo.surahs),
        ),
      );
    }

    return List.unmodifiable(result);
  }

  static QuranHizbGroupModel _buildHizb({
    required int juzNumber,
    required HezbInfoModel model,
  }) {
    final pairs = [
      model.firstQuarterVerse,
      model.secondQuarterVerse,
      model.thirdQuarterVerse,
      model.fourthQuarterVerse,
    ];

    final quarters = <QuranQuarterItemModel>[];
    for (int i = 0; i < pairs.length; i++) {
      final surahNumber = pairs[i].first;
      final verseNumber = pairs[i].last;
      final surah = QuranConstants.surahMap[surahNumber];
      quarters.add(
        QuranQuarterItemModel(
          juzNumber: juzNumber,
          hizbNumber: model.id,
          quarterIndex: i + 1,
          surahNumber: surahNumber,
          verseNumber: verseNumber,
          pageNumber: QuranTextHelper.getPageNumber(surahNumber, verseNumber),
          surahArabicName: surah?.name ?? '',
          surahEnglishName: surah?.englishName ?? '',
        ),
      );
    }

    return QuranHizbGroupModel(
      hizbNumber: model.id,
      quarters: List.unmodifiable(quarters),
      startPage: quarters.first.pageNumber,
    );
  }

  static int juzNumberForPage(int pageNumber) {
    final clamped = pageNumber.clamp(1, 604);
    for (final section in sections) {
      if (section.containsPage(clamped)) {
        return section.juzNumber;
      }
    }
    return 1;
  }

  static QuranQuarterItemModel? activeQuarterForPage(int pageNumber) {
    final clamped = pageNumber.clamp(1, 604);
    QuranQuarterItemModel? active;
    for (final quarter in allQuarters) {
      if (quarter.pageNumber <= clamped) {
        active = quarter;
      } else {
        break;
      }
    }
    return active;
  }

  static String _normalizeEnglish(String text) {
    if (text.isEmpty) return '';
    final buffer = StringBuffer();
    final lower = QuranTextHelper.normalizeDigits(text).toLowerCase();
    for (int i = 0; i < lower.length; i++) {
      final ch = lower[i];
      buffer.write(_transliterationMap[ch] ?? ch);
    }
    return buffer
        .toString()
        .replaceAll(_latinMarksRegex, '')
        .replaceAll(_latinSeparatorsRegex, ' ')
        .replaceAll(_whitespaceRegex, ' ')
        .trim();
  }

  static List<QuranJuzSectionModel> filter({
    int? selectedJuz,
    String query = '',
  }) {
    Iterable<QuranJuzSectionModel> list = sections;

    if (selectedJuz != null) {
      list = list.where((section) => section.juzNumber == selectedJuz);
    }

    final normalizedDigits = QuranTextHelper.normalizeDigits(query).trim();
    if (normalizedDigits.isEmpty) {
      return list.toList(growable: false);
    }

    // 1. Explicit scoped numeric queries: "juz 3", "الجزء ٣", "hizb 4", "صفحة 100"
    final juzMatch = _juzPrefixRegex.firstMatch(normalizedDigits);
    if (juzMatch != null) {
      final target = int.tryParse(juzMatch.group(1)!);
      return list
          .where((section) => section.juzNumber == target)
          .toList(growable: false);
    }

    final hizbMatch = _hizbPrefixRegex.firstMatch(normalizedDigits);
    if (hizbMatch != null) {
      final target = int.tryParse(hizbMatch.group(1)!);
      return list
          .where((section) => section.hizbs.any((h) => h.hizbNumber == target))
          .toList(growable: false);
    }

    final pageMatch = _pagePrefixRegex.firstMatch(normalizedDigits);
    if (pageMatch != null) {
      final target = int.tryParse(pageMatch.group(1)!);
      if (target == null) return const [];
      return list
          .where((section) => section.containsPage(target))
          .toList(growable: false);
    }

    // 2. Bare numeric query in any numeral script (e.g. "2", "٢", "۲", "05")
    final parsedNumber = int.tryParse(normalizedDigits);
    if (parsedNumber != null) {
      final ranked = <(int score, QuranJuzSectionModel section)>[];
      for (final section in list) {
        if (section.juzNumber == parsedNumber) {
          ranked.add((0, section));
        } else if (section.hizbs.any((h) => h.hizbNumber == parsedNumber)) {
          ranked.add((1, section));
        } else if (section.containsPage(parsedNumber)) {
          ranked.add((2, section));
        }
      }
      ranked.sort((a, b) {
        final byScore = a.$1.compareTo(b.$1);
        return byScore != 0
            ? byScore
            : a.$2.juzNumber.compareTo(b.$2.juzNumber);
      });
      return ranked.map((e) => e.$2).toList(growable: false);
    }

    // 3. Text query: Arabic ordinals, aliases, Arabic/English surah names
    final strippedText = normalizedDigits.replaceFirst(_stripJuzWordRegex, '');
    final normalizedArabic = QuranTextHelper.normalizeArabic(strippedText);
    final normalizedEnglish = _normalizeEnglish(strippedText);
    final compactEnglish = normalizedEnglish.replaceAll(' ', '');

    final ranked = <(int score, QuranJuzSectionModel section)>[];
    for (final section in list) {
      int? bestScore;

      final aliases = _juzAliases[section.juzNumber];
      if (aliases != null) {
        for (final alias in aliases) {
          if (normalizedArabic == alias || normalizedEnglish == alias) {
            bestScore = 0;
            break;
          }
          if ((normalizedArabic.isNotEmpty &&
                  alias.contains(normalizedArabic)) ||
              (normalizedEnglish.isNotEmpty &&
                  alias.contains(normalizedEnglish))) {
            bestScore = _minScore(bestScore, 1);
          }
        }
      }

      final arabicOrdinal = QuranTextHelper.normalizeArabic(
        QuranTextHelper.convertToArabicJuzs(section.juzNumber),
      );
      if (normalizedArabic.isNotEmpty &&
          arabicOrdinal.contains(normalizedArabic)) {
        bestScore = _minScore(bestScore, 1);
      }

      for (final surahNumber in section.surahNumbers) {
        final surah = QuranConstants.surahMap[surahNumber];
        if (surah == null) continue;

        final isStartSurah = surahNumber == section.startSurahNumber;
        final arName = QuranTextHelper.normalizeArabic(surah.name);
        if (normalizedArabic.isNotEmpty && arName.contains(normalizedArabic)) {
          bestScore = _minScore(bestScore, isStartSurah ? 1 : 2);
        }

        final enName = _normalizeEnglish(surah.englishName);
        final enCompact = enName.replaceAll(' ', '');
        if (normalizedEnglish.isNotEmpty &&
            (enName.contains(normalizedEnglish) ||
                enCompact.contains(compactEnglish))) {
          bestScore = _minScore(bestScore, isStartSurah ? 1 : 2);
        }
      }

      if (bestScore != null) {
        ranked.add((bestScore, section));
      }
    }

    ranked.sort((a, b) {
      final byScore = a.$1.compareTo(b.$1);
      return byScore != 0 ? byScore : a.$2.juzNumber.compareTo(b.$2.juzNumber);
    });
    return ranked.map((e) => e.$2).toList(growable: false);
  }

  static int _minScore(int? current, int candidate) =>
      current == null || candidate < current ? candidate : current;
}
