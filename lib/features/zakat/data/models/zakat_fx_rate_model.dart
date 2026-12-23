import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class ZakatFxRateModel extends Equatable {
  const ZakatFxRateModel({
    required this.fromCurrency,
    required this.toCurrency,
    required this.rate,
    this.date,
  });

  final String fromCurrency;
  final String toCurrency;
  final double rate;
  final String? date;

  @override
  List<Object?> get props => [fromCurrency, toCurrency, rate, date];
}
