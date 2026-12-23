import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_currency_model.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCurrencyListItem extends StatelessWidget {
  const ZakatCurrencyListItem({
    super.key,
    required this.currency,
    required this.isSelected,
    required this.onTap,
  });

  final ZakatCurrencyModel currency;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final langCode = Localizations.localeOf(context).languageCode;
    final accentColor = isDark
        ? AppColors.accentGoldLight
        : context.colors.primary;

    return Semantics(
      button: true,
      selected: isSelected,
      label: '${currency.localizedName(langCode)}, ${currency.code}',
      child: Material(
        color: isSelected
            ? (isDark
                  ? AppColors.darkCardSelected
                  : AppColors.lightCardSelected)
            : AppColors.transparent,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            constraints: const BoxConstraints(minHeight: 56),
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 8.h,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: isSelected
                    ? (isDark
                          ? AppColors.darkBorderSelected
                          : AppColors.lightBorderSelected)
                    : AppColors.transparent,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 52.w,
                  constraints: const BoxConstraints(minHeight: 36),
                  alignment: AlignmentDirectional.center,
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: 6.w,
                    vertical: 4.h,
                  ),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkBackground.withValues(alpha: 0.65)
                        : AppColors.lightBackground,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: context.colors.outline.withValues(alpha: 0.7),
                    ),
                  ),
                  child: Text(
                    currency.code,
                    style: context.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: isSelected
                          ? accentColor
                          : context.colors.onSurface,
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
                        currency.localizedName(langCode),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodyMedium?.copyWith(
                          fontWeight: isSelected
                              ? FontWeight.w700
                              : FontWeight.w600,
                          color: context.colors.onSurface,
                        ),
                      ),
                      2.ver,
                      Text(
                        currency.symbol,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected) ...[
                  8.hor,
                  Icon(
                    Icons.check_circle_rounded,
                    color: accentColor,
                    size: 20.r,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
