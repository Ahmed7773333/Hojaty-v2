import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_business_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_cash_form.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_debts_drawer.dart';
import 'package:hojaty/features/zakat/presentation/widgets/zakat_gold_silver_form.dart';
import 'package:material_ui/material_ui.dart';

class ZakatCombinedForm extends StatelessWidget {
  const ZakatCombinedForm({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final iconColor = isDark
        ? AppColors.accentGoldLight
        : context.colors.primary;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Card(
          margin: EdgeInsetsDirectional.zero,
          clipBehavior: Clip.antiAlias,
          child: Theme(
            data: context.theme.copyWith(dividerColor: AppColors.transparent),
            child: ExpansionTile(
              initiallyExpanded: true,
              leading: Icon(Icons.account_balance_wallet_rounded, color: iconColor),
              title: Text(
                context.strings.zakatCombinedCashSection,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp,
                ),
              ),
              childrenPadding: EdgeInsetsDirectional.fromSTEB(
                12.w,
                0,
                12.w,
                12.h,
              ),
              children: const [ZakatCashForm(includeDebts: false)],
            ),
          ),
        ),
        12.ver,
        Card(
          margin: EdgeInsetsDirectional.zero,
          clipBehavior: Clip.antiAlias,
          child: Theme(
            data: context.theme.copyWith(dividerColor: AppColors.transparent),
            child: ExpansionTile(
              leading: Icon(Icons.diamond_outlined, color: iconColor),
              title: Text(
                context.strings.zakatCombinedGoldSilverSection,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp,
                ),
              ),
              childrenPadding: EdgeInsetsDirectional.fromSTEB(
                12.w,
                0,
                12.w,
                12.h,
              ),
              children: const [ZakatGoldSilverForm(includeDebts: false)],
            ),
          ),
        ),
        12.ver,
        Card(
          margin: EdgeInsetsDirectional.zero,
          clipBehavior: Clip.antiAlias,
          child: Theme(
            data: context.theme.copyWith(dividerColor: AppColors.transparent),
            child: ExpansionTile(
              leading: Icon(Icons.storefront_rounded, color: iconColor),
              title: Text(
                context.strings.zakatCombinedBusinessSection,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp,
                ),
              ),
              childrenPadding: EdgeInsetsDirectional.fromSTEB(
                12.w,
                0,
                12.w,
                12.h,
              ),
              children: const [ZakatBusinessForm()],
            ),
          ),
        ),
        12.ver,
        const ZakatDebtsDrawer(),
      ],
    );
  }
}
