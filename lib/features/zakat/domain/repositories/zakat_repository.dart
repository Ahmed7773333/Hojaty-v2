import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hojaty/core/error/failures.dart';
import 'package:hojaty/features/zakat/data/models/zakat_fx_rate_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_gold_quote_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_history_record_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';

abstract class ZakatRepository {
  Future<Either<Failure, ZakatSettingsModel>> getSettings();
  Future<Either<Failure, void>> saveSettings(ZakatSettingsModel settings);
  Future<Either<Failure, List<ZakatHistoryRecordModel>>> getHistory();
  Future<Either<Failure, void>> saveHistory(
    List<ZakatHistoryRecordModel> records,
  );
  Future<Either<Failure, ZakatGoldQuoteModel>> getGoldPrice24k({
    required String currencyCode,
    bool forceRefresh = false,
    CancelToken? cancelToken,
  });
  Future<Either<Failure, ZakatFxRateModel>> getExchangeRate({
    required String fromCurrency,
    required String toCurrency,
    CancelToken? cancelToken,
  });
}
