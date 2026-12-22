import 'package:equatable/equatable.dart';
import 'package:hojaty/features/quran/data/models/quran_hizb_group_model.dart';

class QuranJuzSectionModel extends Equatable {
  final int juzNumber;
  final List<QuranHizbGroupModel> hizbs;
  final int startPage;
  final int endPage;
  final int startSurahNumber;
  final String startSurahArabicName;
  final String startSurahEnglishName;
  final List<int> surahNumbers;

  const QuranJuzSectionModel({
    required this.juzNumber,
    required this.hizbs,
    required this.startPage,
    required this.endPage,
    required this.startSurahNumber,
    required this.startSurahArabicName,
    required this.startSurahEnglishName,
    required this.surahNumbers,
  });

  bool containsPage(int page) => page >= startPage && page <= endPage;

  @override
  List<Object?> get props => [
    juzNumber,
    hizbs,
    startPage,
    endPage,
    startSurahNumber,
    startSurahArabicName,
    startSurahEnglishName,
    surahNumbers,
  ];
}
