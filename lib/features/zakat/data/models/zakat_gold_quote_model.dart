import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';

@immutable
class ZakatGoldQuoteModel extends Equatable {
  const ZakatGoldQuoteModel({
    required this.currencyCode,
    required this.pricePerGram24k,
    required this.source,
    required this.fetchedAt,
    this.asOf,
    this.isStale = false,
    this.isConflicting = false,
    this.etag,
  });

  final String currencyCode;
  final double pricePerGram24k;
  final ZakatGoldPriceSource source;
  final String? asOf;
  final DateTime fetchedAt;
  final bool isStale;
  final bool isConflicting;
  final String? etag;

  bool isFresh(Duration ttl, {DateTime? now}) {
    final reference = now ?? DateTime.now();
    return reference.difference(fetchedAt) < ttl && !isStale;
  }

  factory ZakatGoldQuoteModel.fromJson(Map<String, dynamic> json) {
    final sourceName = json['source'] as String?;
    final fetchedAtRaw = json['fetched_at'] as String?;
    return ZakatGoldQuoteModel(
      currencyCode: ((json['currency_code'] as String?) ?? 'EGP').toUpperCase(),
      pricePerGram24k: (json['price_per_gram_24k'] as num?)?.toDouble() ?? 0.0,
      source: ZakatGoldPriceSource.values.firstWhere(
        (e) => e.name == sourceName,
        orElse: () => ZakatGoldPriceSource.manual,
      ),
      asOf: json['as_of'] as String?,
      fetchedAt:
          (fetchedAtRaw != null ? DateTime.tryParse(fetchedAtRaw) : null) ??
          DateTime.fromMillisecondsSinceEpoch(0),
      isStale: (json['is_stale'] as bool?) ?? false,
      isConflicting: (json['is_conflicting'] as bool?) ?? false,
      etag: json['etag'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'currency_code': currencyCode,
      'price_per_gram_24k': pricePerGram24k,
      'source': source.name,
      'as_of': asOf,
      'fetched_at': fetchedAt.toIso8601String(),
      'is_stale': isStale,
      'is_conflicting': isConflicting,
      'etag': etag,
    };
  }

  ZakatGoldQuoteModel copyWith({
    String? currencyCode,
    double? pricePerGram24k,
    ZakatGoldPriceSource? source,
    String? asOf,
    DateTime? fetchedAt,
    bool? isStale,
    bool? isConflicting,
    String? etag,
    bool clearEtag = false,
  }) {
    return ZakatGoldQuoteModel(
      currencyCode: currencyCode ?? this.currencyCode,
      pricePerGram24k: pricePerGram24k ?? this.pricePerGram24k,
      source: source ?? this.source,
      asOf: asOf ?? this.asOf,
      fetchedAt: fetchedAt ?? this.fetchedAt,
      isStale: isStale ?? this.isStale,
      isConflicting: isConflicting ?? this.isConflicting,
      etag: clearEtag ? null : (etag ?? this.etag),
    );
  }

  @override
  List<Object?> get props => [
    currencyCode,
    pricePerGram24k,
    source,
    asOf,
    fetchedAt,
    isStale,
    isConflicting,
    etag,
  ];
}
