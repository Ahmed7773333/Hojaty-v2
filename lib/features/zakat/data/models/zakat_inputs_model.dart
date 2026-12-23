import 'package:equatable/equatable.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_metal_item_model.dart';

class ZakatInputsModel extends Equatable {
  const ZakatInputsModel({
    this.cashOnHand = 0.0,
    this.bankBalances = 0.0,
    this.eWallets = 0.0,
    this.cdPrincipalAndProfit = 0.0,
    this.cdProfitOnly = 0.0,
    this.receivables = 0.0,
    this.receivablesCollectible = true,
    this.payables = 0.0,
    this.metalItems = const [],
    this.businessCash = 0.0,
    this.businessInventory = 0.0,
    this.businessReceivables = 0.0,
    this.businessPayables = 0.0,
    this.stockMode = ZakatStockMode.trader,
    this.stockInvestorMethod = ZakatStockInvestorMethod.aaoifiExact,
    this.stockMarketValue = 0.0,
    this.stockSharesCount = 0.0,
    this.stockAssetsPerShare = 0.0,
    this.stockDividends = 0.0,
    this.realEstateType = ZakatRealEstateType.personalUse,
    this.realEstateTradeValue = 0.0,
    this.realEstateRentRuling = ZakatRentRuling.majorityNetHawl,
    this.realEstateRentAmount = 0.0,
    this.cropWeightKg = 0.0,
    this.cropIrrigationType = ZakatIrrigationType.naturalTenPercent,
    this.cropPricePerKg = 0.0,
    this.livestockIsFreeGrazing = true,
    this.livestockType = ZakatLivestockType.sheep,
    this.livestockCount = 0,
    this.rikazValue = 0.0,
    this.fitrFamilyMembers = 1,
    this.fitrUnit = ZakatFitrUnit.cash,
    this.fitrValuePerPerson = 35.0,
  });

  // Cash & Debts
  final double cashOnHand;
  final double bankBalances;
  final double eWallets;
  final double cdPrincipalAndProfit;
  final double cdProfitOnly;
  final double receivables;
  final bool receivablesCollectible;
  final double payables;

  // Gold & Silver
  final List<ZakatMetalItemModel> metalItems;

  // Business
  final double businessCash;
  final double businessInventory;
  final double businessReceivables;
  final double businessPayables;

  // Stocks
  final ZakatStockMode stockMode;
  final ZakatStockInvestorMethod stockInvestorMethod;
  final double stockMarketValue;
  final double stockSharesCount;
  final double stockAssetsPerShare;
  final double stockDividends;

  // Real Estate
  final ZakatRealEstateType realEstateType;
  final double realEstateTradeValue;
  final ZakatRentRuling realEstateRentRuling;
  final double realEstateRentAmount;

  // Crops
  final double cropWeightKg;
  final ZakatIrrigationType cropIrrigationType;
  final double cropPricePerKg;

  // Livestock
  final bool livestockIsFreeGrazing;
  final ZakatLivestockType livestockType;
  final int livestockCount;

  // Rikaz
  final double rikazValue;

  // Fitr
  final int fitrFamilyMembers;
  final ZakatFitrUnit fitrUnit;
  final double fitrValuePerPerson;

  bool get hasMonetaryInputs =>
      cashOnHand > 0 ||
      bankBalances > 0 ||
      eWallets > 0 ||
      cdPrincipalAndProfit > 0 ||
      cdProfitOnly > 0 ||
      receivables > 0 ||
      payables > 0 ||
      businessCash > 0 ||
      businessInventory > 0 ||
      businessReceivables > 0 ||
      businessPayables > 0 ||
      stockMarketValue > 0 ||
      stockAssetsPerShare > 0 ||
      stockDividends > 0 ||
      realEstateTradeValue > 0 ||
      realEstateRentAmount > 0 ||
      cropPricePerKg > 0 ||
      rikazValue > 0;

  double _scaleAmount(double value, double rate) {
    if (value == 0) return 0.0;
    return double.parse((value * rate).toStringAsFixed(2));
  }

