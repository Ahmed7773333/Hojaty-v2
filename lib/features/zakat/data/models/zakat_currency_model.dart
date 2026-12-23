import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class ZakatCurrencyModel extends Equatable {
  const ZakatCurrencyModel({
    required this.code,
    required this.symbol,
    required this.nameEn,
    required this.nameAr,
  });

  final String code;
  final String symbol;
  final String nameEn;
  final String nameAr;

  String localizedName(String languageCode) {
    return languageCode == 'ar' ? nameAr : nameEn;
  }

  /// Curated currency list: EGP default first, then Daleelak-supported
  /// currencies, followed by widely used regional and global currencies.
  static const List<ZakatCurrencyModel> supported = [
    ZakatCurrencyModel(
      code: 'EGP',
      symbol: 'ج.م',
      nameEn: 'Egyptian Pound',
      nameAr: 'جنيه مصري',
    ),
    ZakatCurrencyModel(
      code: 'USD',
      symbol: r'$',
      nameEn: 'US Dollar',
      nameAr: 'دولار أمريكي',
    ),
    ZakatCurrencyModel(
      code: 'EUR',
      symbol: '€',
      nameEn: 'Euro',
      nameAr: 'يورو',
    ),
    ZakatCurrencyModel(
      code: 'GBP',
      symbol: '£',
      nameEn: 'British Pound',
      nameAr: 'جنيه إسترليني',
    ),
    ZakatCurrencyModel(
      code: 'SAR',
      symbol: 'ر.س',
      nameEn: 'Saudi Riyal',
      nameAr: 'ريال سعودي',
    ),
    ZakatCurrencyModel(
      code: 'AED',
      symbol: 'د.إ',
      nameEn: 'UAE Dirham',
      nameAr: 'درهم إماراتي',
    ),
    ZakatCurrencyModel(
      code: 'KWD',
      symbol: 'د.ك',
      nameEn: 'Kuwaiti Dinar',
      nameAr: 'دينار كويتي',
    ),
    ZakatCurrencyModel(
      code: 'QAR',
      symbol: 'ر.ق',
      nameEn: 'Qatari Riyal',
      nameAr: 'ريال قطري',
    ),
    ZakatCurrencyModel(
      code: 'OMR',
      symbol: 'ر.ع',
      nameEn: 'Omani Rial',
      nameAr: 'ريال عماني',
    ),
    ZakatCurrencyModel(
      code: 'BHD',
      symbol: 'د.ب',
      nameEn: 'Bahraini Dinar',
      nameAr: 'دينار بحريني',
    ),
    ZakatCurrencyModel(
      code: 'JOD',
      symbol: 'د.أ',
      nameEn: 'Jordanian Dinar',
      nameAr: 'دينار أردني',
    ),
    ZakatCurrencyModel(
      code: 'CAD',
      symbol: r'CA$',
      nameEn: 'Canadian Dollar',
      nameAr: 'دولار كندي',
    ),
    ZakatCurrencyModel(
      code: 'AUD',
      symbol: r'A$',
      nameEn: 'Australian Dollar',
      nameAr: 'دولار أسترالي',
    ),
    ZakatCurrencyModel(
      code: 'CNY',
      symbol: '¥',
      nameEn: 'Chinese Yuan',
      nameAr: 'يوان صيني',
    ),
    ZakatCurrencyModel(
      code: 'TRY',
      symbol: '₺',
      nameEn: 'Turkish Lira',
      nameAr: 'ليرة تركية',
    ),
    ZakatCurrencyModel(
      code: 'MAD',
      symbol: 'د.م',
      nameEn: 'Moroccan Dirham',
      nameAr: 'درهم مغربي',
    ),
    ZakatCurrencyModel(
      code: 'DZD',
      symbol: 'د.ج',
      nameEn: 'Algerian Dinar',
      nameAr: 'دينار جزائري',
    ),
    ZakatCurrencyModel(
      code: 'TND',
      symbol: 'د.ت',
      nameEn: 'Tunisian Dinar',
      nameAr: 'دينار تونسي',
    ),
    ZakatCurrencyModel(
      code: 'IQD',
      symbol: 'د.ع',
      nameEn: 'Iraqi Dinar',
      nameAr: 'دينار عراقي',
    ),
    ZakatCurrencyModel(
      code: 'LYD',
      symbol: 'د.ل',
      nameEn: 'Libyan Dinar',
      nameAr: 'دينار ليبي',
    ),
    ZakatCurrencyModel(
      code: 'SDG',
      symbol: 'ج.س',
      nameEn: 'Sudanese Pound',
      nameAr: 'جنيه سوداني',
    ),
    ZakatCurrencyModel(
      code: 'LBP',
      symbol: 'ل.ل',
      nameEn: 'Lebanese Pound',
      nameAr: 'ليرة لبنانية',
    ),
    ZakatCurrencyModel(
      code: 'SYP',
      symbol: 'ل.س',
      nameEn: 'Syrian Pound',
      nameAr: 'ليرة سورية',
    ),
    ZakatCurrencyModel(
      code: 'YER',
      symbol: 'ر.ي',
      nameEn: 'Yemeni Rial',
      nameAr: 'ريال يمني',
    ),
    ZakatCurrencyModel(
      code: 'MYR',
      symbol: 'RM',
      nameEn: 'Malaysian Ringgit',
      nameAr: 'رينغيت ماليزي',
    ),
    ZakatCurrencyModel(
      code: 'IDR',
      symbol: 'Rp',
      nameEn: 'Indonesian Rupiah',
      nameAr: 'روبية إندونيسية',
    ),
    ZakatCurrencyModel(
      code: 'PKR',
      symbol: 'Rs',
      nameEn: 'Pakistani Rupee',
      nameAr: 'روبية باكستانية',
    ),
    ZakatCurrencyModel(
      code: 'INR',
      symbol: '₹',
      nameEn: 'Indian Rupee',
      nameAr: 'روبية هندية',
    ),
    ZakatCurrencyModel(
      code: 'CHF',
      symbol: 'CHF',
      nameEn: 'Swiss Franc',
      nameAr: 'فرنك سويسري',
    ),
    ZakatCurrencyModel(
      code: 'JPY',
      symbol: '¥',
      nameEn: 'Japanese Yen',
      nameAr: 'ين ياباني',
    ),
    ZakatCurrencyModel(
      code: 'SEK',
      symbol: 'kr',
      nameEn: 'Swedish Krona',
      nameAr: 'كرونة سويدية',
    ),
    ZakatCurrencyModel(
      code: 'NOK',
      symbol: 'kr',
      nameEn: 'Norwegian Krone',
      nameAr: 'كرونة نرويجية',
    ),
    ZakatCurrencyModel(
      code: 'SGD',
      symbol: r'S$',
      nameEn: 'Singapore Dollar',
      nameAr: 'دولار سنغافوري',
    ),
    ZakatCurrencyModel(
      code: 'ZAR',
      symbol: 'R',
      nameEn: 'South African Rand',
      nameAr: 'راند جنوب أفريقي',
    ),
  ];

  static ZakatCurrencyModel? findByCode(String code) {
    final normalized = code.trim().toUpperCase();
    for (final currency in supported) {
      if (currency.code == normalized) return currency;
    }
    return null;
  }

  static List<ZakatCurrencyModel> search(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return supported;
    return supported
        .where(
          (c) =>
              c.code.toLowerCase().contains(normalized) ||
              c.nameEn.toLowerCase().contains(normalized) ||
              c.nameAr.contains(normalized) ||
              c.symbol.toLowerCase().contains(normalized),
        )
        .toList();
  }

  @override
  List<Object?> get props => [code, symbol, nameEn, nameAr];
}
