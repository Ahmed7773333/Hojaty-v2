import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/domain/services/zakat_calculator.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_form_section_card.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_info_banner.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCropsForm extends StatelessWidget {
  const ZakatCropsForm({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocSelector<
      ZakatBloc,
      ZakatState,
      ({ZakatInputsModel inputs, String currency, double? cashEquivalent})
    >(
      selector: (state) => (
        inputs: state.inputs,
        currency: state.settings.currencyCode,
        cashEquivalent: state.result.cropCashEquivalent,
      ),
      builder: (context, data) {
        final inputs = data.inputs;
        final bloc = context.read<ZakatBloc>();
        final progress = (inputs.cropWeightKg / ZakatCalculator.cropNisabKg)
            .clamp(0.0, 1.0);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ZakatInfoBanner(
              message: context.strings.zakatCropsNoHawlBadge,
              icon: Icons.agriculture_rounded,
            ),
            12.ver,
            ZakatFormSectionCard(
              children: [
                ZakatNumericField(
                  label: context.strings.zakatCropsWeightLabel,
                  value: inputs.cropWeightKg,
                  suffixText: context.strings.zakatUnitKg,
                  tooltipText: context.strings.zakatCropsWeightTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(cropWeightKg: v)),
                  ),
                ),
                10.ver,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      context.strings.zakatCropsNisabProgress(
                        ZakatFormatters.formatNumber(inputs.cropWeightKg),
                      ),
                      style: context.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ],
                ),
                6.ver,
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 6.h,
                    backgroundColor: context.colors.outline.withValues(
                      alpha: 0.35,
                    ),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      inputs.cropWeightKg >= ZakatCalculator.cropNisabKg
                          ? (isDark
                                ? AppColors.accentGold
                                : context.colors.primary)
                          : AppColors.accentGold,
                    ),
                  ),
                ),
              ],
            ),
            12.ver,
            ZakatFormSectionCard(
              title: context.strings.zakatCropsIrrigationTitle,
              icon: Icons.water_drop_outlined,
              children: [
                RadioGroup<ZakatIrrigationType>(
                  groupValue: inputs.cropIrrigationType,
                  onChanged: (val) {
                    if (val != null) {
                      HapticFeedback.lightImpact();
                      bloc.add(
                        ZakatInputsUpdatedEvent(
                          inputs.copyWith(cropIrrigationType: val),
                        ),
                      );
                    }
                  },
                  child: Column(
                    children: [
                      RadioListTile<ZakatIrrigationType>(
                        contentPadding: EdgeInsetsDirectional.zero,
                        value: ZakatIrrigationType.naturalTenPercent,
                        title: Text(
                          context.strings.zakatCropsNaturalTitle,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          context.strings.zakatCropsNaturalSub,
                          style: context.textTheme.bodySmall,
                        ),
                      ),
                      RadioListTile<ZakatIrrigationType>(
                        contentPadding: EdgeInsetsDirectional.zero,
                        value: ZakatIrrigationType.artificialFivePercent,
                        title: Text(
                          context.strings.zakatCropsArtificialTitle,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          context.strings.zakatCropsArtificialSub,
                          style: context.textTheme.bodySmall,
                        ),
                      ),
                      RadioListTile<ZakatIrrigationType>(
                        contentPadding: EdgeInsetsDirectional.zero,
                        value: ZakatIrrigationType.mixedSevenHalfPercent,
                        title: Text(
                          context.strings.zakatCropsMixedTitle,
                          style: context.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        subtitle: Text(
                          context.strings.zakatCropsMixedSub,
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
                ZakatNumericField(
                  label: context.strings.zakatCropsPricePerKgLabel,
                  value: inputs.cropPricePerKg,
                  suffixText: data.currency,
                  tooltipText: context.strings.zakatCropsPricePerKgTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(cropPricePerKg: v)),
                  ),
                ),
                if (data.cashEquivalent != null) ...[
                  10.ver,
                  Text(
                    context.strings.zakatCropsCashEquivalent(
                      ZakatFormatters.formatNumber(data.cashEquivalent!),
                      data.currency,
                    ),
                    style: context.textTheme.titleSmall?.copyWith(
                      color: isDark
                          ? AppColors.accentGoldLight
                          : context.colors.primary,
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ],
            ),
          ],
        );
      },
    );
  }
}
