import 'package:equatable/equatable.dart';

class QuranQuarterItemModel extends Equatable {
  final int juzNumber;
  final int hizbNumber;
  final int quarterIndex; // 1..4
  final int surahNumber;
  final int verseNumber;
  final int pageNumber;
  final String surahArabicName;
  final String surahEnglishName;

  const QuranQuarterItemModel({
    required this.juzNumber,
    required this.hizbNumber,
    required this.quarterIndex,
    required this.surahNumber,
    required this.verseNumber,
    required this.pageNumber,
    required this.surahArabicName,
    required this.surahEnglishName,
  });

  @override
  List<Object?> get props => [
    juzNumber,
    hizbNumber,
    quarterIndex,
    surahNumber,
    verseNumber,
    pageNumber,
    surahArabicName,
    surahEnglishName,
  ];
}
