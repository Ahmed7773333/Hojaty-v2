import 'package:flutter/services.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_currency_model.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_currency_list_item.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCurrencyPickerSheet extends StatefulWidget {
  const ZakatCurrencyPickerSheet({
    super.key,
    required this.selectedCurrencyCode,
  });

  final String selectedCurrencyCode;

  @override
  State<ZakatCurrencyPickerSheet> createState() =>
      _ZakatCurrencyPickerSheetState();
}

class _ZakatCurrencyPickerSheetState extends State<ZakatCurrencyPickerSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    setState(() => _query = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final selectedCode = widget.selectedCurrencyCode.trim().toUpperCase();
    final filtered = ZakatCurrencyModel.search(_query);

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
        child: Padding(
          padding: EdgeInsetsDirectional.only(bottom: viewInsets.bottom),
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
                padding: EdgeInsetsDirectional.fromSTEB(20.w, 12.h, 12.w, 8.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.strings.zakatCurrencyPickerTitle,
                        style: context.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: 18.sp,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: context.strings.zakatClose,
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.w, 0, 20.w, 10.h),
                child: TextField(
                  controller: _searchController,
                  onChanged: _onQueryChanged,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: context.strings.zakatCurrencySearchHint,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: context.strings.zakatCurrencyClearSearch,
                            onPressed: _clearSearch,
                            icon: const Icon(Icons.close_rounded),
                          ),
                    filled: true,
                    fillColor: isDark
                        ? AppColors.darkBackground.withValues(alpha: 0.45)
                        : AppColors.lightBackground,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(color: context.colors.outline),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.r),
                      borderSide: BorderSide(color: context.colors.outline),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Padding(
                          padding: EdgeInsetsDirectional.all(24.r),
                          child: Text(
                            context.strings.zakatCurrencyNoResults,
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: isDark
                                  ? AppColors.darkTextSecondary
                                  : AppColors.lightTextSecondary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          16.w,
                          4.h,
                          16.w,
                          16.h,
                        ),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => 4.ver,
                        itemBuilder: (context, index) {
                          final currency = filtered[index];
                          return ZakatCurrencyListItem(
                            key: ValueKey(currency.code),
                            currency: currency,
                            isSelected: currency.code == selectedCode,
                            onTap: () {
                              HapticFeedback.selectionClick();
                              context.pop(currency);
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
