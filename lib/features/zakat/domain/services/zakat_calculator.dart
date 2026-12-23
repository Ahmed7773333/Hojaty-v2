import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_metal_item_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_result_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';

class ZakatCalculator {
  const ZakatCalculator();

  static const double goldNisabGrams = 85.0;
  static const double silverNisabGrams = 595.0;
  static const double cropNisabKg = 653.0;
  static const double hijriRate = 0.025;
  static const double gregorianRate = 0.025775;

  double nisabValue(ZakatSettingsModel settings) {
    if (settings.nisabStandard == ZakatNisabStandard.gold) {
      return goldNisabGrams * _nonNegative(settings.goldPricePerGram24k);
    }
    return silverNisabGrams * _nonNegative(settings.silverPricePerGram999);
  }

  double rateForCalendar(ZakatCalendarType calendarType) {
    return calendarType == ZakatCalendarType.hijri ? hijriRate : gregorianRate;
  }

  double totalPureGold24kGrams(
    List<ZakatMetalItemModel> items,
    ZakatSettingsModel settings,
  ) {
    return items
        .where(
          (item) =>
              item.metal == ZakatMetalType.gold &&
              _isMetalZakatable(item, settings),
        )
        .fold<double>(0.0, (sum, item) => sum + item.pureGrams);
  }

  double totalPureSilver999Grams(
    List<ZakatMetalItemModel> items,
    ZakatSettingsModel settings,
  ) {
    return items
        .where(
          (item) =>
              item.metal == ZakatMetalType.silver &&
              _isMetalZakatable(item, settings),
        )
        .fold<double>(0.0, (sum, item) => sum + item.pureGrams);
  }

  bool _isMetalZakatable(
    ZakatMetalItemModel item,
    ZakatSettingsModel settings,
  ) {
    if (!item.isPersonalJewelry) return true;
    return settings.jewelryRuling == ZakatJewelryRuling.includedHanafi;
  }

  double _nonNegative(double value) => value < 0 ? 0.0 : value;

  double _progress(double base, double nisab) {
    if (nisab <= 0) return base > 0 ? 1.0 : 0.0;
    return (base / nisab).clamp(0.0, 1.0);
  }

  ZakatResultModel calculate({
    required ZakatCategory category,
    required ZakatSettingsModel settings,
    required ZakatInputsModel inputs,
  }) {
    return switch (category) {
      ZakatCategory.combined => _calculateCombined(settings, inputs),
      ZakatCategory.cash => _calculateCash(settings, inputs),
      ZakatCategory.goldSilver => _calculateGoldSilver(settings, inputs),
      ZakatCategory.business => _calculateBusiness(settings, inputs),
      ZakatCategory.stocks => _calculateStocks(settings, inputs),
      ZakatCategory.realEstate => _calculateRealEstate(settings, inputs),
      ZakatCategory.crops => _calculateCrops(inputs),
      ZakatCategory.livestock => _calculateLivestock(inputs),
      ZakatCategory.rikaz => _calculateRikaz(inputs),
      ZakatCategory.fitr => _calculateFitr(inputs),
    };
  }

