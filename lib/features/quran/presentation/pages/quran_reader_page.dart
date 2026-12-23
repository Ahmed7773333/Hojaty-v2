import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/features/quran/constants/quran_text_helper.dart';
import 'package:hojaty/config/routes/app_router.dart';
import 'package:hojaty/core/di/injector.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/snackbar_helper.dart';
import 'package:hojaty/features/quran/data/services/quran_page_share_service.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_bloc.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_event.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_state.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_asset_download_widget.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_bottom_bar_widget.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_reader_view_widget.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_top_bar_widget.dart';

class QuranReaderPage extends StatefulWidget {
  final int? initialPage;
  final int? highlightVerseIndex;

  const QuranReaderPage({
    super.key,
    this.initialPage,
    this.highlightVerseIndex,
  });

  @override
  State<QuranReaderPage> createState() => _QuranReaderPageState();
}

class _QuranReaderPageState extends State<QuranReaderPage> {
  int? _highlightPage;
  int? _highlightVerseIndex;
  bool _isSharingPage = false;

  Future<void> _shareCurrentPage() async {
    if (_isSharingPage) return;

    final state = context.read<QuranBloc>().state;
    final isDark = context.isDark;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final shareOrigin = AppShareHelper.sharePositionOriginFor(context);
    final shareText = QuranPageShareService.buildShareText(
      strings: context.strings,
      pageNumber: state.currentPage,
      isArabic: isArabic,
    );

    setState(() => _isSharingPage = true);
    try {
      await injector<QuranPageShareService>().sharePage(
        pageNumber: state.currentPage,
        qirat: state.selectedQirat,
        isDark: isDark,
        shareText: shareText,
        basePath: state.assetsPath,
        sharePositionOrigin: shareOrigin,
      );
    } catch (_) {
      if (!mounted) return;
      SnackbarHelper.showError(
        context,
        message: context.strings.shareQuranPageError,
      );
    } finally {
      if (mounted) {
        setState(() => _isSharingPage = false);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    final bloc = context.read<QuranBloc>();
    if (bloc.state.quranPages.isEmpty &&
        bloc.state.status != QuranStatus.loading) {
      bloc.add(const LoadQuranDataEvent());
    } else {
      bloc.add(const CheckQuranAssetStatusEvent());
    }
    if (widget.initialPage != null &&
        widget.initialPage! >= 1 &&
        widget.initialPage! <= 604) {
      bloc.add(JumpToPageEvent(widget.initialPage!));
      _highlightPage = widget.initialPage;
      _highlightVerseIndex = widget.highlightVerseIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return CallbackShortcuts(
      bindings: <ShortcutActivator, VoidCallback>{
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () {
          final bloc = context.read<QuranBloc>();
          final next = (bloc.state.currentPage + 1).clamp(1, 604);
          bloc.add(JumpToPageEvent(next));
        },
        const SingleActivator(LogicalKeyboardKey.arrowRight): () {
          final bloc = context.read<QuranBloc>();
          final prev = (bloc.state.currentPage - 1).clamp(1, 604);
          bloc.add(JumpToPageEvent(prev));
        },
        const SingleActivator(LogicalKeyboardKey.space): () {
          context.read<QuranBloc>().add(const ToggleOverlayEvent());
        },
        const SingleActivator(LogicalKeyboardKey.escape): () {
          if (Navigator.of(context).canPop()) {
            Navigator.of(context).pop();
          }
        },
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: isDark
              ? AppColors.mushafNightBackground
              : AppColors.mushafLightBackground,
      body: BlocListener<QuranBloc, QuranState>(
        listenWhen: (prev, curr) =>
            curr.status == QuranStatus.error &&
            curr.errorMessage != null &&
            (prev.status != curr.status ||
                prev.errorMessage != curr.errorMessage),
        listener: (context, state) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
        },
        child: BlocBuilder<QuranBloc, QuranState>(
          buildWhen: (prev, curr) {
            final prevLoading =
                prev.status == QuranStatus.loading && prev.quranPages.isEmpty;
            final currLoading =
                curr.status == QuranStatus.loading && curr.quranPages.isEmpty;
            return prevLoading != currLoading ||
                prev.assetStatus != curr.assetStatus;
          },
          builder: (context, state) {
            if (state.status == QuranStatus.loading &&
                state.quranPages.isEmpty) {
              return Center(
                child: CircularProgressIndicator(
                  color: isDark ? AppColors.accentGold : AppColors.primaryDark,
                ),
              );
            }

            if (!kDebugMode &&
                state.assetStatus != QuranAssetStatus.downloaded) {
              return const QuranAssetDownloadWidget();
            }

            return LayoutBuilder(
              builder: (context, constraints) {
                final isLandscape =
                    MediaQuery.orientationOf(context) == Orientation.landscape;
                final isTwoPageMode = isLandscape && constraints.maxWidth > 600;

                return BackdropGroup(
                  child: Stack(
                    children: [
                      BlocBuilder<QuranBloc, QuranState>(
                        buildWhen: (prev, curr) =>
                            prev.currentPage != curr.currentPage ||
                            prev.assetsPath != curr.assetsPath ||
                            prev.selectedQirat != curr.selectedQirat ||
                            prev.quranPages != curr.quranPages,
                        builder: (context, readerState) {
                          return QuranReaderViewWidget(
                            initialPage: readerState.currentPage,
                            isTwoPageMode: isTwoPageMode,
                            basePath: readerState.assetsPath,
                            qirat: readerState.selectedQirat,
                            quranPages: readerState.quranPages,
                            highlightPage: _highlightPage,
                            highlightVerseIndex: _highlightVerseIndex,
                            onPageChanged: (page) {
                              if (_highlightPage != page) {
                                setState(() {
                                  _highlightPage = null;
                                  _highlightVerseIndex = null;
                                });
                              }
                              context.read<QuranBloc>().add(
                                PageChangedEvent(page),
                              );
                            },
                            onToggleOverlay: () {
                              context.read<QuranBloc>().add(
                                const ToggleOverlayEvent(),
                              );
                            },
                          );
                        },
                      ),
                      BlocBuilder<QuranBloc, QuranState>(
                        buildWhen: (prev, curr) =>
                            prev.isOverlayVisible != curr.isOverlayVisible ||
                            prev.currentPage != curr.currentPage,
                        builder: (context, topBarState) {
                          return QuranTopBarWidget(
                            isVisible: topBarState.isOverlayVisible,
                            currentPage: topBarState.currentPage,
                            onSearchTap: () async {
                              final pageNum = await context.pushNamed<int>(
                                AppRoutes.quranSearch,
                              );
                              if (pageNum != null && context.mounted) {
                                context.read<QuranBloc>().add(
                                  JumpToPageEvent(pageNum),
                                );
                              }
                            },
                            onJuzsTap: () async {
                              final pageNum = await context.pushNamed<int>(
                                AppRoutes.quranJuzs,
                              );
                              if (pageNum != null && context.mounted) {
                                context.read<QuranBloc>().add(
                                  JumpToPageEvent(pageNum),
                                );
                              }
                            },
                            onFehresTap: () async {
                              final pageNum = await context.pushNamed<int>(
                                AppRoutes.quranFehres,
                              );
                              if (pageNum != null && context.mounted) {
                                context.read<QuranBloc>().add(
                                  JumpToPageEvent(pageNum),
                                );
                              }
                            },
                            onTafseerTap: () {
                              final currentState = context
                                  .read<QuranBloc>()
                                  .state;
                              final pageData =
                                  currentState.quranPages[currentState
                                      .currentPage];
                              context.pushNamed(
                                AppRoutes.quranTafseer,
                                extra: {
                                  'pageData': pageData,
                                  'pageNum': currentState.currentPage,
                                },
                              );
                            },
                          );
                        },
                      ),
                      BlocBuilder<QuranBloc, QuranState>(
                        buildWhen: (prev, curr) =>
                            prev.isOverlayVisible != curr.isOverlayVisible ||
                            prev.currentPage != curr.currentPage,
                        builder: (context, bottomBarState) {
                          return QuranBottomBarWidget(
                            isVisible: bottomBarState.isOverlayVisible,
                            currentPage: bottomBarState.currentPage,
                            isSharingPage: _isSharingPage,
                            onSharePageTap: _shareCurrentPage,
                            onHomeTap: () {
                              context.pop();
                            },
                            onCheckpointsTap: () async {
                              final result = await context
                                  .pushNamed<Map<String, dynamic>>(
                                    AppRoutes.quranCheckpoints,
                                  );
                              if (result != null && context.mounted) {
                                final pageNum = result['pageNum'] as int?;
                                final verseIndex = result['verseIndex'] as int?;
                                if (pageNum != null) {
                                  setState(() {
                                    _highlightPage = pageNum;
                                    _highlightVerseIndex = verseIndex;
                                  });
                                  context.read<QuranBloc>().add(
                                    JumpToPageEvent(pageNum),
                                  );
                                }
                              }
                            },
                            onListenTap: () {
                              final surah = QuranTextHelper.getSurahByPage(
                                bottomBarState.currentPage,
                              );
                              if (surah != null) {
                                context.pushNamed(
                                  AppRoutes.radio,
                                  extra: surah,
                                );
                              }
                            },
                            onQiraatTap: () {},
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    ),
  ),
);
  }
}
