import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:material_ui/material_ui.dart';

class HifzRoadStatsStrip extends StatelessWidget {
  final int completedDays;
  final int totalDays;
  final int stationsCount;

  const HifzRoadStatsStrip({
    super.key,
    required this.completedDays,
    required this.totalDays,
    required this.stationsCount,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _HifzStatTile(
            icon: Icons.menu_book_outlined,
            value: '$completedDays / $totalDays',
            label: context.strings.hifzCompletedDaysLabel,
          ),
        ),
        10.hor,
        Expanded(
          child: _HifzStatTile(
            icon: Icons.calendar_today_rounded,
            value: context.strings.hifzDaysUnit(totalDays),
            label: context.strings.hifzPlanDurationLabel,
          ),
        ),
        10.hor,
        Expanded(
          child: _HifzStatTile(
            icon: Icons.workspace_premium_outlined,
            value: '$stationsCount',
            label: context.strings.hifzStationsLabel,
          ),
        ),
      ],
    );
  }
}

class _HifzStatTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _HifzStatTile({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(18.r),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 14.h),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isDark
              ? AppColors.darkBorderUnselected
              : AppColors.lightBorderUnselected,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColors.accentGold,
            size: 20.r,
          ),
          8.ver,
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.textTheme.titleSmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          4.ver,
          Text(
            label,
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
    );
  }
}

