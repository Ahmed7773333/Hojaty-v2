import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hojaty/config/theme/liquid_glass_surface_variant.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/quran/data/models/page_data_model.dart';
import 'package:hojaty/features/quran/data/models/quran_quarter_item_model.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_bloc.dart';

class QuranQuarterCardWidget extends StatelessWidget {
  final QuranQuarterItemModel quarter;
  final bool isCurrentQuarter;
  final ValueChanged<int> onTap;

  const QuranQuarterCardWidget({
    super.key,
    required this.quarter,
    required this.isCurrentQuarter,
    required this.onTap,
  });

  String _quarterTitle(BuildContext context) {
    final strings = context.strings;
    return switch (quarter.quarterIndex) {
      1 => strings.firstQuarter,
      2 => strings.secondQuarter,
      3 => strings.thirdQuarter,
      _ => strings.fourthQuarter,
    };
  }

  String _resolveVerseSnippet(PageDataModel? pageData) {
    if (pageData == null) return '';
    final versesNumbers = pageData.versesNumbers;
    final versesContent = pageData.versesContentEmaly;
    if (versesNumbers == null || versesContent == null) return '';

    final surahsNumbers = pageData.surahsNumber;
    int matchIndex = -1;
    if (surahsNumbers != null && surahsNumbers.length == versesNumbers.length) {
      for (int i = 0; i < versesNumbers.length; i++) {
        if (surahsNumbers[i] == quarter.surahNumber &&
            versesNumbers[i] == quarter.verseNumber) {
          matchIndex = i;
          break;
        }
      }
    }
    if (matchIndex == -1) {
      matchIndex = versesNumbers.indexOf(quarter.verseNumber);
    }
    if (matchIndex >= 0 && matchIndex < versesContent.length) {
      return versesContent[matchIndex];
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final accentColor = isDark ? AppColors.accentGold : AppColors.primaryDark;
    final pageData = context.select<QuranBloc, PageDataModel?>(
      (bloc) => bloc.state.quranPages[quarter.pageNumber],
    );
    final verseSnippet = _resolveVerseSnippet(pageData);
    final surahDisplay = isArabic
        ? quarter.surahArabicName
        : quarter.surahEnglishName;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: LiquidGlassContainer(
        variant: LiquidGlassSurfaceVariant.card,
        borderRadius: BorderRadius.circular(14.r),
        showShadow: false,
        customTintColor: isCurrentQuarter
            ? Color.alphaBlend(
                accentColor.withValues(alpha: isDark ? 0.16 : 0.10),
                context
                    .liquidGlassStyle(LiquidGlassSurfaceVariant.card)
                    .tintColor,
              )
            : null,
        customBorderColor: isCurrentQuarter ? accentColor : null,
        customBorderWidth: isCurrentQuarter ? 1.4 : null,
        fallbackDecoration: BoxDecoration(
          color: isCurrentQuarter
              ? (isDark
                    ? AppColors.darkCardSelected
                    : AppColors.lightCardSelected)
              : (isDark
                    ? AppColors.darkCardUnselected
                    : AppColors.lightSurface),
          borderRadius: BorderRadius.circular(14.r),
          border: Border.all(
            color: isCurrentQuarter
                ? accentColor
                : (isDark
                      ? AppColors.darkBorderUnselected
                      : AppColors.lightBorderUnselected),
            width: isCurrentQuarter ? 1.4 : 1.0,
          ),
        ),
        child: Material(
          color: AppColors.transparent,
          child: InkWell(
            onTap: () => onTap(quarter.pageNumber),
            borderRadius: BorderRadius.circular(14.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 11.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Flexible(
                              child: Text(
                                _quarterTitle(context),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: context.textTheme.titleSmall?.copyWith(
                                  color: accentColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.sp,
                                ),
                              ),
                            ),
                            6.hor,
                            Text(
                              '• $surahDisplay',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextPrimary
                                    : AppColors.lightTextPrimary,
                                fontWeight: FontWeight.w600,
                                fontSize: 12.sp,
                              ),
                            ),
                          ],
                        ),
                      ),
                      8.hor,
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.primaryDarkSurface
                              : AppColors.lightCardSelected,
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          '${context.strings.safha} ${quarter.pageNumber}',
                          style: context.textTheme.labelSmall?.copyWith(
                            color: isDark
                                ? AppColors.accentGoldLight
                                : AppColors.primaryDark,
                            fontWeight: FontWeight.w700,
                            fontSize: 11.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                  6.ver,
                  Text(
                    verseSnippet.isNotEmpty
                        ? verseSnippet
                        : '$surahDisplay: ${context.strings.ayahNumber(quarter.verseNumber)}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                      fontSize: 12.sp,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
