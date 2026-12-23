import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_info_tooltip_sheet.dart';
import 'package:material_ui/material_ui.dart';

class ZakatNumericField extends StatefulWidget {
  const ZakatNumericField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.tooltipText,
    this.helperText,
    this.suffixText,
    this.allowDecimal = true,
  });

  final String label;
  final double value;
  final ValueChanged<double> onChanged;
  final String? tooltipText;
  final String? helperText;
  final String? suffixText;
  final bool allowDecimal;

  @override
  State<ZakatNumericField> createState() => _ZakatNumericFieldState();
}

class _ZakatNumericFieldState extends State<ZakatNumericField> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _formatForField(widget.value));
  }

  String _formatForField(double val) {
    if (val <= 0) return '';
    return ZakatFormatters.formatNumber(val);
  }

  @override
  void didUpdateWidget(covariant ZakatNumericField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_focusNode.hasFocus && oldWidget.value != widget.value) {
      final parsedCurrent = ZakatFormatters.parseInput(_controller.text);
      if ((parsedCurrent - widget.value).abs() > 0.0001) {
        _controller.text = _formatForField(widget.value);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _showTooltip() {
    if (widget.tooltipText == null) return;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.transparent,
      builder: (_) => ZakatInfoTooltipSheet(
        title: widget.label,
        description: widget.tooltipText!,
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
                widget.label,
                style: context.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: context.colors.onSurface,
                  fontSize: 13.sp,
                ),
              ),
            ),
            if (widget.tooltipText != null)
              Semantics(
                label: context.strings.zakatFieldInfoTitle,
                button: true,
                child: IconButton(
                  onPressed: _showTooltip,
                  tooltip: context.strings.zakatFieldInfoTitle,
                  iconSize: 18.r,
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsetsDirectional.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  icon: Icon(
                    Icons.help_outline_rounded,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ),
          ],
        ),
        4.ver,
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          keyboardType: TextInputType.numberWithOptions(
            decimal: widget.allowDecimal,
          ),
          inputFormatters: [
            ZakatThousandsFormatter(allowDecimal: widget.allowDecimal),
          ],
          style: context.textTheme.bodyLarge?.copyWith(
            color: context.colors.onSurface,
            fontWeight: FontWeight.w600,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
          decoration: InputDecoration(
            hintText: '0',
            helperText: widget.helperText,
            helperMaxLines: 2,
            suffixText: widget.suffixText,
            filled: true,
            fillColor: isDark
                ? AppColors.darkBackground.withValues(alpha: 0.45)
                : AppColors.lightBackground,
            contentPadding: EdgeInsetsDirectional.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: context.colors.outline),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(color: context.colors.outline),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.r),
              borderSide: BorderSide(
                color: context.colors.primary,
                width: 1.5,
              ),
            ),
          ),
          onChanged: (raw) => widget.onChanged(ZakatFormatters.parseInput(raw)),
        ),
      ],
    );
  }
}
