import 'dart:developer';

import 'package:hojaty/features/homelayout/data/models/hijri_calendar_helper.dart';
import 'package:hojaty/features/homelayout/data/models/occasion_item_model.dart';
import 'package:hojaty/features/homelayout/data/models/ramadan_check_response_model.dart';
import 'package:hojaty/features/homelayout/domain/datasources/occasions_local_data_source.dart';
import 'package:hojaty/features/homelayout/domain/datasources/occasions_remote_data_source.dart';
import 'package:hojaty/features/homelayout/domain/repositories/occasions_repository.dart';

class OccasionsRepositoryImpl implements OccasionsRepository {
  final OccasionsRemoteDataSource remote;
  final OccasionsLocalDataSource local;

  OccasionsRepositoryImpl({required this.remote, required this.local});

  @override
  Future<void> syncOccasionsData() async {
    try {
      final now = DateTime.now();

      final ramadanAr = HijriCalendarHelper.calculateRamadanCheck(
        language: 'ar',
        now: now,
      );
      await local.saveRamadanCheck(ramadanAr, language: 'ar');
      final occasionsAr = HijriCalendarHelper.calculateOccasions(
        ramadanAr.hijriDate,
        language: 'ar',
        now: now,
      );
      await local.saveOccasions(occasionsAr, language: 'ar');

      final ramadanEn = HijriCalendarHelper.calculateRamadanCheck(
        language: 'en',
        now: now,
      );
      await local.saveRamadanCheck(ramadanEn, language: 'en');
      final occasionsEn = HijriCalendarHelper.calculateOccasions(
        ramadanEn.hijriDate,
        language: 'en',
        now: now,
      );
      await local.saveOccasions(occasionsEn, language: 'en');

      log('Synced local offline Hijri and Ramadan data for AR & EN');
    } catch (e, st) {
      log(
        'Error saving offline occasions data in OccasionsRepositoryImpl',
        error: e,
        stackTrace: st,
      );
    }
  }

  @override
  Future<RamadanCheckData> getRamadanCheck({required String language}) async {
    final computed = HijriCalendarHelper.calculateRamadanCheck(
      language: language,
    );
    try {
      await local.saveRamadanCheck(computed, language: language);
    } catch (e, st) {
      log(
        'Error caching ramadan check in OccasionsRepositoryImpl',
        error: e,
        stackTrace: st,
      );
    }
    return computed;
  }

  @override
  Future<List<OccasionItemModel>> getOccasions({
    required String language,
  }) async {
    final now = DateTime.now();
    final ramadanData = HijriCalendarHelper.calculateRamadanCheck(
      language: language,
      now: now,
    );
    final calculated = HijriCalendarHelper.calculateOccasions(
      ramadanData.hijriDate,
      language: language,
      now: now,
    );
    try {
      await local.saveRamadanCheck(ramadanData, language: language);
      await local.saveOccasions(calculated, language: language);
    } catch (e, st) {
      log(
        'Error caching occasions in OccasionsRepositoryImpl',
        error: e,
        stackTrace: st,
      );
    }
    return calculated;
  }
}
