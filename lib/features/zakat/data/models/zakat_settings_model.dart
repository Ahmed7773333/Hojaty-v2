import 'package:equatable/equatable.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';

class ZakatSettingsModel extends Equatable {
  const ZakatSettingsModel({
    this.goldPricePerGram24k = 4000.0,
    this.silverPricePerGram999 = 50.0,
    this.currencyCode = 'EGP',
    this.nisabStandard = ZakatNisabStandard.gold,
    this.calendarType = ZakatCalendarType.hijri,
    this.jewelryRuling = ZakatJewelryRuling.exemptMajority,
    this.cdRuling = ZakatCdRuling.principalPlusProfit,
  });

  final double goldPricePerGram24k;
  final double silverPricePerGram999;
  final String currencyCode;
  final ZakatNisabStandard nisabStandard;
  final ZakatCalendarType calendarType;
  final ZakatJewelryRuling jewelryRuling;
  final ZakatCdRuling cdRuling;

  factory ZakatSettingsModel.fromJson(Map<String, dynamic> json) {
    return ZakatSettingsModel(
      goldPricePerGram24k:
          (json['gold_price_24k'] as num?)?.toDouble() ?? 4000.0,
      silverPricePerGram999:
          (json['silver_price_999'] as num?)?.toDouble() ?? 50.0,
      currencyCode: (json['currency_code'] as String?) ?? 'EGP',
      nisabStandard: ZakatNisabStandard.values.firstWhere(
        (e) => e.name == json['nisab_standard'],
        orElse: () => ZakatNisabStandard.gold,
      ),
      calendarType: ZakatCalendarType.values.firstWhere(
        (e) => e.name == json['calendar_type'],
        orElse: () => ZakatCalendarType.hijri,
      ),
      jewelryRuling: ZakatJewelryRuling.values.firstWhere(
        (e) => e.name == json['jewelry_ruling'],
        orElse: () => ZakatJewelryRuling.exemptMajority,
      ),
      cdRuling: ZakatCdRuling.values.firstWhere(
        (e) => e.name == json['cd_ruling'],
        orElse: () => ZakatCdRuling.principalPlusProfit,
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gold_price_24k': goldPricePerGram24k,
      'silver_price_999': silverPricePerGram999,
      'currency_code': currencyCode,
      'nisab_standard': nisabStandard.name,
      'calendar_type': calendarType.name,
      'jewelry_ruling': jewelryRuling.name,
      'cd_ruling': cdRuling.name,
    };
  }

  ZakatSettingsModel copyWith({
    double? goldPricePerGram24k,
    double? silverPricePerGram999,
    String? currencyCode,
    ZakatNisabStandard? nisabStandard,
    ZakatCalendarType? calendarType,
    ZakatJewelryRuling? jewelryRuling,
    ZakatCdRuling? cdRuling,
  }) {
    return ZakatSettingsModel(
      goldPricePerGram24k: goldPricePerGram24k ?? this.goldPricePerGram24k,
      silverPricePerGram999:
          silverPricePerGram999 ?? this.silverPricePerGram999,
      currencyCode: currencyCode ?? this.currencyCode,
      nisabStandard: nisabStandard ?? this.nisabStandard,
      calendarType: calendarType ?? this.calendarType,
      jewelryRuling: jewelryRuling ?? this.jewelryRuling,
      cdRuling: cdRuling ?? this.cdRuling,
    );
  }

  @override
  List<Object?> get props => [
    goldPricePerGram24k,
    silverPricePerGram999,
    currencyCode,
    nisabStandard,
    calendarType,
    jewelryRuling,
    cdRuling,
  ];
}
