import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/config/routes/app_router.dart';
import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/hifz/domain/entities/day_slice.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_ayah_content.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_recitation_route_args.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_station_route_args.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_state.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_station_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_station_state.dart';
import 'package:hojaty/features/hifz/presentation/widgets/sheets/hifz_ayah_tafsir_sheet.dart';
import 'package:hojaty/features/hifz/presentation/widgets/sheets/hifz_recordings_sheet.dart';
import 'package:hojaty/features/hifz/presentation/widgets/station/hifz_day_ayah_card.dart';
import 'package:hojaty/features/hifz/presentation/widgets/station/hifz_day_checklist_tile.dart';
import 'package:hojaty/features/hifz/presentation/widgets/station/hifz_day_section_header.dart';
import 'package:hojaty/features/hifz/presentation/widgets/station/hifz_scoped_mushaf_view.dart';
import 'package:hojaty/features/hifz/presentation/widgets/station/hifz_smart_recite_launch_button.dart';
import 'package:hojaty/features/hifz/presentation/widgets/station/hifz_station_tab_selector.dart';
import 'package:hojaty/shared/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

class HifzStationScreen extends StatelessWidget {
  final HifzStationRouteArgs args;

  const HifzStationScreen({super.key, required this.args});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HifzStationCubit>(
      create: (_) => injector<HifzStationCubit>()
        ..loadStation(
          surahId: args.surahId,
          station: args.station,
          initialDayNumber: args.initialDayNumber,
        ),
      child: _HifzStationBody(args: args),
    );
  }
}

class _HifzStationBody extends StatelessWidget {
  final HifzStationRouteArgs args;

  const _HifzStationBody({required this.args});

