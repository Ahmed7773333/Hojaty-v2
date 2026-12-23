import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_result_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_breakdown_sheet.dart';
import 'package:material_ui/material_ui.dart';

class ZakatSummaryDock extends StatelessWidget {
  const ZakatSummaryDock({super.key});

  void _openBreakdown(BuildContext context) {
    HapticFeedback.lightImpact();
    final bloc = context.read<ZakatBloc>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const ZakatBreakdownSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocSelector<
      ZakatBloc,
      ZakatState,
      ({ZakatResultModel result, String currency})
    >(
      selector: (state) => (
        result: state.result,
        currency: state.settings.currencyCode,
      ),
      builder: (context, data) {
        final result = data.result;
        final percentText = ZakatFormatters.formatNumber(
          result.nisabProgress * 100,
          maxDecimals: 0,
        );
        final dueText = ZakatFormatters.formatResultValue(
          context,
          result,
          data.currency,
        );

        return Container(
          decoration: BoxDecoration(
            color: context.colors.surface,
            border: Border(
              top: BorderSide(
                color: context.colors.outline.withValues(alpha: 0.7),
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: isDark ? 0.35 : 0.08),
                blurRadius: 12,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 12.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (result.requiresNisab) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          result.isNisabReached
                              ? context.strings.zakatNisabReached
                              : context.strings.zakatBelowNisabSubtitle(
                                  percentText,
                                ),
                          style: context.textTheme.labelSmall?.copyWith(
                            color: result.isNisabReached
                                ? (isDark
                                      ? AppColors.accentGoldLight
                                      : context.colors.primary)
                                : (isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          context.strings.zakatOfNisab(
                            ZakatFormatters.formatNumber(result.zakatableBase),
                            ZakatFormatters.formatNumber(result.nisabThreshold),
                          ),
                          style: context.textTheme.labelSmall?.copyWith(
                            color: isDark
                                ? AppColors.darkTextMuted
                                : AppColors.lightTextMuted,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    6.ver,
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8.r),
                      child: LinearProgressIndicator(
                        value: result.nisabProgress,
                        minHeight: 6.h,
                        backgroundColor: context.colors.outline.withValues(
                          alpha: 0.35,
                        ),
                        valueColor: AlwaysStoppedAnimation<Color>(
                          result.isNisabReached
                              ? (isDark
                                    ? AppColors.accentGold
                                    : context.colors.primary)
                              : AppColors.accentGold,
                        ),
                      ),
                    ),
                    10.ver,
                  ],
                  Row(
                    children: [
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 200),
                          child: Column(
                            key: ValueKey('${result.isNisabReached}_$dueText'),
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                result.isNisabReached
                                    ? context.strings.zakatDueLabel
                                    : context.strings.zakatBelowNisabTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.labelSmall?.copyWith(
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              2.ver,
                              Text(
                                dueText,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.titleLarge?.copyWith(
                                  color: result.isNisabReached
                                      ? (isDark
                                            ? AppColors.accentGoldLight
                                            : context.colors.primary)
                                      : context.colors.onSurface,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 19.sp,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      12.hor,
                      ElevatedButton(
                        onPressed: () => _openBreakdown(context),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 18.w,
                            vertical: 12.h,
                          ),
                        ),
                        child: Text(
                          context.strings.zakatViewBreakdown,
                          style: context.textTheme.labelLarge?.copyWith(
                            color: context.colors.onPrimary,
                            fontWeight: FontWeight.w700,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
