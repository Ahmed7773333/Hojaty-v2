import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';

/// Arguments passed when opening [HifzRecitationSessionScreen] for a day slice.
class HifzRecitationRouteArgs {
  final int surahId;
  final String surahNameAr;
  final String surahNameEn;
  final DaySlice day;
  final List<HifzAyahContent> ayahs;

  const HifzRecitationRouteArgs({
    required this.surahId,
    required this.surahNameAr,
    required this.surahNameEn,
    required this.day,
    required this.ayahs,
  });
}

