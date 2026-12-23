import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:material_ui/material_ui.dart';

class ZakatLivestockTableCard extends StatelessWidget {
  const ZakatLivestockTableCard({super.key, required this.type});

  final ZakatLivestockType type;

  List<String> _rows(BuildContext context) {
    final s = context.strings;
    return switch (type) {
      ZakatLivestockType.sheep => [
        s.zakatSheepTableRow1,
        s.zakatSheepTableRow2,
        s.zakatSheepTableRow3,
        s.zakatSheepTableRow4,
        s.zakatSheepTableRow5,
      ],
      ZakatLivestockType.cows => [
        s.zakatCowsTableRow1,
        s.zakatCowsTableRow2,
        s.zakatCowsTableRow3,
        s.zakatCowsTableRow4,
        s.zakatCowsTableRow5,
      ],
      ZakatLivestockType.camels => [
        s.zakatCamelsTableRow1,
        s.zakatCamelsTableRow2,
        s.zakatCamelsTableRow3,
        s.zakatCamelsTableRow4,
        s.zakatCamelsTableRow5,
        s.zakatCamelsTableRow6,
        s.zakatCamelsTableRow7,
        s.zakatCamelsTableRow8,
        s.zakatCamelsTableRow9,
      ],
    };
  }

  @override
  Widget build(BuildContext context) {
    final rows = _rows(context);
    final isDark = context.isDark;

    return Card(
      margin: EdgeInsetsDirectional.zero,
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: context.theme.copyWith(dividerColor: AppColors.transparent),
        child: ExpansionTile(
          leading: Icon(
            Icons.table_chart_outlined,
            color: isDark ? AppColors.accentGoldLight : context.colors.primary,
          ),
          title: Text(
            context.strings.zakatLivestockReferenceTable,
            style: context.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: context.colors.onSurface,
            ),
          ),
          childrenPadding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 16.h),
          children: rows
              .map(
                (row) => Padding(
                  padding: EdgeInsetsDirectional.symmetric(vertical: 4.h),
                  child: Row(
                    children: [
                      Icon(
                        Icons.circle,
                        size: 6.r,
                        color: isDark
                            ? AppColors.accentGoldLight
                            : context.colors.primary,
                      ),
                      8.hor,
                      Expanded(
                        child: Text(
                          row,
                          style: context.textTheme.bodySmall?.copyWith(
                            color: context.colors.onSurface,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
