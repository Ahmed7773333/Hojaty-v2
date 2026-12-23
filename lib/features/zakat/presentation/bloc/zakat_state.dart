import 'package:equatable/equatable.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_fx_rate_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_gold_quote_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_history_record_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_result_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';

enum ZakatStatus { initial, loading, success, failure }

class ZakatState extends Equatable {
  const ZakatState({
    this.status = ZakatStatus.initial,
    this.settings = const ZakatSettingsModel(),
    this.selectedCategory = ZakatCategory.combined,
    this.inputs = const ZakatInputsModel(),
    this.result = const ZakatResultModel(
      category: ZakatCategory.combined,
      zakatableBase: 0,
      nisabThreshold: 340000,
      nisabProgress: 0,
      isNisabReached: false,
      zakatDue: 0,
      ratePercent: 2.5,
      unitType: ZakatResultUnit.money,
    ),
    this.history = const [],
    this.errorMessage,
    this.saveSuccessTick = 0,
    this.goldPriceStatus = ZakatMarketStatus.initial,
    this.goldPriceQuote,
    this.goldPriceError,
    this.fxRateStatus = ZakatMarketStatus.initial,
    this.fxRate,
    this.fxRateError,
  });

  final ZakatStatus status;
  final ZakatSettingsModel settings;
  final ZakatCategory selectedCategory;
  final ZakatInputsModel inputs;
  final ZakatResultModel result;
  final List<ZakatHistoryRecordModel> history;
  final String? errorMessage;
  final int saveSuccessTick;
  final ZakatMarketStatus goldPriceStatus;
  final ZakatGoldQuoteModel? goldPriceQuote;
  final String? goldPriceError;
  final ZakatMarketStatus fxRateStatus;
  final ZakatFxRateModel? fxRate;
  final String? fxRateError;

  ZakatState copyWith({
    ZakatStatus? status,
    ZakatSettingsModel? settings,
    ZakatCategory? selectedCategory,
    ZakatInputsModel? inputs,
    ZakatResultModel? result,
    List<ZakatHistoryRecordModel>? history,
    String? errorMessage,
    bool clearError = false,
    int? saveSuccessTick,
    ZakatMarketStatus? goldPriceStatus,
    ZakatGoldQuoteModel? goldPriceQuote,
    String? goldPriceError,
    bool clearGoldPriceError = false,
    ZakatMarketStatus? fxRateStatus,
    ZakatFxRateModel? fxRate,
    bool clearFxRate = false,
    String? fxRateError,
    bool clearFxRateError = false,
  }) {
    return ZakatState(
      status: status ?? this.status,
      settings: settings ?? this.settings,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      inputs: inputs ?? this.inputs,
      result: result ?? this.result,
      history: history ?? this.history,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      saveSuccessTick: saveSuccessTick ?? this.saveSuccessTick,
      goldPriceStatus: goldPriceStatus ?? this.goldPriceStatus,
      goldPriceQuote: goldPriceQuote ?? this.goldPriceQuote,
      goldPriceError: clearGoldPriceError
          ? null
          : (goldPriceError ?? this.goldPriceError),
      fxRateStatus: fxRateStatus ?? this.fxRateStatus,
      fxRate: clearFxRate ? null : (fxRate ?? this.fxRate),
      fxRateError: clearFxRateError ? null : (fxRateError ?? this.fxRateError),
    );
  }

  @override
  List<Object?> get props => [
    status,
    settings,
    selectedCategory,
    inputs,
    result,
    history,
    errorMessage,
    saveSuccessTick,
    goldPriceStatus,
    goldPriceQuote,
    goldPriceError,
    fxRateStatus,
    fxRate,
    fxRateError,
  ];
}
