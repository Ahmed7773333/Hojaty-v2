import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/utils/snackbar_helper.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_business_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_cash_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_category_selector.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_combined_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_crops_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_fitr_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_gold_silver_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_history_sheet.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_livestock_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_nisab_banner.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_real_estate_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_rikaz_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_settings_sheet.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_stocks_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_summary_dock.dart';
import 'package:material_ui/material_ui.dart';

class ZakatView extends StatelessWidget {
  const ZakatView({super.key});

  void _openSettings(BuildContext context) {
    final bloc = context.read<ZakatBloc>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const ZakatSettingsSheet(),
      ),
    );
  }

  void _openHistory(BuildContext context) {
    final bloc = context.read<ZakatBloc>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const ZakatHistorySheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ZakatBloc, ZakatState>(
      listenWhen: (prev, curr) =>
          prev.saveSuccessTick != curr.saveSuccessTick ||
          (prev.errorMessage != curr.errorMessage && curr.errorMessage != null),
      listener: (context, state) {
        if (state.errorMessage != null) {
          SnackbarHelper.showError(context, message: state.errorMessage!);
          return;
        }
        if (state.saveSuccessTick > 0) {
          SnackbarHelper.showSuccess(
            context,
            message: context.strings.zakatBreakdownSavedSuccess,
          );
        }
      },
      child: Scaffold(
        backgroundColor: context.theme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(
            context.strings.zakatScreenTitle,
            style: context.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              fontSize: 18.sp,
            ),
          ),
          actions: [
            IconButton(
              tooltip: context.strings.zakatHistoryTooltip,
              onPressed: () => _openHistory(context),
              icon: const Icon(Icons.history_rounded),
            ),
            IconButton(
              tooltip: context.strings.zakatSettingsTooltip,
              onPressed: () => _openSettings(context),
              icon: const Icon(Icons.tune_rounded),
            ),
          ],
        ),
        body: LiquidGlassBackdrop(
          child: Column(
            children: [
              const ZakatNisabBanner(),
              const ZakatCategorySelector(),
              Expanded(
                child: SingleChildScrollView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsetsDirectional.fromSTEB(
                    16.w,
                    12.h,
                    16.w,
                    24.h,
                  ),
                  child: BlocSelector<ZakatBloc, ZakatState, ZakatCategory>(
                    selector: (state) => state.selectedCategory,
                    builder: (context, category) {
                      return AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        switchInCurve: Curves.easeOut,
                        switchOutCurve: Curves.easeIn,
                        child: switch (category) {
                          ZakatCategory.combined => const ZakatCombinedForm(
                            key: ValueKey('combined'),
                          ),
                          ZakatCategory.cash => const ZakatCashForm(
                            key: ValueKey('cash'),
                          ),
                          ZakatCategory.goldSilver => const ZakatGoldSilverForm(
                            key: ValueKey('goldSilver'),
                          ),
                          ZakatCategory.business => const ZakatBusinessForm(
                            key: ValueKey('business'),
                          ),
                          ZakatCategory.stocks => const ZakatStocksForm(
                            key: ValueKey('stocks'),
                          ),
                          ZakatCategory.realEstate => const ZakatRealEstateForm(
                            key: ValueKey('realEstate'),
                          ),
                          ZakatCategory.crops => const ZakatCropsForm(
                            key: ValueKey('crops'),
                          ),
                          ZakatCategory.livestock => const ZakatLivestockForm(
                            key: ValueKey('livestock'),
                          ),
                          ZakatCategory.rikaz => const ZakatRikazForm(
                            key: ValueKey('rikaz'),
                          ),
                          ZakatCategory.fitr => const ZakatFitrForm(
                            key: ValueKey('fitr'),
                          ),
                        },
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: const ZakatSummaryDock(),
      ),
    );
  }
}
