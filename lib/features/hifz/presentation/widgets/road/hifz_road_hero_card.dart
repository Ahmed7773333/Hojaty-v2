import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:material_ui/material_ui.dart';

class HifzRoadHeroCard extends StatelessWidget {
  final double progressFraction;
  final int progressPercent;
  final int retentionPercent;

  const HifzRoadHeroCard({
    super.key,
    required this.progressFraction,
    required this.progressPercent,
    required this.retentionPercent,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(24.r),
      padding: EdgeInsets.all(20.w),
      customTintColor: (isDark
              ? AppColors.primaryDarkHeader
              : AppColors.primaryDark)
          .withValues(alpha: 0.88),
      customBorderColor: AppColors.accentGold,
      fallbackDecoration: BoxDecoration(
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: isDark
              ? [AppColors.primaryDarkHeader, AppColors.primaryDarkSurface]
              : [AppColors.primaryDark, AppColors.primaryDarkSurface],
        ),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: AppColors.accentGold.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 82.r,
            height: 82.r,
            decoration: BoxDecoration(
              color: AppColors.accentGold.withValues(alpha: 0.14),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.accentGold.withValues(alpha: 0.45),
              ),
            ),
            child: Icon(
              Icons.menu_book_rounded,
              color: AppColors.accentGoldLight,
              size: 40.r,
            ),
          ),
          18.hor,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.strings.hifzPlanProgressLabel,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                6.ver,
                Text(
                  context.strings.hifzRetentionLabel(retentionPercent),
                  style: context.textTheme.bodySmall?.copyWith(
                    color: AppColors.accentGoldLight,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          12.hor,
          SizedBox(
            width: 78.r,
            height: 78.r,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 78.r,
                  height: 78.r,
                  child: CircularProgressIndicator(
                    value: progressFraction,
                    strokeWidth: 6.r,
                    backgroundColor: AppColors.white.withValues(alpha: 0.18),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      AppColors.accentGold,
                    ),
                  ),
                ),
                Text(
                  '$progressPercent%',
                  style: context.textTheme.titleMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

