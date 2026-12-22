import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:hojaty/features/quran/constants/mushaf_surah_banner_positions.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';
import 'package:hojaty/features/quran/constants/quran_juz_catalog.dart';
import 'package:hojaty/features/quran/data/models/page_data_model.dart';
import 'package:hojaty/features/quran/domain/entities/qirat_type.dart';

@immutable
class SurahBannerDecoration extends Equatable {
  final int surahNumber;
  final int ayahCount;
  final double bannerTop;
  final double bannerBottom;
  final double contentLeft;
  final double contentRight;
  final double cartoucheLeft;
  final double cartoucheRight;

  const SurahBannerDecoration({
    required this.surahNumber,
    required this.ayahCount,
    required this.bannerTop,
    required this.bannerBottom,
    required this.contentLeft,
    required this.contentRight,
    required this.cartoucheLeft,
    required this.cartoucheRight,
  });

  @override
  List<Object?> get props => [
    surahNumber,
    ayahCount,
    bannerTop,
    bannerBottom,
    contentLeft,
    contentRight,
    cartoucheLeft,
    cartoucheRight,
  ];
}

@immutable
class HizbQuarterDecoration extends Equatable {
  final int juzNumber;
  final int hizbNumber;
  final int quarterIndex;
  final double anchorY;
  final double contentLeft;
  final double contentRight;
  final bool isRightMargin;

  const HizbQuarterDecoration({
    required this.juzNumber,
    required this.hizbNumber,
    required this.quarterIndex,
    required this.anchorY,
    required this.contentLeft,
    required this.contentRight,
    required this.isRightMargin,
  });

  @override
  List<Object?> get props => [
    juzNumber,
    hizbNumber,
    quarterIndex,
    anchorY,
    contentLeft,
    contentRight,
    isRightMargin,
  ];
}

@immutable
class MushafPageDecorations extends Equatable {
  final List<SurahBannerDecoration> surahBanners;
  final List<HizbQuarterDecoration> hizbQuarters;

  const MushafPageDecorations({
    this.surahBanners = const [],
    this.hizbQuarters = const [],
  });

  static const MushafPageDecorations empty = MushafPageDecorations();

  bool get isEmpty => surahBanners.isEmpty && hizbQuarters.isEmpty;

  @override
  List<Object?> get props => [surahBanners, hizbQuarters];
}

class MushafPageDecorationLayout {
  const MushafPageDecorationLayout._();

  static const double _standardContentLeft = 0.0766;
  static const double _standardContentRight = 0.9250;
  static const double _standardBannerLeft = 0.077;
  static const double _standardBannerRight = 0.924;
  static const double _standardCartoucheLeft = 0.315;
  static const double _standardCartoucheRight = 0.686;
  static const double _maghribiBannerLeft = 0.090;
  static const double _maghribiBannerRight = 0.910;
  static const double _maghribiCartoucheLeft = 0.268;
  static const double _maghribiCartoucheRight = 0.732;
  static const double _versesGridTop = 0.098;
  static const double _versesGridPitch = 0.0541;
  static const double _bannerGridTop = 0.0875;
  static const double _bannerGridPitch = 0.0560;
  static const double _standardBannerHeight = 0.0576;
  static const double _page2ContentLeft = 0.145;
  static const double _page2ContentRight = 0.86;

  static MushafPageDecorations compute({
    required int pageNumber,
    required PageDataModel? pageData,
    QiratType qirat = QiratType.hafs,
  }) {
    if (pageData == null) return MushafPageDecorations.empty;

    final versesNumbers = pageData.versesNumbers;
    final surahsNumber = pageData.surahsNumber;
    final versesBounds = pageData.versesBounds;
    if (versesNumbers == null ||
        surahsNumber == null ||
        versesBounds == null) {
      return MushafPageDecorations.empty;
    }

    final count = [
      versesNumbers.length,
      surahsNumber.length,
      versesBounds.length,
    ].reduce((a, b) => a < b ? a : b);
    if (count == 0) return MushafPageDecorations.empty;

    final surahBanners = _computeSurahBanners(
      pageNumber: pageNumber,
      qirat: qirat,
      count: count,
      versesNumbers: versesNumbers,
      surahsNumber: surahsNumber,
      versesBounds: versesBounds,
    );

    final hizbQuarters = _computeHizbQuarters(
      pageNumber: pageNumber,
      count: count,
      versesNumbers: versesNumbers,
      surahsNumber: surahsNumber,
      versesBounds: versesBounds,
    );

    if (surahBanners.isEmpty && hizbQuarters.isEmpty) {
      return MushafPageDecorations.empty;
    }

    return MushafPageDecorations(
      surahBanners: List.unmodifiable(surahBanners),
      hizbQuarters: List.unmodifiable(hizbQuarters),
    );
  }

