import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_form_section_card.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_info_banner.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatRikazForm extends StatelessWidget {
  const ZakatRikazForm({super.key});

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
            ZakatInfoBanner(
              message: context.strings.zakatRikazInfoPill,
              icon: Icons.auto_awesome_outlined,
            ),
            12.ver,
            ZakatFormSectionCard(
              children: [
                ZakatNumericField(
                  label: context.strings.zakatRikazValueLabel,
                  value: inputs.rikazValue,
                  suffixText: data.currency,
                  tooltipText: context.strings.zakatRikazValueTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(rikazValue: v)),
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
