import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_state.dart';
import 'package:material_ui/material_ui.dart';

class HifzSurahFilterBar extends StatelessWidget {
  final String searchQuery;
  final HifzSurahFilter selectedFilter;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<HifzSurahFilter> onFilterChanged;

  const HifzSurahFilterBar({
    super.key,
    required this.searchQuery,
    required this.selectedFilter,
    required this.onSearchChanged,
    required this.onFilterChanged,
  });

  String _labelForFilter(BuildContext context, HifzSurahFilter filter) {
    final s = context.strings;
    switch (filter) {
      case HifzSurahFilter.all:
        return s.hifzFilterAll;
      case HifzSurahFilter.inProgress:
        return s.hifzFilterInProgress;
      case HifzSurahFilter.completed:
        return s.hifzFilterCompleted;
      case HifzSurahFilter.featured:
        return s.hifzFilterFeatured;
      case HifzSurahFilter.juzAmma:
        return s.hifzFilterJuzAmma;
      case HifzSurahFilter.juzTabarak:
        return s.hifzFilterJuzTabarak;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          onChanged: onSearchChanged,
          decoration: InputDecoration(
            hintText: context.strings.hifzSearchSurahHint,
            prefixIcon: Icon(
              Icons.search_rounded,
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
              size: 20.r,
            ),
            filled: true,
            fillColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide(
                color: isDark
                    ? AppColors.darkBorderUnselected
                    : AppColors.lightBorderUnselected,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: BorderSide(
                color: isDark
                    ? AppColors.darkBorderUnselected
                    : AppColors.lightBorderUnselected,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.r),
              borderSide: const BorderSide(color: AppColors.accentGold),
            ),
          ),
        ),
        12.ver,
        SizedBox(
          height: 36.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: HifzSurahFilter.values.length,
            separatorBuilder: (_, _) => 8.hor,
            itemBuilder: (context, index) {
              final filter = HifzSurahFilter.values[index];
              final isSelected = filter == selectedFilter;
              return ChoiceChip(
                selected: isSelected,
                onSelected: (_) => onFilterChanged(filter),
                selectedColor:
                    isDark ? AppColors.accentGold : AppColors.primaryDark,
                backgroundColor:
                    isDark ? AppColors.darkSurface : AppColors.lightSurface,
                label: Text(
                  _labelForFilter(context, filter),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: isSelected
                        ? (isDark
                            ? AppColors.primaryDarkHeader
                            : AppColors.white)
                        : (isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                side: BorderSide(
                  color: isSelected
                      ? AppColors.transparent
                      : (isDark
                          ? AppColors.darkBorderUnselected
                          : AppColors.lightBorderUnselected),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

