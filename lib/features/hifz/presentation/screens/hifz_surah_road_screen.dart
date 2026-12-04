import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/config/routes/app_router.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_station_route_args.dart';
import 'package:hojaty/features/hifz/domain/entities/station_road.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_state.dart';
import 'package:hojaty/features/hifz/presentation/widgets/hifz_reciter_picker_sheet.dart';
import 'package:hojaty/features/hifz/presentation/widgets/road/hifz_road_actions_section.dart';
import 'package:hojaty/features/hifz/presentation/widgets/road/hifz_road_hero_card.dart';
import 'package:hojaty/features/hifz/presentation/widgets/road/hifz_road_stats_strip.dart';
import 'package:hojaty/features/hifz/presentation/widgets/road/hifz_station_road_card.dart';
import 'package:hojaty/features/hifz/presentation/widgets/road/hifz_today_review_card.dart';
import 'package:hojaty/features/hifz/presentation/widgets/sheets/hifz_settings_sheet.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';
import 'package:material_ui/material_ui.dart';

class HifzSurahRoadScreen extends StatelessWidget {
  final int surahId;

  const HifzSurahRoadScreen({super.key, required this.surahId});

  void _openStation(
    BuildContext context, {
    required StationRoad station,
    int? initialDayNumber,
  }) {
    context.pushNamed(
      AppRoutes.hifzStation,
      extra: HifzStationRouteArgs(
        surahId: surahId,
        station: station,
        initialDayNumber: initialDayNumber,
      ),
    );
  }

  void _openSettings(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => const HifzSettingsSheet(),
    );
  }

  void _openReciterPicker(BuildContext context, String selectedReciterId) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.transparent,
      builder: (_) => HifzReciterPickerSheet(
        selectedReciterId: selectedReciterId,
        onSelect: context.read<HifzHubCubit>().setReciter,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final surahInfo = QuranConstants.surahMap[surahId];
    final surahName = isArabic
        ? (surahInfo?.name ?? '')
        : (surahInfo?.englishName ?? '');

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: LiquidGlassBackdrop(
        child: SafeArea(
          bottom: false,
          child: BlocBuilder<HifzHubCubit, HifzHubState>(
            builder: (context, state) {
              final summary = state.summaryForSurah(surahId);
              if (summary == null) {
                return const Center(child: CircularProgressIndicator());
              }

              final now = DateTime.now();
              final dueReviews = summary.dueReviewsAsOf(now);
              final retention = summary.retentionPercentAsOf(now);
              final nextDay = summary.nextUncompletedDay;
              final primaryLabel = summary.completedDaysCount > 0 &&
                      nextDay != null
                  ? context.strings.hifzContinueDayAction(nextDay)
                  : context.strings.hifzStartSurahAction;

              return CustomScrollView(
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: AppColors.transparent,
                    surfaceTintColor: AppColors.transparent,
                    elevation: 0,
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.strings.hifzMemorizeSurahHeading(surahName),
                          style: context.textTheme.titleMedium?.copyWith(
                            color: isDark
                                ? AppColors.darkTextPrimary
                                : AppColors.lightTextPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          context.strings.hifzSurahPlanSubtitle(
                            summary.totalDays,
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
                      IconButton(
                        onPressed: () => _openSettings(context),
                        icon: Icon(
                          state.reminderSettings.dailyReminderEnabled
                              ? Icons.notifications_active_rounded
                              : Icons.notifications_none_rounded,
                          color: AppColors.accentGold,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _openSettings(context),
                        icon: Icon(
                          Icons.settings_outlined,
                          color: isDark
                              ? AppColors.darkTextPrimary
                              : AppColors.lightTextPrimary,
                        ),
                      ),
                    ],
                  ),
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      20.w,
                      8.h,
                      20.w,
                      28.h + MediaQuery.paddingOf(context).bottom,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        HifzRoadHeroCard(
                          progressFraction: summary.progressFraction,
                          progressPercent: summary.progressPercent,
                          retentionPercent: retention,
                        ),
                        14.ver,
                        HifzRoadStatsStrip(
                          completedDays: summary.completedDaysCount,
                          totalDays: summary.totalDays,
                          stationsCount: summary.road.stationCount,
                        ),
                        16.ver,
                        HifzRoadActionsSection(
                          primaryLabel: primaryLabel,
                          reciterName: state.selectedReciter.localizedName(
                            isArabic,
                          ),
                          isPlayingFullSurah:
                              state.playingFullSurahId == surahId,
                          isLoadingFullSurah: state.isLoadingFullSurah,
                          onPrimaryTap: () {
                            final targetDay = nextDay ?? 1;
                            final targetStation =
                                summary.road.stationForDay(targetDay) ??
                                    summary.road.stations.first;
                            _openStation(
                              context,
                              station: targetStation,
                              initialDayNumber: targetDay,
                            );
                          },
                          onToggleFullSurah: () => context
                              .read<HifzHubCubit>()
                              .toggleFullSurahPlayback(surahId),
                          onPickReciter: () => _openReciterPicker(
                            context,
                            state.selectedReciter.id,
                          ),
                        ),
                        16.ver,
                        HifzTodayReviewCard(
                          road: summary.road,
                          dueReviews: dueReviews,
                          onOpenReviewDay: (entry) {
                            final st =
                                summary.road.stationForDay(entry.dayNumber);
                            if (st != null) {
                              _openStation(
                                context,
                                station: st,
                                initialDayNumber: entry.dayNumber,
                              );
                            }
                          },
                          onMarkReviewed: (entry) => context
                              .read<HifzHubCubit>()
                              .markDayReviewed(
                                surahId: surahId,
                                dayNumber: entry.dayNumber,
                                recalled: true,
                              ),
                        ),
                        18.ver,
                        for (final station in summary.road.stations) ...[
                          HifzStationRoadCard(
                            station: station,
                            completedDays: summary.completedDaysInStation(
                              station.index,
                            ),
                            onTap: () =>
                                _openStation(context, station: station),
                          ),
                          10.ver,
                        ],
                      ]),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