  void _openTafsir(BuildContext context, HifzAyahContent ayah) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => HifzAyahTafsirSheet(ayah: ayah),
    );
  }

  void _openRecordings(BuildContext context, DaySlice day) {
    final stationCubit = context.read<HifzStationCubit>();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => BlocProvider<HifzStationCubit>.value(
        value: stationCubit,
        child: HifzRecordingsSheet(day: day),
      ),
    );
  }

  void _openSmartRecite(
    BuildContext context,
    DaySlice day,
    List<HifzAyahContent> ayahs,
  ) {
    if (ayahs.isEmpty) return;
    context.pushNamed<void>(
      AppRoutes.hifzRecitation,
      extra: HifzRecitationRouteArgs(
        surahId: args.surahId,
        surahNameAr: ayahs.first.surahNameAr,
        surahNameEn: ayahs.first.surahNameEn,
        day: day,
        ayahs: ayahs,
      ),
    );
  }

  void _shareAyah(BuildContext context, HifzAyahContent ayah, bool isArabic) {
    final surahLabel = isArabic ? ayah.surahNameAr : ayah.surahNameEn;
    SharePlus.instance.share(
      ShareParams(
        text: '${ayah.shareableText}\n— سورة $surahLabel (${ayah.ayahNumber})',
        sharePositionOrigin: AppShareHelper.sharePositionOriginFor(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final station = args.station;

    return BlocBuilder<HifzHubCubit, HifzHubState>(
      builder: (context, hubState) {
        final summary = hubState.summaryForSurah(args.surahId);
        final completedSet =
            summary?.completedDaysByNumber.keys.toSet() ?? const <int>{};
        final doneInStation = summary?.completedDaysInStation(station.index) ?? 0;
        final isStationDone = doneInStation >= station.totalDays;

        return BlocBuilder<HifzStationCubit, HifzStationState>(
          builder: (context, state) {
            final stationCubit = context.read<HifzStationCubit>();
            final hubCubit = context.read<HifzHubCubit>();
            final selectedMushafDay = station.days.isNotEmpty
                ? station.days[
                    state.selectedMushafDayIndex.clamp(
                      0,
                      station.days.length - 1,
                    )
                  ]
                : null;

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
                      station.localizedTitle(isArabic),
                      style: context.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextPrimary
                            : AppColors.lightTextPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      context.strings.hifzStationSubtitle(
                        station.startAyah,
                        station.endAyah,
                        station.firstDayNumber,
                        station.lastDayNumber,
                      ),
                      style: context.textTheme.labelSmall?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ],
                ),
                actions: [
                  Center(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentGold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: Text(
                        '$doneInStation/${station.totalDays}',
                        style: context.textTheme.labelMedium?.copyWith(
                          color: AppColors.accentGold,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      SharePlus.instance.share(
                        ShareParams(
                          text:
                              '${station.localizedTitle(isArabic)} ($doneInStation/${station.totalDays})',
                          sharePositionOrigin:
                              AppShareHelper.sharePositionOriginFor(context),
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.share_outlined,
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.lightTextPrimary,
                    ),
                  ),
                ],
              ),
              body: LiquidGlassBackdrop(
                child: Column(
                  children: [
                    HifzStationTabSelector(
                      selectedIndex: state.selectedTabIndex,
                      onChanged: stationCubit.setTabIndex,
                    ),
                    if (state.status == HifzStationStatus.loading)
                      const Expanded(
                        child: Center(child: CircularProgressIndicator()),
                      )
                    else if (state.selectedTabIndex == 0)
                      Expanded(
                        child: ListView(
                          padding: EdgeInsets.fromLTRB(
                            16.w,
                            6.h,
                            16.w,
                            24.h + MediaQuery.paddingOf(context).bottom,
                          ),
                          children: [
                            for (final day in station.days) ...[
                              HifzDaySectionHeader(
                                day: day,
                                isCompleted: completedSet.contains(
                                  day.dayNumber,
                                ),
                                isPlaying:
                                    state.playingDayNumber == day.dayNumber &&
                                        state.isAudioPlaying,
                                isLoading:
                                    state.playingDayNumber == day.dayNumber &&
                                        state.isAudioLoading,
                                repeatCount: state.repeatCount,
                                isHidden: state.hiddenDays.contains(
                                  day.dayNumber,
                                ),
                                recordingCount: state.recordingCountForDay(
                                  day.dayNumber,
                                ),
                                onTogglePlay: () => stationCubit.togglePlayDay(
                                  day.dayNumber,
                                  isArabic: isArabic,
                                ),
                                onCycleRepeat: stationCubit.cycleRepeatMode,
                                onToggleHide: () =>
                                    stationCubit.toggleHideDay(day.dayNumber),
                                onOpenRecordings: () =>
                                    _openRecordings(context, day),
                                onToggleCompleted: () =>
                                    hubCubit.toggleDayCompleted(
                                  surahId: args.surahId,
                                  stationIndex: station.index,
                                  dayNumber: day.dayNumber,
                                  ayahCount: day.ayahCount,
                                ),
                              ),
                              10.ver,
                              HifzSmartReciteLaunchButton(
                                onPressed: (state.ayahsByDay[day.dayNumber] ??
                                            const <HifzAyahContent>[])
                                        .isEmpty
                                    ? null
                                    : () => _openSmartRecite(
                                          context,
                                          day,
                                          state.ayahsByDay[day.dayNumber] ??
                                              const <HifzAyahContent>[],
                                        ),
                              ),
                              10.ver,
                              for (final ayah in (state.ayahsByDay[day.dayNumber] ??
                                  const <HifzAyahContent>[])) ...[
                                HifzDayAyahCard(
                                  ayah: ayah,
                                  isActivePlaying:
                                      state.activeGlobalAyahId ==
                                              ayah.globalAyahId &&
                                          state.isAudioPlaying,
                                  isMasked: state.hiddenDays
                                          .contains(day.dayNumber) &&
                                      !state.revealedGlobalAyahs
                                          .contains(ayah.globalAyahId),
                                  onTapCard: () {
                                    if (state.hiddenDays
                                        .contains(day.dayNumber)) {
                                      stationCubit.toggleRevealAyah(
                                        ayah.globalAyahId,
                                      );
                                    }
                                  },
                                  onPlayAyah: () => stationCubit.playSingleAyah(
                                    ayah,
                                    dayNumber: day.dayNumber,
                                    isArabic: isArabic,
                                  ),
                                  onOpenTafsir: () =>
                                      _openTafsir(context, ayah),
                                  onShareAyah: () =>
                                      _shareAyah(context, ayah, isArabic),
                                ),
                                10.ver,
                              ],
                              8.ver,
                            ],
                          ],
                        ),
                      )
                    else if (state.selectedTabIndex == 1 &&
                        selectedMushafDay != null)
                      Expanded(
                        child: HifzScopedMushafView(
                          day: selectedMushafDay,
                          dayIndex: state.selectedMushafDayIndex,
                          totalDaysInStation: station.days.length,
                          ayahs: state.ayahsByDay[selectedMushafDay.dayNumber] ??
                              const [],
                          activeGlobalAyahId: state.activeGlobalAyahId,
                          isHidden: state.hiddenDays
                              .contains(selectedMushafDay.dayNumber),
                          revealedGlobalAyahs: state.revealedGlobalAyahs,
                          isPlaying: state.playingDayNumber ==
                                  selectedMushafDay.dayNumber &&
                              state.isAudioPlaying,
                          onPreviousDay: () => stationCubit.setMushafDayIndex(
                            state.selectedMushafDayIndex - 1,
                          ),
                          onNextDay: () => stationCubit.setMushafDayIndex(
                            state.selectedMushafDayIndex + 1,
                          ),
                          onTogglePlay: () => stationCubit.togglePlayDay(
                            selectedMushafDay.dayNumber,
                            isArabic: isArabic,
                          ),
                          onToggleHide: () => stationCubit
                              .toggleHideDay(selectedMushafDay.dayNumber),
                          onTapAyah: stationCubit.toggleRevealAyah,
                          onStartSmartRecite: (state.ayahsByDay[
                                          selectedMushafDay.dayNumber] ??
                                      const <HifzAyahContent>[])
                                  .isEmpty
                              ? null
                              : () => _openSmartRecite(
                                    context,
                                    selectedMushafDay,
                                    state.ayahsByDay[
                                            selectedMushafDay.dayNumber] ??
                                        const <HifzAyahContent>[],
                                  ),
                        ),
                      )
                    else
                      Expanded(
                        child: Column(
                          children: [
                            Expanded(
                              child: ListView.separated(
                                padding: EdgeInsets.fromLTRB(
                                  16.w,
                                  8.h,
                                  16.w,
                                  16.h,
                                ),
                                itemCount: station.days.length,
                                separatorBuilder: (_, _) => 10.ver,
                                itemBuilder: (context, index) {
                                  final day = station.days[index];
                                  return HifzDayChecklistTile(
                                    day: day,
                                    isCompleted: completedSet.contains(
                                      day.dayNumber,
                                    ),
                                    onToggleCompleted: () =>
                                        hubCubit.toggleDayCompleted(
                                      surahId: args.surahId,
                                      stationIndex: station.index,
                                      dayNumber: day.dayNumber,
                                      ayahCount: day.ayahCount,
                                    ),
                                    onOpenDay: () {
                                      stationCubit.setMushafDayIndex(index);
                                      stationCubit.setTabIndex(0);
                                    },
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.fromLTRB(
                                16.w,
                                8.h,
                                16.w,
                                16.h + MediaQuery.paddingOf(context).bottom,
                              ),
                              child: CustomElevatedButton(
                                text: isStationDone
                                    ? context.strings.hifzUnmarkStationComplete
                                    : context.strings.hifzMarkStationComplete,
                                backgroundColor: isStationDone
                                    ? AppColors.darkSurface
                                    : (isDark
                                        ? AppColors.accentGold
                                        : AppColors.primaryDark),
                                textStyle: TextStyle(color:  isStationDone
                                    ? AppColors.white
                                    : (isDark
                                        ? AppColors.primaryDarkHeader
                                        : AppColors.white)),
                                height: 48.h,
                                borderRadius: 16.r,
                                onPressed: () =>
                                    hubCubit.toggleStationCompleted(
                                  surahId: args.surahId,
                                  stationIndex: station.index,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}

