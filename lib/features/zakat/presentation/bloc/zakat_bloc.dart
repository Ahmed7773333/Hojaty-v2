import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_history_record_model.dart';
import 'package:hojaty/features/zakat/domain/repositories/zakat_repository.dart';
import 'package:hojaty/features/zakat/domain/services/zakat_calculator.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';

class ZakatBloc extends Bloc<ZakatEvent, ZakatState> {
  ZakatBloc({required this.repository, required this.calculator})
    : super(const ZakatState()) {
    on<ZakatInitializedEvent>(_onInitialized);
    on<ZakatCategoryChangedEvent>(_onCategoryChanged);
    on<ZakatSettingsUpdatedEvent>(_onSettingsUpdated);
    on<ZakatGoldPriceRequestedEvent>(_onGoldPriceRequested);
    on<ZakatFxRateRequestedEvent>(_onFxRateRequested);
    on<ZakatFxRateClearedEvent>(_onFxRateCleared);
    on<ZakatInputsUpdatedEvent>(_onInputsUpdated);
    on<ZakatMetalItemAddedEvent>(_onMetalItemAdded);
    on<ZakatMetalItemRemovedEvent>(_onMetalItemRemoved);
    on<ZakatRecordSavedEvent>(_onRecordSaved);
    on<ZakatRecordDeletedEvent>(_onRecordDeleted);
    on<ZakatCategoryResetEvent>(_onCategoryReset);
  }

  final ZakatRepository repository;
  final ZakatCalculator calculator;
  CancelToken? _goldCancelToken;
  CancelToken? _fxCancelToken;

  @override
  Future<void> close() {
    _goldCancelToken?.cancel('bloc closed');
    _fxCancelToken?.cancel('bloc closed');
    return super.close();
  }

  Future<void> _onInitialized(
    ZakatInitializedEvent event,
    Emitter<ZakatState> emit,
  ) async {
    emit(state.copyWith(status: ZakatStatus.loading, clearError: true));
    final settingsResult = await repository.getSettings();
    final historyResult = await repository.getHistory();

    final settings = settingsResult.fold((_) => state.settings, (s) => s);
    final history = historyResult.fold((_) => state.history, (h) => h);
    final result = calculator.calculate(
      category: state.selectedCategory,
      settings: settings,
      inputs: state.inputs,
    );

    emit(
      state.copyWith(
        status: ZakatStatus.success,
        settings: settings,
        history: history,
        result: result,
        clearError: true,
      ),
    );
    add(ZakatGoldPriceRequestedEvent(currencyCode: settings.currencyCode));
  }

  void _onCategoryChanged(
    ZakatCategoryChangedEvent event,
    Emitter<ZakatState> emit,
  ) {
    final result = calculator.calculate(
      category: event.category,
      settings: state.settings,
      inputs: state.inputs,
    );
    emit(
      state.copyWith(
        selectedCategory: event.category,
        result: result,
        clearError: true,
      ),
    );
  }

