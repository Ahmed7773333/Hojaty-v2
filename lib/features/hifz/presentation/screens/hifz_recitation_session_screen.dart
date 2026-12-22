import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_recitation_route_args.dart';
import 'package:hojaty/features/hifz/domain/entities/tilawa/tilawa_passage.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_recitation_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_recitation_state.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_ayah_card.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_controls_bar.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_mistake_banner.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_setup_card.dart';
import 'package:hojaty/features/hifz/presentation/widgets/recitation/hifz_recitation_summary_sheet.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class HifzRecitationSessionScreen extends StatelessWidget {
  final HifzRecitationRouteArgs args;

  const HifzRecitationSessionScreen({
    super.key,
    required this.args,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HifzRecitationCubit>(
      create: (_) => injector<HifzRecitationCubit>()
        ..prepareForPassage(
          TilawaPassage(
            surah: args.surahId,
            fromAyah: args.day.startAyah,
            toAyah: args.day.endAyah,
          ),
        ),
      child: _HifzRecitationBody(args: args),
    );
  }
}

class _HifzRecitationBody extends StatelessWidget {
  final HifzRecitationRouteArgs args;

  const _HifzRecitationBody({required this.args});

  void _showSummarySheet(BuildContext context, HifzRecitationState state) {
    final cubit = context.read<HifzRecitationCubit>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (sheetContext) => BlocProvider<HifzRecitationCubit>.value(
        value: cubit,
        child: HifzRecitationSummarySheet(
          ayahs: args.ayahs,
          onRetry: () {
            Navigator.of(sheetContext).pop();
            cubit.resetForRetry();
          },
          onClose: () {
            Navigator.of(sheetContext).pop();
            cubit.resetForRetry();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final surahLabel = isArabic ? args.surahNameAr : args.surahNameEn;

    return BlocConsumer<HifzRecitationCubit, HifzRecitationState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == HifzRecitationStatus.summary) {
          _showSummarySheet(context, state);
        }
      },
      builder: (context, state) {
        final cubit = context.read<HifzRecitationCubit>();
        final showSetup = state.status == HifzRecitationStatus.needsDownload ||
            state.status == HifzRecitationStatus.downloading ||
            state.status == HifzRecitationStatus.initializing;
        final isListening = state.status == HifzRecitationStatus.listening;
        final latestMistake = state.latestMistake;

        return Scaffold(
          backgroundColor: isDark
              ? AppColors.darkBackground
              : AppColors.lightBackground,
          appBar: AppBar(
            backgroundColor: AppColors.transparent,
            surfaceTintColor: AppColors.transparent,
            elevation: 0,
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.strings.hifzSmartReciteTitle,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: isDark
                        ? AppColors.darkTextPrimary
                        : AppColors.lightTextPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '$surahLabel • ${context.strings.hifzDayTitle(args.day.dayNumber)}',
                  style: context.textTheme.labelSmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
          body: LiquidGlassBackdrop(
            child: Column(
              children: [
                if (state.status == HifzRecitationStatus.checkingModel)
                  const Expanded(
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (showSetup)
                  Expanded(
                    child: Center(
                      child: HifzRecitationSetupCard(
                        isDownloading:
                            state.status == HifzRecitationStatus.downloading,
                        isInitializing:
                            state.status == HifzRecitationStatus.initializing,
                        progress: state.downloadProgress,
                        onDownload: cubit.downloadAndStart,
                      ),
                    ),
                  )
                else if (state.status == HifzRecitationStatus.failure)
                  Expanded(
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(24.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.error_outline_rounded,
                              color: Theme.of(context).colorScheme.error,
                              size: 44.r,
                            ),
                            12.ver,
                            Text(
                              state.isPermissionDenied
                                  ? context.strings.hifzSmartReciteMicDenied
                                  : (state.errorMessage == 'unavailable'
                                      ? context.strings.hifzSmartReciteUnavailable
                                      : (state.errorMessage ??
                                          context.strings
                                              .hifzSmartReciteUnavailable)),
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextPrimary
                                    : AppColors.lightTextPrimary,
                              ),
                            ),
                            18.ver,
                            if (state.errorMessage != 'unavailable')
                              CustomElevatedButton(
                                text: context.strings.hifzSmartReciteRetry,
                                height: 46.h,
                                borderRadius: 14.r,
                                onPressed: () => cubit.prepareForPassage(
                                  TilawaPassage(
                                    surah: args.surahId,
                                    fromAyah: args.day.startAyah,
                                    toAyah: args.day.endAyah,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  )
                else ...[
                  if (latestMistake != null && isListening)
                    HifzRecitationMistakeBanner(mistake: latestMistake),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 20.h),
                      itemCount: args.ayahs.length,
                      separatorBuilder: (_, _) => 10.ver,
                      itemBuilder: (context, index) {
                        return HifzRecitationAyahCard(
                          ayah: args.ayahs[index],
                          currentWord: state.currentWord,
                          reachedWords: state.reachedWords,
                          activeMistakes: state.activeMistakes,
                          isBlindMode: state.isBlindMode,
                        );
                      },
                    ),
                  ),
                  HifzRecitationControlsBar(
                    isListening: isListening,
                    isBlindMode: state.isBlindMode,
                    pronunciationEnabled: state.pronunciationEnabled,
                    trackerState: state.trackerState,
                    onToggleSession: isListening
                        ? cubit.stopSession
                        : cubit.startSession,
                    onToggleBlindMode: cubit.toggleBlindMode,
                    onTogglePronunciation: cubit.togglePronunciationMode,
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