  ZakatResultModel _calculateCombined(
    ZakatSettingsModel settings,
    ZakatInputsModel inputs,
  ) {
    final nisab = nisabValue(settings);
    final rate = rateForCalendar(settings.calendarType);
    final baseCash =
        _nonNegative(inputs.cashOnHand) +
        _nonNegative(inputs.bankBalances) +
        _nonNegative(inputs.eWallets);
    final isCdProfitOnly =
        settings.cdRuling == ZakatCdRuling.profitOnlyTenPercent;
    final cdPool = isCdProfitOnly
        ? 0.0
        : _nonNegative(inputs.cdPrincipalAndProfit);
    final cdProfitZakat = isCdProfitOnly
        ? _nonNegative(inputs.cdProfitOnly) * 0.10
        : 0.0;

    final pureGold = totalPureGold24kGrams(inputs.metalItems, settings);
    final pureSilver = totalPureSilver999Grams(inputs.metalItems, settings);
    final goldValue = pureGold * _nonNegative(settings.goldPricePerGram24k);
    final silverValue =
        pureSilver * _nonNegative(settings.silverPricePerGram999);

    final businessAssets =
        _nonNegative(inputs.businessCash) +
        _nonNegative(inputs.businessInventory) +
        _nonNegative(inputs.businessReceivables);
    final receivables = inputs.receivablesCollectible
        ? _nonNegative(inputs.receivables)
        : 0.0;
    final payables =
        _nonNegative(inputs.payables) + _nonNegative(inputs.businessPayables);

    final rawPool =
        baseCash +
        cdPool +
        goldValue +
        silverValue +
        businessAssets +
        receivables -
        payables;
    final pool = rawPool < 0 ? 0.0 : rawPool;
    final reached = pool >= nisab && pool > 0;
    final poolZakat = reached ? pool * rate : 0.0;
    final totalDue = poolZakat + cdProfitZakat;

    final lines = <ZakatBreakdownLine>[
      if (baseCash > 0)
        ZakatBreakdownLine(key: ZakatBreakdownLineKey.cash, amount: baseCash),
      if (cdPool > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.cdsPrincipal,
          amount: cdPool,
        ),
      if (goldValue > 0)
        ZakatBreakdownLine(key: ZakatBreakdownLineKey.gold, amount: goldValue),
      if (silverValue > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.silver,
          amount: silverValue,
        ),
      if (businessAssets > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.businessAssets,
          amount: businessAssets,
        ),
      if (receivables > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.receivables,
          amount: receivables,
        ),
      if (payables > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.payables,
          amount: payables,
          isDeduction: true,
        ),
      ZakatBreakdownLine(
        key: ZakatBreakdownLineKey.zakatablePool,
        amount: pool,
        isHighlight: true,
      ),
      ZakatBreakdownLine(
        key: ZakatBreakdownLineKey.rateApplied,
        amount: rate * 100,
        isPercentage: true,
      ),
      if (cdProfitZakat > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.cdsProfit,
          amount: cdProfitZakat,
        ),
    ];

    return ZakatResultModel(
      category: ZakatCategory.combined,
      zakatableBase: pool,
      nisabThreshold: nisab,
      nisabProgress: _progress(pool, nisab),
      isNisabReached: reached || cdProfitZakat > 0,
      zakatDue: totalDue,
      ratePercent: rate * 100,
      unitType: ZakatResultUnit.money,
      breakdownLines: lines,
    );
  }

  ZakatResultModel _calculateCash(
    ZakatSettingsModel settings,
    ZakatInputsModel inputs,
  ) {
    final nisab = nisabValue(settings);
    final rate = rateForCalendar(settings.calendarType);
    final baseCash =
        _nonNegative(inputs.cashOnHand) +
        _nonNegative(inputs.bankBalances) +
        _nonNegative(inputs.eWallets);
    final isCdProfitOnly =
        settings.cdRuling == ZakatCdRuling.profitOnlyTenPercent;
    final cdPool = isCdProfitOnly
        ? 0.0
        : _nonNegative(inputs.cdPrincipalAndProfit);
    final cdProfitZakat = isCdProfitOnly
        ? _nonNegative(inputs.cdProfitOnly) * 0.10
        : 0.0;
    final receivables = inputs.receivablesCollectible
        ? _nonNegative(inputs.receivables)
        : 0.0;
    final payables = _nonNegative(inputs.payables);

    final rawPool = baseCash + cdPool + receivables - payables;
    final pool = rawPool < 0 ? 0.0 : rawPool;
    final reached = pool >= nisab && pool > 0;
    final poolZakat = reached ? pool * rate : 0.0;
    final totalDue = poolZakat + cdProfitZakat;

    final lines = <ZakatBreakdownLine>[
      if (baseCash > 0)
        ZakatBreakdownLine(key: ZakatBreakdownLineKey.cash, amount: baseCash),
      if (cdPool > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.cdsPrincipal,
          amount: cdPool,
        ),
      if (receivables > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.receivables,
          amount: receivables,
        ),
      if (payables > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.payables,
          amount: payables,
          isDeduction: true,
        ),
      ZakatBreakdownLine(
        key: ZakatBreakdownLineKey.zakatablePool,
        amount: pool,
        isHighlight: true,
      ),
      ZakatBreakdownLine(
        key: ZakatBreakdownLineKey.rateApplied,
        amount: rate * 100,
        isPercentage: true,
      ),
      if (cdProfitZakat > 0)
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.cdsProfit,
          amount: cdProfitZakat,
        ),
    ];

