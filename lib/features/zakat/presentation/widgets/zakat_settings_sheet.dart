import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_currency_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_currency_conversion_card.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_currency_picker_sheet.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_currency_selector_field.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_gold_price_section.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatSettingsSheet extends StatefulWidget {
  const ZakatSettingsSheet({super.key});

  @override
  State<ZakatSettingsSheet> createState() => _ZakatSettingsSheetState();
}

class _ZakatSettingsSheetState extends State<ZakatSettingsSheet> {
  late ZakatSettingsModel _draft;
  late String _initialCurrencyCode;
  late bool _hasMonetaryInputs;
  bool _manualGoldOverride = false;
  bool _convertExistingAmounts = true;

  @override
  void initState() {
    super.initState();
    final bloc = context.read<ZakatBloc>();
    final state = bloc.state;
    _draft = state.settings;
    _initialCurrencyCode = state.settings.currencyCode.trim().toUpperCase();
    _hasMonetaryInputs = state.inputs.hasMonetaryInputs;

    final existingQuote = state.goldPriceQuote;
    final hasMatchingQuote =
        existingQuote != null &&
        existingQuote.currencyCode.toUpperCase() == _initialCurrencyCode;
    if (!hasMatchingQuote &&
        state.goldPriceStatus != ZakatMarketStatus.loading) {
      bloc.add(
        ZakatGoldPriceRequestedEvent(currencyCode: _initialCurrencyCode),
      );
    }
  }

  Future<void> _pickCurrency() async {
    HapticFeedback.lightImpact();
    final selected = await showModalBottomSheet<ZakatCurrencyModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => ZakatCurrencyPickerSheet(
        selectedCurrencyCode: _draft.currencyCode,
      ),
    );
    if (!mounted || selected == null) return;

    final nextCode = selected.code.trim().toUpperCase();
    final bloc = context.read<ZakatBloc>();
    setState(() {
      _draft = _draft.copyWith(currencyCode: nextCode);
      _manualGoldOverride = false;
    });

