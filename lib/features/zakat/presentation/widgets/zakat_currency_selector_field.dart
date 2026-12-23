import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_currency_model.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCurrencySelectorField extends StatelessWidget {
  const ZakatCurrencySelectorField({
    super.key,
    required this.currencyCode,
    required this.onTap,
  });

  final String currencyCode;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final langCode = Localizations.localeOf(context).languageCode;
    final normalizedCode = currencyCode.trim().toUpperCase();
    final currency = ZakatCurrencyModel.findByCode(normalizedCode);
    final displayTitle = currency != null
        ? currency.localizedName(langCode)
        : normalizedCode;
    final displaySubtitle = currency?.symbol;

    return Semantics(
      button: true,
      label: context.strings.zakatSettingsCurrencySelectTooltip,
      value: '$displayTitle ($normalizedCode)',
      child: Material(
        color: isDark
            ? AppColors.darkBackground.withValues(alpha: 0.45)
            : AppColors.lightBackground,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            constraints: const BoxConstraints(minHeight: 52),
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 8.h,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: context.colors.outline),
            ),
            child: Row(
              children: [
                Container(
                  constraints: BoxConstraints(minWidth: 48.w, minHeight: 34),
                  alignment: AlignmentDirectional.center,
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 8.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: context.colors.outline.withValues(alpha: 0.7),
                    ),
                  ),
                  child: Text(
                    normalizedCode,
                    style: context.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: isDark
                          ? AppColors.accentGoldLight
                          : context.colors.primary,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
                12.hor,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        displayTitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.colors.onSurface,
                        ),
                      ),
                      if (displaySubtitle != null) ...[
                        2.ver,
                        Text(
                          displaySubtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                8.hor,
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
