import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class HifzRoadActionsSection extends StatelessWidget {
  final String primaryLabel;
  final String reciterName;
  final bool isPlayingFullSurah;
  final bool isLoadingFullSurah;
  final VoidCallback onPrimaryTap;
  final VoidCallback onToggleFullSurah;
  final VoidCallback onPickReciter;

  const HifzRoadActionsSection({
    super.key,
    required this.primaryLabel,
    required this.reciterName,
    required this.isPlayingFullSurah,
    required this.isLoadingFullSurah,
    required this.onPrimaryTap,
    required this.onToggleFullSurah,
    required this.onPickReciter,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Column(
      children: [
        CustomElevatedButton(
          text: primaryLabel,
          backgroundColor:
              isDark ? AppColors.accentGold : AppColors.primaryDark,
          textStyle: TextStyle(color: isDark ? AppColors.primaryDarkHeader : AppColors.white),
          height: 50.h,
          borderRadius: 18.r,
          onPressed: onPrimaryTap,
        ),
        10.ver,
        InkWell(
          onTap: onToggleFullSurah,
          borderRadius: BorderRadius.circular(16.r),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: isPlayingFullSurah
                    ? AppColors.accentGold
                    : (isDark
                        ? AppColors.darkBorderUnselected
                        : AppColors.lightBorderUnselected),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isLoadingFullSurah)
                  SizedBox(
                    width: 18.r,
                    height: 18.r,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.accentGold,
                    ),
                  )
                else
                  Icon(
                    isPlayingFullSurah
                        ? Icons.pause_circle_filled_rounded
                        : Icons.play_arrow_rounded,
                    color: AppColors.accentGold,
                    size: 22.r,
                  ),
                8.hor,
                Text(
                  isPlayingFullSurah
                      ? context.strings.hifzStopFullSurah
                      : context.strings.hifzListenFullSurah,
                  style: context.textTheme.titleSmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
        6.ver,
        InkWell(
          onTap: onPickReciter,
          borderRadius: BorderRadius.circular(12.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.strings.hifzReciterPrefix(reciterName),
                  style: context.textTheme.bodySmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                4.hor,
                Icon(
                  Icons.keyboard_arrow_down_rounded,
                  size: 16.r,
                  color: AppColors.accentGold,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

