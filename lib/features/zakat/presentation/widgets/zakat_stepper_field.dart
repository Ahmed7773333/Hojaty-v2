import 'package:flutter/services.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_info_tooltip_sheet.dart';
import 'package:material_ui/material_ui.dart';

class ZakatStepperField extends StatelessWidget {
  const ZakatStepperField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 100000,
    this.tooltipText,
  });

  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final String? tooltipText;

  void _showTooltip(BuildContext context) {
    if (tooltipText == null) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.transparent,
      builder: (_) => ZakatInfoTooltipSheet(
        title: label,
        description: tooltipText!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.colors.onSurface,
                  fontSize: 13.sp,
                ),
              ),
            ),
            if (tooltipText != null)
              IconButton(
                onPressed: () => _showTooltip(context),
                tooltip: context.strings.zakatFieldInfoTitle,
                iconSize: 18.r,
                visualDensity: VisualDensity.compact,
                icon: Icon(
                  Icons.help_outline_rounded,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
              ),
          ],
        ),
        8.ver,
        Container(
          padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.darkBackground.withValues(alpha: 0.45)
                : AppColors.lightBackground,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: context.colors.outline),
          ),
          child: Row(
            children: [
              IconButton.filledTonal(
                onPressed: value > min
                    ? () {
                        HapticFeedback.lightImpact();
                        onChanged(value - 1);
                      }
                    : null,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: const Icon(Icons.remove_rounded),
              ),
              Expanded(
                child: Text(
                  value.toString(),
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineMedium?.copyWith(
                    color: context.colors.onSurface,
                    fontWeight: FontWeight.w800,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ),
              IconButton.filledTonal(
                onPressed: value < max
                    ? () {
                        HapticFeedback.lightImpact();
                        onChanged(value + 1);
                      }
                    : null,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
