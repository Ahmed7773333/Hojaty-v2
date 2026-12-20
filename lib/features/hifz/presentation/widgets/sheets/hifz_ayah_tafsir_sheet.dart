import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

class HifzAyahTafsirSheet extends StatelessWidget {
  final HifzAyahContent ayah;

  const HifzAyahTafsirSheet({super.key, required this.ayah});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final surahName = isArabic ? ayah.surahNameAr : ayah.surahNameEn;
    final tafsirText = ayah.tafseer.trim().isNotEmpty
        ? ayah.tafseer.trim()
        : context.strings.hifzTafsirUnavailable;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.78,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(26.r)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.darkBorderUnselected
                        : AppColors.lightBorderUnselected,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                ),
              ),
              14.ver,
              Row(
                children: [
                  Icon(
                    Icons.menu_book_rounded,
                    color: AppColors.accentGold,
                    size: 22.r,
                  ),
                  8.hor,
                  Expanded(
                    child: Text(
                      '${context.strings.hifzTafsirButton} • $surahName (${ayah.ayahNumber})',
                      style: context.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      SharePlus.instance.share(
                        ShareParams(
                          text:
                              '${ayah.shareableText}\n\n${context.strings.hifzTafsirButton}:\n$tafsirText',
                          sharePositionOrigin:
                              AppShareHelper.sharePositionOriginFor(context),
                        ),
                      );
                    },
                    icon: const Icon(Icons.share_outlined),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              12.ver,
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: EdgeInsets.all(14.w),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.darkCardUnselected
                              : AppColors.lightCardSelected,
                          borderRadius: BorderRadius.circular(16.r),
                        ),
                        child: Text(
                          ayah.uthmaniText,
                          textAlign: TextAlign.center,
                          textDirection: TextDirection.rtl,
                          style: context.textTheme.titleLarge?.copyWith(
                            fontFamily: 'Hafs Smart',
                            fontSize: 21.sp,
                            height: 1.8,
                            color: isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.lightTextPrimary,
                          ),
                        ),
                      ),
                      16.ver,
                      Text(
                        tafsirText,
                        textAlign: TextAlign.justify,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                          height: 1.8,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

