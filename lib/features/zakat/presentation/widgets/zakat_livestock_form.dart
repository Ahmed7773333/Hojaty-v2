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
import 'package:hojaty/features/zakat/presentation/widgets/zakat_info_banner.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_livestock_table_card.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_stepper_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatLivestockForm extends StatelessWidget {
  const ZakatLivestockForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<ZakatBloc, ZakatState, ZakatInputsModel>(
      selector: (state) => state.inputs,
      builder: (context, inputs) {
        final bloc = context.read<ZakatBloc>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ZakatFormSectionCard(
              children: [
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsetsDirectional.zero,
                  title: Text(
                    context.strings.zakatLivestockFreeGrazingTitle,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: context.colors.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    context.strings.zakatLivestockFreeGrazingSub,
                    style: context.textTheme.bodySmall,
                  ),
                  value: inputs.livestockIsFreeGrazing,
                  onChanged: (val) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(livestockIsFreeGrazing: val),
                    ),
                  ),
                ),
              ],
            ),
            12.ver,
            if (!inputs.livestockIsFreeGrazing) ...[
              ZakatInfoBanner(
                message: context.strings.zakatLivestockNotGrazingNotice,
              ),
              12.ver,
              ElevatedButton.icon(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  bloc.add(
                    const ZakatCategoryChangedEvent(ZakatCategory.business),
                  );
                },
                icon: const Icon(Icons.storefront_rounded),
                label: Text(context.strings.zakatLivestockSwitchToBusiness),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size.fromHeight(48.h),
                ),
              ),
            ] else ...[
              SizedBox(
                width: double.infinity,
                child: SegmentedButton<ZakatLivestockType>(
                  segments: [
                    ButtonSegment<ZakatLivestockType>(
                      value: ZakatLivestockType.sheep,
                      label: Text(context.strings.zakatLivestockSheep),
                    ),
                    ButtonSegment<ZakatLivestockType>(
                      value: ZakatLivestockType.cows,
                      label: Text(context.strings.zakatLivestockCows),
                    ),
                    ButtonSegment<ZakatLivestockType>(
                      value: ZakatLivestockType.camels,
                      label: Text(context.strings.zakatLivestockCamels),
                    ),
                  ],
                  selected: {inputs.livestockType},
                  onSelectionChanged: (sel) {
                    HapticFeedback.lightImpact();
                    bloc.add(
                      ZakatInputsUpdatedEvent(
                        inputs.copyWith(livestockType: sel.first),
                      ),
                    );
                  },
                ),
              ),
              12.ver,
              ZakatFormSectionCard(
                children: [
                  ZakatStepperField(
                    label: context.strings.zakatLivestockHeadcountLabel,
                    value: inputs.livestockCount,
                    onChanged: (count) => bloc.add(
                      ZakatInputsUpdatedEvent(
                        inputs.copyWith(livestockCount: count),
                      ),
                    ),
                  ),
                ],
              ),
              12.ver,
              ZakatLivestockTableCard(type: inputs.livestockType),
            ],
          ],
        );
      },
    );
  }
}
