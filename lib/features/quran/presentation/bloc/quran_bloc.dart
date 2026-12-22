import 'dart:async';
import 'dart:isolate';
import 'package:flutter/foundation.dart';
import 'package:hojaty/features/quran/domain/entities/qirat_type.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/play_asset_delivery_service.dart';
import 'package:hojaty/features/quran/constants/quran_text_helper.dart';
import 'package:hojaty/features/quran/data/models/page_data_model.dart';
import 'package:hojaty/features/quran/data/models/quran_search_result_model.dart';
import 'package:hojaty/features/quran/domain/usecases/get_all_last_pages_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/get_last_read_page_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/get_quran_pages_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/get_selected_qirat_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/save_last_read_page_usecase.dart';
import 'package:hojaty/features/quran/domain/usecases/save_selected_qirat_usecase.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_event.dart';
import 'package:hojaty/features/quran/presentation/bloc/quran_state.dart';

class QuranBloc extends Bloc<QuranEvent, QuranState> {
  final GetQuranPagesUseCase getQuranPagesUseCase;
  final GetLastReadPageUseCase getLastReadPageUseCase;
  final GetAllLastPagesUseCase getAllLastPagesUseCase;
  final SaveLastReadPageUseCase saveLastReadPageUseCase;
  final GetSelectedQiratUseCase getSelectedQiratUseCase;
  final SaveSelectedQiratUseCase saveSelectedQiratUseCase;

  StreamSubscription<AssetPackInfo>? _progressSubscription;
  List<_SearchableVerse>? _searchIndex;
  Future<List<_SearchableVerse>>? _searchIndexFuture;
  int _searchRequestId = 0;

  QuranBloc({
    required this.getQuranPagesUseCase,
    required this.getLastReadPageUseCase,
    required this.getAllLastPagesUseCase,
    required this.saveLastReadPageUseCase,
    required this.getSelectedQiratUseCase,
    required this.saveSelectedQiratUseCase,
  }) : super(const QuranState()) {
    on<LoadQuranMetadataEvent>(_onLoadQuranMetadata);
    on<LoadQuranDataEvent>(_onLoadQuranData);
    on<ToggleOverlayEvent>(_onToggleOverlay);
    on<JumpToPageEvent>(_onJumpToPage);
    on<PageChangedEvent>(_onPageChanged);
    on<SearchQuranEvent>(_onSearchQuran);
    on<SelectQiratEvent>(_onSelectQirat);
    on<CheckQuranAssetStatusEvent>(_onCheckQuranAssetStatus);
    on<StartDownloadQuranAssetEvent>(_onStartDownloadQuranAsset);
    on<CancelDownloadQuranAssetEvent>(_onCancelDownloadQuranAsset);
    on<DeleteQuranAssetEvent>(_onDeleteQuranAsset);
    on<AssetDownloadProgressUpdatedEvent>(_onAssetDownloadProgressUpdated);
  }

