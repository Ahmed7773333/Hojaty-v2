import 'package:material_ui/material_ui.dart';
import 'package:hojaty/features/quran/presentation/widgets/quran_juz_filter_bar_widget.dart';

class QuranJuzFilterBarDelegate extends SliverPersistentHeaderDelegate {
  final double height;
  final int? selectedJuz;
  final int currentReadingJuz;
  final ValueChanged<int?> onSelectJuz;

  const QuranJuzFilterBarDelegate({
    required this.height,
    required this.selectedJuz,
    required this.currentReadingJuz,
    required this.onSelectJuz,
  });

  @override
  double get minExtent => height;

  @override
  double get maxExtent => height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return SizedBox.expand(
      child: QuranJuzFilterBarWidget(
        selectedJuz: selectedJuz,
        currentReadingJuz: currentReadingJuz,
        onSelectJuz: onSelectJuz,
      ),
    );
  }

  @override
  bool shouldRebuild(covariant QuranJuzFilterBarDelegate oldDelegate) {
    return oldDelegate.height != height ||
        oldDelegate.selectedJuz != selectedJuz ||
        oldDelegate.currentReadingJuz != currentReadingJuz;
  }
}
