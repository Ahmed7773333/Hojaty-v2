import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatDebtsDrawer extends StatelessWidget {
  const ZakatDebtsDrawer({super.key, this.initiallyExpanded = false});

  final bool initiallyExpanded;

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

        return Card(
          margin: EdgeInsetsDirectional.zero,
          clipBehavior: Clip.antiAlias,
          child: Theme(
            data: context.theme.copyWith(dividerColor: AppColors.transparent),
            child: ExpansionTile(
              initiallyExpanded: initiallyExpanded,
              leading: Icon(
                Icons.receipt_long_rounded,
                color: isDark
                    ? AppColors.accentGoldLight
                    : context.colors.primary,
              ),
              title: Text(
                context.strings.zakatDebtsSectionTitle,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp,
                ),
              ),
              subtitle: Text(
                context.strings.zakatDebtsSectionSubtitle,
                style: context.textTheme.bodySmall?.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                  fontSize: 12.sp,
                ),
              ),
              childrenPadding: EdgeInsetsDirectional.fromSTEB(
                16.w,
                0,
                16.w,
                16.h,
              ),
              children: [
                ZakatNumericField(
                  label: context.strings.zakatReceivablesLabel,
                  value: inputs.receivables,
                  suffixText: data.currency,
                  tooltipText: context.strings.zakatReceivablesTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(receivables: v)),
                  ),
                ),
                4.ver,
                SwitchListTile.adaptive(
                  contentPadding: EdgeInsetsDirectional.zero,
                  title: Text(
                    context.strings.zakatReceivablesCollectibleTitle,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: inputs.receivablesCollectible
                      ? null
                      : Text(
                          context.strings.zakatReceivablesDoubtfulSub,
                          style: context.textTheme.bodySmall,
                        ),
                  value: inputs.receivablesCollectible,
                  onChanged: (val) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      inputs.copyWith(receivablesCollectible: val),
                    ),
                  ),
                ),
                10.ver,
                ZakatNumericField(
                  label: context.strings.zakatPayablesLabel,
                  value: inputs.payables,
                  suffixText: data.currency,
                  helperText: context.strings.zakatPayablesHelper,
                  tooltipText: context.strings.zakatPayablesTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(payables: v)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
