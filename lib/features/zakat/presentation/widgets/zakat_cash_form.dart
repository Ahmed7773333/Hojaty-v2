import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_inputs_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_debts_drawer.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_form_section_card.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCashForm extends StatelessWidget {
  const ZakatCashForm({super.key, this.includeDebts = true});

  final bool includeDebts;

  void _toggleCdRuling(
    BuildContext context,
    ZakatSettingsModel settings,
  ) {
    HapticFeedback.lightImpact();
    final next = settings.cdRuling == ZakatCdRuling.principalPlusProfit
        ? ZakatCdRuling.profitOnlyTenPercent
        : ZakatCdRuling.principalPlusProfit;
    context.read<ZakatBloc>().add(
      ZakatSettingsUpdatedEvent(settings.copyWith(cdRuling: next)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocSelector<
      ZakatBloc,
      ZakatState,
      ({ZakatInputsModel inputs, ZakatSettingsModel settings})
    >(
      selector: (state) => (inputs: state.inputs, settings: state.settings),
      builder: (context, data) {
        final inputs = data.inputs;
        final settings = data.settings;
        final bloc = context.read<ZakatBloc>();
        final isProfitOnly =
            settings.cdRuling == ZakatCdRuling.profitOnlyTenPercent;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ZakatFormSectionCard(
              children: [
                ZakatNumericField(
                  label: context.strings.zakatCashOnHandLabel,
                  value: inputs.cashOnHand,
                  suffixText: settings.currencyCode,
                  tooltipText: context.strings.zakatCashOnHandTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(cashOnHand: v)),
                  ),
                ),
                14.ver,
                ZakatNumericField(
                  label: context.strings.zakatBankBalancesLabel,
                  value: inputs.bankBalances,
                  suffixText: settings.currencyCode,
                  tooltipText: context.strings.zakatBankBalancesTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(bankBalances: v)),
                  ),
                ),
                14.ver,
                ZakatNumericField(
                  label: context.strings.zakatEWalletsLabel,
                  value: inputs.eWallets,
                  suffixText: settings.currencyCode,
                  tooltipText: context.strings.zakatEWalletsTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(inputs.copyWith(eWallets: v)),
                  ),
                ),
              ],
            ),
            12.ver,
            ZakatFormSectionCard(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: ActionChip(
                    avatar: Icon(
                      Icons.swap_horiz_rounded,
                      size: 16.r,
                      color: isDark
                          ? AppColors.accentGoldLight
                          : context.colors.primary,
                    ),
                    label: Text(
                      isProfitOnly
                          ? context.strings.zakatCdBadgeProfitOnly
                          : context.strings.zakatCdBadgePrincipal,
                      style: context.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.accentGoldLight
                            : context.colors.primary,
                      ),
                    ),
                    onPressed: () => _toggleCdRuling(context, settings),
                  ),
                ),
                8.ver,
                ZakatNumericField(
                  label: isProfitOnly
                      ? context.strings.zakatCdProfitOnlyLabel
                      : context.strings.zakatCdPrincipalAndProfitLabel,
                  value: isProfitOnly
                      ? inputs.cdProfitOnly
                      : inputs.cdPrincipalAndProfit,
                  suffixText: settings.currencyCode,
                  tooltipText: context.strings.zakatCdTip,
                  onChanged: (v) => bloc.add(
                    ZakatInputsUpdatedEvent(
                      isProfitOnly
                          ? inputs.copyWith(cdProfitOnly: v)
                          : inputs.copyWith(cdPrincipalAndProfit: v),
                    ),
                  ),
                ),
              ],
            ),
            if (includeDebts) ...[
              12.ver,
              const ZakatDebtsDrawer(),
            ],
          ],
        );
      },
    );
  }
}
