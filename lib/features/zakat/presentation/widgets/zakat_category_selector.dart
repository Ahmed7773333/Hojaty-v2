import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCategorySelector extends StatelessWidget {
  const ZakatCategorySelector({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return BlocSelector<ZakatBloc, ZakatState, ZakatCategory>(
      selector: (state) => state.selectedCategory,
      builder: (context, selected) {
        return SizedBox(
          height: 46.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
            itemCount: ZakatCategory.values.length,
            separatorBuilder: (_, _) => 8.hor,
            itemBuilder: (context, index) {
              final category = ZakatCategory.values[index];
              final isSelected = category == selected;

              return ChoiceChip(
                label: Text(
                  ZakatFormatters.categoryLabel(context, category),
                  style: context.textTheme.labelMedium?.copyWith(
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                    color: isSelected
                        ? context.colors.onPrimary
                        : context.colors.onSurface,
                  ),
                ),
                selected: isSelected,
                showCheckmark: false,
                selectedColor: context.colors.primary,
                backgroundColor: context.colors.surface,
                side: BorderSide(
                  color: isSelected
                      ? context.colors.primary
                      : (isDark
                            ? AppColors.darkBorderUnselected
                            : AppColors.lightBorderUnselected),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.r),
                ),
                onSelected: (_) {
                  if (!isSelected) {
                    HapticFeedback.lightImpact();
                    context.read<ZakatBloc>().add(
                      ZakatCategoryChangedEvent(category),
                    );
                  }
                },
              );
            },
          ),
        );
      },
    );
  }
}
