import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hojaty/config/theme/liquid_glass_surface_variant.dart';
import 'package:hojaty/core/utils/app_colors.dart';
import 'package:hojaty/core/utils/assets.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/core/utils/screen_util_like.dart';
import 'package:hojaty/core/widgets/liquid_glass_container.dart';
import 'package:hojaty/features/homelayout/data/models/hijri_calendar_helper.dart';
import 'package:hojaty/features/homelayout/data/models/live_time_helper.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_bloc.dart';
import 'package:hojaty/features/homelayout/presentation/bloc/homelayout_state.dart';
import 'package:hojaty/features/homelayout/presentation/widgets/occasions/live_timer_display.dart';

class RamadanHeroCardWidget extends StatelessWidget {
  const RamadanHeroCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomelayoutBloc, HomelayoutState>(
      buildWhen: (prev, curr) =>
          prev.ramadanCheckData != curr.ramadanCheckData ||
          prev.currentLanguage != curr.currentLanguage,
      builder: (context, state) {
        final isArabic = Localizations.localeOf(context).languageCode == 'ar';
        final lang = isArabic ? 'ar' : 'en';
        final data =
            state.ramadanCheckData ??
            HijriCalendarHelper.calculateRamadanCheck(language: lang);
        final nextRamadan = data.nextRamadan;
        final targetEnd = nextRamadan.targetDateTime;
        final isRamadan = data.isRamadan;
        final hijriDate = data.hijriDate;
        final nextRamadanYear = hijriDate.monthNumber < 9
            ? hijriDate.yearNumber
            : hijriDate.yearNumber + 1;

        final ramadanDateStr = isRamadan
            ? (isArabic
                  ? '${hijriDate.dayNumber} رمضان ${hijriDate.yearNumber} هـ'
                  : '${hijriDate.dayNumber} Ramadan ${hijriDate.yearNumber} AH')
            : (isArabic
                  ? '1 رمضان $nextRamadanYear هـ (${nextRamadan.date})'
                  : '1 Ramadan $nextRamadanYear AH (${nextRamadan.date})');

        final remainingDays = targetEnd.difference(DateTime.now()).inDays;

        return LiquidGlassContainer(
          variant: LiquidGlassSurfaceVariant.brandCard,
          borderRadius: BorderRadius.circular(24.r),
          padding: EdgeInsets.all(22.r),
          fallbackDecoration: BoxDecoration(
            color: AppColors.primaryDark,
            borderRadius: BorderRadius.circular(22.r),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryDark.withValues(alpha: 0.25),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(Assets.ramadanIcon),
                  8.hor,
                  Text(
                    context.strings.ramadanKareem,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: AppColors.accentGoldLight,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
              8.ver,
              Text(
                isRamadan
                    ? (isArabic
                          ? 'اليوم ${hijriDate.dayNumber} من رمضان'
                          : 'Day ${hijriDate.dayNumber} of Ramadan')
                    : context.strings.ramadanDay1Title,
                style: context.textTheme.headlineMedium?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 24.sp,
                ),
              ),
              4.ver,
              Text(
                ramadanDateStr,
                style: context.textTheme.bodySmall?.copyWith(
                  color: AppColors.darkTextSecondary,
                  fontSize: 13.sp,
                ),
              ),
              20.ver,
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: 20.w,
                  vertical: 20.h,
                ),
                decoration: BoxDecoration(
                  color: AppColors.black.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            isRamadan
                                ? (isArabic
                                      ? 'متبقى على الإفطار'
                                      : 'Time until Iftar')
                                : context.strings.remainingOnRamadan,
                            style: context.textTheme.bodySmall?.copyWith(
                              color: AppColors.darkTextSecondary,
                              fontSize: 13.sp,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        8.hor,
                        if (!isRamadan)
                          Text(
                            nextRamadan.formattedTimeLeft(language: lang),
                            style: context.textTheme.bodySmall?.copyWith(
                              color: AppColors.accentGoldLight,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.sp,
                            ),
                          ),
                      ],
                    ),
                    12.ver,
                    Center(
                      child: LiveTimerDisplay(
                        end: targetEnd,
                        format: LiveTimeFormat.short,
                        style: context.textTheme.headlineLarge?.copyWith(
                          color: AppColors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 32.sp,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                    4.ver,
                    if (!isRamadan)
                      Center(
                        child: Text(
                          context.strings.daysRemainingUnit(remainingDays),
                          style: context.textTheme.bodySmall?.copyWith(
                            color: AppColors.darkTextSecondary,
                            fontWeight: FontWeight.w600,
                            fontSize: 13.sp,
                          ),
                        ),
                      ),
                    if (isRamadan) ...[
                      12.ver,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            isArabic ? 'المغرب 07:10 م' : 'Maghrib 07:10 PM',
                            style: context.textTheme.bodySmall?.copyWith(
                              color: AppColors.darkTextSecondary,
                              fontSize: 12.sp,
                            ),
                          ),
                          Text(
                            isArabic ? 'الفجر 05:10 ص' : 'Fajr 05:10 AM',
                            style: context.textTheme.bodySmall?.copyWith(
                              color: AppColors.darkTextSecondary,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// =========================================================================
// ARCHIVED ORIGINAL RAMADAN HERO CARD WIDGET
// =========================================================================
// class RamadanHeroCardWidget extends StatelessWidget {
//   const RamadanHeroCardWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(22.r),
//       decoration: BoxDecoration(
//         color: AppColors.primaryDark,
//         borderRadius: BorderRadius.circular(22.r),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.primaryDark.withValues(alpha: 0.25),
//             blurRadius: 16,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Image.asset(Assets.ramadanIcon),
//               8.hor,
//               Text(
//                 context.strings.ramadanKareem,
//                 style: context.textTheme.bodySmall?.copyWith(
//                   color: AppColors.accentGoldLight,
//                   fontWeight: FontWeight.w700,
//                   fontSize: 12.sp,
//                 ),
//               ),
//             ],
//           ),
//           8.ver,
//           Text(
//             context.strings.ramadanDay1Title,
//             style: context.textTheme.headlineMedium?.copyWith(
//               color: AppColors.white,
//               fontWeight: FontWeight.w800,
//               fontSize: 24.sp,
//             ),
//           ),
//           4.ver,
//           Text(
//             context.strings.ramadanDay1Date,
//             style: context.textTheme.bodySmall?.copyWith(
//               color: AppColors.darkTextSecondary,
//               fontSize: 13.sp,
//             ),
//           ),
//           20.ver,
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
//             decoration: BoxDecoration(
//               color: AppColors.black.withValues(alpha: 0.2),
//               borderRadius: BorderRadius.circular(16.r),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   context.strings.remainingOnRamadan,
//                   style: context.textTheme.bodySmall?.copyWith(
//                     color: AppColors.darkTextSecondary,
//                     fontSize: 13.sp,
//                   ),
//                 ),
//                 8.ver,
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.baseline,
//                   textBaseline: TextBaseline.alphabetic,
//                   children: [
//                     Text(
//                       '60:15:20',
//                       style: context.textTheme.headlineLarge?.copyWith(
//                         color: AppColors.white,
//                         fontWeight: FontWeight.w800,
//                         fontSize: 30.sp,
//                         letterSpacing: 1.5,
//                       ),
//                     ),
//                     8.hor,
//                     Text(
//                       context.strings.daysRemainingUnit(1),
//                       style: context.textTheme.bodySmall?.copyWith(
//                         color: AppColors.darkTextSecondary,
//                         fontSize: 14.sp,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
