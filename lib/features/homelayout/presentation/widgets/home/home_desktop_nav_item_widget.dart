import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';

class HomeDesktopNavItemWidget extends StatefulWidget {
  final int index;
  final bool isSelected;
  final bool isExtended;
  final String iconPath;
  final String label;
  final ValueChanged<int> onSelected;

  const HomeDesktopNavItemWidget({
    super.key,
    required this.index,
    required this.isSelected,
    required this.isExtended,
    required this.iconPath,
    required this.label,
    required this.onSelected,
  });

  @override
  State<HomeDesktopNavItemWidget> createState() =>
      _HomeDesktopNavItemWidgetState();
}

class _HomeDesktopNavItemWidgetState extends State<HomeDesktopNavItemWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final activeColor = isDark
        ? AppColors.accentGoldLight
        : AppColors.primaryDark;
    final inactiveColor = isDark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
    final color = widget.isSelected ? activeColor : inactiveColor;

    final backgroundColor = widget.isSelected
        ? activeColor.withValues(alpha: isDark ? 0.16 : 0.11)
        : (_isHovered
              ? inactiveColor.withValues(alpha: 0.08)
              : Colors.transparent);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Tooltip(
        message: widget.isExtended ? '' : widget.label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => widget.onSelected(widget.index),
            borderRadius: BorderRadius.circular(14),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              padding: EdgeInsets.symmetric(
                horizontal: widget.isExtended ? 14 : 12,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(14),
                border: widget.isSelected
                    ? Border.all(
                        color: activeColor.withValues(alpha: 0.25),
                      )
                    : null,
              ),
              child: widget.isExtended
                  ? Row(
                      children: [
                        SvgPicture.asset(
                          widget.iconPath,
                          width: 22,
                          height: 22,
                          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            widget.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textTheme.labelLarge?.copyWith(
                              color: color,
                              fontWeight: widget.isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SvgPicture.asset(
                          widget.iconPath,
                          width: 22,
                          height: 22,
                          colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          widget.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: color,
                            fontWeight: widget.isSelected
                                ? FontWeight.w700
                                : FontWeight.w500,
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
