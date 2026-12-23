import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_fx_rate_model.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCurrencyConversionCard extends StatelessWidget {
  const ZakatCurrencyConversionCard({
    super.key,
    required this.fromCurrency,
    required this.toCurrency,
    required this.status,
    required this.fxRate,
    required this.enabled,
    required this.onChanged,
  });

  final String fromCurrency;
  final String toCurrency;
  final ZakatMarketStatus status;
  final ZakatFxRateModel? fxRate;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final hasMatchingRate =
        fxRate != null &&
        fxRate!.fromCurrency == fromCurrency.toUpperCase() &&
        fxRate!.toCurrency == toCurrency.toUpperCase();

    final String subtitleText = switch (status) {
      ZakatMarketStatus.loading => context.strings.zakatConvertAmountsLoading,
      ZakatMarketStatus.failure => context.strings.zakatConvertAmountsFailed,
      ZakatMarketStatus.success when hasMatchingRate =>
        context.strings.zakatConvertAmountsRate(
          fromCurrency.toUpperCase(),
          ZakatFormatters.formatNumber(fxRate!.rate, maxDecimals: 4),
          toCurrency.toUpperCase(),
        ),
      _ => context.strings.zakatConvertAmountsLoading,
    };

    return Container(
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.darkBackground.withValues(alpha: 0.45)
            : AppColors.lightBackground,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: context.colors.outline),
      ),
      child: SwitchListTile.adaptive(
        contentPadding: EdgeInsetsDirectional.symmetric(
          horizontal: 12.w,
          vertical: 4.h,
        ),
        title: Text(
          context.strings.zakatConvertAmountsTitle(toCurrency.toUpperCase()),
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: context.colors.onSurface,
          ),
        ),
        subtitle: Text(
          subtitleText,
          style: context.textTheme.labelSmall?.copyWith(
            color: status == ZakatMarketStatus.failure
                ? context.colors.error
                : (isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary),
          ),
        ),
        value: hasMatchingRate && enabled,
        onChanged: hasMatchingRate ? onChanged : null,
      ),
    );
  }
}
