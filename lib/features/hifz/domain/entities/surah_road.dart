import 'dart:math' as math;

import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_pace_mode.dart';
import 'package:hojaty/features/hifz/domain/entities/station_road.dart';

/// Complete structured memorization roadmap for a single Surah (1..114).
class SurahRoad extends Equatable {
  final int surahId;
  final int totalDays;
  final List<StationRoad> stations;

  const SurahRoad({
    required this.surahId,
    required this.totalDays,
    required this.stations,
  });

  int get stationCount => stations.length;

  List<DaySlice> get allDays => [
        for (final station in stations) ...station.days,
      ];

  StationRoad? stationByIndex(int stationIndex) {
    for (final station in stations) {
      if (station.index == stationIndex) return station;
    }
    return null;
  }

  StationRoad? stationForDay(int dayNumber) {
    for (final station in stations) {
      if (dayNumber >= station.firstDayNumber &&
          dayNumber <= station.lastDayNumber) {
        return station;
      }
    }
    return null;
  }

  DaySlice? dayByNumber(int dayNumber) {
    for (final station in stations) {
      for (final day in station.days) {
        if (day.dayNumber == dayNumber) return day;
      }
    }
    return null;
  }

  /// Returns a paced version of this road while preserving every thematic station.
  SurahRoad applyPace(HifzPaceMode pace) {
    if (pace == HifzPaceMode.balanced) return this;

    final multiplier = pace == HifzPaceMode.relaxed ? 1.5 : 0.65;
    final adjustedStations = <StationRoad>[];
    int dayCursor = 1;

    for (final station in stations) {
      final ayahSpan = station.endAyah - station.startAyah + 1;
      final baseDays = station.days.length;
      final rawTarget = pace == HifzPaceMode.relaxed
          ? (baseDays * multiplier).ceil()
          : (baseDays * multiplier).floor();
      final targetDays = math.max(1, math.min(ayahSpan, rawTarget));

      final newDays = <DaySlice>[];
      final baseSize = ayahSpan ~/ targetDays;
      final rem = ayahSpan % targetDays;
      int curAyah = station.startAyah;

      for (int i = 0; i < targetDays; i++) {
        final size = baseSize + (i < rem ? 1 : 0);
        newDays.add(
          DaySlice(
            dayNumber: dayCursor,
            startAyah: curAyah,
            endAyah: curAyah + size - 1,
          ),
        );
        dayCursor++;
        curAyah += size;
      }

      adjustedStations.add(
        StationRoad(
          index: station.index,
          titleAr: station.titleAr,
          titleEn: station.titleEn,
          startAyah: station.startAyah,
          endAyah: station.endAyah,
          days: newDays,
        ),
      );
    }

    return SurahRoad(
      surahId: surahId,
      totalDays: dayCursor - 1,
      stations: adjustedStations,
    );
  }

  factory SurahRoad.fromJson(Map<String, dynamic> json) {
    final rawStations =
        json['stations'] as List<dynamic>? ?? const <dynamic>[];
    return SurahRoad(
      surahId: (json['surah_id'] as num).toInt(),
      totalDays: (json['total_days'] as num).toInt(),
      stations: rawStations
          .whereType<Map<String, dynamic>>()
          .map(StationRoad.fromJson)
          .toList(growable: false),
    );
  }

  @override
  List<Object?> get props => [surahId, totalDays, stations];
}

