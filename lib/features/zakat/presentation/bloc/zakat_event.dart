import 'package:equatable/equatable.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_metal_item_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';

sealed class ZakatEvent extends Equatable {
  const ZakatEvent();

  @override
  List<Object?> get props => [];
}

final class ZakatInitializedEvent extends ZakatEvent {
  const ZakatInitializedEvent();
}

final class ZakatCategoryChangedEvent extends ZakatEvent {
  const ZakatCategoryChangedEvent(this.category);

  final ZakatCategory category;

  @override
  List<Object?> get props => [category];
}

final class ZakatSettingsUpdatedEvent extends ZakatEvent {
  const ZakatSettingsUpdatedEvent(this.settings, {this.convertInputsRate});

  final ZakatSettingsModel settings;
  final double? convertInputsRate;

  @override
  List<Object?> get props => [settings, convertInputsRate];
}

final class ZakatGoldPriceRequestedEvent extends ZakatEvent {
  const ZakatGoldPriceRequestedEvent({
    required this.currencyCode,
    this.forceRefresh = false,
  });

  final String currencyCode;
  final bool forceRefresh;

  @override
  List<Object?> get props => [currencyCode, forceRefresh];
}

final class ZakatFxRateRequestedEvent extends ZakatEvent {
  const ZakatFxRateRequestedEvent({
    required this.fromCurrency,
    required this.toCurrency,
  });

  final String fromCurrency;
  final String toCurrency;

  @override
  List<Object?> get props => [fromCurrency, toCurrency];
}

final class ZakatFxRateClearedEvent extends ZakatEvent {
  const ZakatFxRateClearedEvent();
}

final class ZakatInputsUpdatedEvent extends ZakatEvent {
  const ZakatInputsUpdatedEvent(this.inputs);

  final ZakatInputsModel inputs;

  @override
  List<Object?> get props => [inputs];
}

final class ZakatMetalItemAddedEvent extends ZakatEvent {
  const ZakatMetalItemAddedEvent(this.item);

  final ZakatMetalItemModel item;

  @override
  List<Object?> get props => [item];
}

final class ZakatMetalItemRemovedEvent extends ZakatEvent {
  const ZakatMetalItemRemovedEvent(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class ZakatRecordSavedEvent extends ZakatEvent {
  const ZakatRecordSavedEvent();
}

final class ZakatRecordDeletedEvent extends ZakatEvent {
  const ZakatRecordDeletedEvent(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

final class ZakatCategoryResetEvent extends ZakatEvent {
  const ZakatCategoryResetEvent();
}
