import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:hojaty/features/quran/constants/quran_text_helper.dart';
import 'package:hojaty/features/quran/presentation/utils/mushaf_page_decoration_layout.dart';

class MushafPageDecorationsPainter extends CustomPainter {
  static const String _fontFamily = 'Noto Kufi Arabic';

  final MushafPageDecorations decorations;
  final Color fillColor;
  final Color borderColor;
  final Color textColor;
  final String surahOrderLabel;
  final String surahAyatLabel;
  final String juzLabel;
  final String hizbLabel;
  final String quarterLabel;
  final String halfLabel;
  final String threeQuartersLabel;

  const MushafPageDecorationsPainter({
    required this.decorations,
    required this.fillColor,
    required this.borderColor,
    required this.textColor,
    required this.surahOrderLabel,
    required this.surahAyatLabel,
    required this.juzLabel,
    required this.hizbLabel,
    required this.quarterLabel,
    required this.halfLabel,
    required this.threeQuartersLabel,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0 || decorations.isEmpty) return;

    for (final banner in decorations.surahBanners) {
      _paintSurahBannerMedallions(canvas, size, banner);
    }

    for (final quarter in decorations.hizbQuarters) {
      _paintHizbQuarterMedallion(canvas, size, quarter);
    }
  }

  void _paintSurahBannerMedallions(
    Canvas canvas,
    Size size,
    SurahBannerDecoration banner,
  ) {
    final top = banner.bannerTop * size.height;
    final bottom = banner.bannerBottom * size.height;
    final bannerH = bottom - top;
    final centerY = (top + bottom) / 2;

    final leftWingStart = banner.contentLeft * size.width;
    final leftWingEnd = banner.cartoucheLeft * size.width;
    final rightWingStart = banner.cartoucheRight * size.width;
    final rightWingEnd = banner.contentRight * size.width;

    final wingWidth = math.min(
      leftWingEnd - leftWingStart,
      rightWingEnd - rightWingStart,
    );
    final radius = math
        .min(bannerH * 0.44, wingWidth * 0.40)
        .clamp(10.0, 24.0);

    final rightCenter = Offset((rightWingStart + rightWingEnd) / 2, centerY);
    final leftCenter = Offset((leftWingStart + leftWingEnd) / 2, centerY);

    _drawRosetteMedallion(
      canvas: canvas,
      center: rightCenter,
      radius: radius,
      topLabel: surahOrderLabel,
      numberText: QuranTextHelper.toArabicDigits(banner.surahNumber),
    );
    _drawRosetteMedallion(
      canvas: canvas,
      center: leftCenter,
      radius: radius,
      topLabel: surahAyatLabel,
      numberText: QuranTextHelper.toArabicDigits(banner.ayahCount),
    );
  }

