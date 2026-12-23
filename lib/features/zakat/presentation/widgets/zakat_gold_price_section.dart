import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_gold_quote_model.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatGoldPriceSection extends StatelessWidget {
  const ZakatGoldPriceSection({
    super.key,
    required this.currencyCode,
    required this.goldPricePerGram24k,
    required this.status,
    required this.quote,
    required this.isManualOverride,
    required this.onManualChanged,
    required this.onToggleManual,
    required this.onRefresh,
  });

  final String currencyCode;
  final double goldPricePerGram24k;
  final ZakatMarketStatus status;
  final ZakatGoldQuoteModel? quote;
  final bool isManualOverride;
  final ValueChanged<double> onManualChanged;
  final ValueChanged<bool> onToggleManual;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final normalizedCode = currencyCode.trim().toUpperCase();
    final hasMatchingQuote =
        quote != null && quote!.currencyCode.toUpperCase() == normalizedCode;
    final accentColor = isDark
        ? AppColors.accentGoldLight
        : context.colors.primary;
    final surfaceColor = isDark
        ? AppColors.darkBackground.withValues(alpha: 0.45)
        : AppColors.lightBackground;

    if (status == ZakatMarketStatus.loading && !isManualOverride) {
      return Container(
        width: double.infinity,
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 14.w,
          vertical: 14.h,
        ),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: context.colors.outline),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 18.r,
              height: 18.r,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: accentColor,
              ),
            ),
            12.hor,
            Expanded(
              child: Text(
                context.strings.zakatGoldLiveLoading,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colors.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }

    if (status == ZakatMarketStatus.success &&
        hasMatchingQuote &&
        !isManualOverride) {
      final activeQuote = quote!;

      return Container(
        width: double.infinity,
        padding: EdgeInsetsDirectional.fromSTEB(14.w, 12.h, 8.w, 10.h),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: (activeQuote.isStale || activeQuote.isConflicting)
                ? AppColors.accentGold
                : context.colors.outline,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.strings.zakatGoldLiveTitle,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      4.ver,
                      Text(
                        '${ZakatFormatters.formatNumber(activeQuote.pricePerGram24k)} $normalizedCode',
                        style: context.textTheme.titleMedium?.copyWith(
                          color: context.colors.onSurface,
                          fontWeight: FontWeight.w800,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
                Semantics(
                  button: true,
                  label: context.strings.zakatGoldRefreshTooltip,
                  child: IconButton(
                    tooltip: context.strings.zakatGoldRefreshTooltip,
                    onPressed: onRefresh,
                    icon: Icon(Icons.refresh_rounded, color: accentColor),
                  ),
                ),
              ],
            ),
            if (activeQuote.isStale) ...[
              6.ver,
              Text(
                context.strings.zakatGoldStaleWarning,
                style: context.textTheme.labelSmall?.copyWith(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            if (activeQuote.isConflicting) ...[
              4.ver,
              Text(
                context.strings.zakatGoldConflictWarning,
                style: context.textTheme.labelSmall?.copyWith(
                  color: context.colors.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            4.ver,
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8.w,
              children: [
                TextButton(
                  style: TextButton.styleFrom(
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 6.w),
                    minimumSize: const Size(48, 36),
                    tapTargetSize: MaterialTapTargetSize.padded,
                  ),
                  onPressed: () => onToggleManual(true),
                  child: Text(context.strings.zakatGoldEditManually),
                ),
              ],
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (status == ZakatMarketStatus.failure && !isManualOverride) ...[
          Container(
            width: double.infinity,
            margin: EdgeInsetsDirectional.only(bottom: 8.h),
            padding: EdgeInsetsDirectional.fromSTEB(12.w, 8.h, 8.w, 8.h),
            decoration: BoxDecoration(
              color: context.colors.error.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: context.colors.error.withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.cloud_off_rounded,
                  size: 18.r,
                  color: context.colors.error,
                ),
                8.hor,
                Expanded(
                  child: Text(
                    context.strings.zakatGoldFetchFailedFallback,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colors.onSurface,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: onRefresh,
                  child: Text(context.strings.zakatGoldRetry),
                ),
              ],
            ),
          ),
        ],
        ZakatNumericField(
          label: context.strings.zakatSettingsGoldPriceLabel,
          value: goldPricePerGram24k,
          suffixText: normalizedCode,
          onChanged: onManualChanged,
        ),
        if (isManualOverride && hasMatchingQuote) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () {
                onManualChanged(quote!.pricePerGram24k);
                onToggleManual(false);
              },
              icon: const Icon(Icons.auto_awesome_rounded, size: 16),
              label: Text(context.strings.zakatGoldUseLivePrice),
            ),
          ),
        ],
      ],
    );
  }
}
