import 'package:hojaty/config/theme/liquid_glass_surface_variant.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/reminder_interval_chip_widget.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/reminder_interval_formatter.dart';
import 'package:material_ui/material_ui.dart';

class ReminderIntervalCardWidget extends StatelessWidget {
  final List<int> intervalOptions;
  final int selectedMinutes;
  final ValueChanged<int> onSelected;
  final bool isEnabled;

  const ReminderIntervalCardWidget({
    super.key,
    required this.intervalOptions,
    required this.selectedMinutes,
    required this.onSelected,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return LiquidGlassContainer(
      width: double.infinity,
      variant: LiquidGlassSurfaceVariant.card,
      borderRadius: BorderRadius.circular(20.r),
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.w,
        vertical: 14.h,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38.r,
                height: 38.r,
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.darkBadgeInner
                      : AppColors.lightCardSelected,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.schedule_rounded,
                  size: 20.r,
                  color: AppColors.accentGold,
                ),
              ),
              12.hor,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            context.strings.reminderIntervalCardTitle,
                            style: context.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 14.sp,
                              color: isDark
                                  ? AppColors.darkTextPrimary
                                  : AppColors.lightTextPrimary,
                            ),
                          ),
                        ),
                        8.hor,
                        Container(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 8.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: isDark
                                ? AppColors.darkBadgeOuter
                                : AppColors.primaryDark.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            formatReminderInterval(context, selectedMinutes),
                            style: context.textTheme.labelSmall?.copyWith(
                              color: isDark
                                  ? AppColors.accentGold
                                  : AppColors.primaryDark,
                              fontWeight: FontWeight.w600,
                              fontSize: 10.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    4.ver,
                    Text(
                      context.strings.reminderIntervalCardSubtitle,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextMuted
                            : AppColors.lightTextMuted,
                        fontSize: 11.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          14.ver,
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: intervalOptions.map((minutes) {
              return ReminderIntervalChipWidget(
                minutes: minutes,
                isSelected: selectedMinutes == minutes,
                isEnabled: isEnabled,
                onSelected: onSelected,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
