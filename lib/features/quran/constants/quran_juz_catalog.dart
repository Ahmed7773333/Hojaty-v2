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
      final endPage = computedEndPage >= startPage ? computedEndPage : startPage;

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

  static List<QuranJuzSectionModel> filter({
    int? selectedJuz,
    String query = '',
  }) {
    Iterable<QuranJuzSectionModel> list = sections;

    if (selectedJuz != null) {
      list = list.where((section) => section.juzNumber == selectedJuz);
    }

    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      return list.toList(growable: false);
    }

    final lower = trimmed.toLowerCase();
    final normalizedArabic = QuranTextHelper.normalizeArabic(trimmed);
    final parsedNumber = int.tryParse(trimmed);

    return list.where((section) {
      if (parsedNumber != null) {
        if (section.juzNumber == parsedNumber) return true;
        if (section.containsPage(parsedNumber)) return true;
        if (section.hizbs.any((h) => h.hizbNumber == parsedNumber)) return true;
      }

      final arabicOrdinal = QuranTextHelper.normalizeArabic(
        QuranTextHelper.convertToArabicJuzs(section.juzNumber),
      );
      if (normalizedArabic.isNotEmpty &&
          arabicOrdinal.contains(normalizedArabic)) {
        return true;
      }

      if ('juz ${section.juzNumber}'.contains(lower)) {
        return true;
      }

      for (final surahNumber in section.surahNumbers) {
        final surah = QuranConstants.surahMap[surahNumber];
        if (surah == null) continue;
        if (surah.englishName.toLowerCase().contains(lower)) return true;
        if (normalizedArabic.isNotEmpty &&
            QuranTextHelper.normalizeArabic(
              surah.name,
            ).contains(normalizedArabic)) {
          return true;
        }
      }

      return false;
    }).toList(growable: false);
  }
}
