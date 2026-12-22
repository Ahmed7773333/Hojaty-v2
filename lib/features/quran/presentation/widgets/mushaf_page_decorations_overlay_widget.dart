import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/features/quran/data/models/page_data_model.dart';
import 'package:hojaty/features/quran/domain/entities/qirat_type.dart';
import 'package:hojaty/features/quran/presentation/utils/mushaf_page_decoration_layout.dart';
import 'package:hojaty/features/quran/presentation/widgets/mushaf_page_decorations_painter.dart';

class MushafPageDecorationsOverlayWidget extends StatelessWidget {
  final int pageNumber;
  final PageDataModel? pageData;
  final QiratType qirat;
  final Size renderSize;

  const MushafPageDecorationsOverlayWidget({
    super.key,
    required this.pageNumber,
    required this.pageData,
    required this.qirat,
    required this.renderSize,
  });

  @override
  Widget build(BuildContext context) {
    final decorations = MushafPageDecorationLayout.compute(
      pageNumber: pageNumber,
      pageData: pageData,
      qirat: qirat,
    );
    if (decorations.isEmpty) return const SizedBox.shrink();

    final isDark = context.isDark;
    final fillColor = isDark
        ? AppColors.mushafNightBackground
        : AppColors.mushafDecorationLightFill;
    final borderColor = isDark
        ? AppColors.mushafNightAccent
        : (Color.lerp(
                qirat.themeColor,
                AppColors.mushafDecorationLightBorder,
                0.45,
              ) ??
              AppColors.mushafDecorationLightBorder);
    final textColor = isDark
        ? AppColors.mushafNightText
        : AppColors.mushafDecorationLightText;
    final strings = context.strings;

    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: renderSize,
          painter: MushafPageDecorationsPainter(
            decorations: decorations,
            fillColor: fillColor,
            borderColor: borderColor,
            textColor: textColor,
            surahOrderLabel: strings.mushafSurahOrderLabel,
            surahAyatLabel: strings.mushafSurahAyatLabel,
            juzLabel: strings.mushafJuzLabel,
            hizbLabel: strings.mushafHizbLabel,
            quarterLabel: strings.mushafQuarterLabel,
            halfLabel: strings.mushafHalfLabel,
            threeQuartersLabel: strings.mushafThreeQuartersLabel,
          ),
        ),
      ),
    );
  }
}