    return ZakatResultModel(
      category: ZakatCategory.cash,
      zakatableBase: pool,
      nisabThreshold: nisab,
      nisabProgress: _progress(pool, nisab),
      isNisabReached: reached || cdProfitZakat > 0,
      zakatDue: totalDue,
      ratePercent: rate * 100,
      unitType: ZakatResultUnit.money,
      breakdownLines: lines,
    );
  }

  ZakatResultModel _calculateGoldSilver(
    ZakatSettingsModel settings,
    ZakatInputsModel inputs,
  ) {
    final nisab = nisabValue(settings);
    final rate = rateForCalendar(settings.calendarType);
    final pureGold = totalPureGold24kGrams(inputs.metalItems, settings);
    final pureSilver = totalPureSilver999Grams(inputs.metalItems, settings);
    final goldValue = pureGold * _nonNegative(settings.goldPricePerGram24k);
    final silverValue =
        pureSilver * _nonNegative(settings.silverPricePerGram999);
    final receivables = inputs.receivablesCollectible
        ? _nonNegative(inputs.receivables)
        : 0.0;
    final payables = _nonNegative(inputs.payables);

    final rawPool = goldValue + silverValue + receivables - payables;
    final pool = rawPool < 0 ? 0.0 : rawPool;
    final reached = pool >= nisab && pool > 0;
    final due = reached ? pool * rate : 0.0;

    return ZakatResultModel(
      category: ZakatCategory.goldSilver,
      zakatableBase: pool,
      nisabThreshold: nisab,
      nisabProgress: _progress(pool, nisab),
      isNisabReached: reached,
      zakatDue: due,
      ratePercent: rate * 100,
      unitType: ZakatResultUnit.money,
      breakdownLines: [
        if (goldValue > 0)
          ZakatBreakdownLine(
            key: ZakatBreakdownLineKey.gold,
            amount: goldValue,
          ),
        if (silverValue > 0)
          ZakatBreakdownLine(
            key: ZakatBreakdownLineKey.silver,
            amount: silverValue,
          ),
        if (receivables > 0)
          ZakatBreakdownLine(
            key: ZakatBreakdownLineKey.receivables,
            amount: receivables,
          ),
        if (payables > 0)
          ZakatBreakdownLine(
            key: ZakatBreakdownLineKey.payables,
            amount: payables,
            isDeduction: true,
          ),
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.zakatablePool,
          amount: pool,
          isHighlight: true,
        ),
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.rateApplied,
          amount: rate * 100,
          isPercentage: true,
        ),
      ],
    );
  }

  ZakatResultModel _calculateBusiness(
    ZakatSettingsModel settings,
    ZakatInputsModel inputs,
  ) {
    final nisab = nisabValue(settings);
    final rate = rateForCalendar(settings.calendarType);
    final assets =
        _nonNegative(inputs.businessCash) +
        _nonNegative(inputs.businessInventory) +
        _nonNegative(inputs.businessReceivables);
    final payables = _nonNegative(inputs.businessPayables);
    final rawPool = assets - payables;
    final pool = rawPool < 0 ? 0.0 : rawPool;
    final reached = pool >= nisab && pool > 0;
    final due = reached ? pool * rate : 0.0;

    return ZakatResultModel(
      category: ZakatCategory.business,
      zakatableBase: pool,
      nisabThreshold: nisab,
      nisabProgress: _progress(pool, nisab),
      isNisabReached: reached,
      zakatDue: due,
      ratePercent: rate * 100,
      unitType: ZakatResultUnit.money,
      breakdownLines: [
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.businessAssets,
          amount: assets,
        ),
        if (payables > 0)
          ZakatBreakdownLine(
            key: ZakatBreakdownLineKey.payables,
            amount: payables,
            isDeduction: true,
          ),
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.zakatablePool,
          amount: pool,
          isHighlight: true,
        ),
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.rateApplied,
          amount: rate * 100,
          isPercentage: true,
        ),
      ],
    );
  }

  ZakatResultModel _calculateStocks(
    ZakatSettingsModel settings,
    ZakatInputsModel inputs,
  ) {
    final nisab = nisabValue(settings);
    final calendarRate = rateForCalendar(settings.calendarType);

    if (inputs.stockMode == ZakatStockMode.trader) {
      final marketValue = _nonNegative(inputs.stockMarketValue);
      final reached = marketValue >= nisab && marketValue > 0;
      final due = reached ? marketValue * calendarRate : 0.0;
      return ZakatResultModel(
        category: ZakatCategory.stocks,
        zakatableBase: marketValue,
        nisabThreshold: nisab,
        nisabProgress: _progress(marketValue, nisab),
        isNisabReached: reached,
        zakatDue: due,
        ratePercent: calendarRate * 100,
        unitType: ZakatResultUnit.money,
        breakdownLines: [
          ZakatBreakdownLine(
            key: ZakatBreakdownLineKey.stocksMarket,
            amount: marketValue,
            isHighlight: true,
          ),
          ZakatBreakdownLine(
            key: ZakatBreakdownLineKey.rateApplied,
            amount: calendarRate * 100,
            isPercentage: true,
          ),
        ],
      );
    }

    switch (inputs.stockInvestorMethod) {
      case ZakatStockInvestorMethod.aaoifiExact:
        final base =
            _nonNegative(inputs.stockSharesCount) *
            _nonNegative(inputs.stockAssetsPerShare);
        final reached = base >= nisab && base > 0;
        final due = reached ? base * calendarRate : 0.0;
        return ZakatResultModel(
          category: ZakatCategory.stocks,
          zakatableBase: base,
          nisabThreshold: nisab,
          nisabProgress: _progress(base, nisab),
          isNisabReached: reached,
          zakatDue: due,
          ratePercent: calendarRate * 100,
          unitType: ZakatResultUnit.money,
          breakdownLines: [
            ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.stocksAaoifi,
              amount: base,
              isHighlight: true,
            ),
            ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.rateApplied,
              amount: calendarRate * 100,
              isPercentage: true,
            ),
          ],
        );
      case ZakatStockInvestorMethod.marketValuePrecaution:
        final marketValue = _nonNegative(inputs.stockMarketValue);
        final reached = marketValue >= nisab && marketValue > 0;
        final due = reached ? marketValue * calendarRate : 0.0;
        return ZakatResultModel(
          category: ZakatCategory.stocks,
          zakatableBase: marketValue,
          nisabThreshold: nisab,
          nisabProgress: _progress(marketValue, nisab),
          isNisabReached: reached,
          zakatDue: due,
          ratePercent: calendarRate * 100,
          unitType: ZakatResultUnit.money,
          breakdownLines: [
            ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.stocksMarket,
              amount: marketValue,
              isHighlight: true,
            ),
            ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.rateApplied,
              amount: calendarRate * 100,
              isPercentage: true,
            ),
          ],
        );
      case ZakatStockInvestorMethod.dividendsTenPercent:
        final dividends = _nonNegative(inputs.stockDividends);
        final due = dividends * 0.10;
        return ZakatResultModel(
          category: ZakatCategory.stocks,
          zakatableBase: dividends,
          nisabThreshold: 0,
          nisabProgress: dividends > 0 ? 1.0 : 0.0,
          isNisabReached: dividends > 0,
          zakatDue: due,
          ratePercent: 10.0,
          unitType: ZakatResultUnit.money,
          requiresNisab: false,
          breakdownLines: [
            ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.stocksDividends,
              amount: dividends,
              isHighlight: true,
            ),
            const ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.rateApplied,
              amount: 10.0,
              isPercentage: true,
            ),
          ],
        );
    }
  }

  ZakatResultModel _calculateRealEstate(
    ZakatSettingsModel settings,
    ZakatInputsModel inputs,
  ) {
    final nisab = nisabValue(settings);
    final calendarRate = rateForCalendar(settings.calendarType);

    switch (inputs.realEstateType) {
      case ZakatRealEstateType.personalUse:
        return ZakatResultModel(
          category: ZakatCategory.realEstate,
          zakatableBase: 0,
          nisabThreshold: nisab,
          nisabProgress: 0,
          isNisabReached: false,
          zakatDue: 0,
          ratePercent: 0,
          unitType: ZakatResultUnit.money,
          requiresNisab: false,
        );
      case ZakatRealEstateType.forTrade:
        final value = _nonNegative(inputs.realEstateTradeValue);
        final reached = value >= nisab && value > 0;
        final due = reached ? value * calendarRate : 0.0;
        return ZakatResultModel(
          category: ZakatCategory.realEstate,
          zakatableBase: value,
          nisabThreshold: nisab,
          nisabProgress: _progress(value, nisab),
          isNisabReached: reached,
          zakatDue: due,
          ratePercent: calendarRate * 100,
          unitType: ZakatResultUnit.money,
          breakdownLines: [
            ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.realEstateTrade,
              amount: value,
              isHighlight: true,
            ),
            ZakatBreakdownLine(
              key: ZakatBreakdownLineKey.rateApplied,
              amount: calendarRate * 100,
              isPercentage: true,
            ),
          ],
        );
      case ZakatRealEstateType.forRent:
        final rent = _nonNegative(inputs.realEstateRentAmount);
        return switch (inputs.realEstateRentRuling) {
          ZakatRentRuling.majorityNetHawl => ZakatResultModel(
            category: ZakatCategory.realEstate,
            zakatableBase: rent,
            nisabThreshold: nisab,
            nisabProgress: _progress(rent, nisab),
            isNisabReached: rent >= nisab && rent > 0,
            zakatDue: (rent >= nisab && rent > 0) ? rent * calendarRate : 0.0,
            ratePercent: calendarRate * 100,
            unitType: ZakatResultUnit.money,
            breakdownLines: [
              ZakatBreakdownLine(
                key: ZakatBreakdownLineKey.realEstateRent,
                amount: rent,
                isHighlight: true,
              ),
              ZakatBreakdownLine(
                key: ZakatBreakdownLineKey.rateApplied,
                amount: calendarRate * 100,
                isPercentage: true,
              ),
            ],
          ),
          ZakatRentRuling.immediateNetTenPercent => ZakatResultModel(
            category: ZakatCategory.realEstate,
            zakatableBase: rent,
            nisabThreshold: 0,
            nisabProgress: rent > 0 ? 1.0 : 0.0,
            isNisabReached: rent > 0,
            zakatDue: rent * 0.10,
            ratePercent: 10.0,
            unitType: ZakatResultUnit.money,
            requiresNisab: false,
            breakdownLines: [
              ZakatBreakdownLine(
                key: ZakatBreakdownLineKey.realEstateRent,
                amount: rent,
                isHighlight: true,
              ),
              const ZakatBreakdownLine(
                key: ZakatBreakdownLineKey.rateApplied,
                amount: 10.0,
                isPercentage: true,
              ),
            ],
          ),
          ZakatRentRuling.immediateGrossFivePercent => ZakatResultModel(
            category: ZakatCategory.realEstate,
            zakatableBase: rent,
            nisabThreshold: 0,
            nisabProgress: rent > 0 ? 1.0 : 0.0,
            isNisabReached: rent > 0,
            zakatDue: rent * 0.05,
            ratePercent: 5.0,
            unitType: ZakatResultUnit.money,
            requiresNisab: false,
            breakdownLines: [
              ZakatBreakdownLine(
                key: ZakatBreakdownLineKey.realEstateRent,
                amount: rent,
                isHighlight: true,
              ),
              const ZakatBreakdownLine(
                key: ZakatBreakdownLineKey.rateApplied,
                amount: 5.0,
                isPercentage: true,
              ),
            ],
          ),
        };
    }
  }

  ZakatResultModel _calculateCrops(ZakatInputsModel inputs) {
    final weight = _nonNegative(inputs.cropWeightKg);
    final rate = switch (inputs.cropIrrigationType) {
      ZakatIrrigationType.naturalTenPercent => 0.10,
      ZakatIrrigationType.artificialFivePercent => 0.05,
      ZakatIrrigationType.mixedSevenHalfPercent => 0.075,
    };
    final reached = weight >= cropNisabKg;
    final dueKg = reached ? weight * rate : 0.0;
    final price = _nonNegative(inputs.cropPricePerKg);
    final cashEquivalent = price > 0 ? dueKg * price : null;

    return ZakatResultModel(
      category: ZakatCategory.crops,
      zakatableBase: weight,
      nisabThreshold: cropNisabKg,
      nisabProgress: _progress(weight, cropNisabKg),
      isNisabReached: reached,
      zakatDue: dueKg,
      ratePercent: rate * 100,
      unitType: ZakatResultUnit.kg,
      cropCashEquivalent: cashEquivalent,
      breakdownLines: [
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.harvestWeight,
          amount: weight,
          isHighlight: true,
          isKg: true,
        ),
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.rateApplied,
          amount: rate * 100,
          isPercentage: true,
        ),
      ],
    );
  }

  ZakatResultModel _calculateLivestock(ZakatInputsModel inputs) {
    if (!inputs.livestockIsFreeGrazing || inputs.livestockCount <= 0) {
      return ZakatResultModel(
        category: ZakatCategory.livestock,
        zakatableBase: inputs.livestockCount.toDouble(),
        nisabThreshold: _livestockMinNisab(inputs.livestockType).toDouble(),
        nisabProgress: 0,
        isNisabReached: false,
        zakatDue: 0,
        ratePercent: 0,
        unitType: ZakatResultUnit.livestock,
      );
    }

    final count = inputs.livestockCount;
    final minNisab = _livestockMinNisab(inputs.livestockType);
    final dueItems = switch (inputs.livestockType) {
      ZakatLivestockType.sheep => _calculateSheep(count),
      ZakatLivestockType.cows => _calculateCows(count),
      ZakatLivestockType.camels => _calculateCamels(count),
    };
    final totalUnits = dueItems.fold<int>(0, (sum, e) => sum + e.count);

    return ZakatResultModel(
      category: ZakatCategory.livestock,
      zakatableBase: count.toDouble(),
      nisabThreshold: minNisab.toDouble(),
      nisabProgress: _progress(count.toDouble(), minNisab.toDouble()),
      isNisabReached: dueItems.isNotEmpty,
      zakatDue: totalUnits.toDouble(),
      ratePercent: 0,
      unitType: ZakatResultUnit.livestock,
      livestockDue: dueItems,
    );
  }

  int _livestockMinNisab(ZakatLivestockType type) {
    return switch (type) {
      ZakatLivestockType.sheep => 40,
      ZakatLivestockType.cows => 30,
      ZakatLivestockType.camels => 5,
    };
  }

  List<ZakatLivestockDueItem> _calculateSheep(int count) {
    if (count < 40) return const [];
    if (count <= 120) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.sheep, count: 1),
      ];
    }
    if (count <= 200) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.sheep, count: 2),
      ];
    }
    if (count <= 399) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.sheep, count: 3),
      ];
    }
    return [
      ZakatLivestockDueItem(
        unit: ZakatLivestockUnit.sheep,
        count: count ~/ 100,
      ),
    ];
  }

  List<ZakatLivestockDueItem> _calculateCows(int count) {
    if (count < 30) return const [];
    if (count <= 39) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.tabi, count: 1),
      ];
    }
    if (count <= 59) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.musinnah, count: 1),
      ];
    }
    if (count <= 69) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.tabi, count: 2),
      ];
    }

    int bestTabi = 0;
    int bestMusinnah = 0;
    int minRemainder = count;
    int bestTotal = count;

    for (int musinnah = 0; musinnah <= count ~/ 40; musinnah++) {
      final remaining = count - (musinnah * 40);
      final tabi = remaining ~/ 30;
      final remainder = remaining - (tabi * 30);
      final total = musinnah + tabi;
      if (remainder < minRemainder ||
          (remainder == minRemainder && total < bestTotal)) {
        minRemainder = remainder;
        bestTabi = tabi;
        bestMusinnah = musinnah;
        bestTotal = total;
      }
    }

    return [
      if (bestTabi > 0)
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.tabi, count: bestTabi),
      if (bestMusinnah > 0)
        ZakatLivestockDueItem(
          unit: ZakatLivestockUnit.musinnah,
          count: bestMusinnah,
        ),
    ];
  }

  List<ZakatLivestockDueItem> _calculateCamels(int count) {
    if (count < 5) return const [];
    if (count <= 9) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.sheep, count: 1),
      ];
    }
    if (count <= 14) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.sheep, count: 2),
      ];
    }
    if (count <= 19) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.sheep, count: 3),
      ];
    }
    if (count <= 24) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.sheep, count: 4),
      ];
    }
    if (count <= 35) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.bintMakhad, count: 1),
      ];
    }
    if (count <= 45) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.bintLabun, count: 1),
      ];
    }
    if (count <= 60) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.hiqqah, count: 1),
      ];
    }
    if (count <= 75) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.jadhaah, count: 1),
      ];
    }
    if (count <= 90) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.bintLabun, count: 2),
      ];
    }
    if (count <= 120) {
      return const [
        ZakatLivestockDueItem(unit: ZakatLivestockUnit.hiqqah, count: 2),
      ];
    }

    int bestBintLabun = 0;
    int bestHiqqah = 0;
    int minRemainder = count;
    int bestTotal = count;

    for (int hiqqah = 0; hiqqah <= count ~/ 50; hiqqah++) {
      final remaining = count - (hiqqah * 50);
      final bintLabun = remaining ~/ 40;
      final remainder = remaining - (bintLabun * 40);
      final total = hiqqah + bintLabun;
      if (remainder < minRemainder ||
          (remainder == minRemainder && total < bestTotal)) {
        minRemainder = remainder;
        bestBintLabun = bintLabun;
        bestHiqqah = hiqqah;
        bestTotal = total;
      }
    }

    return [
      if (bestBintLabun > 0)
        ZakatLivestockDueItem(
          unit: ZakatLivestockUnit.bintLabun,
          count: bestBintLabun,
        ),
      if (bestHiqqah > 0)
        ZakatLivestockDueItem(
          unit: ZakatLivestockUnit.hiqqah,
          count: bestHiqqah,
        ),
    ];
  }

  ZakatResultModel _calculateRikaz(ZakatInputsModel inputs) {
    final value = _nonNegative(inputs.rikazValue);
    final due = value * 0.20;
    return ZakatResultModel(
      category: ZakatCategory.rikaz,
      zakatableBase: value,
      nisabThreshold: 0,
      nisabProgress: value > 0 ? 1.0 : 0.0,
      isNisabReached: value > 0,
      zakatDue: due,
      ratePercent: 20.0,
      unitType: ZakatResultUnit.money,
      requiresNisab: false,
      breakdownLines: [
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.rikazValue,
          amount: value,
          isHighlight: true,
        ),
        const ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.rateApplied,
          amount: 20.0,
          isPercentage: true,
        ),
      ],
    );
  }

  ZakatResultModel _calculateFitr(ZakatInputsModel inputs) {
    final members = inputs.fitrFamilyMembers < 0 ? 0 : inputs.fitrFamilyMembers;
    final perPerson = _nonNegative(inputs.fitrValuePerPerson);
    final total = members * perPerson;
    final unitType = inputs.fitrUnit == ZakatFitrUnit.cash
        ? ZakatResultUnit.money
        : ZakatResultUnit.kg;

    return ZakatResultModel(
      category: ZakatCategory.fitr,
      zakatableBase: total,
      nisabThreshold: 0,
      nisabProgress: total > 0 ? 1.0 : 0.0,
      isNisabReached: total > 0,
      zakatDue: total,
      ratePercent: 0,
      unitType: unitType,
      requiresNisab: false,
      breakdownLines: [
        ZakatBreakdownLine(
          key: ZakatBreakdownLineKey.fitrMembers,
          amount: total,
          isHighlight: true,
          isKg: unitType == ZakatResultUnit.kg,
        ),
      ],
    );
  }
}
