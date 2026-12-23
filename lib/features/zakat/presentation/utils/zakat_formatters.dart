import 'package:flutter/services.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_result_model.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class ZakatFormatters {
  ZakatFormatters._();

  static String formatNumber(double value, {int maxDecimals = 2}) {
    final normalized = value.isNaN || value.isInfinite ? 0.0 : value;
    final hasDecimals =
        (normalized - normalized.truncateToDouble()).abs() > 0.0001;
    final pattern = hasDecimals ? '#,##0.${'#' * maxDecimals}' : '#,##0';
    return NumberFormat(pattern, 'en_US').format(normalized);
  }

  static String formatPercent(double value) {
    final fixed = value.toStringAsFixed(4);
    final trimmed = fixed
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
    return '$trimmed%';
  }

  static double parseInput(String raw) {
    final cleaned = raw.replaceAll(',', '').trim();
    if (cleaned.isEmpty) return 0.0;
    final parsed = double.tryParse(cleaned);
    if (parsed == null || parsed < 0 || parsed.isNaN || parsed.isInfinite) {
      return 0.0;
    }
    return parsed;
  }

  static String categoryLabel(BuildContext context, ZakatCategory category) {
    final s = context.strings;
    return switch (category) {
      ZakatCategory.combined => s.zakatCategoryCombined,
      ZakatCategory.cash => s.zakatCategoryCash,
      ZakatCategory.goldSilver => s.zakatCategoryGoldSilver,
      ZakatCategory.business => s.zakatCategoryBusiness,
      ZakatCategory.stocks => s.zakatCategoryStocks,
      ZakatCategory.realEstate => s.zakatCategoryRealEstate,
      ZakatCategory.crops => s.zakatCategoryCrops,
      ZakatCategory.livestock => s.zakatCategoryLivestock,
      ZakatCategory.rikaz => s.zakatCategoryRikaz,
      ZakatCategory.fitr => s.zakatCategoryFitr,
    };
  }

  static String breakdownLineLabel(
    BuildContext context,
    ZakatBreakdownLineKey key,
  ) {
    final s = context.strings;
    return switch (key) {
      ZakatBreakdownLineKey.cash => s.zakatLineCash,
      ZakatBreakdownLineKey.cdsPrincipal => s.zakatLineCdsPrincipal,
      ZakatBreakdownLineKey.cdsProfit => s.zakatLineCdsProfit,
      ZakatBreakdownLineKey.gold => s.zakatLineGold,
      ZakatBreakdownLineKey.silver => s.zakatLineSilver,
      ZakatBreakdownLineKey.businessAssets => s.zakatLineBusinessAssets,
      ZakatBreakdownLineKey.receivables => s.zakatLineReceivables,
      ZakatBreakdownLineKey.payables => s.zakatLinePayables,
      ZakatBreakdownLineKey.zakatablePool => s.zakatLineZakatablePool,
      ZakatBreakdownLineKey.rateApplied => s.zakatLineRateApplied,
      ZakatBreakdownLineKey.stocksMarket => s.zakatLineStocksMarket,
      ZakatBreakdownLineKey.stocksAaoifi => s.zakatLineStocksAaoifi,
      ZakatBreakdownLineKey.stocksDividends => s.zakatLineStocksDividends,
      ZakatBreakdownLineKey.realEstateTrade => s.zakatLineRealEstateTrade,
      ZakatBreakdownLineKey.realEstateRent => s.zakatLineRealEstateRent,
      ZakatBreakdownLineKey.harvestWeight => s.zakatLineHarvestWeight,
      ZakatBreakdownLineKey.rikazValue => s.zakatLineRikazValue,
      ZakatBreakdownLineKey.fitrMembers => s.zakatLineFitrMembers,
    };
  }

  static String livestockUnitLabel(
    BuildContext context,
    ZakatLivestockUnit unit,
  ) {
    final s = context.strings;
    return switch (unit) {
      ZakatLivestockUnit.sheep => s.zakatLivestockUnitSheep,
      ZakatLivestockUnit.tabi => s.zakatLivestockUnitTabi,
      ZakatLivestockUnit.musinnah => s.zakatLivestockUnitMusinnah,
      ZakatLivestockUnit.bintMakhad => s.zakatLivestockUnitBintMakhad,
      ZakatLivestockUnit.bintLabun => s.zakatLivestockUnitBintLabun,
      ZakatLivestockUnit.hiqqah => s.zakatLivestockUnitHiqqah,
      ZakatLivestockUnit.jadhaah => s.zakatLivestockUnitJadhaah,
    };
  }

  static String formatLivestockDue(
    BuildContext context,
    List<ZakatLivestockDueItem> items,
  ) {
    if (items.isEmpty) {
      return context.strings.zakatNoLivestockDue;
    }
    return items
        .map((e) => '${e.count} ${livestockUnitLabel(context, e.unit)}')
        .join(' + ');
  }

  static String formatResultValue(
    BuildContext context,
    ZakatResultModel result,
    String currencyCode,
  ) {
    return switch (result.unitType) {
      ZakatResultUnit.money => '${formatNumber(result.zakatDue)} $currencyCode',
      ZakatResultUnit.kg =>
        '${formatNumber(result.zakatDue)} ${context.strings.zakatUnitKg}',
      ZakatResultUnit.livestock => formatLivestockDue(
        context,
        result.livestockDue,
      ),
    };
  }

  static String formatDate(BuildContext context, DateTime date) {
    final locale = Localizations.localeOf(context).languageCode;
    return DateFormat.yMMMd(locale).add_jm().format(date);
  }
}

class ZakatThousandsFormatter extends TextInputFormatter {
  const ZakatThousandsFormatter({this.allowDecimal = true});

  final bool allowDecimal;

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final raw = newValue.text;
    if (raw.isEmpty) {
      return newValue;
    }

    // Block negatives and any characters outside digits, comma, and optional dot.
    final allowedPattern = allowDecimal
        ? RegExp(r'^[0-9.,]+$')
        : RegExp(r'^[0-9,]+$');
    if (!allowedPattern.hasMatch(raw)) {
      return oldValue;
    }

    final noCommas = raw.replaceAll(',', '');
    if (allowDecimal && '.'.allMatches(noCommas).length > 1) {
      return oldValue;
    }

    final parts = noCommas.split('.');
    final intDigits = parts[0];
    final decDigits = parts.length > 1 ? parts[1] : null;
    if (decDigits != null && decDigits.length > 2) {
      return oldValue;
    }

    final normalizedInt = intDigits.isEmpty
        ? (decDigits != null ? '0' : '')
        : intDigits.replaceFirst(RegExp(r'^0+(?=\d)'), '');

    final formattedInt = normalizedInt.isEmpty
        ? ''
        : NumberFormat(
            '#,##0',
            'en_US',
          ).format(int.tryParse(normalizedInt) ?? 0);
    final formatted = decDigits != null
        ? '$formattedInt.$decDigits'
        : formattedInt;

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
