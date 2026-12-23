enum ZakatCategory {
  combined,
  cash,
  goldSilver,
  business,
  stocks,
  realEstate,
  crops,
  livestock,
  rikaz,
  fitr,
}

enum ZakatNisabStandard { gold, silver }

enum ZakatCalendarType { hijri, gregorian }

enum ZakatJewelryRuling { exemptMajority, includedHanafi }

enum ZakatCdRuling { principalPlusProfit, profitOnlyTenPercent }

enum ZakatMetalType { gold, silver }

enum ZakatStockMode { trader, investor }

enum ZakatStockInvestorMethod {
  aaoifiExact,
  marketValuePrecaution,
  dividendsTenPercent,
}

enum ZakatRealEstateType { personalUse, forTrade, forRent }

enum ZakatRentRuling {
  majorityNetHawl,
  immediateNetTenPercent,
  immediateGrossFivePercent,
}

enum ZakatIrrigationType {
  naturalTenPercent,
  artificialFivePercent,
  mixedSevenHalfPercent,
}

enum ZakatLivestockType { sheep, cows, camels }

enum ZakatLivestockUnit {
  sheep,
  tabi,
  musinnah,
  bintMakhad,
  bintLabun,
  hiqqah,
  jadhaah,
}

enum ZakatFitrUnit { cash, foodKg }

enum ZakatResultUnit { money, kg, livestock }

enum ZakatBreakdownLineKey {
  cash,
  cdsPrincipal,
  cdsProfit,
  gold,
  silver,
  businessAssets,
  receivables,
  payables,
  zakatablePool,
  rateApplied,
  stocksMarket,
  stocksAaoifi,
  stocksDividends,
  realEstateTrade,
  realEstateRent,
  harvestWeight,
  rikazValue,
  fitrMembers,
}

enum ZakatGoldPriceSource { manual, daleelak, frankfurter }

enum ZakatMarketStatus { initial, loading, success, failure }
