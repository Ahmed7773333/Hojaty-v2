import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/painting.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/app_share_helper.dart';
import 'package:hojaty/features/quran/constants/mushaf_page_image_resolver.dart';
import 'package:hojaty/features/quran/constants/quran_juz_catalog.dart';
import 'package:hojaty/features/quran/constants/quran_text_helper.dart';
import 'package:hojaty/features/quran/domain/entities/qirat_type.dart';
import 'package:hojaty/features/quran/presentation/utils/mushaf_shader_program_loader.dart';
import 'package:hojaty/features/quran/presentation/widgets/mushaf_shader_painter.dart';
import 'package:hojaty/l10n/app_localizations.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Composites a Mushaf page onto an opaque background (respecting light/night
/// reader mode) and shares it as a PNG alongside app store links.
class QuranPageShareService {
  static const int _maxExportWidthPx = 1080;
  static const String _folderName = 'shared_quran_pages';
  static const String _filePrefix = 'hojaty_quran_page_';

  const QuranPageShareService();

  static String buildShareText({
    required AppLocalizations strings,
    required int pageNumber,
    required bool isArabic,
  }) {
    final surah = QuranTextHelper.getSurahByPage(pageNumber);
    final juzNumber = QuranJuzCatalog.juzNumberForPage(pageNumber);
    final surahName = isArabic
        ? (surah?.name ?? '')
        : (surah?.englishName ?? '');
    final juzLabel = isArabic
        ? QuranTextHelper.convertToArabicJuzs(juzNumber)
        : strings.juzNumber(juzNumber);
    final pageTitle = surahName.isNotEmpty
        ? '$surahName — ${strings.quranPageLabel} $pageNumber ($juzLabel)'
        : '${strings.quranPageLabel} $pageNumber ($juzLabel)';

    return '''
$pageTitle

${strings.shareQuranPageCaption}

${strings.googlePlayLabel}:
${AppShareHelper.androidPlayStoreUrl}

${strings.appStoreLabel}:
${AppShareHelper.iosAppStoreUrl}
'''
        .trim();
  }

  Future<void> sharePage({
    required int pageNumber,
    required QiratType qirat,
    required bool isDark,
    required String shareText,
    String? basePath,
    Rect? sharePositionOrigin,
  }) async {
    final rawBytes = await MushafPageImageResolver.resolveBytes(
      pageNumber,
      basePath: basePath,
      qirat: qirat,
    );
    final pngFile = await _renderAndWritePng(
      rawBytes: rawBytes,
      pageNumber: pageNumber,
      isDark: isDark,
    );

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(pngFile.path, mimeType: 'image/png')],
        text: shareText,
        sharePositionOrigin: sharePositionOrigin,
      ),
    );
  }

  Future<File> _renderAndWritePng({
    required Uint8List rawBytes,
    required int pageNumber,
    required bool isDark,
  }) async {
    final codec = await ui.instantiateImageCodec(rawBytes);
    ui.Image? sourceImage;
    ui.Image? compositedImage;
    ui.Picture? picture;
    ui.FragmentShader? nightShader;

    try {
      final frame = await codec.getNextFrame();
      sourceImage = frame.image;

      final srcW = sourceImage.width.toDouble();
      final srcH = sourceImage.height.toDouble();
      final scale = srcW > _maxExportWidthPx
          ? _maxExportWidthPx / srcW
          : 1.0;
      final outW = math.max(1, (srcW * scale).round());
      final outH = math.max(1, (srcH * scale).round());
      final canvasSize = Size(outW.toDouble(), outH.toDouble());

      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder, Offset.zero & canvasSize);

      if (isDark) {
        try {
          final program = await MushafShaderProgramLoader.load();
          nightShader = program.fragmentShader();
        } catch (_) {
          nightShader = null;
        }
      }

      if (nightShader != null) {
        MushafShaderPainter(
          shader: nightShader,
          image: sourceImage,
          textColor: AppColors.mushafNightText,
          accentColor: AppColors.mushafNightAccent,
          bgColor: AppColors.mushafNightBackground,
        ).paint(canvas, canvasSize);
      } else {
        canvas.drawRect(
          Offset.zero & canvasSize,
          Paint()..color = AppColors.mushafLightBackground,
        );
        canvas.drawImageRect(
          sourceImage,
          Rect.fromLTWH(0, 0, srcW, srcH),
          Offset.zero & canvasSize,
          Paint()..filterQuality = FilterQuality.high,
        );
      }

      picture = recorder.endRecording();
      compositedImage = await picture.toImage(outW, outH);
      final byteData = await compositedImage.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData == null) {
        throw StateError('PNG encoding returned no data');
      }

      final dir = await _prepareDirectory();
      final file = File(
        '${dir.path}/$_filePrefix${pageNumber}_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(
        byteData.buffer.asUint8List(
          byteData.offsetInBytes,
          byteData.lengthInBytes,
        ),
        flush: true,
      );
      return file;
    } finally {
      nightShader?.dispose();
      picture?.dispose();
      compositedImage?.dispose();
      sourceImage?.dispose();
      codec.dispose();
    }
  }

  Future<Directory> _prepareDirectory() async {
    final temp = await getTemporaryDirectory();
    final dir = Directory('${temp.path}/$_folderName');
    if (!await dir.exists()) {
      return dir.create(recursive: true);
    }
    await for (final entity in dir.list()) {
      if (entity is File &&
          entity.uri.pathSegments.last.startsWith(_filePrefix)) {
        try {
          await entity.delete();
        } catch (_) {
          // A file still held by a share target is cleaned up on the next export.
        }
      }
    }
    return dir;
  }
}
