import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_athkar_quick_access_card.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_hadith_quick_access_card.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_hojaty_ai_quick_access_card.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_occasion_quick_access_card.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_quran_quick_access_card.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_radio_quick_access_card.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_sebha_quick_access_card.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/home/home_zakat_quick_access_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeQuickAccessWidget extends StatelessWidget {
  const HomeQuickAccessWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 720;

          if (isWide) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.strings.quickAccess,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: 18.sp,
                  ),
                ),
                14.ver,
                const IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: HomeQuranQuickAccessCard()),
                      SizedBox(width: 14),
                      Expanded(child: HomeHojatyAiQuickAccessCard()),
                    ],
                  ),
                ),
                14.ver,
                const IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: HomeOccasionQuickAccessCard()),
                      SizedBox(width: 12),
                      Expanded(child: HomeAthkarQuickAccessCard()),
                      SizedBox(width: 12),
                      Expanded(child: HomeRadioQuickAccessCard()),
                      SizedBox(width: 12),
                      Expanded(child: HomeSebhaQuickAccessCard()),
                    ],
                  ),
                ),
                14.ver,
                const IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: HomeHadithQuickAccessCard()),
                      SizedBox(width: 14),
                      Expanded(child: HomeZakatQuickAccessCard()),
                    ],
                  ),
                ),
              ],
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.strings.quickAccess,
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  fontSize: 18.sp,
                ),
              ),
              14.ver,
              const HomeQuranQuickAccessCard(),
              12.ver,
              const IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: HomeOccasionQuickAccessCard()),
                    SizedBox(width: 12),
                    Expanded(child: HomeAthkarQuickAccessCard()),
                  ],
                ),
              ),
              12.ver,
              const IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: HomeRadioQuickAccessCard()),
                    SizedBox(width: 12),
                    Expanded(child: HomeSebhaQuickAccessCard()),
                  ],
                ),
              ),
              12.ver,
              const HomeHadithQuickAccessCard(),
              12.ver,
              const HomeZakatQuickAccessCard(),
              12.ver,
              const HomeHojatyAiQuickAccessCard(),
            ],
          );
        },
      ),
    );
  }
}
