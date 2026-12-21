import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_download_progress.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class HifzRecitationSetupCard extends StatelessWidget {
  final bool isDownloading;
  final bool isInitializing;
  final TilawaDownloadProgress? progress;
  final VoidCallback onDownload;

  const HifzRecitationSetupCard({
    super.key,
    required this.isDownloading,
    required this.isInitializing,
    required this.onDownload,
    this.progress,
  });

  String _stageLabel(BuildContext context) {
    final stage = progress?.stage;
    switch (stage) {
      case TilawaDownloadStage.reference:
        return context.strings.hifzSmartReciteStageReference;
      case TilawaDownloadStage.verifier:
        return context.strings.hifzSmartReciteStageVerifier;
      case TilawaDownloadStage.warmup:
        return context.strings.hifzSmartReciteStageWarmup;
      case TilawaDownloadStage.model:
      case null:
        return isInitializing
            ? context.strings.hifzSmartReciteStageWarmup
            : context.strings.hifzSmartReciteStageModel;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final busy = isDownloading || isInitializing;
    final fraction = progress?.fraction;

    return Padding(
      padding: EdgeInsets.all(20.w),
      child: LiquidGlassContainer(
        borderRadius: BorderRadius.circular(24.r),
        fallbackDecoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: AppColors.accentGold.withValues(alpha: 0.4),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(22.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.mic_rounded,
                size: 46.r,
                color: AppColors.accentGold,
              ),
              14.ver,
              Text(
                context.strings.hifzSmartReciteDownloadTitle,
                textAlign: TextAlign.center,
                style: context.textTheme.titleMedium?.copyWith(
                  color: isDark
                      ? AppColors.darkTextPrimary
                      : AppColors.lightTextPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              10.ver,
              Text(
                context.strings.hifzSmartReciteDownloadBody,
                textAlign: TextAlign.center,
                style: context.textTheme.bodyMedium?.copyWith(
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                  height: 1.5,
                ),
              ),
              20.ver,
              if (busy) ...[
                LinearProgressIndicator(
                  value: (fraction != null && fraction > 0 && !isInitializing)
                      ? fraction
                      : null,
                  color: AppColors.accentGold,
                  backgroundColor: isDark
                      ? AppColors.darkBorderUnselected
                      : AppColors.lightBorderUnselected,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                10.ver,
                Text(
                  _stageLabel(context),
                  textAlign: TextAlign.center,
                  style: context.textTheme.labelMedium?.copyWith(
                    color: AppColors.accentGold,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ] else
                CustomElevatedButton(
                  text: context.strings.hifzSmartReciteDownloadButton,
                  backgroundColor: isDark
                      ? AppColors.accentGold
                      : AppColors.primaryDark,
                  foregroundColor: isDark
                      ? AppColors.primaryDarkHeader
                      : AppColors.white,
                  height: 50.h,
                  borderRadius: 16.r,
                  onPressed: onDownload,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

