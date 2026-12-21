import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/quran/constants/quran_text_helper.dart';
import 'package:hojaty/features/quran/data/models/quran_hizb_group_model.dart';

class QuranHizbHeaderWidget extends StatelessWidget {
  final QuranHizbGroupModel hizb;

  const QuranHizbHeaderWidget({super.key, required this.hizb});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final accentColor = isDark ? AppColors.accentGold : AppColors.primaryDark;
    final label = isArabic
        ? QuranTextHelper.convertToArabicHizbs(hizb.hizbNumber)
        : context.strings.hizbNumber(hizb.hizbNumber);

    return Padding(
      padding: EdgeInsets.only(top: 10.h, bottom: 6.h),
      child: Row(
        children: [
          Container(
            width: 3.w,
            height: 16.h,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(2.r),
            ),
          ),
          8.hor,
          Text(
            label,
            style: context.textTheme.titleSmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextPrimary
                  : AppColors.lightTextPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 13.sp,
            ),
          ),
          10.hor,
          Expanded(
            child: Divider(
              height: 1,
              thickness: 1,
              color: isDark
                  ? AppColors.darkBorderUnselected.withValues(alpha: 0.45)
                  : AppColors.lightBorderUnselected,
            ),
          ),
          10.hor,
          Text(
            '${context.strings.safha} ${hizb.startPage}',
            style: context.textTheme.bodySmall?.copyWith(
              color: isDark
                  ? AppColors.darkTextMuted
                  : AppColors.lightTextMuted,
              fontWeight: FontWeight.w600,
              fontSize: 11.sp,
            ),
          ),
        ],
      ),
    );
  }
}