    bloc.add(ZakatGoldPriceRequestedEvent(currencyCode: nextCode));
    if (nextCode != _initialCurrencyCode && _hasMonetaryInputs) {
      bloc.add(
        ZakatFxRateRequestedEvent(
          fromCurrency: _initialCurrencyCode,
          toCurrency: nextCode,
        ),
      );
    } else {
      bloc.add(const ZakatFxRateClearedEvent());
    }
  }

  void _refreshGoldPrice() {
    HapticFeedback.lightImpact();
    setState(() => _manualGoldOverride = false);
    context.read<ZakatBloc>().add(
      ZakatGoldPriceRequestedEvent(
        currencyCode: _draft.currencyCode,
        forceRefresh: true,
      ),
    );
  }

  void _apply() {
    final bloc = context.read<ZakatBloc>();
    final state = bloc.state;
    final nextCode = _draft.currencyCode.trim().toUpperCase();
    final fxRate = state.fxRate;
    final shouldConvert =
        nextCode != _initialCurrencyCode &&
        _hasMonetaryInputs &&
        _convertExistingAmounts &&
        fxRate != null &&
        fxRate.fromCurrency == _initialCurrencyCode &&
        fxRate.toCurrency == nextCode;

    bloc.add(
      ZakatSettingsUpdatedEvent(
        _draft,
        convertInputsRate: shouldConvert ? fxRate.rate : null,
      ),
    );
    bloc.add(const ZakatFxRateClearedEvent());
    HapticFeedback.lightImpact();
    context.pop();
  }

  void _resetDefaults() {
    HapticFeedback.lightImpact();
    final bloc = context.read<ZakatBloc>();
    const defaults = ZakatSettingsModel();
    setState(() {
      _draft = defaults;
      _manualGoldOverride = false;
    });
    bloc.add(
      ZakatGoldPriceRequestedEvent(currencyCode: defaults.currencyCode),
    );
    bloc.add(const ZakatFxRateClearedEvent());
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final currencyChanged =
        _draft.currencyCode.trim().toUpperCase() != _initialCurrencyCode;

    return BlocListener<ZakatBloc, ZakatState>(
      listenWhen: (prev, curr) =>
          prev.goldPriceQuote != curr.goldPriceQuote &&
          curr.goldPriceQuote != null,
      listener: (context, state) {
        final quote = state.goldPriceQuote;
        if (quote == null || _manualGoldOverride) return;
        if (quote.currencyCode.toUpperCase() ==
            _draft.currencyCode.trim().toUpperCase()) {
          setState(() {
            _draft = _draft.copyWith(
              goldPricePerGram24k: quote.pricePerGram24k,
            );
          });
        }
      },
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.88,
        ),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsetsDirectional.only(bottom: viewInsets.bottom),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                10.ver,
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: context.colors.outline,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    20.w,
                    12.h,
                    12.w,
                    8.h,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.strings.zakatSettingsTitle,
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 18.sp,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: _resetDefaults,
                        child: Text(context.strings.zakatSettingsResetDefaults),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      20.w,
                      4.h,
                      20.w,
                      16.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.strings.zakatSettingsCurrencyLabel,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: context.colors.onSurface,
                          ),
                        ),
                        6.ver,
                        ZakatCurrencySelectorField(
                          currencyCode: _draft.currencyCode,
                          onTap: _pickCurrency,
                        ),
                        if (currencyChanged && _hasMonetaryInputs) ...[
                          10.ver,
                          BlocBuilder<ZakatBloc, ZakatState>(
                            buildWhen: (prev, curr) =>
                                prev.fxRateStatus != curr.fxRateStatus ||
                                prev.fxRate != curr.fxRate,
                            builder: (context, state) {
                              return ZakatCurrencyConversionCard(
                                fromCurrency: _initialCurrencyCode,
                                toCurrency: _draft.currencyCode,
                                status: state.fxRateStatus,
                                fxRate: state.fxRate,
                                enabled: _convertExistingAmounts,
                                onChanged: (val) => setState(
                                  () => _convertExistingAmounts = val,
                                ),
                              );
                            },
                          ),
                        ],
                        14.ver,
                        BlocBuilder<ZakatBloc, ZakatState>(
                          buildWhen: (prev, curr) =>
                              prev.goldPriceStatus != curr.goldPriceStatus ||
                              prev.goldPriceQuote != curr.goldPriceQuote ||
                              prev.goldPriceError != curr.goldPriceError,
                          builder: (context, state) {
                            return ZakatGoldPriceSection(
                              currencyCode: _draft.currencyCode,
                              goldPricePerGram24k: _draft.goldPricePerGram24k,
                              status: state.goldPriceStatus,
                              quote: state.goldPriceQuote,
                              isManualOverride: _manualGoldOverride,
                              onManualChanged: (v) => setState(
                                () => _draft = _draft.copyWith(
                                  goldPricePerGram24k: v,
                                ),
                              ),
                              onToggleManual: (manual) => setState(
                                () => _manualGoldOverride = manual,
                              ),
                              onRefresh: _refreshGoldPrice,
                            );
                          },
                        ),
                        12.ver,
                        ZakatNumericField(
                          label: context.strings.zakatSettingsSilverPriceLabel,
                          value: _draft.silverPricePerGram999,
                          suffixText: _draft.currencyCode,
                          helperText: context.strings.zakatSilverManualHelper,
                          onChanged: (v) => setState(
                            () => _draft = _draft.copyWith(
                              silverPricePerGram999: v,
                            ),
                          ),
                        ),
                        18.ver,
                        Text(
                          context.strings.zakatSettingsNisabStandardTitle,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        8.ver,
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<ZakatNisabStandard>(
                            segments: [
                              ButtonSegment<ZakatNisabStandard>(
                                value: ZakatNisabStandard.gold,
                                label: Text(
                                  context.strings.zakatSettingsNisabGoldOption,
                                ),
                              ),
                              ButtonSegment<ZakatNisabStandard>(
                                value: ZakatNisabStandard.silver,
                                label: Text(
                                  context
                                      .strings
                                      .zakatSettingsNisabSilverOption,
                                ),
                              ),
                            ],
                            selected: {_draft.nisabStandard},
                            onSelectionChanged: (sel) {
                              HapticFeedback.lightImpact();
                              setState(
                                () => _draft = _draft.copyWith(
                                  nisabStandard: sel.first,
                                ),
                              );
                            },
                          ),
                        ),
                        18.ver,
                        Text(
                          context.strings.zakatSettingsCalendarTitle,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        8.ver,
                        SizedBox(
                          width: double.infinity,
                          child: SegmentedButton<ZakatCalendarType>(
                            segments: [
                              ButtonSegment<ZakatCalendarType>(
                                value: ZakatCalendarType.hijri,
                                label: Text(
                                  context
                                      .strings
                                      .zakatSettingsCalendarHijriOption,
                                ),
                              ),
                              ButtonSegment<ZakatCalendarType>(
                                value: ZakatCalendarType.gregorian,
                                label: Text(
                                  context
                                      .strings
                                      .zakatSettingsCalendarGregorianOption,
                                ),
                              ),
                            ],
                            selected: {_draft.calendarType},
                            onSelectionChanged: (sel) {
                              HapticFeedback.lightImpact();
                              setState(
                                () => _draft = _draft.copyWith(
                                  calendarType: sel.first,
                                ),
                              );
                            },
                          ),
                        ),
                        16.ver,
                        const Divider(),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsetsDirectional.zero,
                          title: Text(
                            context.strings.zakatSettingsJewelryTitle,
                            style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: context.colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            _draft.jewelryRuling ==
                                    ZakatJewelryRuling.exemptMajority
                                ? context.strings.zakatSettingsJewelryExempt
                                : context.strings.zakatSettingsJewelryIncluded,
                            style: context.textTheme.bodySmall,
                          ),
                          value:
                              _draft.jewelryRuling ==
                              ZakatJewelryRuling.includedHanafi,
                          onChanged: (included) {
                            setState(
                              () => _draft = _draft.copyWith(
                                jewelryRuling: included
                                    ? ZakatJewelryRuling.includedHanafi
                                    : ZakatJewelryRuling.exemptMajority,
                              ),
                            );
                          },
                        ),
                        const Divider(),
                        8.ver,
                        Text(
                          context.strings.zakatSettingsCdTitle,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        RadioGroup<ZakatCdRuling>(
                          groupValue: _draft.cdRuling,
                          onChanged: (val) {
                            if (val != null) {
                              setState(
                                () => _draft = _draft.copyWith(cdRuling: val),
                              );
                            }
                          },
                          child: Column(
                            children: [
                              RadioListTile<ZakatCdRuling>(
                                contentPadding: EdgeInsetsDirectional.zero,
                                value: ZakatCdRuling.principalPlusProfit,
                                title: Text(
                                  context
                                      .strings
                                      .zakatSettingsCdPrincipalPlusProfit,
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: context.colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  context
                                      .strings
                                      .zakatSettingsCdPrincipalPlusProfitSub,
                                  style: context.textTheme.bodySmall,
                                ),
                              ),
                              RadioListTile<ZakatCdRuling>(
                                contentPadding: EdgeInsetsDirectional.zero,
                                value: ZakatCdRuling.profitOnlyTenPercent,
                                title: Text(
                                  context.strings.zakatSettingsCdProfitOnly,
                                  style: context.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: context.colors.onSurface,
                                  ),
                                ),
                                subtitle: Text(
                                  context.strings.zakatSettingsCdProfitOnlySub,
                                  style: context.textTheme.bodySmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    20.w,
                    8.h,
                    20.w,
                    16.h,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48.h,
                    child: ElevatedButton(
                      onPressed: _apply,
                      child: Text(context.strings.zakatSettingsSave),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
