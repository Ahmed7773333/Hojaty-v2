import 'package:hojaty/config/theme/liquid_glass_surface_variant.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:material_ui/material_ui.dart';

class AyahReminderHeroCardWidget extends StatelessWidget {
  const AyahReminderHeroCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return LiquidGlassContainer(
      width: double.infinity,
      variant: LiquidGlassSurfaceVariant.card,
      borderRadius: BorderRadius.circular(20.r),
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 18.w,
        vertical: 16.h,
      ),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkCardUnselected : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isDark
              ? AppColors.darkBorderUnselected
              : AppColors.lightBorderUnselected,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.auto_awesome, size: 16.r, color: AppColors.accentGold),
              8.hor,
              Text(
                context.strings.ayahReminderHeroSource,
                style: context.textTheme.labelMedium?.copyWith(
                  color: AppColors.accentGold,
                  fontWeight: FontWeight.w700,
                  fontSize: 12.sp,
                ),
              ),
              8.hor,
              Icon(Icons.auto_awesome, size: 16.r, color: AppColors.accentGold),
            ],
          ),
          10.ver,
          Text(
            context.strings.ayahReminderHeroText,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyMedium?.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 14.sp,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