  static List<SurahBannerDecoration> _computeSurahBanners({
    required int pageNumber,
    required QiratType qirat,
    required int count,
    required List<int> versesNumbers,
    required List<int> surahsNumber,
    required List<List<List<double>>> versesBounds,
  }) {
    final banners = <SurahBannerDecoration>[];

    for (int i = 0; i < count; i++) {
      if (versesNumbers[i] != 1) continue;

      final surahNumber = surahsNumber[i];
      final surah = QuranConstants.surahMap[surahNumber];
      if (surah == null) continue;

      final rects = versesBounds[i];
      if (rects.isEmpty || rects.first.length < 4) continue;
      final firstRect = rects.first;

      late final double bannerTop;
      late final double bannerBottom;
      late final double contentLeft;
      late final double contentRight;
      late final double cartoucheLeft;
      late final double cartoucheRight;

      if (pageNumber == 1 || pageNumber == 2) {
        if (qirat == QiratType.warsh || qirat == QiratType.qalon) {
          contentLeft = 0.08;
          contentRight = 0.92;
          cartoucheLeft = 0.36;
          cartoucheRight = 0.64;
          bannerTop = 0.130;
          bannerBottom = 0.194;
        } else {
          contentLeft = 0.06;
          contentRight = 0.94;
          cartoucheLeft = 0.329;
          cartoucheRight = 0.669;
          bannerTop = pageNumber == 1 ? 0.076 : 0.080;
          bannerBottom = pageNumber == 1 ? 0.140 : 0.144;
        }
      } else {
        final measuredTop = MushafSurahBannerPositions.standardBannerTop(
          qirat: qirat,
          surahNumber: surahNumber,
        );
        if (measuredTop != null) {
          bannerTop = measuredTop;
          bannerBottom =
              measuredTop + MushafSurahBannerPositions.standardBannerHeight;
        } else {
          final lineHeight = (firstRect[3] - firstRect[1]).clamp(0.045, 0.065);
          // At-Tawbah (9) has no Basmalah line between the banner and ayah 1.
          final gapLines = surahNumber == 9 ? 1 : 2;
          final rawTop = firstRect[1] - gapLines * lineHeight;
          final lineIndex = ((rawTop - _versesGridTop) / _versesGridPitch)
              .round()
              .clamp(0, 14);
          bannerTop = (_bannerGridTop + lineIndex * _bannerGridPitch).clamp(
            0.085,
            0.88,
          );
          bannerBottom = (bannerTop + _standardBannerHeight).clamp(
            bannerTop + 0.035,
            0.93,
          );
        }
        if (qirat == QiratType.warsh || qirat == QiratType.qalon) {
          contentLeft = _maghribiBannerLeft;
          contentRight = _maghribiBannerRight;
          cartoucheLeft = _maghribiCartoucheLeft;
          cartoucheRight = _maghribiCartoucheRight;
        } else {
          contentLeft = _standardBannerLeft;
          contentRight = _standardBannerRight;
          cartoucheLeft = _standardCartoucheLeft;
          cartoucheRight = _standardCartoucheRight;
        }
      }

      banners.add(
        SurahBannerDecoration(
          surahNumber: surahNumber,
          ayahCount: surah.ayahCount,
          bannerTop: bannerTop,
          bannerBottom: bannerBottom,
          contentLeft: contentLeft,
          contentRight: contentRight,
          cartoucheLeft: cartoucheLeft,
          cartoucheRight: cartoucheRight,
        ),
      );
    }

    return banners;
  }

  static List<HizbQuarterDecoration> _computeHizbQuarters({
    required int pageNumber,
    required int count,
    required List<int> versesNumbers,
    required List<int> surahsNumber,
    required List<List<List<double>>> versesBounds,
  }) {
    if (pageNumber == 1) return const [];

    final pageQuarters = QuranJuzCatalog.quartersForPage(pageNumber);
    if (pageQuarters.isEmpty) return const [];

    final isRightMargin = pageNumber.isOdd;
    final contentLeft =
        pageNumber == 2 ? _page2ContentLeft : _standardContentLeft;
    final contentRight =
        pageNumber == 2 ? _page2ContentRight : _standardContentRight;

    final result = <HizbQuarterDecoration>[];
    for (final quarter in pageQuarters) {
      for (int i = 0; i < count; i++) {
        if (surahsNumber[i] != quarter.surahNumber ||
            versesNumbers[i] != quarter.verseNumber) {
          continue;
        }
        final rects = versesBounds[i];
        if (rects.isEmpty || rects.first.length < 4) break;
        final firstRect = rects.first;
        final anchorY = (firstRect[1] + firstRect[3]) / 2;

        result.add(
          HizbQuarterDecoration(
            juzNumber: quarter.juzNumber,
            hizbNumber: quarter.hizbNumber,
            quarterIndex: quarter.quarterIndex,
            anchorY: anchorY,
            contentLeft: contentLeft,
            contentRight: contentRight,
            isRightMargin: isRightMargin,
          ),
        );
        break;
      }
    }

    return result;
  }
}
