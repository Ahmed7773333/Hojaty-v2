import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_result_model.dart';
import 'package:hojaty/features/zakat/data/models/zakat_settings_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

class ZakatBreakdownSheet extends StatelessWidget {
  const ZakatBreakdownSheet({super.key});

  String _formatLineValue(
    BuildContext context,
    ZakatBreakdownLine line,
    String currency,
  ) {
    if (line.isPercentage) {
      return ZakatFormatters.formatPercent(line.amount);
    }
    final prefix = line.isDeduction ? '- ' : '';
    final unit = line.isKg ? context.strings.zakatUnitKg : currency;
    return '$prefix${ZakatFormatters.formatNumber(line.amount)} $unit';
  }

  Future<void> _share(
    BuildContext context,
    ZakatResultModel result,
    ZakatSettingsModel settings,
  ) async {
    final s = context.strings;
    final categoryName = ZakatFormatters.categoryLabel(
      context,
      result.category,
    );
    final totalText = ZakatFormatters.formatResultValue(
      context,
      result,
      settings.currencyCode,
    );
    final baseText = result.unitType == ZakatResultUnit.money
        ? '${ZakatFormatters.formatNumber(result.zakatableBase)} ${settings.currencyCode}'
        : ZakatFormatters.formatNumber(result.zakatableBase);
    final buffer = StringBuffer()
      ..writeln(s.zakatShareHeader)
      ..writeln(s.zakatShareCategory(categoryName))
      ..writeln(s.zakatShareBase(baseText))
      ..writeln(s.zakatShareTotal(totalText));
    if (result.cropCashEquivalent != null) {
      buffer.writeln(
        s.zakatCropsCashEquivalent(
          ZakatFormatters.formatNumber(result.cropCashEquivalent!),
          settings.currencyCode,
        ),
      );
    }
    await SharePlus.instance.share(
      ShareParams(
        text: buffer.toString().trim(),
        sharePositionOrigin: AppShareHelper.sharePositionOriginFor(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocSelector<
      ZakatBloc,
      ZakatState,
      ({ZakatResultModel result, ZakatSettingsModel settings})
    >(
      selector: (state) => (result: state.result, settings: state.settings),
      builder: (context, data) {
        final result = data.result;
        final settings = data.settings;
        final heroValue = ZakatFormatters.formatResultValue(
          context,
          result,
          settings.currencyCode,
        );
        final standardLabel = settings.nisabStandard == ZakatNisabStandard.gold
            ? context.strings.zakatNisabGoldShort
            : context.strings.zakatNisabSilverShort;
        final calendarLabel = settings.calendarType == ZakatCalendarType.hijri
            ? context.strings.zakatHijriShort
            : context.strings.zakatGregorianShort;

        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                10.ver,
                Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: context.colors.outline,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    20.w,
                    14.h,
                    20.w,
                    8.h,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.strings.zakatBreakdownTitle,
                          style: context.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            fontSize: 18.sp,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: context.strings.zakatClose,
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: SingleChildScrollView(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      20.w,
                      4.h,
                      20.w,
                      16.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Container(
                          padding: EdgeInsetsDirectional.all(18.r),
                          decoration: BoxDecoration(
                            color: context.colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(18.r),
                            border: Border.all(
                              color: context.colors.outline.withValues(
                                alpha: 0.6,
                              ),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                ZakatFormatters.categoryLabel(
                                  context,
                                  result.category,
                                ),
                                style: context.textTheme.labelMedium?.copyWith(
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              6.ver,
                              Text(
                                heroValue,
                                textAlign: TextAlign.center,
                                style: context.textTheme.headlineMedium
                                    ?.copyWith(
                                      color: result.isNisabReached
                                          ? (isDark
                                                ? AppColors.accentGoldLight
                                                : context.colors.primary)
                                          : context.colors.onSurface,
                                      fontWeight: FontWeight.w800,
                                      fontFeatures: const [
                                        FontFeature.tabularFigures(),
                                      ],
                                    ),
                              ),
                              if (result.cropCashEquivalent != null) ...[
                                6.ver,
                                Text(
                                  context.strings.zakatCropsCashEquivalent(
                                    ZakatFormatters.formatNumber(
                                      result.cropCashEquivalent!,
                                    ),
                                    settings.currencyCode,
                                  ),
                                  style: context.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    fontFeatures: const [
                                      FontFeature.tabularFigures(),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        if (result.breakdownLines.isNotEmpty) ...[
                          16.ver,
                          ...result.breakdownLines.map(
                            (line) => Padding(
                              padding: EdgeInsetsDirectional.symmetric(
                                vertical: 6.h,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      ZakatFormatters.breakdownLineLabel(
                                        context,
                                        line.key,
                                      ),
                                      style: line.isHighlight
                                          ? context.textTheme.titleSmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                  color:
                                                      context.colors.onSurface,
                                                )
                                          : context.textTheme.bodyMedium
                                                ?.copyWith(
                                                  color: isDark
                                                      ? AppColors
                                                            .darkTextSecondary
                                                      : AppColors
                                                            .lightTextSecondary,
                                                ),
                                    ),
                                  ),
                                  12.hor,
                                  Text(
                                    _formatLineValue(
                                      context,
                                      line,
                                      settings.currencyCode,
                                    ),
                                    style:
                                        (line.isHighlight
                                                ? context.textTheme.titleSmall
                                                : context.textTheme.bodyMedium)
                                            ?.copyWith(
                                              fontWeight: line.isHighlight
                                                  ? FontWeight.w800
                                                  : FontWeight.w600,
                                              color: line.isDeduction
                                                  ? context.colors.error
                                                  : context.colors.onSurface,
                                              fontFeatures: const [
                                                FontFeature.tabularFigures(),
                                              ],
                                            ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                        14.ver,
                        const Divider(),
                        8.ver,
                        Text(
                          context.strings.zakatBreakdownSettingsHeader,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: context.colors.onSurface,
                          ),
                        ),
                        6.ver,
                        Wrap(
                          spacing: 8.w,
                          runSpacing: 6.h,
                          children: [
                            Chip(label: Text(standardLabel)),
                            Chip(label: Text(calendarLabel)),
                            Chip(
                              label: Text(
                                settings.jewelryRuling ==
                                        ZakatJewelryRuling.exemptMajority
                                    ? context.strings.zakatMetalExemptTag
                                    : context
                                          .strings
                                          .zakatSettingsJewelryIncluded,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    20.w,
                    8.h,
                    20.w,
                    16.h,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _share(context, result, settings),
                          icon: const Icon(Icons.share_rounded, size: 18),
                          label: Text(
                            context.strings.zakatBreakdownShareButton,
                          ),
                          style: OutlinedButton.styleFrom(
                            minimumSize: Size.fromHeight(48.h),
                          ),
                        ),
                      ),
                      12.hor,
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            context.read<ZakatBloc>().add(
                              const ZakatRecordSavedEvent(),
                            );
                            context.pop();
                          },
                          icon: const Icon(
                            Icons.bookmark_add_outlined,
                            size: 18,
                          ),
                          label: Text(
                            context.strings.zakatBreakdownSaveButton,
                            style: TextStyle(fontSize: 14.r),
                          ),
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size.fromHeight(48.h),
                          ),
                        ),
                      ),
                    ],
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
