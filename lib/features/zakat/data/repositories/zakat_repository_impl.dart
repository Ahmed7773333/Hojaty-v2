import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:hojaty/core/error/failures.dart';
import 'package:hojaty/features/zakat/data/datasources/zakat_local_data_source.dart';
import 'package:hojaty/features/zakat/data/datasources/zakat_market_remote_data_source.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_fx_rate_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_gold_quote_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_history_record_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';
import 'package:hojaty/features/zakat/domain/repositories/zakat_repository.dart';

class ZakatRepositoryImpl implements ZakatRepository {
  ZakatRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  final ZakatLocalDataSource localDataSource;
  final ZakatMarketRemoteDataSource remoteDataSource;

  static const Duration _daleelakTtl = Duration(minutes: 30);
  static const Duration _frankfurterTtl = Duration(hours: 6);

  @override
  Future<Either<Failure, ZakatSettingsModel>> getSettings() async {
    try {
      final settings = await localDataSource.getSettings();
      return Right(settings);
    } catch (e, st) {
      log(
        'Error in getSettings in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveSettings(
    ZakatSettingsModel settings,
  ) async {
    try {
      await localDataSource.saveSettings(settings);
      return const Right(null);
    } catch (e, st) {
      log(
        'Error in saveSettings in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ZakatHistoryRecordModel>>> getHistory() async {
    try {
      final history = await localDataSource.getHistory();
      return Right(history);
    } catch (e, st) {
      log(
        'Error in getHistory in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveHistory(
    List<ZakatHistoryRecordModel> records,
  ) async {
    try {
      await localDataSource.saveHistory(records);
      return const Right(null);
    } catch (e, st) {
      log(
        'Error in saveHistory in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ZakatGoldQuoteModel>> getGoldPrice24k({
    required String currencyCode,
    bool forceRefresh = false,
    CancelToken? cancelToken,
  }) async {
    final code = currencyCode.trim().toUpperCase();
    ZakatGoldQuoteModel? cached;
    try {
      cached = await localDataSource.getCachedGoldQuote(code);
    } catch (e, st) {
      log(
        'Error reading cached gold quote in getGoldPrice24k in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
    }

    final ttl = code == 'EGP' ? _daleelakTtl : _frankfurterTtl;
    if (!forceRefresh && cached != null && cached.isFresh(ttl)) {
      return Right(cached);
    }

    try {
      final ZakatGoldQuoteModel quote;
      if (code == 'EGP') {
        final fetched = await remoteDataSource.fetchDaleelakGold24k(
          etag: cached?.etag,
          cancelToken: cancelToken,
        );
        if (fetched == null && cached != null) {
          quote = cached.copyWith(fetchedAt: DateTime.now(), isStale: false);
        } else if (fetched != null) {
          quote = fetched;
        } else {
          throw const FormatException('Received 304 without cached EGP quote');
        }
      } else {
        quote = await _fetchGlobalGoldWithFallback(
          currencyCode: code,
          cancelToken: cancelToken,
        );
      }

      await localDataSource.saveCachedGoldQuote(quote);
      return Right(quote);
    } on DioException catch (e, st) {
      log(
        'Dio Error in getGoldPrice24k in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      if (e.type != DioExceptionType.cancel && !forceRefresh && cached != null) {
        return Right(cached.copyWith(isStale: true));
      }
      return Left(_mapDioFailure(e));
    } catch (e, st) {
      log(
        'Error in getGoldPrice24k in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      if (!forceRefresh && cached != null) {
        return Right(cached.copyWith(isStale: true));
      }
      return Left(UnknownFailure(e.toString()));
    }
  }

  Future<ZakatGoldQuoteModel> _fetchGlobalGoldWithFallback({
    required String currencyCode,
    CancelToken? cancelToken,
  }) async {
    try {
      return await remoteDataSource.fetchFrankfurterGold24k(
        currencyCode: currencyCode,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if ((status == 404 || status == 422) && currencyCode != 'USD') {
        final usdGold = await remoteDataSource.fetchFrankfurterGold24k(
          currencyCode: 'USD',
          cancelToken: cancelToken,
        );
        final usdToCode = await remoteDataSource.fetchFxRate(
          fromCurrency: 'USD',
          toCurrency: currencyCode,
          cancelToken: cancelToken,
        );
        final converted = double.parse(
          (usdGold.pricePerGram24k * usdToCode.rate).toStringAsFixed(2),
        );
        return ZakatGoldQuoteModel(
          currencyCode: currencyCode,
          pricePerGram24k: converted,
          source: ZakatGoldPriceSource.frankfurter,
          asOf: usdGold.asOf ?? usdToCode.date,
          fetchedAt: DateTime.now(),
        );
      }
      rethrow;
    }
  }

  @override
  Future<Either<Failure, ZakatFxRateModel>> getExchangeRate({
    required String fromCurrency,
    required String toCurrency,
    CancelToken? cancelToken,
  }) async {
    try {
      final rate = await remoteDataSource.fetchFxRate(
        fromCurrency: fromCurrency,
        toCurrency: toCurrency,
        cancelToken: cancelToken,
      );
      return Right(rate);
    } on DioException catch (e, st) {
      log(
        'Dio Error in getExchangeRate in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      return Left(_mapDioFailure(e));
    } catch (e, st) {
      log(
        'Error in getExchangeRate in ZakatRepositoryImpl',
        error: e,
        stackTrace: st,
      );
      return Left(UnknownFailure(e.toString()));
    }
  }

  Failure _mapDioFailure(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout ||
        e.type == DioExceptionType.connectionError) {
      return NetworkFailure(e.message ?? 'Network error');
    }
    return ServerFailure(e.message ?? 'Server error');
  }
}
