import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hojaty/config/routes/app_router.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_backdrop.dart';
import 'package:hojaty/features/quran/constants/quran_juz_catalog.dart';
import 'package:hojaty/features/quran/data/models/quran_quarter_item_model.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_event.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_state.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_juz_filter_bar_delegate.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_juz_sliver_section_widget.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_juzs_empty_widget.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_juzs_header_widget.dart';

class QuranJuzsPage extends StatefulWidget {
  const QuranJuzsPage({super.key});

  @override
  State<QuranJuzsPage> createState() => _QuranJuzsPageState();
}

class _QuranJuzsPageState extends State<QuranJuzsPage> {
  final TextEditingController _searchController = TextEditingController();
  final Set<int> _expandedJuzs = <int>{};
  int? _selectedJuz;
  String _query = '';
  bool _isNavigating = false;

  // Snapshot of the reader position when this page opened. The reader cannot
  // change page while this route is on top, and listening to the bloc would
  // rebuild every glass section mid-pop when the reader handles the jump.
  late final int _currentReadingJuz;
  late final QuranQuarterItemModel? _activeQuarter;

  @override
  void initState() {
    super.initState();
    final bloc = context.read<QuranBloc>();
    if (bloc.state.quranPages.isEmpty &&
        bloc.state.status != QuranStatus.loading) {
      bloc.add(const LoadQuranDataEvent());
    }
    final currentPage = bloc.state.currentPage;
    _currentReadingJuz = QuranJuzCatalog.juzNumberForPage(currentPage);
    _activeQuarter = QuranJuzCatalog.activeQuarterForPage(currentPage);
    _expandedJuzs.add(_currentReadingJuz);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() {
      _query = value;
    });
  }

  void _onSearchClear() {
    _searchController.clear();
    setState(() {
      _query = '';
    });
  }

  void _onSelectJuz(int? juzNumber) {
    setState(() {
      _selectedJuz = juzNumber;
      if (juzNumber != null) {
        _expandedJuzs.add(juzNumber);
      }
    });
  }

  void _onToggleExpand(int juzNumber) {
    setState(() {
      if (_expandedJuzs.contains(juzNumber)) {
        _expandedJuzs.remove(juzNumber);
      } else {
        _expandedJuzs.add(juzNumber);
      }
    });
  }

  void _onPageSelected(int pageNumber) {
    // Guard against a second tap during the pop transition, which would pop
    // the reader route underneath as well.
    if (_isNavigating) return;
    _isNavigating = true;

    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop(pageNumber);
    } else {
      context.pushNamed(AppRoutes.quranReader, extra: pageNumber);
      _isNavigating = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final filteredJuzs = QuranJuzCatalog.filter(
      selectedJuz: _selectedJuz,
      query: _query,
    );
    final autoExpand = _selectedJuz != null || _query.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: isDark
          ? AppColors.darkBackground
          : AppColors.lightBackground,
      body: LiquidGlassBackdrop(
        child: Column(
          children: [
            QuranJuzsHeaderWidget(
              searchController: _searchController,
              onSearchChanged: _onSearchChanged,
              onSearchClear: _onSearchClear,
              hasQuery: _query.trim().isNotEmpty,
            ),
            Expanded(
              child: CustomScrollView(
                scrollCacheExtent: const ScrollCacheExtent.pixels(400),
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: QuranJuzFilterBarDelegate(
                      height: 58.h,
                      selectedJuz: _selectedJuz,
                      currentReadingJuz: _currentReadingJuz,
                      onSelectJuz: _onSelectJuz,
                    ),
                  ),
                  if (filteredJuzs.isEmpty)
                    const SliverFillRemaining(
                      hasScrollBody: false,
                      child: QuranJuzsEmptyWidget(),
                    )
                  else ...[
                    for (final juz in filteredJuzs)
                      QuranJuzSliverSectionWidget(
                        juz: juz,
                        isExpanded:
                            autoExpand || _expandedJuzs.contains(juz.juzNumber),
                        isCurrentJuz: juz.juzNumber == _currentReadingJuz,
                        activeQuarter: _activeQuarter,
                        onToggleExpand: () => _onToggleExpand(juz.juzNumber),
                        onPageSelected: _onPageSelected,
                      ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: MediaQuery.paddingOf(context).bottom + 24.h,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
