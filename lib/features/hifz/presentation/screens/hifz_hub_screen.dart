import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/config/routes/app_router.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/arabic_text_normalizer.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/hifz/domain/entities/surah_journey_summary.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_cubit.dart';
import 'package:hojaty/features/hifz/presentation/cubits/hifz_hub_state.dart';
import 'package:hojaty/features/hifz/presentation/widgets/hifz_hub_header.dart';
import 'package:hojaty/features/hifz/presentation/widgets/hub/hifz_active_journey_banner.dart';
import 'package:hojaty/features/hifz/presentation/widgets/hub/hifz_surah_directory_tile.dart';
import 'package:hojaty/features/hifz/presentation/widgets/hub/hifz_surah_filter_bar.dart';
import 'package:hojaty/features/hifz/presentation/widgets/sheets/hifz_settings_sheet.dart';
import 'package:hojaty/features/quran/constants/quran_constants.dart';
import 'package:material_ui/material_ui.dart';

class HifzHubScreen extends StatefulWidget {
  const HifzHubScreen({super.key});

  @override
  State<HifzHubScreen> createState() => _HifzHubScreenState();
}

class _HifzHubScreenState extends State<HifzHubScreen> {
  @override
  void initState() {
    super.initState();
    final cubit = context.read<HifzHubCubit>();
    if (cubit.state.status == HifzHubStatus.initial) {
      cubit.load();
    }
  }

  List<SurahJourneySummary> _applyFilters(HifzHubState state) {
    final normalizedQuery =
        ArabicTextNormalizer.normalize(state.searchQuery.trim().toLowerCase());

    return state.surahs.where((summary) {
      switch (state.filter) {
        case HifzSurahFilter.all:
          break;
        case HifzSurahFilter.inProgress:
          if (!summary.isStarted || summary.isCompleted) return false;
          break;
        case HifzSurahFilter.completed:
          if (!summary.isCompleted) return false;
          break;
        case HifzSurahFilter.featured:
          if (!HifzHubState.featuredSurahIds.contains(summary.surahId)) {
            return false;
          }
          break;
        case HifzSurahFilter.juzAmma:
          if (summary.surahId < 78) return false;
          break;
        case HifzSurahFilter.juzTabarak:
          if (summary.surahId < 67 || summary.surahId > 77) return false;
          break;
      }

      if (normalizedQuery.isEmpty) return true;
      final info = QuranConstants.surahMap[summary.surahId];
      if (info == null) return false;
      final ar = ArabicTextNormalizer.normalize(info.name.toLowerCase());
      final en = info.englishName.toLowerCase();
      return ar.contains(normalizedQuery) ||
          en.contains(normalizedQuery) ||
          summary.surahId.toString() == normalizedQuery;
    }).toList(growable: false);
  }

  Future<void> _openSurahRoad(BuildContext context, int surahId) async {
    await context.read<HifzHubCubit>().openSurahJourney(surahId);
    if (!context.mounted) return;
    await context.pushNamed(AppRoutes.hifzSurahRoad, extra: surahId);
  }

  void _openSettingsSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.transparent,
      builder: (_) => const HifzSettingsSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Scaffold(
      backgroundColor:
          isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: LiquidGlassBackdrop(
        child: SafeArea(
          bottom: false,
          child: BlocBuilder<HifzHubCubit, HifzHubState>(
            builder: (context, state) {
              final filtered = _applyFilters(state);
              final active = state.activeSummary;
              final dueCount = state.allDueReviewsAsOf(DateTime.now()).length;

              return CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: HifzHubHeader(
                      streakDays: state.streakDays,
                      onOpenStorage: () => _openSettingsSheet(context),
                    ),
                  ),
                  if (state.status == HifzHubStatus.loading &&
                      state.surahs.isEmpty)
                    const SliverFillRemaining(
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else ...[
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 12.h),
                      sliver: SliverToBoxAdapter(
                        child: Column(
                          children: [
                            if (active != null) ...[
                              HifzActiveJourneyBanner(
                                summary: active,
                                globalDueReviewsCount: dueCount,
                                onOpenSurahRoad: () =>
                                    _openSurahRoad(context, active.surahId),
                              ),
                              18.ver,
                            ],
                            HifzSurahFilterBar(
                              searchQuery: state.searchQuery,
                              selectedFilter: state.filter,
                              onSearchChanged: context
                                  .read<HifzHubCubit>()
                                  .setSearchQuery,
                              onFilterChanged:
                                  context.read<HifzHubCubit>().setFilter,
                            ),
                          ],
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.fromLTRB(
                        20.w,
                        4.h,
                        20.w,
                        28.h + MediaQuery.paddingOf(context).bottom,
                      ),
                      sliver: SliverList.separated(
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => 10.ver,
                        itemBuilder: (context, index) {
                          final summary = filtered[index];
                          return HifzSurahDirectoryTile(
                            summary: summary,
                            onTap: () =>
                                _openSurahRoad(context, summary.surahId),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
