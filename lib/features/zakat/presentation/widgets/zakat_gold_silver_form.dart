import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_metal_item_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';
import 'package:hojaty/features/zakat/domain/services/zakat_calculator.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_add_metal_sheet.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_debts_drawer.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_metal_item_card.dart';
import 'package:material_ui/material_ui.dart';

class ZakatGoldSilverForm extends StatelessWidget {
  const ZakatGoldSilverForm({super.key, this.includeDebts = true});

  final bool includeDebts;

  void _openAddMetal(BuildContext context) {
    HapticFeedback.lightImpact();
    final bloc = context.read<ZakatBloc>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const ZakatAddMetalSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocSelector<
      ZakatBloc,
      ZakatState,
      ({List<ZakatMetalItemModel> items, ZakatSettingsModel settings})
    >(
      selector: (state) => (items: state.inputs.metalItems, settings: state.settings),
      builder: (context, data) {
        const calc = ZakatCalculator();
        final pureGold = calc.totalPureGold24kGrams(data.items, data.settings);
        final pureSilver = calc.totalPureSilver999Grams(
          data.items,
          data.settings,
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                Chip(
                  avatar: Icon(
                    Icons.workspace_premium_rounded,
                    size: 16.r,
                    color: isDark
                        ? AppColors.accentGoldLight
                        : AppColors.accentGoldDark,
                  ),
                  label: Text(
                    context.strings.zakatPureGoldChip(
                      ZakatFormatters.formatNumber(pureGold),
                    ),
                    style: context.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                if (pureSilver > 0)
                  Chip(
                    label: Text(
                      context.strings.zakatPureSilverChip(
                        ZakatFormatters.formatNumber(pureSilver),
                      ),
                      style: context.textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
              ],
            ),
            12.ver,
            OutlinedButton.icon(
              onPressed: () => _openAddMetal(context),
              icon: const Icon(Icons.add_rounded),
              label: Text(context.strings.zakatAddMetalButton),
              style: OutlinedButton.styleFrom(
                minimumSize: Size.fromHeight(48.h),
              ),
            ),
            12.ver,
            if (data.items.isEmpty)
              Card(
                margin: EdgeInsetsDirectional.zero,
                child: Padding(
                  padding: EdgeInsetsDirectional.all(20.r),
                  child: Column(
                    children: [
                      Icon(
                        Icons.diamond_outlined,
                        size: 36.r,
                        color: isDark
                            ? AppColors.darkTextMuted
                            : AppColors.lightTextMuted,
                      ),
                      8.ver,
                      Text(
                        context.strings.zakatNoMetalsYet,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      4.ver,
                      Text(
                        context.strings.zakatNoMetalsSubtitle,
                        style: context.textTheme.bodySmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            else
              ...data.items.map(
                (item) => Padding(
                  padding: EdgeInsetsDirectional.only(bottom: 8.h),
                  child: ZakatMetalItemCard(
                    key: ValueKey(item.id),
                    item: item,
                    isExemptBySettings:
                        item.isPersonalJewelry &&
                        data.settings.jewelryRuling ==
                            ZakatJewelryRuling.exemptMajority,
                    onDelete: () => context.read<ZakatBloc>().add(
                      ZakatMetalItemRemovedEvent(item.id),
                    ),
                  ),
                ),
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
