import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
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

class ZakatRealEstateForm extends StatelessWidget {
  const ZakatRealEstateForm({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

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
            ZakatFormSectionCard(
              children: [
                RadioGroup<ZakatRealEstateType>(
                  groupValue: inputs.realEstateType,
                  onChanged: (val) {
                    if (val != null) {
                      HapticFeedback.lightImpact();
                      bloc.add(
                        ZakatInputsUpdatedEvent(
                          inputs.copyWith(realEstateType: val),
                        ),
                      );
                    }
                  },
                  child: Column(
                    children: [
                      RadioListTile<ZakatRealEstateType>(
                        contentPadding: EdgeInsetsDirectional.zero,
                        value: ZakatRealEstateType.personalUse,
                        title: Text(
                          context.strings.zakatRealEstatePersonalTitle,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          context.strings.zakatRealEstatePersonalSub,
                          style: context.textTheme.bodySmall,
                        ),
                      ),
                      RadioListTile<ZakatRealEstateType>(
                        contentPadding: EdgeInsetsDirectional.zero,
                        value: ZakatRealEstateType.forTrade,
                        title: Text(
                          context.strings.zakatRealEstateTradeTitle,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          context.strings.zakatRealEstateTradeSub,
                          style: context.textTheme.bodySmall,
                        ),
                      ),
                      RadioListTile<ZakatRealEstateType>(
                        contentPadding: EdgeInsetsDirectional.zero,
                        value: ZakatRealEstateType.forRent,
                        title: Text(
                          context.strings.zakatRealEstateRentTitle,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          context.strings.zakatRealEstateRentSub,
                          style: context.textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            12.ver,
            if (inputs.realEstateType == ZakatRealEstateType.personalUse)
              Card(
                margin: EdgeInsetsDirectional.zero,
                child: Padding(
                  padding: EdgeInsetsDirectional.all(20.r),
                  child: Column(
                    children: [
                      Icon(
                        Icons.home_outlined,
                        size: 36.r,
                        color: isDark
                            ? AppColors.darkTextMuted
                            : AppColors.lightTextMuted,
                      ),
                      10.ver,
                      Text(
                        context.strings.zakatRealEstatePersonalEmpty,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else if (inputs.realEstateType == ZakatRealEstateType.forTrade)
              ZakatFormSectionCard(
                children: [
                  ZakatNumericField(
                    label: context.strings.zakatRealEstateTradeValueLabel,
                    value: inputs.realEstateTradeValue,
                    suffixText: data.currency,
                    tooltipText: context.strings.zakatRealEstateTradeValueTip,
                    onChanged: (v) => bloc.add(
                      ZakatInputsUpdatedEvent(
                        inputs.copyWith(realEstateTradeValue: v),
                      ),
                    ),
                  ),
                ],
              )
            else ...[
              ZakatFormSectionCard(
                title: context.strings.zakatRealEstateRentRulingTitle,
                icon: Icons.apartment_rounded,
                children: [
                  RadioGroup<ZakatRentRuling>(
                    groupValue: inputs.realEstateRentRuling,
                    onChanged: (val) {
                      if (val != null) {
                        HapticFeedback.lightImpact();
                        bloc.add(
                          ZakatInputsUpdatedEvent(
                            inputs.copyWith(realEstateRentRuling: val),
                          ),
                        );
                      }
                    },
                    child: Column(
                      children: [
                        RadioListTile<ZakatRentRuling>(
                          contentPadding: EdgeInsetsDirectional.zero,
                          value: ZakatRentRuling.majorityNetHawl,
                          title: Text(
                            context.strings.zakatRealEstateRentMajority,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        RadioListTile<ZakatRentRuling>(
                          contentPadding: EdgeInsetsDirectional.zero,
                          value: ZakatRentRuling.immediateNetTenPercent,
                          title: Text(
                            context.strings.zakatRealEstateRentImmediateNet,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        RadioListTile<ZakatRentRuling>(
                          contentPadding: EdgeInsetsDirectional.zero,
                          value: ZakatRentRuling.immediateGrossFivePercent,
                          title: Text(
                            context.strings.zakatRealEstateRentImmediateGross,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  10.ver,
                  ZakatNumericField(
                    label:
                        inputs.realEstateRentRuling ==
                            ZakatRentRuling.immediateGrossFivePercent
                        ? context.strings.zakatRealEstateGrossRentLabel
                        : context.strings.zakatRealEstateNetRentLabel,
                    value: inputs.realEstateRentAmount,
                    suffixText: data.currency,
                    tooltipText: context.strings.zakatRealEstateRentTip,
                    onChanged: (v) => bloc.add(
                      ZakatInputsUpdatedEvent(
                        inputs.copyWith(realEstateRentAmount: v),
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
