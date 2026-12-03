import 'dart:ui';

import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:material_ui/material_ui.dart';

class HifzDayAyahCard extends StatelessWidget {
  final HifzAyahContent ayah;
  final bool isActivePlaying;
  final bool isMasked;
  final VoidCallback onTapCard;
  final VoidCallback onPlayAyah;
  final VoidCallback onOpenTafsir;
  final VoidCallback onShareAyah;

  const HifzDayAyahCard({
    super.key,
    required this.ayah,
    required this.isActivePlaying,
    required this.isMasked,
    required this.onTapCard,
    required this.onPlayAyah,
    required this.onOpenTafsir,
    required this.onShareAyah,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return LiquidGlassContainer(
      borderRadius: BorderRadius.circular(18.r),
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isActivePlaying
              ? AppColors.accentGold
              : (isDark
                  ? AppColors.darkBorderUnselected
                  : AppColors.lightBorderUnselected),
          width: isActivePlaying ? 1.6 : 1.0,
        ),
      ),
      child: Material(
        color: AppColors.transparent,
        child: InkWell(
          onTap: onTapCard,
          borderRadius: BorderRadius.circular(18.r),
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: isDark
                            ? AppColors.darkBadgeOuter
                            : AppColors.lightCardSelected,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Text(
                        context.strings.ayahNumber(ayah.ayahNumber),
                        style: context.textTheme.labelSmall?.copyWith(
                          color: isDark
                              ? AppColors.accentGoldLight
                              : AppColors.primaryDark,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: onPlayAyah,
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        isActivePlaying
                            ? Icons.graphic_eq_rounded
                            : Icons.volume_up_outlined,
                        color: isActivePlaying
                            ? AppColors.accentGold
                            : (isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary),
                        size: 20.r,
                      ),
                    ),
                    IconButton(
                      onPressed: onShareAyah,
                      visualDensity: VisualDensity.compact,
                      icon: Icon(
                        Icons.share_outlined,
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                        size: 18.r,
                      ),
                    ),
                  ],
                ),
                12.ver,
                Stack(
                  alignment: Alignment.center,
                  children: [
                    ImageFiltered(
                      imageFilter: ImageFilter.blur(
                        sigmaX: isMasked ? 9.0 : 0.0,
                        sigmaY: isMasked ? 9.0 : 0.0,
                      ),
                      child: Text(
                        ayah.uthmaniText,
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: context.textTheme.headlineSmall?.copyWith(
                          fontFamily: 'Hafs Smart',
                          fontSize: 23.sp,
                          height: 1.9,
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                        ),
                      ),
                    ),
                    if (isMasked)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.primaryDarkHeader
                                  .withValues(alpha: 0.9)
                              : AppColors.primaryDark.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(
                            color: AppColors.accentGold.withValues(alpha: 0.6),
                          ),
                        ),
                        child: Text(
                          context.strings.hifzTapToReveal,
                          style: context.textTheme.labelMedium?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                  ],
                ),
                12.ver,
                Divider(
                  height: 1,
                  color: isDark
                      ? AppColors.darkBorderUnselected.withValues(alpha: 0.5)
                      : AppColors.lightBorderUnselected,
                ),
                6.ver,
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: onOpenTafsir,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    icon: Icon(
                      Icons.menu_book_outlined,
                      size: 16.r,
                      color: AppColors.accentGold,
                    ),
                    label: Text(
                      context.strings.hifzTafsirButton,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: isDark
                            ? AppColors.accentGoldLight
                            : AppColors.primaryDark,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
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

