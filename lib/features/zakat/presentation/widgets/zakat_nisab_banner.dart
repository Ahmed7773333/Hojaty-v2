import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';
import 'package:hojaty/features/zakat/domain/services/zakat_calculator.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_settings_sheet.dart';
import 'package:material_ui/material_ui.dart';

class ZakatNisabBanner extends StatelessWidget {
  const ZakatNisabBanner({super.key});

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

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocSelector<ZakatBloc, ZakatState, ZakatSettingsModel>(
      selector: (state) => state.settings,
      builder: (context, settings) {
        final nisabAmount = const ZakatCalculator().nisabValue(settings);
        final standardLabel = settings.nisabStandard == ZakatNisabStandard.gold
            ? context.strings.zakatNisabGoldShort
            : context.strings.zakatNisabSilverShort;
        final calendarLabel = settings.calendarType == ZakatCalendarType.hijri
            ? context.strings.zakatHijriShort
            : context.strings.zakatGregorianShort;

        return Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 4.h, 16.w, 8.h),
          child: Material(
            color: context.colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(14.r),
            child: InkWell(
              onTap: () => _openSettings(context),
              borderRadius: BorderRadius.circular(14.r),
              child: Container(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: 12.w,
                  vertical: 10.h,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: context.colors.outline.withValues(alpha: 0.6),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.balance_rounded,
                      size: 18.r,
                      color: isDark
                          ? AppColors.accentGoldLight
                          : context.colors.primary,
                    ),
                    8.hor,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.strings.zakatNisabBannerLabel(
                              ZakatFormatters.formatNumber(nisabAmount),
                              settings.currencyCode,
                              standardLabel,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.onSurface,
                              fontWeight: FontWeight.w700,
                              fontSize: 12.sp,
                              fontFeatures: const [
                                FontFeature.tabularFigures(),
                              ],
                            ),
                          ),
                          2.ver,
                          Text(
                            calendarLabel,
                            style: context.textTheme.labelSmall?.copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                              fontSize: 11.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                    8.hor,
                    Text(
                      context.strings.zakatEdit,
                      style: context.textTheme.labelLarge?.copyWith(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? AppColors.accentGoldLight
                            : context.colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
