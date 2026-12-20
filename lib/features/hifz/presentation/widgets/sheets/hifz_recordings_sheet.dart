import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/utils/snackbar_helper.dart';
import 'package:hojaty/features/hifz/domain/entities/day_recording.dart';
import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_station_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_station_state.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

class HifzRecordingsSheet extends StatelessWidget {
  final DaySlice day;

  const HifzRecordingsSheet({super.key, required this.day});

  String _formatDuration(Duration d) {
    final m = d.inMinutes.toString().padLeft(2, '0');
    final s = (d.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return BlocBuilder<HifzStationCubit, HifzStationState>(
      builder: (context, state) {
        final cubit = context.read<HifzStationCubit>();
        final recordings =
            state.recordingsByDay[day.dayNumber] ?? const <DayRecording>[];
        final isRecordingThisDay =
            state.isRecording && state.recordingDayNumber == day.dayNumber;

        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.8,
          ),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(26.r)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 20.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 42.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.darkBorderUnselected
                          : AppColors.lightBorderUnselected,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  14.ver,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              context.strings.hifzMyRecordingsTitle,
                              style: context.textTheme.titleLarge?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextPrimary
                                    : AppColors.lightTextPrimary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            2.ver,
                            Text(
                              '${context.strings.hifzDayTitle(day.dayNumber)} • ${context.strings.hifzDayRangeSummary(day.startAyah, day.endAyah, day.ayahCount)}',
                              style: context.textTheme.bodySmall?.copyWith(
                                color: isDark
                                    ? AppColors.darkTextSecondary
                                    : AppColors.lightTextSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  8.ver,
                  Text(
                    context.strings.hifzMyRecordingsSubtitle,
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                  18.ver,
                  if (isRecordingThisDay) ...[
                    Text(
                      context.strings.hifzRecordingInProgress,
                      style: context.textTheme.labelLarge?.copyWith(
                        color: AppColors.accentGold,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    6.ver,
                    StreamBuilder<Duration>(
                      stream: cubit.elapsedStream,
                      initialData: Duration.zero,
                      builder: (context, snap) => Text(
                        _formatDuration(snap.data ?? Duration.zero),
                        style: context.textTheme.headlineSmall?.copyWith(
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    8.ver,
                    StreamBuilder<double>(
                      stream: cubit.amplitudeStream,
                      initialData: 0.15,
                      builder: (context, snap) {
                        final level = (snap.data ?? 0.15).clamp(0.1, 1.0);
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            for (int i = 0; i < 11; i++)
                              AnimatedContainer(
                                duration: const Duration(milliseconds: 110),
                                width: 4.w,
                                height:
                                    (10 + level * 26 * (1 - ((i - 5).abs() / 7)))
                                        .h,
                                margin: EdgeInsets.symmetric(horizontal: 2.w),
                                decoration: BoxDecoration(
                                  color: AppColors.accentGold,
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    14.ver,
                  ],
                  InkWell(
                    onTap: () async {
                      if (isRecordingThisDay) {
                        await cubit.stopRecordingForDay();
                      } else {
                        final ok =
                            await cubit.startRecordingForDay(day.dayNumber);
                        if (!ok && context.mounted) {
                          SnackbarHelper.showError(
                            context,
                            message: context.strings.hifzMicPermissionDenied,
                          );
                        }
                      }
                    },
                    borderRadius: BorderRadius.circular(40.r),
                    child: Container(
                      width: 68.r,
                      height: 68.r,
                      decoration: BoxDecoration(
                        color: isRecordingThisDay
                            ? Theme.of(context).colorScheme.error
                            : (isDark
                                ? AppColors.accentGold
                                : AppColors.primaryDark),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isRecordingThisDay
                            ? Icons.stop_rounded
                            : Icons.mic_rounded,
                        color: isRecordingThisDay
                            ? AppColors.white
                            : (isDark
                                ? AppColors.primaryDarkHeader
                                : AppColors.white),
                        size: 32.r,
                      ),
                    ),
                  ),
                  8.ver,
                  Text(
                    isRecordingThisDay
                        ? context.strings.hifzStopRecording
                        : context.strings.hifzStartRecording,
                    style: context.textTheme.labelLarge?.copyWith(
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.lightTextPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  12.ver,
                  OutlinedButton.icon(
                    onPressed: () => cubit.togglePlayDay(
                      day.dayNumber,
                      isArabic: isArabic,
                    ),
                    icon: Icon(
                      state.playingDayNumber == day.dayNumber &&
                              state.isAudioPlaying
                          ? Icons.pause_rounded
                          : Icons.headphones_rounded,
                      color: AppColors.accentGold,
                      size: 18.r,
                    ),
                    label: Text(
                      context.strings.hifzCompareWithReciter,
                      style: context.textTheme.labelMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  14.ver,
                  if (recordings.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      child: Text(
                        context.strings.hifzNoRecordingsYet,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? AppColors.darkTextMuted
                              : AppColors.lightTextMuted,
                        ),
                      ),
                    )
                  else
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: recordings.length,
                        separatorBuilder: (_, _) => 8.ver,
                        itemBuilder: (context, index) {
                          final rec = recordings[index];
                          final isPlaying =
                              state.playingRecordingPath == rec.filePath;
                          final formattedDate = DateFormat('yyyy/MM/dd HH:mm')
                              .format(rec.createdAt);

                          return Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 10.h,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkCardUnselected
                                  : AppColors.lightBackground,
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () => cubit
                                      .toggleRecordingPlayback(rec.filePath),
                                  icon: Icon(
                                    isPlaying
                                        ? Icons.pause_circle_filled_rounded
                                        : Icons.play_circle_filled_rounded,
                                    color: AppColors.accentGold,
                                    size: 32.r,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${context.strings.hifzRecordingClipLabel(recordings.length - index)} • ${rec.formattedDuration}',
                                        style: context.textTheme.titleSmall
                                            ?.copyWith(
                                          color: isDark
                                              ? AppColors.darkTextPrimary
                                              : AppColors.lightTextPrimary,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        formattedDate,
                                        style: context.textTheme.labelSmall
                                            ?.copyWith(
                                          color: isDark
                                              ? AppColors.darkTextSecondary
                                              : AppColors.lightTextSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  onPressed: () {
                                    SharePlus.instance.share(
                                      ShareParams(
                                        files: [XFile(rec.filePath)],
                                        sharePositionOrigin: AppShareHelper
                                            .sharePositionOriginFor(context),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.share_outlined),
                                ),
                                IconButton(
                                  onPressed: () => cubit.deleteRecording(rec),
                                  icon: Icon(
                                    Icons.delete_outline_rounded,
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

