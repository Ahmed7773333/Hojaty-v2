import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/shared/reminder_interval_formatter.dart';
import 'package:material_ui/material_ui.dart';

class ReminderIntervalChipWidget extends StatelessWidget {
  final int minutes;
  final bool isSelected;
  final bool isEnabled;
  final ValueChanged<int> onSelected;

  const ReminderIntervalChipWidget({
    super.key,
    required this.minutes,
    required this.isSelected,
    required this.onSelected,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    final bgColor = isSelected
        ? (isDark ? AppColors.accentGold : AppColors.primaryDark)
        : (isDark
              ? AppColors.white.withValues(alpha: 0.05)
              : AppColors.lightBackground);

    final borderColor = isSelected
        ? (isDark ? AppColors.accentGold : AppColors.primaryDark)
        : (isDark
              ? AppColors.darkBorderUnselected
              : AppColors.lightBorderUnselected);

    final textColor = isSelected
        ? (isDark ? AppColors.primaryDark : AppColors.white)
        : (isDark ? AppColors.darkTextPrimary : AppColors.lightTextPrimary);

    return Opacity(
      opacity: isEnabled ? 1.0 : 0.45,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? () => onSelected(minutes) : null,
          borderRadius: BorderRadius.circular(12.r),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            constraints: BoxConstraints(minHeight: 48.h),
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 12.w,
              vertical: 9.h,
            ),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: borderColor),
            ),
            child: Center(
              widthFactor: 1.0,
              heightFactor: 1.0,
              child: Text(
                formatReminderInterval(context, minutes),
                textAlign: TextAlign.center,
                style: context.textTheme.labelMedium?.copyWith(
                  color: textColor,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
