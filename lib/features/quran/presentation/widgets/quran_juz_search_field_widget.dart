import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';

class QuranJuzSearchFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final bool hasQuery;

  const QuranJuzSearchFieldWidget({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
    required this.hasQuery,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.h,
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: AppColors.white.withValues(alpha: 0.16),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        style: context.textTheme.bodyMedium?.copyWith(
          color: AppColors.white,
          fontSize: 14.sp,
        ),
        decoration: InputDecoration(
          hintText: context.strings.searchJuzsHint,
          hintStyle: context.textTheme.bodyMedium?.copyWith(
            color: AppColors.darkTextSecondary.withValues(alpha: 0.8),
            fontSize: 13.sp,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.darkTextSecondary,
            size: 20.r,
          ),
          suffixIcon: hasQuery
              ? IconButton(
                  onPressed: onClear,
                  icon: Icon(
                    Icons.close_rounded,
                    color: AppColors.darkTextSecondary,
                    size: 18.r,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 16.w,
            vertical: 11.h,
          ),
        ),
      ),
    );
  }
}
