import 'package:equatable/equatable.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';

class ZakatBreakdownLine extends Equatable {
  const ZakatBreakdownLine({
    required this.key,
    required this.amount,
    this.isDeduction = false,
    this.isHighlight = false,
    this.isPercentage = false,
    this.isKg = false,
  });

  final ZakatBreakdownLineKey key;
  final double amount;
  final bool isDeduction;
  final bool isHighlight;
  final bool isPercentage;
  final bool isKg;

  @override
  List<Object?> get props => [
    key,
    amount,
    isDeduction,
    isHighlight,
    isPercentage,
    isKg,
  ];
}

class ZakatLivestockDueItem extends Equatable {
  const ZakatLivestockDueItem({required this.unit, required this.count});

  final ZakatLivestockUnit unit;
  final int count;

  factory ZakatLivestockDueItem.fromJson(Map<String, dynamic> json) {
    return ZakatLivestockDueItem(
      unit: ZakatLivestockUnit.values.firstWhere(
        (e) => e.name == json['unit'],
        orElse: () => ZakatLivestockUnit.sheep,
      ),
      count: (json['count'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {'unit': unit.name, 'count': count};

  @override
  List<Object?> get props => [unit, count];
}

class ZakatResultModel extends Equatable {
  const ZakatResultModel({
    required this.category,
    required this.zakatableBase,
    required this.nisabThreshold,
    required this.nisabProgress,
    required this.isNisabReached,
    required this.zakatDue,
    required this.ratePercent,
    required this.unitType,
    this.requiresNisab = true,
    this.livestockDue = const [],
    this.cropCashEquivalent,
    this.breakdownLines = const [],
  });

  final ZakatCategory category;
  final double zakatableBase;
  final double nisabThreshold;
  final double nisabProgress;
  final bool isNisabReached;
  final double zakatDue;
  final double ratePercent;
  final ZakatResultUnit unitType;
  final bool requiresNisab;
  final List<ZakatLivestockDueItem> livestockDue;
  final double? cropCashEquivalent;
  final List<ZakatBreakdownLine> breakdownLines;

  @override
  List<Object?> get props => [
    category,
    zakatableBase,
    nisabThreshold,
    nisabProgress,
    isNisabReached,
    zakatDue,
    ratePercent,
    unitType,
    requiresNisab,
    livestockDue,
    cropCashEquivalent,
    breakdownLines,
  ];
}
