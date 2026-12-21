import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class HifzRecitationControlsBar extends StatelessWidget {
  final bool isListening;
  final bool isBlindMode;
  final bool pronunciationEnabled;
  final String trackerState;
  final VoidCallback onToggleSession;
  final VoidCallback onToggleBlindMode;
  final VoidCallback onTogglePronunciation;

  const HifzRecitationControlsBar({
    super.key,
    required this.isListening,
    required this.isBlindMode,
    required this.pronunciationEnabled,
    required this.trackerState,
    required this.onToggleSession,
    required this.onToggleBlindMode,
    required this.onTogglePronunciation,
  });

  String _trackerLabel(BuildContext context) {
    if (!isListening) return context.strings.hifzSmartReciteReady;
    switch (trackerState) {
      case 'locked':
        return context.strings.hifzSmartReciteListening;
      case 'ambiguous':
        return context.strings.hifzSmartReciteAmbiguous;
      case 'lost':
        return context.strings.hifzSmartReciteLost;
      default:
        return context.strings.hifzSmartReciteAcquiring;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final errorColor = Theme.of(context).colorScheme.error;

    return Container(
      padding: EdgeInsets.fromLTRB(
        16.w,
        12.h,
        16.w,
        16.h + MediaQuery.paddingOf(context).bottom,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        border: Border(
          top: BorderSide(
            color: isDark
                ? AppColors.darkBorderUnselected
                : AppColors.lightBorderUnselected,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 8.r,
                height: 8.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isListening
                      ? (trackerState == 'locked'
                          ? AppColors.accentGold
                          : errorColor)
                      : AppColors.lightTextMuted,
                ),
              ),
              8.hor,
              Expanded(
                child: Text(
                  _trackerLabel(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              FilterChip(
                selected: isBlindMode,
                onSelected: (_) => onToggleBlindMode(),
                selectedColor: AppColors.accentGold.withValues(alpha: 0.22),
                label: Text(
                  isBlindMode
                      ? context.strings.hifzSmartReciteBlindMode
                      : context.strings.hifzSmartReciteFollowMode,
                  style: context.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                  ),
                ),
              ),
            ],
          ),
          8.ver,
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            activeThumbColor: AppColors.accentGold,
            title: Text(
              context.strings.hifzSmartRecitePronunciationToggle,
              style: context.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: isDark
                    ? AppColors.darkTextPrimary
                    : AppColors.lightTextPrimary,
              ),
            ),
            subtitle: Text(
              context.strings.hifzSmartRecitePronunciationHint,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelSmall?.copyWith(
                color: isDark
                    ? AppColors.darkTextSecondary
                    : AppColors.lightTextSecondary,
              ),
            ),
            value: pronunciationEnabled,
            onChanged: isListening ? null : (_) => onTogglePronunciation(),
          ),
          10.ver,
          CustomElevatedButton(
            text: isListening
                ? context.strings.hifzSmartReciteStop
                : context.strings.hifzSmartReciteStart,
            backgroundColor: isListening
                ? errorColor
                : (isDark ? AppColors.accentGold : AppColors.primaryDark),
            foregroundColor: isListening
                ? AppColors.white
                : (isDark ? AppColors.primaryDarkHeader : AppColors.white),
            height: 50.h,
            borderRadius: 16.r,
            onPressed: onToggleSession,
          ),
        ],
      ),
    );
  }
}

