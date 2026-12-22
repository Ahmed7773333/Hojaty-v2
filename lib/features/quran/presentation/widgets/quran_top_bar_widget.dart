import 'package:material_ui/material_ui.dart';
import 'package:hojaty/config/theme/liquid_glass_border_edges.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_bar_item_widget.dart';

class QuranTopBarWidget extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onTafseerTap;
  final VoidCallback onJuzsTap;
  final VoidCallback onSearchTap;
  final VoidCallback onFehresTap;
  final int currentPage;

  const QuranTopBarWidget({
    super.key,
    required this.isVisible,
    required this.onTafseerTap,
    required this.onJuzsTap,
    required this.onSearchTap,
    required this.onFehresTap,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeInOut,
      top: isVisible ? 0 : -140,
      left: 0,
      right: 0,
      child: LiquidGlassContainer(
        borderEdges: LiquidGlassBorderEdges.bottomOnly,
        padding: EdgeInsets.only(
          top: MediaQuery.paddingOf(context).top + 8.h,
          bottom: 12.h,
          left: 12.w,
          right: 12.w,
        ),
        fallbackDecoration: BoxDecoration(
          color: isDark
              ? AppColors.darkSurface.withValues(alpha: 0.95)
              : AppColors.lightSurface.withValues(alpha: 0.95),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withValues(alpha: 0.08),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border(
            bottom: BorderSide(
              color: isDark
                  ? AppColors.darkBorderUnselected.withValues(alpha: 0.5)
                  : AppColors.lightBorderUnselected,
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: QuranBarItemWidget(
                label: context.strings.surahs_list,
                icon: Icons.format_list_bulleted_rounded,
                onTap: onFehresTap,
              ),
            ),
            Expanded(
              child: QuranBarItemWidget(
                label: context.strings.quranJuzsShort,
                icon: Icons.auto_stories_rounded,
                onTap: onJuzsTap,
              ),
            ),
            Expanded(
              child: QuranBarItemWidget(
                label: context.strings.quranSearch,
                icon: Icons.search_rounded,
                onTap: onSearchTap,
              ),
            ),
            Expanded(
              child: QuranBarItemWidget(
                label: context.strings.quranTafseer,
                icon: Icons.menu_book_rounded,
                onTap: onTafseerTap,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
