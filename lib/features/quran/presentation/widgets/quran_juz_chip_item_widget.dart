import 'package:material_ui/material_ui.dart';
import 'package:hojaty/config/theme/liquid_glass_surface_variant.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';

class QuranJuzChipItemWidget extends StatelessWidget {
  final String label;
  final bool isSelected;
  final bool isCurrentReading;
  final VoidCallback onTap;

  const QuranJuzChipItemWidget({
    super.key,
    required this.label,
    required this.isSelected,
    this.isCurrentReading = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final activeAccent = isDark ? AppColors.accentGold : AppColors.primaryDark;
    final unselectedBg = isDark
        ? AppColors.darkCardUnselected
        : AppColors.lightSurface;
    final unselectedBorder = isDark
        ? AppColors.darkBorderUnselected
        : AppColors.lightBorderUnselected;
    final selectedTextColor = isDark ? AppColors.black : AppColors.white;
    final unselectedTextColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.lightTextPrimary;

    return LiquidGlassContainer(
      variant: LiquidGlassSurfaceVariant.card,
      borderRadius: BorderRadius.circular(14.r),
      showShadow: false,
      customTintColor: isSelected
          ? activeAccent.withValues(alpha: isDark ? 0.88 : 0.92)
          : null,
      customBorderColor: isSelected || isCurrentReading ? activeAccent : null,
      customBorderWidth: isSelected ? 1.5 : (isCurrentReading ? 1.2 : null),
      fallbackDecoration: BoxDecoration(
        color: isSelected ? activeAccent : unselectedBg,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: isSelected || isCurrentReading
              ? activeAccent
              : unselectedBorder,
          width: isSelected ? 1.4 : 1.0,
        ),
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 7.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isCurrentReading) ...[
                  Container(
                    width: 6.r,
                    height: 6.r,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected ? selectedTextColor : activeAccent,
                    ),
                  ),
                  5.hor,
                ],
                Text(
                  label,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: isSelected ? selectedTextColor : unselectedTextColor,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                    fontSize: 12.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
