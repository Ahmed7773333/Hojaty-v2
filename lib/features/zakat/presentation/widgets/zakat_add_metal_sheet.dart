import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/data/models/zakat_enums.dart';
import 'package:hojaty/features/zakat/data/models/zakat_metal_item_model.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_bloc.dart';
import 'package:hojaty/features/zakat/presentation/bloc/zakat_event.dart';
import 'package:hojaty/features/zakat/presentation/utils/zakat_formatters.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_numeric_field.dart';
import 'package:material_ui/material_ui.dart';

class ZakatAddMetalSheet extends StatefulWidget {
  const ZakatAddMetalSheet({super.key});

  @override
  State<ZakatAddMetalSheet> createState() => _ZakatAddMetalSheetState();
}

class _ZakatAddMetalSheetState extends State<ZakatAddMetalSheet> {
  static const List<int> _goldKarats = [24, 21, 18, 14];
  static const List<int> _silverKarats = [999, 925, 800];

  ZakatMetalType _metal = ZakatMetalType.gold;
  int _karat = 21;
  double _weight = 0.0;
  bool _isPersonalJewelry = false;
  bool _showError = false;

  void _onMetalChanged(ZakatMetalType next) {
    HapticFeedback.lightImpact();
    setState(() {
      _metal = next;
      _karat = next == ZakatMetalType.gold ? 21 : 999;
    });
  }

  void _submit() {
    if (_weight <= 0) {
      setState(() => _showError = true);
      return;
    }
    final item = ZakatMetalItemModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      metal: _metal,
      karat: _karat,
      weightGrams: _weight,
      isPersonalJewelry: _isPersonalJewelry,
    );
    context.read<ZakatBloc>().add(ZakatMetalItemAddedEvent(item));
    HapticFeedback.lightImpact();
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final viewInsets = MediaQuery.viewInsetsOf(context);
    final karats = _metal == ZakatMetalType.gold ? _goldKarats : _silverKarats;
    final purePreview = ZakatMetalItemModel(
      id: 'preview',
      metal: _metal,
      karat: _karat,
      weightGrams: _weight,
      isPersonalJewelry: _isPersonalJewelry,
    ).pureGrams;

    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
            20.w,
            12.h,
            20.w,
            20.h + viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: context.colors.outline,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ),
                14.ver,
                Text(
                  context.strings.zakatAddMetalTitle,
                  style: context.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 18.sp,
                  ),
                ),
                16.ver,
                Text(
                  context.strings.zakatMetalTypeLabel,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colors.onSurface,
                  ),
                ),
                8.ver,
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<ZakatMetalType>(
                    segments: [
                      ButtonSegment<ZakatMetalType>(
                        value: ZakatMetalType.gold,
                        label: Text(context.strings.zakatMetalGoldLabel),
                      ),
                      ButtonSegment<ZakatMetalType>(
                        value: ZakatMetalType.silver,
                        label: Text(context.strings.zakatMetalSilverLabel),
                      ),
                    ],
                    selected: {_metal},
                    onSelectionChanged: (sel) => _onMetalChanged(sel.first),
                  ),
                ),
                16.ver,
                Text(
                  context.strings.zakatKaratLabel,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colors.onSurface,
                  ),
                ),
                8.ver,
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: karats
                      .map(
                        (k) => ChoiceChip(
                          label: Text(
                            _metal == ZakatMetalType.gold ? '${k}K' : '$k',
                          ),
                          selected: _karat == k,
                          showCheckmark: false,
                          selectedColor: context.colors.primary,
                          labelStyle: context.textTheme.labelMedium?.copyWith(
                            color: _karat == k
                                ? context.colors.onPrimary
                                : context.colors.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                          onSelected: (_) {
                            HapticFeedback.lightImpact();
                            setState(() => _karat = k);
                          },
                        ),
                      )
                      .toList(),
                ),
                16.ver,
                ZakatNumericField(
                  label: context.strings.zakatWeightGramsLabel,
                  value: _weight,
                  tooltipText: context.strings.zakatWeightGramsTip,
                  onChanged: (v) {
                    setState(() {
                      _weight = v;
                      if (v > 0) _showError = false;
                    });
                  },
                ),
                if (_showError) ...[
                  6.ver,
                  Text(
                    context.strings.zakatInvalidWeightError,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colors.error,
                    ),
                  ),
                ],
                if (_weight > 0) ...[
                  8.ver,
                  Text(
                    context.strings.zakatMetalItemSummary(
                      ZakatFormatters.formatNumber(_weight),
                      _metal == ZakatMetalType.gold ? '${_karat}K' : '$_karat',
                      ZakatFormatters.formatNumber(purePreview),
                    ),
                    style: context.textTheme.labelMedium?.copyWith(
                      color: context.isDark
                          ? AppColors.accentGoldLight
                          : context.colors.primary,
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
                16.ver,
                Text(
                  context.strings.zakatPurposeLabel,
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: context.colors.onSurface,
                  ),
                ),
                8.ver,
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<bool>(
                    segments: [
                      ButtonSegment<bool>(
                        value: false,
                        label: Text(context.strings.zakatMetalPurposeSavings),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        label: Text(context.strings.zakatMetalPurposeJewelry),
                      ),
                    ],
                    selected: {_isPersonalJewelry},
                    onSelectionChanged: (sel) {
                      HapticFeedback.lightImpact();
                      setState(() => _isPersonalJewelry = sel.first);
                    },
                  ),
                ),
                20.ver,
                SizedBox(
                  width: double.infinity,
                  height: 48.h,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: Text(context.strings.zakatSaveItem),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
