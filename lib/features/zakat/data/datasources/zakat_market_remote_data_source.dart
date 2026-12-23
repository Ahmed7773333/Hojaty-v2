import 'package:dio/dio.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_fx_rate_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_gold_quote_model.dart';

class ZakatMarketRemoteDataSource {
  ZakatMarketRemoteDataSource({required this.dio});

  final Dio dio;

  static const String daleelakFeedUrl =
      'https://getdaleelak.com/api/v1/feed.json';
  static const String frankfurterBaseUrl = 'https://api.frankfurter.dev';
  static const double gramsPerTroyOunce = 31.1034768;

  /// Returns `null` when Daleelak responds with `304 Not Modified`.
  Future<ZakatGoldQuoteModel?> fetchDaleelakGold24k({
    String? etag,
    CancelToken? cancelToken,
  }) async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'X-Contact': 'hojaty-app',
      if (etag != null && etag.isNotEmpty) 'If-None-Match': etag,
    };

    final response = await dio.get<dynamic>(
      daleelakFeedUrl,
      queryParameters: const {'category': 'metals', 'asset': 'gold-24k'},
      options: Options(
        headers: headers,
        validateStatus: (status) =>
            status != null &&
            ((status >= 200 && status < 300) || status == 304),
      ),
      cancelToken: cancelToken,
    );

    if (response.statusCode == 304) {
      return null;
    }

    final body = response.data as Map<String, dynamic>?;
    final assets = body?['assets'] as List<dynamic>?;
    if (assets == null || assets.isEmpty) {
      throw const FormatException('Missing assets list in Daleelak feed');
    }

    Map<String, dynamic>? targetAsset;
    for (final item in assets) {
      final map = item as Map<String, dynamic>?;
      if (map == null) continue;
      if (map['id'] == 'GOLD24K-EGP' || map['slug'] == 'gold-24k') {
        targetAsset = map;
        break;
      }
    }
    targetAsset ??= assets.first as Map<String, dynamic>?;

    final directions = targetAsset?['directions'] as Map<String, dynamic>?;
    // Prefer sell.best (what dealers pay the user when liquidating gold).
    final sellDir = directions?['sell'] as Map<String, dynamic>?;
    final buyDir = directions?['buy'] as Map<String, dynamic>?;
    final sellBest = sellDir?['best'] as Map<String, dynamic>?;
    final buyBest = buyDir?['best'] as Map<String, dynamic>?;

    final price =
        (sellBest?['value'] as num?)?.toDouble() ??
        (buyBest?['value'] as num?)?.toDouble();
    if (price == null || price <= 0) {
      throw const FormatException('Missing GOLD24K-EGP price in Daleelak feed');
    }

    final freshness = targetAsset?['freshness'] as Map<String, dynamic>?;
    final confidence = targetAsset?['confidence'] as Map<String, dynamic>?;

    return ZakatGoldQuoteModel(
      currencyCode: 'EGP',
      pricePerGram24k: double.parse(price.toStringAsFixed(2)),
      source: ZakatGoldPriceSource.daleelak,
      asOf: targetAsset?['asOf'] as String?,
      fetchedAt: DateTime.now(),
      isStale: (freshness?['stale'] as bool?) ?? false,
      isConflicting: confidence?['level'] == 'conflicting',
      etag: response.headers.value('etag'),
    );
  }

  Future<ZakatGoldQuoteModel> fetchFrankfurterGold24k({
    required String currencyCode,
    CancelToken? cancelToken,
  }) async {
    final code = currencyCode.trim().toUpperCase();
    final response = await dio.get<dynamic>(
      '$frankfurterBaseUrl/v2/rate/XAU/$code',
      cancelToken: cancelToken,
    );

    final body = response.data as Map<String, dynamic>?;
    final ounceRate = (body?['rate'] as num?)?.toDouble();
    if (ounceRate == null || ounceRate <= 0) {
      throw FormatException(
        'Missing or invalid XAU/$code rate in Frankfurter response',
      );
    }

    final gramPrice = double.parse(
      (ounceRate / gramsPerTroyOunce).toStringAsFixed(2),
    );
    return ZakatGoldQuoteModel(
      currencyCode: code,
      pricePerGram24k: gramPrice,
      source: ZakatGoldPriceSource.frankfurter,
      asOf: body?['date'] as String?,
      fetchedAt: DateTime.now(),
    );
  }

  Future<ZakatFxRateModel> fetchFxRate({
    required String fromCurrency,
    required String toCurrency,
    CancelToken? cancelToken,
  }) async {
    final from = fromCurrency.trim().toUpperCase();
    final to = toCurrency.trim().toUpperCase();
    if (from == to) {
      return ZakatFxRateModel(fromCurrency: from, toCurrency: to, rate: 1.0);
    }

    final response = await dio.get<dynamic>(
      '$frankfurterBaseUrl/v2/rate/$from/$to',
      cancelToken: cancelToken,
    );

    final body = response.data as Map<String, dynamic>?;
    final rate = (body?['rate'] as num?)?.toDouble();
    if (rate == null || rate <= 0) {
      throw FormatException(
        'Missing or invalid $from/$to rate in Frankfurter response',
      );
    }

    return ZakatFxRateModel(
      fromCurrency: from,
      toCurrency: to,
      rate: rate,
      date: body?['date'] as String?,
    );
  }
}
