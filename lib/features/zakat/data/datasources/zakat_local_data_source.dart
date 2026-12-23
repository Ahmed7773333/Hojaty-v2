import 'dart:convert';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:hojaty/features/zakat/data/models/zakat_gold_quote_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_history_record_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';

class ZakatLocalDataSource {
  ZakatLocalDataSource();

  static const String _boxName = 'zakat_calculator_box';
  static const String _settingsKey = 'settings';
  static const String _historyKey = 'history';
  static const String _goldQuotesCacheKey = 'gold_quotes_cache';

  Future<Box<String>> _openBox() async {
    if (Hive.isBoxOpen(_boxName)) {
      return Hive.box<String>(_boxName);
    }
    return Hive.openBox<String>(_boxName);
  }

  Future<ZakatSettingsModel> getSettings() async {
    final box = await _openBox();
    final raw = box.get(_settingsKey);
    if (raw == null || raw.isEmpty) {
      return const ZakatSettingsModel();
    }
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return ZakatSettingsModel.fromJson(decoded);
  }

  Future<void> saveSettings(ZakatSettingsModel settings) async {
    final box = await _openBox();
    await box.put(_settingsKey, jsonEncode(settings.toJson()));
  }

  Future<List<ZakatHistoryRecordModel>> getHistory() async {
    final box = await _openBox();
    final raw = box.get(_historyKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => ZakatHistoryRecordModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveHistory(List<ZakatHistoryRecordModel> records) async {
    final box = await _openBox();
    await box.put(
      _historyKey,
      jsonEncode(records.map((e) => e.toJson()).toList()),
    );
  }

  Future<ZakatGoldQuoteModel?> getCachedGoldQuote(String currencyCode) async {
    final box = await _openBox();
    final raw = box.get(_goldQuotesCacheKey);
    if (raw == null || raw.isEmpty) {
      return null;
    }
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final entry = decoded[currencyCode.trim().toUpperCase()];
    if (entry is! Map<String, dynamic>) {
      return null;
    }
    return ZakatGoldQuoteModel.fromJson(entry);
  }

  Future<void> saveCachedGoldQuote(ZakatGoldQuoteModel quote) async {
    final box = await _openBox();
    final raw = box.get(_goldQuotesCacheKey);
    final Map<String, dynamic> map = (raw != null && raw.isNotEmpty)
        ? Map<String, dynamic>.from(jsonDecode(raw) as Map<String, dynamic>)
        : <String, dynamic>{};
    map[quote.currencyCode.trim().toUpperCase()] = quote.toJson();
    await box.put(_goldQuotesCacheKey, jsonEncode(map));
  }
}
