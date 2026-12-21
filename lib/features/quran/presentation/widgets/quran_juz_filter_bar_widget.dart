import 'package:material_ui/material_ui.dart';
import 'package:hojaty/config/theme/liquid_glass_border_edges.dart';
import 'package:hojaty/config/theme/liquid_glass_surface_variant.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_juz_chip_item_widget.dart';

class QuranJuzFilterBarWidget extends StatelessWidget {
  final int? selectedJuz;
  final int currentReadingJuz;
  final ValueChanged<int?> onSelectJuz;

  const QuranJuzFilterBarWidget({
    super.key,
    required this.selectedJuz,
    required this.currentReadingJuz,
    required this.onSelectJuz,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return LiquidGlassContainer(
      variant: LiquidGlassSurfaceVariant.surface,
      borderEdges: LiquidGlassBorderEdges.bottomOnly,
      showShadow: false,
      fallbackDecoration: BoxDecoration(
        color: isDark ? AppColors.darkBackground : AppColors.lightBackground,
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? AppColors.darkBorderUnselected.withValues(alpha: 0.5)
                : AppColors.lightBorderUnselected,
            width: 1,
          ),
        ),
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        itemCount: 31,
        separatorBuilder: (context, index) => 8.hor,
        itemBuilder: (context, index) {
          if (index == 0) {
            return QuranJuzChipItemWidget(
              label: context.strings.allJuzs,
              isSelected: selectedJuz == null,
              onTap: () => onSelectJuz(null),
            );
          }
          final juzNumber = index;
          return QuranJuzChipItemWidget(
            label: context.strings.juzNumber(juzNumber),
            isSelected: selectedJuz == juzNumber,
            isCurrentReading: currentReadingJuz == juzNumber,
            onTap: () => onSelectJuz(juzNumber),
          );
        },
      ),
    );
  }
}
