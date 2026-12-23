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
import 'package:hojaty/features/zakat/presentation/widgets/zakat_stepper_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatFitrForm extends StatelessWidget {
  const ZakatFitrForm({super.key});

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
        final isCash = inputs.fitrUnit == ZakatFitrUnit.cash;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ZakatFormSectionCard(
              children: [
                ZakatStepperField(
                  label: context.strings.zakatFitrFamilyMembersLabel,
                  value: inputs.fitrFamilyMembers,
                  min: 1,
                  tooltipText: context.strings.zakatFitrFamilyMembersTip,
                  onChanged: (count) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(fitrFamilyMembers: count),
                    ),
                  ),
                ),
              ],
            ),
            12.ver,
            ZakatFormSectionCard(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<ZakatFitrUnit>(
                    segments: [
                      ButtonSegment<ZakatFitrUnit>(
                        value: ZakatFitrUnit.cash,
                        label: Text(context.strings.zakatFitrUnitCash),
                      ),
                      ButtonSegment<ZakatFitrUnit>(
                        value: ZakatFitrUnit.foodKg,
                        label: Text(context.strings.zakatFitrUnitFood),
                      ),
                    ],
                    selected: {inputs.fitrUnit},
                    onSelectionChanged: (sel) {
                      HapticFeedback.lightImpact();
                      final nextUnit = sel.first;
                      bloc.add(
                        ZakatInputsUpdatedEvent(
                          inputs.copyWith(
                            fitrUnit: nextUnit,
                            fitrValuePerPerson: nextUnit == ZakatFitrUnit.cash
                                ? 35.0
                                : 2.5,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                14.ver,
                ZakatNumericField(
                  label: isCash
                      ? context.strings.zakatFitrValuePerPersonCashLabel
                      : context.strings.zakatFitrValuePerPersonFoodLabel,
                  value: inputs.fitrValuePerPerson,
                  suffixText: isCash
                      ? data.currency
                      : context.strings.zakatUnitKg,
                  tooltipText: context.strings.zakatFitrValueTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(fitrValuePerPerson: v),
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