  void _drawRosetteMedallion({
    required Canvas canvas,
    required Offset center,
    required double radius,
    required String topLabel,
    required String numberText,
  }) {
    final path = _buildScallopedRosettePath(center, radius, lobes: 8);

    canvas.drawPath(
      path,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
    canvas.drawCircle(
      center,
      radius * 0.80,
      Paint()
        ..color = borderColor.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6,
    );

    final maxWidth = radius * 1.65;
    _paintCenteredLines(
      canvas: canvas,
      center: center,
      maxWidth: maxWidth,
      lines: [
        _MedallionLine(
          text: topLabel,
          fontSize: radius * 0.40,
          fontWeight: FontWeight.w500,
        ),
        _MedallionLine(
          text: numberText,
          fontSize: radius * 0.50,
          fontWeight: FontWeight.w700,
        ),
      ],
      lineHeightFactor: 1.05,
    );
  }

  Path _buildScallopedRosettePath(
    Offset center,
    double radius, {
    required int lobes,
  }) {
    final path = Path();
    final innerR = radius * 0.88;
    final outerR = radius * 1.06;
    final step = (2 * math.pi) / lobes;

    for (int i = 0; i < lobes; i++) {
      final startAngle = i * step - math.pi / 2;
      final midAngle = startAngle + step / 2;
      final endAngle = startAngle + step;

      final startPoint = Offset(
        center.dx + innerR * math.cos(startAngle),
        center.dy + innerR * math.sin(startAngle),
      );
      final controlPoint = Offset(
        center.dx + outerR * math.cos(midAngle),
        center.dy + outerR * math.sin(midAngle),
      );
      final endPoint = Offset(
        center.dx + innerR * math.cos(endAngle),
        center.dy + innerR * math.sin(endAngle),
      );

      if (i == 0) {
        path.moveTo(startPoint.dx, startPoint.dy);
      }
      path.quadraticBezierTo(
        controlPoint.dx,
        controlPoint.dy,
        endPoint.dx,
        endPoint.dy,
      );
    }
    path.close();
    return path;
  }

  void _paintHizbQuarterMedallion(
    Canvas canvas,
    Size size,
    HizbQuarterDecoration quarter,
  ) {
    final marginW =
        (quarter.isRightMargin
            ? (1.0 - quarter.contentRight)
            : quarter.contentLeft) *
        size.width;
    final medW = (marginW * 0.92).clamp(24.0, 42.0);
    final medH = (size.height * 0.088).clamp(54.0, 88.0);
    final centerX = quarter.isRightMargin
        ? (size.width - marginW * 0.50)
        : (marginW * 0.50);
    final centerY = (quarter.anchorY * size.height).clamp(
      medH / 2 + 2.0,
      size.height - medH / 2 - 2.0,
    );
    final center = Offset(centerX, centerY);

    final outerPath = _buildOgeePath(center, medW, medH, withFinials: true);
    final innerPath = _buildOgeePath(
      center,
      medW * 0.80,
      medH * 0.82,
      withFinials: false,
    );

    canvas.drawPath(
      outerPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      outerPath,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );
    canvas.drawPath(
      innerPath,
      Paint()
        ..color = borderColor.withValues(alpha: 0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.6,
    );

    final rawLines = _quarterLines(quarter);
    final baseFontSize = switch (rawLines.length) {
      4 => (medW * 0.23).clamp(6.0, 9.5),
      3 => (medW * 0.25).clamp(6.5, 10.5),
      _ => (medW * 0.29).clamp(7.0, 11.5),
    };

    final lines = [
      for (final line in rawLines)
        _MedallionLine(
          text: line.text,
          fontSize: line.isNumber ? baseFontSize * 1.12 : baseFontSize,
          fontWeight: line.isNumber ? FontWeight.w700 : FontWeight.w500,
        ),
    ];

    _paintCenteredLines(
      canvas: canvas,
      center: center,
      maxWidth: medW * 0.86,
      lines: lines,
      lineHeightFactor: 1.08,
    );
  }

  List<_RawQuarterLine> _quarterLines(HizbQuarterDecoration quarter) {
    final hizbDigits = QuranTextHelper.toArabicDigits(quarter.hizbNumber);
    if (quarter.quarterIndex == 1 && quarter.hizbNumber.isOdd) {
      final juzDigits = QuranTextHelper.toArabicDigits(quarter.juzNumber);
      return [
        _RawQuarterLine(juzLabel, false),
        _RawQuarterLine(juzDigits, true),
        _RawQuarterLine(hizbLabel, false),
        _RawQuarterLine(hizbDigits, true),
      ];
    }
    if (quarter.quarterIndex == 1) {
      return [
        _RawQuarterLine(hizbLabel, false),
        _RawQuarterLine(hizbDigits, true),
      ];
    }
    if (quarter.quarterIndex == 4) {
      final parts = threeQuartersLabel
          .trim()
          .split(RegExp(r'\s+'))
          .where((part) => part.isNotEmpty);
      return [
        for (final part in parts) _RawQuarterLine(part, false),
        _RawQuarterLine(hizbLabel, false),
        _RawQuarterLine(hizbDigits, true),
      ];
    }
    final fractionLabel = switch (quarter.quarterIndex) {
      2 => quarterLabel,
      _ => halfLabel,
    };
    return [
      _RawQuarterLine(fractionLabel, false),
      _RawQuarterLine(hizbLabel, false),
      _RawQuarterLine(hizbDigits, true),
    ];
  }

  Path _buildOgeePath(
    Offset center,
    double width,
    double height, {
    required bool withFinials,
  }) {
    final hw = width / 2;
    final hh = height / 2;
    final finialH = withFinials ? (height * 0.065) : 0.0;
    final bodyH = hh - finialH;

    final path = Path()..moveTo(center.dx, center.dy - hh);
    if (withFinials) {
      path
        ..lineTo(center.dx + hw * 0.14, center.dy - bodyH)
        ..cubicTo(
          center.dx + hw * 0.42,
          center.dy - bodyH * 0.85,
          center.dx + hw,
          center.dy - bodyH * 0.50,
          center.dx + hw,
          center.dy,
        )
        ..cubicTo(
          center.dx + hw,
          center.dy + bodyH * 0.50,
          center.dx + hw * 0.42,
          center.dy + bodyH * 0.85,
          center.dx + hw * 0.14,
          center.dy + bodyH,
        )
        ..lineTo(center.dx, center.dy + hh)
        ..lineTo(center.dx - hw * 0.14, center.dy + bodyH)
        ..cubicTo(
          center.dx - hw * 0.42,
          center.dy + bodyH * 0.85,
          center.dx - hw,
          center.dy + bodyH * 0.50,
          center.dx - hw,
          center.dy,
        )
        ..cubicTo(
          center.dx - hw,
          center.dy - bodyH * 0.50,
          center.dx - hw * 0.42,
          center.dy - bodyH * 0.85,
          center.dx - hw * 0.14,
          center.dy - bodyH,
        );
    } else {
      path
        ..cubicTo(
          center.dx + hw * 0.35,
          center.dy - bodyH * 0.85,
          center.dx + hw,
          center.dy - bodyH * 0.52,
          center.dx + hw,
          center.dy,
        )
        ..cubicTo(
          center.dx + hw,
          center.dy + bodyH * 0.52,
          center.dx + hw * 0.35,
          center.dy + bodyH * 0.85,
          center.dx,
          center.dy + bodyH,
        )
        ..cubicTo(
          center.dx - hw * 0.35,
          center.dy + bodyH * 0.85,
          center.dx - hw,
          center.dy + bodyH * 0.52,
          center.dx - hw,
          center.dy,
        )
        ..cubicTo(
          center.dx - hw,
          center.dy - bodyH * 0.52,
          center.dx - hw * 0.35,
          center.dy - bodyH * 0.85,
          center.dx,
          center.dy - bodyH,
        );
    }

    path.close();
    return path;
  }

  void _paintCenteredLines({
    required Canvas canvas,
    required Offset center,
    required double maxWidth,
    required List<_MedallionLine> lines,
    required double lineHeightFactor,
  }) {
    final painters = <TextPainter>[];
    double totalHeight = 0;

    for (final line in lines) {
      final tp = TextPainter(
        text: TextSpan(
          text: line.text,
          style: TextStyle(
            fontFamily: _fontFamily,
            fontSize: line.fontSize,
            fontWeight: line.fontWeight,
            color: textColor,
            height: lineHeightFactor,
          ),
        ),
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        maxLines: 1,
      )..layout(maxWidth: maxWidth);
      painters.add(tp);
      totalHeight += tp.height;
    }

    double currentY = center.dy - totalHeight / 2;
    for (final tp in painters) {
      final x = center.dx - tp.width / 2;
      tp.paint(canvas, Offset(x, currentY));
      currentY += tp.height;
    }
  }

  @override
  bool shouldRepaint(covariant MushafPageDecorationsPainter oldDelegate) {
    return oldDelegate.decorations != decorations ||
        oldDelegate.fillColor != fillColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.textColor != textColor ||
        oldDelegate.surahOrderLabel != surahOrderLabel ||
        oldDelegate.surahAyatLabel != surahAyatLabel ||
        oldDelegate.juzLabel != juzLabel ||
        oldDelegate.hizbLabel != hizbLabel ||
        oldDelegate.quarterLabel != quarterLabel ||
        oldDelegate.halfLabel != halfLabel ||
        oldDelegate.threeQuartersLabel != threeQuartersLabel;
  }
}

class _MedallionLine {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;

  const _MedallionLine({
    required this.text,
    required this.fontSize,
    required this.fontWeight,
  });
}

class _RawQuarterLine {
  final String text;
  final bool isNumber;

  const _RawQuarterLine(this.text, this.isNumber);
}
