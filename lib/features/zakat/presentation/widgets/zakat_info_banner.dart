import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:material_ui/material_ui.dart';

class ZakatInfoBanner extends StatelessWidget {
  const ZakatInfoBanner({
    super.key,
    required this.message,
    this.icon = Icons.info_outline_rounded,
    this.onDismiss,
  });

  final String message;
  final IconData icon;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(12.w, 10.h, 12.w, 10.h),
      decoration: BoxDecoration(
        color: AppColors.accentGold.withValues(alpha: isDark ? 0.14 : 0.12),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.accentGold.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 18.r,
            color: isDark
                ? AppColors.accentGoldLight
                : AppColors.accentGoldDark,
          ),
          8.hor,
          Expanded(
            child: Text(
              message,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.onSurface,
                height: 1.45,
                fontSize: 12.sp,
              ),
            ),
          ),
          if (onDismiss != null)
            IconButton(
              onPressed: onDismiss,
              iconSize: 16.r,
              visualDensity: VisualDensity.compact,
              padding: EdgeInsetsDirectional.zero,
              constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
              tooltip: context.strings.zakatClose,
              icon: Icon(
                Icons.close_rounded,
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
