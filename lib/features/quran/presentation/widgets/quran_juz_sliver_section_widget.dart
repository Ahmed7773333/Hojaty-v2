import 'package:material_ui/material_ui.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/quran/data/models/quran_juz_section_model.dart';
import 'package:hojaty/features/quran/data/models/quran_quarter_item_model.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_hizb_header_widget.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_juz_header_card_widget.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_quarter_card_widget.dart';

class QuranJuzSliverSectionWidget extends StatelessWidget {
  final QuranJuzSectionModel juz;
  final bool isExpanded;
  final bool isCurrentJuz;
  final QuranQuarterItemModel? activeQuarter;
  final VoidCallback onToggleExpand;
  final ValueChanged<int> onPageSelected;

  const QuranJuzSliverSectionWidget({
    super.key,
    required this.juz,
    required this.isExpanded,
    required this.isCurrentJuz,
    required this.activeQuarter,
    required this.onToggleExpand,
    required this.onPageSelected,
  });

  @override
  Widget build(BuildContext context) {
    const int rowsPerHizb = 5; // 1 Hizb header + 4 quarters
    final totalRows = juz.hizbs.length * rowsPerHizb;

    return SliverMainAxisGroup(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 0),
          sliver: SliverToBoxAdapter(
            child: QuranJuzHeaderCardWidget(
              juz: juz,
              isExpanded: isExpanded,
              isCurrentJuz: isCurrentJuz,
              onToggleExpand: onToggleExpand,
              onOpenJuz: onPageSelected,
            ),
          ),
        ),
        if (isExpanded)
          SliverPadding(
            padding: EdgeInsets.fromLTRB(22.w, 4.h, 16.w, 4.h),
            sliver: SliverList.builder(
              itemCount: totalRows,
              itemBuilder: (context, index) {
                final hizbIndex = index ~/ rowsPerHizb;
                final offset = index % rowsPerHizb;
                final hizb = juz.hizbs[hizbIndex];
                if (offset == 0) {
                  return QuranHizbHeaderWidget(hizb: hizb);
                }
                final quarter = hizb.quarters[offset - 1];
                return QuranQuarterCardWidget(
                  quarter: quarter,
                  isCurrentQuarter: activeQuarter == quarter,
                  onTap: onPageSelected,
                );
              },
            ),
          ),
      ],
    );
  }
}
