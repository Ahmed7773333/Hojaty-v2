import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/assets.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_desktop_nav_item_widget.dart';

class HomeDesktopNavRailWidget extends StatelessWidget {
  final int currentIndex;
  final bool isExtended;
  final ValueChanged<int> onTabSelected;

  const HomeDesktopNavRailWidget({
    super.key,
    required this.currentIndex,
    required this.isExtended,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final width = isExtended ? 220.0 : 88.0;
    final surfaceColor = isDark
        ? AppColors.darkSurface
        : AppColors.lightSurface;
    final borderColor = isDark
        ? AppColors.darkBorderUnselected
        : AppColors.lightBorderUnselected;

    return Material(
      color: surfaceColor,
      child: Container(
        width: width,
        decoration: BoxDecoration(
          border: BorderDirectional(
            end: BorderSide(color: borderColor),
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(14, 18, 14, 16),
                child: Row(
                  mainAxisAlignment: isExtended
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        Assets.logo,
                        width: 34,
                        height: 34,
                        fit: BoxFit.cover,
                      ),
                    ),
                    if (isExtended) ...[
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          context.strings.anaOsalyTitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.lightTextPrimary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Divider(height: 1, color: borderColor),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      HomeDesktopNavItemWidget(
                        index: 0,
                        isSelected: currentIndex == 0,
                        isExtended: isExtended,
                        iconPath: Assets.homeNavBarIcon,
                        label: context.strings.navHome,
                        onSelected: onTabSelected,
                      ),
                      const SizedBox(height: 6),
                      HomeDesktopNavItemWidget(
                        index: 1,
                        isSelected: currentIndex == 1,
                        isExtended: isExtended,
                        iconPath: Assets.quranNavBarIcon,
                        label: context.strings.navQuran,
                        onSelected: onTabSelected,
                      ),
                      const SizedBox(height: 6),
                      HomeDesktopNavItemWidget(
                        index: 2,
                        isSelected: currentIndex == 2,
                        isExtended: isExtended,
                        iconPath: Assets.hifzNavBarIcon,
                        label: context.strings.navHifz,
                        onSelected: onTabSelected,
                      ),
                      const SizedBox(height: 6),
                      HomeDesktopNavItemWidget(
                        index: 3,
                        isSelected: currentIndex == 3,
                        isExtended: isExtended,
                        iconPath: Assets.azkharNavBarIcon,
                        label: context.strings.navAthkar,
                        onSelected: onTabSelected,
                      ),
                      const SizedBox(height: 6),
                      HomeDesktopNavItemWidget(
                        index: 4,
                        isSelected: currentIndex == 4,
                        isExtended: isExtended,
                        iconPath: Assets.moreNavBarIcon,
                        label: context.strings.navMore,
                        onSelected: onTabSelected,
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