  ZakatInputsModel convertCurrency(double rate) {
    if (rate <= 0 || rate == 1.0) return this;
    return copyWith(
      cashOnHand: _scaleAmount(cashOnHand, rate),
      bankBalances: _scaleAmount(bankBalances, rate),
      eWallets: _scaleAmount(eWallets, rate),
      cdPrincipalAndProfit: _scaleAmount(cdPrincipalAndProfit, rate),
      cdProfitOnly: _scaleAmount(cdProfitOnly, rate),
      receivables: _scaleAmount(receivables, rate),
      payables: _scaleAmount(payables, rate),
      businessCash: _scaleAmount(businessCash, rate),
      businessInventory: _scaleAmount(businessInventory, rate),
      businessReceivables: _scaleAmount(businessReceivables, rate),
      businessPayables: _scaleAmount(businessPayables, rate),
      stockMarketValue: _scaleAmount(stockMarketValue, rate),
      stockAssetsPerShare: _scaleAmount(stockAssetsPerShare, rate),
      stockDividends: _scaleAmount(stockDividends, rate),
      realEstateTradeValue: _scaleAmount(realEstateTradeValue, rate),
      realEstateRentAmount: _scaleAmount(realEstateRentAmount, rate),
      cropPricePerKg: _scaleAmount(cropPricePerKg, rate),
      rikazValue: _scaleAmount(rikazValue, rate),
      fitrValuePerPerson: fitrUnit == ZakatFitrUnit.cash
          ? _scaleAmount(fitrValuePerPerson, rate)
          : fitrValuePerPerson,
    );
  }

  ZakatInputsModel copyWith({
    double? cashOnHand,
    double? bankBalances,
    double? eWallets,
    double? cdPrincipalAndProfit,
    double? cdProfitOnly,
    double? receivables,
    bool? receivablesCollectible,
    double? payables,
    List<ZakatMetalItemModel>? metalItems,
    double? businessCash,
    double? businessInventory,
    double? businessReceivables,
    double? businessPayables,
    ZakatStockMode? stockMode,
    ZakatStockInvestorMethod? stockInvestorMethod,
    double? stockMarketValue,
    double? stockSharesCount,
    double? stockAssetsPerShare,
    double? stockDividends,
    ZakatRealEstateType? realEstateType,
    double? realEstateTradeValue,
    ZakatRentRuling? realEstateRentRuling,
    double? realEstateRentAmount,
    double? cropWeightKg,
    ZakatIrrigationType? cropIrrigationType,
    double? cropPricePerKg,
    bool? livestockIsFreeGrazing,
    ZakatLivestockType? livestockType,
    int? livestockCount,
    double? rikazValue,
    int? fitrFamilyMembers,
    ZakatFitrUnit? fitrUnit,
    double? fitrValuePerPerson,
  }) {
    return ZakatInputsModel(
      cashOnHand: cashOnHand ?? this.cashOnHand,
      bankBalances: bankBalances ?? this.bankBalances,
      eWallets: eWallets ?? this.eWallets,
      cdPrincipalAndProfit: cdPrincipalAndProfit ?? this.cdPrincipalAndProfit,
      cdProfitOnly: cdProfitOnly ?? this.cdProfitOnly,
      receivables: receivables ?? this.receivables,
      receivablesCollectible:
          receivablesCollectible ?? this.receivablesCollectible,
      payables: payables ?? this.payables,
      metalItems: metalItems ?? this.metalItems,
      businessCash: businessCash ?? this.businessCash,
      businessInventory: businessInventory ?? this.businessInventory,
      businessReceivables: businessReceivables ?? this.businessReceivables,
      businessPayables: businessPayables ?? this.businessPayables,
      stockMode: stockMode ?? this.stockMode,
      stockInvestorMethod: stockInvestorMethod ?? this.stockInvestorMethod,
      stockMarketValue: stockMarketValue ?? this.stockMarketValue,
      stockSharesCount: stockSharesCount ?? this.stockSharesCount,
      stockAssetsPerShare: stockAssetsPerShare ?? this.stockAssetsPerShare,
      stockDividends: stockDividends ?? this.stockDividends,
      realEstateType: realEstateType ?? this.realEstateType,
      realEstateTradeValue: realEstateTradeValue ?? this.realEstateTradeValue,
      realEstateRentRuling: realEstateRentRuling ?? this.realEstateRentRuling,
      realEstateRentAmount: realEstateRentAmount ?? this.realEstateRentAmount,
      cropWeightKg: cropWeightKg ?? this.cropWeightKg,
      cropIrrigationType: cropIrrigationType ?? this.cropIrrigationType,
      cropPricePerKg: cropPricePerKg ?? this.cropPricePerKg,
      livestockIsFreeGrazing:
          livestockIsFreeGrazing ?? this.livestockIsFreeGrazing,
      livestockType: livestockType ?? this.livestockType,
      livestockCount: livestockCount ?? this.livestockCount,
      rikazValue: rikazValue ?? this.rikazValue,
      fitrFamilyMembers: fitrFamilyMembers ?? this.fitrFamilyMembers,
      fitrUnit: fitrUnit ?? this.fitrUnit,
      fitrValuePerPerson: fitrValuePerPerson ?? this.fitrValuePerPerson,
    );
  }