  Future<void> _onLoadQuranMetadata(
    LoadQuranMetadataEvent event,
    Emitter<QuranState> emit,
  ) async {
    try {
      final selectedQirat = await getSelectedQiratUseCase();
      final allLastPages = await getAllLastPagesUseCase();
      final lastPage = allLastPages[selectedQirat] ?? 1;
      emit(
        state.copyWith(
          selectedQirat: selectedQirat,
          qiratLastPages: allLastPages,
          currentPage: lastPage,
        ),
      );
      add(const CheckQuranAssetStatusEvent());
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }

  Future<void> _onLoadQuranData(
    LoadQuranDataEvent event,
    Emitter<QuranState> emit,
  ) async {
    emit(state.copyWith(status: QuranStatus.loading, clearError: true));
    try {
      final pagesList = await getQuranPagesUseCase();
      final hasMetadata = state.qiratLastPages.isNotEmpty;
      final selectedQirat = hasMetadata
          ? state.selectedQirat
          : await getSelectedQiratUseCase();
      final allLastPages = hasMetadata
          ? state.qiratLastPages
          : await getAllLastPagesUseCase();
      final lastPage = hasMetadata
          ? state.currentPage
          : (allLastPages[selectedQirat] ?? 1);

      final Map<int, PageDataModel> pagesMap = {
        for (final page in pagesList) page.pageNumber ?? 0: page,
      };
      _searchIndex = null;
      _searchIndexFuture = null;

      emit(
        state.copyWith(
          status: QuranStatus.loaded,
          quranPages: pagesMap,
          currentPage: lastPage,
          selectedQirat: selectedQirat,
          qiratLastPages: allLastPages,
        ),
      );
      if (!hasMetadata) {
        add(const CheckQuranAssetStatusEvent());
      }
    } catch (e) {
      emit(
        state.copyWith(status: QuranStatus.error, errorMessage: e.toString()),
      );
    }
  }

  void _onToggleOverlay(ToggleOverlayEvent event, Emitter<QuranState> emit) {
    emit(state.copyWith(isOverlayVisible: !state.isOverlayVisible));
  }

  Future<void> _onJumpToPage(
    JumpToPageEvent event,
    Emitter<QuranState> emit,
  ) async {
    final updatedLastPages = Map<QiratType, int>.from(state.qiratLastPages);
    updatedLastPages[state.selectedQirat] = event.pageNumber;
    emit(state.copyWith(
      currentPage: event.pageNumber,
      qiratLastPages: updatedLastPages,
    ));
    await saveLastReadPageUseCase(event.pageNumber, qirat: state.selectedQirat);
  }

  Future<void> _onPageChanged(
    PageChangedEvent event,
    Emitter<QuranState> emit,
  ) async {
    final updatedLastPages = Map<QiratType, int>.from(state.qiratLastPages);
    updatedLastPages[state.selectedQirat] = event.pageNumber;
    emit(state.copyWith(
      currentPage: event.pageNumber,
      qiratLastPages: updatedLastPages,
    ));
    await saveLastReadPageUseCase(event.pageNumber, qirat: state.selectedQirat);
  }

  static List<_SearchableVerse> _buildSearchIndexFromPages(
    List<PageDataModel> pages,
  ) {
    final index = <_SearchableVerse>[];

    for (final page in pages) {
      final versesEmaly = page.versesContentEmaly ?? [];
      final versesContent = page.versesContent ?? [];
      final versesNumbers = page.versesNumbers ?? [];
      final surahsNames = page.surahsNames ?? [];
      final surahsNumbers = page.surahsNumber ?? [];
      final tafseers = page.tafseer ?? [];

      for (int i = 0; i < versesEmaly.length; i++) {
        final verseEmaly = versesEmaly[i];
        final surahName = (i < surahsNames.length)
            ? surahsNames[i]
            : (surahsNames.isNotEmpty ? surahsNames.last : '');
        final verseContent = (i < versesContent.length)
            ? versesContent[i]
            : verseEmaly;
        final verseNum = (i < versesNumbers.length)
            ? versesNumbers[i]
            : (i + 1);
        final surahNum = (i < surahsNumbers.length) ? surahsNumbers[i] : 1;
        final tafseer = (i < tafseers.length) ? tafseers[i] : '';

        index.add(
          _SearchableVerse(
            surahNum: surahNum,
            verseNum: verseNum,
            pageNum: page.pageNumber ?? 1,
            surahName: surahName,
            content: verseContent,
            tafseer: tafseer,
            normalizedText: QuranTextHelper.normalizeArabic(verseEmaly),
          ),
        );
      }
    }

    return index;
  }

  Future<List<_SearchableVerse>> _ensureSearchIndex() async {
    final existing = _searchIndex;
    if (existing != null && existing.isNotEmpty) return existing;

    final pagesSnapshot = state.quranPages.values.toList(growable: false);
    final pending = _searchIndexFuture ??= Isolate.run(
      () => _buildSearchIndexFromPages(pagesSnapshot),
    );
    try {
      final built = await pending;
      if (identical(_searchIndexFuture, pending)) {
        _searchIndex = built;
        _searchIndexFuture = null;
      }
      return built;
    } catch (_) {
      if (identical(_searchIndexFuture, pending)) {
        _searchIndexFuture = null;
      }
      rethrow;
    }
  }

  Future<void> _onSearchQuran(
    SearchQuranEvent event,
    Emitter<QuranState> emit,
  ) async {
    final requestId = ++_searchRequestId;
    final query = event.query.trim();
    if (query.isEmpty || state.quranPages.isEmpty) {
      emit(state.copyWith(searchResults: const [], searchMentionCount: 0));
      return;
    }

    final index = await _ensureSearchIndex();
    if (isClosed || requestId != _searchRequestId) return;

    final normalizedQuery = QuranTextHelper.normalizeArabic(query);
    if (normalizedQuery.isEmpty) {
      emit(state.copyWith(searchResults: const [], searchMentionCount: 0));
      return;
    }

    final List<QuranSearchResultModel> results = [];
    int totalMentions = 0;

    for (final item in index) {
      final occurrences = QuranTextHelper.countOccurrences(
        item.normalizedText,
        normalizedQuery,
      );
      if (occurrences > 0) {
        totalMentions += occurrences;
        results.add(
          QuranSearchResultModel(
            surahNum: item.surahNum,
            verseNum: item.verseNum,
            pageNum: item.pageNum,
            surahName: item.surahName,
            content: item.content,
            tafseer: item.tafseer,
          ),
        );
      }
    }

    emit(state.copyWith(searchResults: results, searchMentionCount: totalMentions));
  }

  Future<void> _onSelectQirat(
    SelectQiratEvent event,
    Emitter<QuranState> emit,
  ) async {
    final lastPage = state.qiratLastPages[event.qirat] ??
        await getLastReadPageUseCase(qirat: event.qirat);
    emit(state.copyWith(
      selectedQirat: event.qirat,
      currentPage: lastPage,
    ));
    await saveSelectedQiratUseCase(event.qirat);
    add(const CheckQuranAssetStatusEvent());
  }

  Future<void> _onCheckQuranAssetStatus(
    CheckQuranAssetStatusEvent event,
    Emitter<QuranState> emit,
  ) async {
    emit(state.copyWith(assetStatus: QuranAssetStatus.checking));

    try {
      final Map<QiratType, QuranAssetStatus> statuses = {};
      AssetPackInfo? activeInfo;

      for (final q in QiratType.values) {
        final info = await PlayAssetDeliveryService.getAssetPackStatus(
          q.assetPackName,
        );
        if (q == state.selectedQirat) {
          activeInfo = info;
        }
        if (info.isDownloaded && info.assetsPath != null) {
          statuses[q] = QuranAssetStatus.downloaded;
        } else {
          statuses[q] = QuranAssetStatus.requiresDownload;
        }
      }

      if (activeInfo != null &&
          activeInfo.isDownloaded &&
          activeInfo.assetsPath != null) {
        emit(
          state.copyWith(
            assetStatus: QuranAssetStatus.downloaded,
            assetsPath: activeInfo.assetsPath,
            bytesDownloaded: activeInfo.bytesDownloaded,
            totalBytes: activeInfo.totalBytes,
            downloadProgress: 1.0,
            qiratStatuses: statuses,
          ),
        );
      } else {
        emit(
          state.copyWith(
            assetStatus: QuranAssetStatus.requiresDownload,
            clearAssetsPath: true,
            downloadProgress: 0.0,
            qiratStatuses: statuses,
          ),
        );
      }
    } catch (_) {
      emit(
        state.copyWith(
          assetStatus: QuranAssetStatus.requiresDownload,
          clearAssetsPath: true,
        ),
      );
    }
  }

  Future<void> _onStartDownloadQuranAsset(
    StartDownloadQuranAssetEvent event,
    Emitter<QuranState> emit,
  ) async {
    final targetQirat = event.qirat ?? state.selectedQirat;
    final packName = targetQirat.assetPackName;

    if (kDebugMode) {
      final info = await PlayAssetDeliveryService.getAssetPackStatus(packName);
      final isSelected = targetQirat == state.selectedQirat;
      final updatedStatuses = Map<QiratType, QuranAssetStatus>.from(
        state.qiratStatuses,
      );
      if (info.isDownloaded && info.assetsPath != null) {
        updatedStatuses[targetQirat] = QuranAssetStatus.downloaded;
        emit(
          state.copyWith(
            assetStatus: isSelected
                ? QuranAssetStatus.downloaded
                : state.assetStatus,
            assetsPath: isSelected ? info.assetsPath : state.assetsPath,
            downloadProgress: isSelected ? 1.0 : state.downloadProgress,
            qiratStatuses: updatedStatuses,
          ),
        );
      } else {
        updatedStatuses[targetQirat] = QuranAssetStatus.downloaded;
        emit(
          state.copyWith(
            assetStatus: isSelected
                ? QuranAssetStatus.downloaded
                : state.assetStatus,
            downloadProgress: isSelected ? 1.0 : state.downloadProgress,
            qiratStatuses: updatedStatuses,
          ),
        );
      }
      return;
    }

    final updatedStatuses = Map<QiratType, QuranAssetStatus>.from(
      state.qiratStatuses,
    );
    updatedStatuses[targetQirat] = QuranAssetStatus.downloading;

    final updatedProgress = Map<QiratType, double>.from(state.qiratProgress);
    updatedProgress[targetQirat] = 0.0;

    final isSelected = targetQirat == state.selectedQirat;

    emit(
      state.copyWith(
        assetStatus: isSelected
            ? QuranAssetStatus.downloading
            : state.assetStatus,
        downloadProgress: isSelected ? 0.0 : state.downloadProgress,
        bytesDownloaded: isSelected ? 0 : state.bytesDownloaded,
        qiratStatuses: updatedStatuses,
        qiratProgress: updatedProgress,
        clearError: true,
      ),
    );

    await _progressSubscription?.cancel();
    _progressSubscription = PlayAssetDeliveryService.downloadProgressStream
        .listen((info) {
          add(
            AssetDownloadProgressUpdatedEvent(
              packName: info.packName,
              bytesDownloaded: info.bytesDownloaded,
              totalBytes: info.totalBytes,
              progress: info.progress,
              status: info.status.name,
              assetsPath: info.assetsPath,
              errorCode: info.errorCode,
            ),
          );
        });

    final started = await PlayAssetDeliveryService.startDownload(packName);
    if (!started) {
      updatedStatuses[targetQirat] = QuranAssetStatus.failed;
      emit(
        state.copyWith(
          assetStatus: isSelected ? QuranAssetStatus.failed : state.assetStatus,
          qiratStatuses: updatedStatuses,
          errorMessage: 'Failed to start download',
        ),
      );
    }
  }

  void _onAssetDownloadProgressUpdated(
    AssetDownloadProgressUpdatedEvent event,
    Emitter<QuranState> emit,
  ) {
    final targetQirat =
        QiratType.values
            .where((q) => q.assetPackName == event.packName)
            .firstOrNull ??
        state.selectedQirat;
    final isSelected = targetQirat == state.selectedQirat;

    final updatedStatuses = Map<QiratType, QuranAssetStatus>.from(
      state.qiratStatuses,
    );
    final updatedProgress = Map<QiratType, double>.from(state.qiratProgress);

    if (event.status == 'completed' ||
        (event.assetsPath != null && event.assetsPath!.isNotEmpty)) {
      updatedStatuses[targetQirat] = QuranAssetStatus.downloaded;
      updatedProgress[targetQirat] = 1.0;

      emit(
        state.copyWith(
          assetStatus: isSelected
              ? QuranAssetStatus.downloaded
              : state.assetStatus,
          assetsPath: isSelected ? event.assetsPath : state.assetsPath,
          downloadProgress: isSelected ? 1.0 : state.downloadProgress,
          bytesDownloaded: isSelected
              ? event.totalBytes
              : state.bytesDownloaded,
          totalBytes: isSelected ? event.totalBytes : state.totalBytes,
          qiratStatuses: updatedStatuses,
          qiratProgress: updatedProgress,
        ),
      );
    } else if (event.status == 'failed' ||
        (event.errorCode != null && event.errorCode != 0)) {
      updatedStatuses[targetQirat] = QuranAssetStatus.failed;
      emit(
        state.copyWith(
          assetStatus: isSelected ? QuranAssetStatus.failed : state.assetStatus,
          qiratStatuses: updatedStatuses,
          errorMessage: 'Download failed',
        ),
      );
    } else if (event.status == 'canceled') {
      updatedStatuses[targetQirat] = QuranAssetStatus.requiresDownload;
      updatedProgress[targetQirat] = 0.0;
      emit(
        state.copyWith(
          assetStatus: isSelected
              ? QuranAssetStatus.requiresDownload
              : state.assetStatus,
          downloadProgress: isSelected ? 0.0 : state.downloadProgress,
          qiratStatuses: updatedStatuses,
          qiratProgress: updatedProgress,
        ),
      );
    } else {
      updatedStatuses[targetQirat] = QuranAssetStatus.downloading;
      updatedProgress[targetQirat] = event.progress;
      emit(
        state.copyWith(
          assetStatus: isSelected
              ? QuranAssetStatus.downloading
              : state.assetStatus,
          bytesDownloaded: isSelected
              ? event.bytesDownloaded
              : state.bytesDownloaded,
          totalBytes: isSelected ? event.totalBytes : state.totalBytes,
          downloadProgress: isSelected
              ? event.progress
              : state.downloadProgress,
          qiratStatuses: updatedStatuses,
          qiratProgress: updatedProgress,
        ),
      );
    }
  }

  Future<void> _onCancelDownloadQuranAsset(
    CancelDownloadQuranAssetEvent event,
    Emitter<QuranState> emit,
  ) async {
    final packName = state.selectedQirat.assetPackName;
    await PlayAssetDeliveryService.cancelDownload(packName);
    emit(
      state.copyWith(
        assetStatus: QuranAssetStatus.requiresDownload,
        clearAssetsPath: true,
        downloadProgress: 0.0,
      ),
    );
  }

  Future<void> _onDeleteQuranAsset(
    DeleteQuranAssetEvent event,
    Emitter<QuranState> emit,
  ) async {
    final targetQirat = event.qirat;
    final packName = targetQirat.assetPackName;

    await PlayAssetDeliveryService.removeAssetPack(packName);

    final updatedStatuses = Map<QiratType, QuranAssetStatus>.from(state.qiratStatuses);
    updatedStatuses[targetQirat] = QuranAssetStatus.requiresDownload;

    final updatedProgress = Map<QiratType, double>.from(state.qiratProgress);
    updatedProgress[targetQirat] = 0.0;

    final isSelected = targetQirat == state.selectedQirat;

    emit(
      state.copyWith(
        assetStatus: isSelected ? QuranAssetStatus.requiresDownload : state.assetStatus,
        clearAssetsPath: isSelected,
        downloadProgress: isSelected ? 0.0 : state.downloadProgress,
        bytesDownloaded: isSelected ? 0 : state.bytesDownloaded,
        qiratStatuses: updatedStatuses,
        qiratProgress: updatedProgress,
      ),
    );
  }

  @override
  Future<void> close() {
    _progressSubscription?.cancel();
    return super.close();
  }
}

class _SearchableVerse {
  final int surahNum;
  final int verseNum;
  final int pageNum;
  final String surahName;
  final String content;
  final String tafseer;
  final String normalizedText;

  const _SearchableVerse({
    required this.surahNum,
    required this.verseNum,
    required this.pageNum,
    required this.surahName,
    required this.content,
    required this.tafseer,
    required this.normalizedText,
  });
}