  Future<void> _onSettingsUpdated(
    ZakatSettingsUpdatedEvent event,
    Emitter<ZakatState> emit,
  ) async {
    final rate = event.convertInputsRate;
    final updatedInputs = (rate != null && rate > 0)
        ? state.inputs.convertCurrency(rate)
        : state.inputs;
    final result = calculator.calculate(
      category: state.selectedCategory,
      settings: event.settings,
      inputs: updatedInputs,
    );
    emit(
      state.copyWith(
        settings: event.settings,
        inputs: updatedInputs,
        result: result,
        clearError: true,
      ),
    );
    final saveRes = await repository.saveSettings(event.settings);
    saveRes.fold(
      (failure) => emit(
        state.copyWith(
          status: ZakatStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) {},
    );
  }

  Future<void> _onGoldPriceRequested(
    ZakatGoldPriceRequestedEvent event,
    Emitter<ZakatState> emit,
  ) async {
    _goldCancelToken?.cancel('superseded');
    final cancelToken = CancelToken();
    _goldCancelToken = cancelToken;

    emit(
      state.copyWith(
        goldPriceStatus: ZakatMarketStatus.loading,
        clearGoldPriceError: true,
      ),
    );

    final res = await repository.getGoldPrice24k(
      currencyCode: event.currencyCode,
      forceRefresh: event.forceRefresh,
      cancelToken: cancelToken,
    );
    if (cancelToken.isCancelled) return;

    await res.fold(
      (failure) async {
        emit(
          state.copyWith(
            goldPriceStatus: ZakatMarketStatus.failure,
            goldPriceError: failure.message,
          ),
        );
      },
      (quote) async {
        if (quote.currencyCode == state.settings.currencyCode.toUpperCase()) {
          final updatedSettings = state.settings.copyWith(
            goldPricePerGram24k: quote.pricePerGram24k,
          );
          final result = calculator.calculate(
            category: state.selectedCategory,
            settings: updatedSettings,
            inputs: state.inputs,
          );
          emit(
            state.copyWith(
              settings: updatedSettings,
              result: result,
              goldPriceStatus: ZakatMarketStatus.success,
              goldPriceQuote: quote,
              clearGoldPriceError: true,
            ),
          );
          await repository.saveSettings(updatedSettings);
        } else {
          emit(
            state.copyWith(
              goldPriceStatus: ZakatMarketStatus.success,
              goldPriceQuote: quote,
              clearGoldPriceError: true,
            ),
          );
        }
      },
    );
  }

  Future<void> _onFxRateRequested(
    ZakatFxRateRequestedEvent event,
    Emitter<ZakatState> emit,
  ) async {
    _fxCancelToken?.cancel('superseded');
    final cancelToken = CancelToken();
    _fxCancelToken = cancelToken;

    emit(
      state.copyWith(
        fxRateStatus: ZakatMarketStatus.loading,
        clearFxRateError: true,
      ),
    );

    final res = await repository.getExchangeRate(
      fromCurrency: event.fromCurrency,
      toCurrency: event.toCurrency,
      cancelToken: cancelToken,
    );
    if (cancelToken.isCancelled) return;

    res.fold(
      (failure) => emit(
        state.copyWith(
          fxRateStatus: ZakatMarketStatus.failure,
          fxRateError: failure.message,
          clearFxRate: true,
        ),
      ),
      (fxRate) => emit(
        state.copyWith(
          fxRateStatus: ZakatMarketStatus.success,
          fxRate: fxRate,
          clearFxRateError: true,
        ),
      ),
    );
  }

  void _onFxRateCleared(
    ZakatFxRateClearedEvent event,
    Emitter<ZakatState> emit,
  ) {
    _fxCancelToken?.cancel('cleared');
    emit(
      state.copyWith(
        fxRateStatus: ZakatMarketStatus.initial,
        clearFxRate: true,
        clearFxRateError: true,
      ),
    );
  }

  void _onInputsUpdated(
    ZakatInputsUpdatedEvent event,
    Emitter<ZakatState> emit,
  ) {
    final result = calculator.calculate(
      category: state.selectedCategory,
      settings: state.settings,
      inputs: event.inputs,
    );
    emit(
      state.copyWith(inputs: event.inputs, result: result, clearError: true),
    );
  }

  void _onMetalItemAdded(
    ZakatMetalItemAddedEvent event,
    Emitter<ZakatState> emit,
  ) {
    final updatedItems = [...state.inputs.metalItems, event.item];
    final updatedInputs = state.inputs.copyWith(metalItems: updatedItems);
    final result = calculator.calculate(
      category: state.selectedCategory,
      settings: state.settings,
      inputs: updatedInputs,
    );
    emit(
      state.copyWith(inputs: updatedInputs, result: result, clearError: true),
    );
  }

  void _onMetalItemRemoved(
    ZakatMetalItemRemovedEvent event,
    Emitter<ZakatState> emit,
  ) {
    final updatedItems = state.inputs.metalItems
        .where((item) => item.id != event.id)
        .toList();
    final updatedInputs = state.inputs.copyWith(metalItems: updatedItems);
    final result = calculator.calculate(
      category: state.selectedCategory,
      settings: state.settings,
      inputs: updatedInputs,
    );
    emit(
      state.copyWith(inputs: updatedInputs, result: result, clearError: true),
    );
  }

  Future<void> _onRecordSaved(
    ZakatRecordSavedEvent event,
    Emitter<ZakatState> emit,
  ) async {
    final now = DateTime.now();
    final record = ZakatHistoryRecordModel(
      id: now.microsecondsSinceEpoch.toString(),
      createdAt: now,
      category: state.selectedCategory,
      zakatDue: state.result.zakatDue,
      unitType: state.result.unitType,
      currencyCode: state.settings.currencyCode,
      calendarType: state.settings.calendarType,
      nisabStandard: state.settings.nisabStandard,
      zakatableBase: state.result.zakatableBase,
      livestockDue: state.result.livestockDue,
    );
    final updatedHistory = [record, ...state.history];
    final saveRes = await repository.saveHistory(updatedHistory);
    saveRes.fold(
      (failure) => emit(
        state.copyWith(
          status: ZakatStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(
          status: ZakatStatus.success,
          history: updatedHistory,
          saveSuccessTick: state.saveSuccessTick + 1,
          clearError: true,
        ),
      ),
    );
  }

  Future<void> _onRecordDeleted(
    ZakatRecordDeletedEvent event,
    Emitter<ZakatState> emit,
  ) async {
    final updatedHistory = state.history
        .where((record) => record.id != event.id)
        .toList();
    final saveRes = await repository.saveHistory(updatedHistory);
    saveRes.fold(
      (failure) => emit(
        state.copyWith(
          status: ZakatStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) => emit(
        state.copyWith(
          status: ZakatStatus.success,
          history: updatedHistory,
          clearError: true,
        ),
      ),
    );
  }

  void _onCategoryReset(
    ZakatCategoryResetEvent event,
    Emitter<ZakatState> emit,
  ) {
    final updatedInputs = state.inputs.resetCategory(state.selectedCategory);
    final result = calculator.calculate(
      category: state.selectedCategory,
      settings: state.settings,
      inputs: updatedInputs,
    );
    emit(
      state.copyWith(inputs: updatedInputs, result: result, clearError: true),
    );
  }
}
