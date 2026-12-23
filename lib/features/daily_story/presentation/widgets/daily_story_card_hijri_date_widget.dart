import 'package:hojaty/core/utils/app_fonts.dart';
import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:hojaty/features/daily_story/presentation/utils/daily_story_palette_style.dart';
import 'package:hojaty/features/homelayout/data/models/hijri_calendar_helper.dart';
import 'package:material_ui/material_ui.dart';

class DailyStoryCardHijriDateWidget extends StatelessWidget {
  final DateTime date;
  final DailyStoryPaletteStyle style;
  final double unit;

  const DailyStoryCardHijriDateWidget({
    super.key,
    required this.date,
    required this.style,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final hijriDate = HijriCalendarHelper.fromGregorian(
      date,
      language: lang,
    ).formattedWithEra;

    return Text(
      hijriDate,
      textAlign: TextAlign.center,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: context.textTheme.labelMedium?.copyWith(
        fontFamily: AppFonts.notoKufiArabic,
        fontSize: 11 * unit,
        fontWeight: FontWeight.w500,
        color: style.secondaryText,
      ),
    );
  }
}
