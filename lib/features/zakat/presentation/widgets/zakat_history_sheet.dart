import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/utils/snackbar_helper.dart';
import 'package:hojaty/features/zakat/data/models/zakat_history_record_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_state.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:material_ui/material_ui.dart';

class ZakatHistorySheet extends StatelessWidget {
  const ZakatHistorySheet({super.key});

  String _formatRecordDue(
    BuildContext context,
    ZakatHistoryRecordModel record,
  ) {
    return switch (record.unitType) {
      ZakatResultUnit.money =>
        '${ZakatFormatters.formatNumber(record.zakatDue)} ${record.currencyCode}',
      ZakatResultUnit.kg =>
        '${ZakatFormatters.formatNumber(record.zakatDue)} ${context.strings.zakatUnitKg}',
      ZakatResultUnit.livestock => ZakatFormatters.formatLivestockDue(
        context,
        record.livestockDue,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.78,
      ),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            10.ver,
            Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: context.colors.outline,
                borderRadius: BorderRadius.circular(4.r),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(20.w, 14.h, 20.w, 8.h),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      context.strings.zakatHistoryTitle,
                      style: context.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 18.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: BlocSelector<
                ZakatBloc,
                ZakatState,
                List<ZakatHistoryRecordModel>
              >(
                selector: (state) => state.history,
                builder: (context, records) {
                  if (records.isEmpty) {
                    return Padding(
                      padding: EdgeInsetsDirectional.all(32.r),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.history_toggle_off_rounded,
                            size: 48.r,
                            color: isDark
                                ? AppColors.darkTextMuted
                                : AppColors.lightTextMuted,
                          ),
                          12.ver,
                          Text(
                            context.strings.zakatHistoryEmpty,
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          6.ver,
                          Text(
                            context.strings.zakatHistoryEmptySub,
                            style: context.textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    padding: EdgeInsetsDirectional.fromSTEB(
                      16.w,
                      8.h,
                      16.w,
                      20.h,
                    ),
                    itemCount: records.length,
                    separatorBuilder: (_, _) => 8.ver,
                    itemBuilder: (context, index) {
                      final record = records[index];
                      return Card(
                        key: ValueKey(record.id),
                        margin: EdgeInsetsDirectional.zero,
                        child: ListTile(
                          title: Text(
                            ZakatFormatters.categoryLabel(
                              context,
                              record.category,
                            ),
                            style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: context.colors.onSurface,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              2.ver,
                              Text(
                                _formatRecordDue(context, record),
                                style: context.textTheme.bodyMedium?.copyWith(
                                  color: isDark
                                      ? AppColors.accentGoldLight
                                      : context.colors.primary,
                                  fontWeight: FontWeight.w800,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                              2.ver,
                              Text(
                                ZakatFormatters.formatDate(
                                  context,
                                  record.createdAt,
                                ),
                                style: context.textTheme.labelSmall,
                              ),
                            ],
                          ),
                          trailing: IconButton(
                            tooltip: context.strings.zakatHistoryDeleteTooltip,
                            onPressed: () {
                              HapticFeedback.lightImpact();
                              context.read<ZakatBloc>().add(
                                ZakatRecordDeletedEvent(record.id),
                              );
                              SnackbarHelper.showInfo(
                                context,
                                message: context.strings.zakatHistoryDeleted,
                              );
                            },
                            icon: Icon(
                              Icons.delete_outline_rounded,
                              color: context.colors.error,
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