  ZakatInputsModel resetCategory(ZakatCategory category) {
    return switch (category) {
      ZakatCategory.combined => copyWith(
        cashOnHand: 0,
        bankBalances: 0,
        eWallets: 0,
        cdPrincipalAndProfit: 0,
        cdProfitOnly: 0,
        receivables: 0,
        payables: 0,
        metalItems: const [],
        businessCash: 0,
        businessInventory: 0,
        businessReceivables: 0,
        businessPayables: 0,
      ),
      ZakatCategory.cash => copyWith(
        cashOnHand: 0,
        bankBalances: 0,
        eWallets: 0,
        cdPrincipalAndProfit: 0,
        cdProfitOnly: 0,
        receivables: 0,
        payables: 0,
      ),
      ZakatCategory.goldSilver => copyWith(
        metalItems: const [],
        receivables: 0,
        payables: 0,
      ),
      ZakatCategory.business => copyWith(
        businessCash: 0,
        businessInventory: 0,
        businessReceivables: 0,
        businessPayables: 0,
      ),
      ZakatCategory.stocks => copyWith(
        stockMarketValue: 0,
        stockSharesCount: 0,
        stockAssetsPerShare: 0,
        stockDividends: 0,
      ),
      ZakatCategory.realEstate => copyWith(
        realEstateTradeValue: 0,
        realEstateRentAmount: 0,
      ),
      ZakatCategory.crops => copyWith(cropWeightKg: 0, cropPricePerKg: 0),
      ZakatCategory.livestock => copyWith(livestockCount: 0),
      ZakatCategory.rikaz => copyWith(rikazValue: 0),
      ZakatCategory.fitr => copyWith(
        fitrFamilyMembers: 1,
        fitrValuePerPerson: fitrUnit == ZakatFitrUnit.cash ? 35.0 : 2.5,
      ),
    };
  }

  @override
  List<Object?> get props => [
    cashOnHand,
    bankBalances,
    eWallets,
    cdPrincipalAndProfit,
    cdProfitOnly,
    receivables,
    receivablesCollectible,
    payables,
    metalItems,
    businessCash,
    businessInventory,
    businessReceivables,
    businessPayables,
    stockMode,
    stockInvestorMethod,
    stockMarketValue,
    stockSharesCount,
    stockAssetsPerShare,
    stockDividends,
    realEstateType,
    realEstateTradeValue,
    realEstateRentRuling,
    realEstateRentAmount,
    cropWeightKg,
    cropIrrigationType,
    cropPricePerKg,
    livestockIsFreeGrazing,
    livestockType,
    livestockCount,
    rikazValue,
    fitrFamilyMembers,
    fitrUnit,
    fitrValuePerPerson,
  ];
}
