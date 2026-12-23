import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_form_section_card.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatStocksForm extends StatelessWidget {
  const ZakatStocksForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      ZakatBloc,
      ZakatState,
      ({ZakatInputsModel inputs, String currency})
    >(
      selector: (state) => (
        inputs: state.inputs,
        currency: state.settings.currencyCode,
      ),
      builder: (context, data) {
        final inputs = data.inputs;
        final bloc = context.read<ZakatBloc>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: double.infinity,
              child: SegmentedButton<ZakatStockMode>(
                segments: [
                  ButtonSegment<ZakatStockMode>(
                    value: ZakatStockMode.trader,
                    label: Text(context.strings.zakatStocksTraderMode),
                  ),
                  ButtonSegment<ZakatStockMode>(
                    value: ZakatStockMode.investor,
                    label: Text(context.strings.zakatStocksInvestorMode),
                  ),
                ],
                selected: {inputs.stockMode},
                onSelectionChanged: (sel) {
                  HapticFeedback.lightImpact();
                  bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(stockMode: sel.first),
                    ),
                  );
                },
              ),
            ),
            12.ver,
            if (inputs.stockMode == ZakatStockMode.trader)
              ZakatFormSectionCard(
                children: [
                  ZakatNumericField(
                    label: context.strings.zakatStocksMarketValueLabel,
                    value: inputs.stockMarketValue,
                    suffixText: data.currency,
                    tooltipText: context.strings.zakatStocksMarketValueTip,
                    onChanged: (v) => bloc.add(
                      ZakatInputsUpdatedEvent(
                        inputs.copyWith(stockMarketValue: v),
                      ),
                    ),
                  ),
                ],
              )
            else ...[
              ZakatFormSectionCard(
                title: context.strings.zakatStocksInvestorMethodTitle,
                icon: Icons.pie_chart_outline_rounded,
                children: [
                  RadioGroup<ZakatStockInvestorMethod>(
                    groupValue: inputs.stockInvestorMethod,
                    onChanged: (val) {
                      if (val != null) {
                        HapticFeedback.lightImpact();
                        bloc.add(
                          ZakatInputsUpdatedEvent(
                            inputs.copyWith(stockInvestorMethod: val),
                          ),
                        );
                      }
                    },
                    child: Column(
                      children: [
                        RadioListTile<ZakatStockInvestorMethod>(
                          contentPadding: EdgeInsetsDirectional.zero,
                          value: ZakatStockInvestorMethod.aaoifiExact,
                          title: Text(
                            context.strings.zakatStocksAaoifiOption,
                            style: context.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            context.strings.zakatStocksAaoifiSub,
                            style: context.textTheme.bodySmall,
                          ),
                        ),
                        RadioListTile<ZakatStockInvestorMethod>(
                          contentPadding: EdgeInsetsDirectional.zero,
                          value: ZakatStockInvestorMethod.marketValuePrecaution,
                          title: Text(
                            context.strings.zakatStocksPrecautionOption,
                            style: context.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            context.strings.zakatStocksPrecautionSub,
                            style: context.textTheme.bodySmall,
                          ),
                        ),
                        RadioListTile<ZakatStockInvestorMethod>(
                          contentPadding: EdgeInsetsDirectional.zero,
                          value: ZakatStockInvestorMethod.dividendsTenPercent,
                          title: Text(
                            context.strings.zakatStocksDividendsOption,
                            style: context.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.colors.onSurface,
                            ),
                          ),
                          subtitle: Text(
                            context.strings.zakatStocksDividendsSub,
                            style: context.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              12.ver,
              ZakatFormSectionCard(
                children: [
                  if (inputs.stockInvestorMethod ==
                      ZakatStockInvestorMethod.aaoifiExact) ...[
                    ZakatNumericField(
                      label: context.strings.zakatStocksSharesCountLabel,
                      value: inputs.stockSharesCount,
                      tooltipText: context.strings.zakatStocksSharesCountTip,
                      allowDecimal: false,
                      onChanged: (v) => bloc.add(
                        ZakatInputsUpdatedEvent(
                          inputs.copyWith(stockSharesCount: v),
                        ),
                      ),
                    ),
                    14.ver,
                    ZakatNumericField(
                      label: context.strings.zakatStocksAssetsPerShareLabel,
                      value: inputs.stockAssetsPerShare,
                      suffixText: data.currency,
                      tooltipText: context.strings.zakatStocksAssetsPerShareTip,
                      onChanged: (v) => bloc.add(
                        ZakatInputsUpdatedEvent(
                          inputs.copyWith(stockAssetsPerShare: v),
                        ),
                      ),
                    ),
                  ] else if (inputs.stockInvestorMethod ==
                      ZakatStockInvestorMethod.marketValuePrecaution)
                    ZakatNumericField(
                      label: context.strings.zakatStocksMarketValueLabel,
                      value: inputs.stockMarketValue,
                      suffixText: data.currency,
                      tooltipText: context.strings.zakatStocksMarketValueTip,
                      onChanged: (v) => bloc.add(
                        ZakatInputsUpdatedEvent(
                          inputs.copyWith(stockMarketValue: v),
                        ),
                      ),
                    )
                  else
                    ZakatNumericField(
                      label: context.strings.zakatStocksDividendsLabel,
                      value: inputs.stockDividends,
                      suffixText: data.currency,
                      tooltipText: context.strings.zakatStocksDividendsTip,
                      onChanged: (v) => bloc.add(
                        ZakatInputsUpdatedEvent(
                          inputs.copyWith(stockDividends: v),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}
