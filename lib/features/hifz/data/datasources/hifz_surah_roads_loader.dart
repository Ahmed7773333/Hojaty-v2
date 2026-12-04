import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_pace_mode.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_road.dart';

/// Loads and caches the curated 114-Surah memorization roads from `assets/data/hifz_surah_roads.json`.
class HifzSurahRoadsLoader {
  static const String assetPath = 'assets/data/hifz_surah_roads.json';

  Map<int, SurahRoad>? _baseRoadsBySurah;

  Future<Map<int, SurahRoad>> _ensureLoaded() async {
    if (_baseRoadsBySurah != null) return _baseRoadsBySurah!;
    final raw = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['surahs'] as List<dynamic>? ?? const <dynamic>[];
    final map = <int, SurahRoad>{};
    for (final item in list) {
      if (item is Map<String, dynamic>) {
        final road = SurahRoad.fromJson(item);
        map[road.surahId] = road;
      }
    }
    _baseRoadsBySurah = map;
    return map;
  }

  Future<List<SurahRoad>> loadAllRoads({
    HifzPaceMode pace = HifzPaceMode.balanced,
  }) async {
    final baseMap = await _ensureLoaded();
    return [
      for (int surahId = 1; surahId <= 114; surahId++)
        if (baseMap[surahId] != null) baseMap[surahId]!.applyPace(pace),
    ];
  }

  Future<SurahRoad?> loadSurahRoad(
    int surahId, {
    HifzPaceMode pace = HifzPaceMode.balanced,
  }) async {
    final baseMap = await _ensureLoaded();
    final base = baseMap[surahId];
    return base?.applyPace(pace);
  }
}

