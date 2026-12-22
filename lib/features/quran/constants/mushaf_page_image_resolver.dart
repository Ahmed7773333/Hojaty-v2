import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:hojaty/features/quran/domain/entities/qirat_type.dart';

/// Resolves the image provider and raw bytes for a Mushaf page across debug
/// and release asset packs.
class MushafPageImageResolver {
  const MushafPageImageResolver._();

  static int _safePage(int pageNumber) => pageNumber.clamp(1, 604);

  static List<File> _fileCandidates(
    int pageNumber, {
    required String basePath,
    required QiratType qirat,
  }) {
    return [
      File('$basePath/${qirat.folderName}/$pageNumber.png'),
      File('$basePath/$pageNumber.png'),
      File('$basePath/pages-hafs/$pageNumber.png'),
    ];
  }

  static ImageProvider<Object> resolve(
    int pageNumber, {
    String? basePath,
    QiratType qirat = QiratType.hafs,
  }) {
    final safePageNum = _safePage(pageNumber);

    if (basePath != null && basePath.isNotEmpty) {
      for (final file in _fileCandidates(
        safePageNum,
        basePath: basePath,
        qirat: qirat,
      )) {
        if (file.existsSync()) {
          return FileImage(file);
        }
      }
    }

    if (kDebugMode) {
      return AssetImage('assets/debug/$safePageNum.png');
    }

    return AssetImage('assets/images/${qirat.folderName}/$safePageNum.png');
  }

  static Future<Uint8List> resolveBytes(
    int pageNumber, {
    String? basePath,
    QiratType qirat = QiratType.hafs,
  }) async {
    final safePageNum = _safePage(pageNumber);

    if (basePath != null && basePath.isNotEmpty) {
      for (final file in _fileCandidates(
        safePageNum,
        basePath: basePath,
        qirat: qirat,
      )) {
        if (await file.exists()) {
          return file.readAsBytes();
        }
      }
    }

    if (kDebugMode) {
      final data = await rootBundle.load('assets/debug/$safePageNum.png');
      return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    }

    final data = await rootBundle.load(
      'assets/images/${qirat.folderName}/$safePageNum.png',
    );
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }
}
