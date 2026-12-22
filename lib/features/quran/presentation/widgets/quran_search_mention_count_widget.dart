import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';

class QuranSearchMentionCountWidget extends StatelessWidget {
  final int mentionCount;
  final int verseCount;

  const QuranSearchMentionCountWidget({
    super.key,
    required this.mentionCount,
    required this.verseCount,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 10.h, 16.w, 4.h),
      child: Row(
        children: [
          Icon(
            Icons.format_list_numbered_rounded,
            size: 16.sp,
            color: isDark ? AppColors.accentGoldLight : AppColors.primaryDark,
          ),
          6.hor,
          Expanded(
            child: Text(
              context.strings.quranSearchMentionCount(mentionCount, verseCount),
              style: context.textTheme.bodyMedium?.copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
