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

class ZakatBusinessForm extends StatefulWidget {
  const ZakatBusinessForm({super.key, this.showBanner = true});

  final bool showBanner;

  @override
  State<ZakatBusinessForm> createState() => _ZakatBusinessFormState();
}

class _ZakatBusinessFormState extends State<ZakatBusinessForm> {
  bool _bannerDismissed = false;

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
            if (widget.showBanner && !_bannerDismissed) ...[
              ZakatInfoBanner(
                message: context.strings.zakatBusinessFixedAssetsBanner,
                onDismiss: () => setState(() => _bannerDismissed = true),
              ),
              12.ver,
            ],
            ZakatFormSectionCard(
              title: context.strings.zakatBusinessAssetsTitle,
              icon: Icons.storefront_rounded,
              children: [
                ZakatNumericField(
                  label: context.strings.zakatBusinessCashLabel,
                  value: inputs.businessCash,
                  suffixText: data.currency,
                  tooltipText: context.strings.zakatBusinessCashTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(businessCash: v)),
                  ),
                ),
                14.ver,
                ZakatNumericField(
                  label: context.strings.zakatBusinessInventoryLabel,
                  value: inputs.businessInventory,
                  suffixText: data.currency,
                  tooltipText: context.strings.zakatBusinessInventoryTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(businessInventory: v),
                    ),
                  ),
                ),
                14.ver,
                ZakatNumericField(
                  label: context.strings.zakatBusinessReceivablesLabel,
                  value: inputs.businessReceivables,
                  suffixText: data.currency,
                  tooltipText: context.strings.zakatBusinessReceivablesTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(businessReceivables: v),
                    ),
                  ),
                ),
              ],
            ),
            12.ver,
            ZakatFormSectionCard(
              title: context.strings.zakatBusinessLiabilitiesTitle,
              icon: Icons.money_off_csred_rounded,
              children: [
                ZakatNumericField(
                  label: context.strings.zakatBusinessPayablesLabel,
                  value: inputs.businessPayables,
                  suffixText: data.currency,
                  helperText: context.strings.zakatPayablesHelper,
                  tooltipText: context.strings.zakatBusinessPayablesTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(businessPayables: v),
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
