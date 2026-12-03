import 'package:equatable/equatable.dart';

/// Resolved Quran ayah text, Imla'i text, offline Tafsir, page location, and Mushaf bounds.
class HifzAyahContent extends Equatable {
  final int globalAyahId;
  final int surahId;
  final int ayahNumber;
  final String surahNameAr;
  final String surahNameEn;
  final int pageNumber;
  final int verseIndexOnPage;
  final String uthmaniText;
  final String emalyText;
  final String tafseer;
  final List<List<double>> bounds;

  const HifzAyahContent({
    required this.globalAyahId,
    required this.surahId,
    required this.ayahNumber,
    required this.surahNameAr,
    required this.surahNameEn,
    required this.pageNumber,
    required this.verseIndexOnPage,
    required this.uthmaniText,
    this.emalyText = '',
    this.tafseer = '',
    required this.bounds,
  });

  static final RegExp _whitespaceRegex = RegExp(r'\s+');

  /// Clean plain-Arabic text for sharing, copying, and previews.
  String get shareableText => emalyText.isNotEmpty ? emalyText : uthmaniText;

  /// Returns the first [count] words of the ayah for First-Word Hint mode.
  String firstWords([int count = 2]) {
    final source = shareableText.trim();
    if (source.isEmpty) return '';
    final words = source.split(_whitespaceRegex);
    if (words.length <= count) return source;
    return '${words.take(count).join(' ')} ...';
  }

  @override
  List<Object?> get props => [
        globalAyahId,
        surahId,
        ayahNumber,
        surahNameAr,
        surahNameEn,
        pageNumber,
        verseIndexOnPage,
        uthmaniText,
        emalyText,
        tafseer,
        bounds,
      ];
}
