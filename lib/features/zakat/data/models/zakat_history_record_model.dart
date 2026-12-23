import 'package:equatable/equatable.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_result_model.dart';

class ZakatHistoryRecordModel extends Equatable {
  const ZakatHistoryRecordModel({
    required this.id,
    required this.createdAt,
    required this.category,
    required this.zakatDue,
    required this.unitType,
    required this.currencyCode,
    required this.calendarType,
    required this.nisabStandard,
    required this.zakatableBase,
    this.livestockDue = const [],
  });

  final String id;
  final DateTime createdAt;
  final ZakatCategory category;
  final double zakatDue;
  final ZakatResultUnit unitType;
  final String currencyCode;
  final ZakatCalendarType calendarType;
  final ZakatNisabStandard nisabStandard;
  final double zakatableBase;
  final List<ZakatLivestockDueItem> livestockDue;

  factory ZakatHistoryRecordModel.fromJson(Map<String, dynamic> json) {
    final livestockRaw = json['livestock_due'] as List<dynamic>? ?? const [];
    return ZakatHistoryRecordModel(
      id: (json['id'] as String?) ?? '',
      createdAt:
          DateTime.tryParse((json['created_at'] as String?) ?? '') ??
          DateTime.now(),
      category: ZakatCategory.values.firstWhere(
        (e) => e.name == json['category'],
        orElse: () => ZakatCategory.combined,
      ),
      zakatDue: (json['zakat_due'] as num?)?.toDouble() ?? 0.0,
      unitType: ZakatResultUnit.values.firstWhere(
        (e) => e.name == json['unit_type'],
        orElse: () => ZakatResultUnit.money,
      ),
      currencyCode: (json['currency_code'] as String?) ?? 'EGP',
      calendarType: ZakatCalendarType.values.firstWhere(
        (e) => e.name == json['calendar_type'],
        orElse: () => ZakatCalendarType.hijri,
      ),
      nisabStandard: ZakatNisabStandard.values.firstWhere(
        (e) => e.name == json['nisab_standard'],
        orElse: () => ZakatNisabStandard.gold,
      ),
      zakatableBase: (json['zakatable_base'] as num?)?.toDouble() ?? 0.0,
      livestockDue: livestockRaw
          .map((e) => ZakatLivestockDueItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'created_at': createdAt.toIso8601String(),
      'category': category.name,
      'zakat_due': zakatDue,
      'unit_type': unitType.name,
      'currency_code': currencyCode,
      'calendar_type': calendarType.name,
      'nisab_standard': nisabStandard.name,
      'zakatable_base': zakatableBase,
      'livestock_due': livestockDue.map((e) => e.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [
    id,
    createdAt,
    category,
    zakatDue,
    unitType,
    currencyCode,
    calendarType,
    nisabStandard,
    zakatableBase,
    livestockDue,
  ];
}
