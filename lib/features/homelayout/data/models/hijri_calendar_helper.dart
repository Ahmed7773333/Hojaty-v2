import 'package:hojaty/features/homelayout/data/models/hijri_date_model.dart';
import 'package:hojaty/features/homelayout/data/models/islamic_event_raw_model.dart';
import 'package:hojaty/features/homelayout/data/models/next_ramadan_model.dart';
import 'package:hojaty/features/homelayout/data/models/occasion_item_model.dart';
import 'package:hojaty/features/homelayout/data/models/ramadan_check_response_model.dart';

class HijriCalendarHelper {
  static const int _islamicEpochJdn = 1948440;
  static const int _ummAlQuraStartYear = 1400;
  static const int _ummAlQuraEndYear = 1500;
  // JDN of 1979-11-20 = 1 Muharram 1400 AH (official Umm al-Qura calendar).
  static const int _ummAlQuraStartJdn = 2444198;

  // 12-bit month-length masks for 1400–1500 AH from System.Globalization.UmAlQuraCalendar.
  // Bit (month - 1) is 1 for a 30-day month and 0 for a 29-day month.
  static const List<int> _ummAlQuraMonthMasks = [
    0x695,
    0x52B,
    0xA57,
    0x4AE,
    0x976,
    0x56C,
    0xB55,
    0xAAA,
    0xA55,
    0x4AD,
    0x95D,
    0x2DA,
    0x5D9,
    0xDB2,
    0xBA4,
    0xB4A,
    0xA55,
    0x2B5,
    0x575,
    0xB6A,
    0xBD2,
    0xBC4,
    0xB89,
    0xA95,
    0x52D,
    0x5AD,
    0xB6A,
    0x6D4,
    0xDC9,
    0xD92,
    0xAA6,
    0x956,
    0x2AE,
    0x56D,
    0x36A,
    0xB55,
    0xAAA,
    0x94D,
    0x49D,
    0x95D,
    0x2BA,
    0x5B5,
    0x5AA,
    0xD55,
    0xA9A,
    0x92E,
    0x26E,
    0x55D,
    0xADA,
    0x6D4,
    0x6A5,
    0x54B,
    0xA97,
    0x54E,
    0xAAE,
    0x5AC,
    0xBA9,
    0xD92,
    0xB25,
    0x64B,
    0xCAB,
    0x55A,
    0xB55,
    0x6D2,
    0xEA5,
    0xE4A,
    0xA95,
    0x52D,
    0xAAD,
    0x36C,
    0x759,
    0x6D2,
    0x695,
    0x52D,
    0xA5B,
    0x4BA,
    0x9BA,
    0x3B4,
    0xB69,
    0xB52,
    0xAA6,
    0x4B6,
    0x96D,
    0x2EC,
    0x6D9,
    0xEB2,
    0xD54,
    0xD2A,
    0xA56,
    0x4AE,
    0x96D,
    0xD6A,
    0xB54,
    0xB29,
    0xA93,
    0x52B,
    0xA57,
    0x536,
    0xAB5,
    0x6AA,
    0xE93,
  ];

  static final List<int> _ummAlQuraYearStartJdns =
      _buildUmmAlQuraYearStartJdns();

  static List<int> _buildUmmAlQuraYearStartJdns() {
    final starts = List<int>.filled(_ummAlQuraMonthMasks.length + 1, 0);
    int jdn = _ummAlQuraStartJdn;
    for (int i = 0; i < _ummAlQuraMonthMasks.length; i++) {
      starts[i] = jdn;
      final mask = _ummAlQuraMonthMasks[i];
      for (int m = 0; m < 12; m++) {
        jdn += (mask & (1 << m)) != 0 ? 30 : 29;
      }
    }
    starts[_ummAlQuraMonthMasks.length] = jdn;
    return starts;
  }

  static const List<String> weekdaysAr = [
    'الإثنين',
    'الثلاثاء',
    'الأربعاء',
    'الخميس',
    'الجمعة',
    'السبت',
    'الأحد',
  ];

  static const List<String> weekdaysEn = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  static const List<String> hijriMonthsAr = [
    'محرم',
    'صفر',
    'ربيع الأول',
    'ربيع الآخر',
    'جمادى الأولى',
    'جمادى الآخرة',
    'رجب',
    'شعبان',
    'رمضان',
    'شوال',
    'ذو القعدة',
    'ذو الحجة',
  ];

  static const List<String> hijriMonthsEn = [
    'Muharram',
    'Safar',
    'Rabi\' al-Awwal',
    'Rabi\' al-Thani',
    'Jumada al-Awwal',
    'Jumada al-Thani',
    'Rajab',
    'Sha\'ban',
    'Ramadan',
    'Shawwal',
    'Dhu al-Qi\'dah',
    'Dhu al-Hijjah',
  ];

  static const List<String> gregorianMonthsAr = [
    'يناير',
    'فبراير',
    'مارس',
    'أبريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر',
  ];

  static const List<String> gregorianMonthsEn = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<int> hijriMonthLengths = [
    30,
    29,
    30,
    29,
    30,
    29,
    30,
    29,
    30,
    29,
    30,
    29,
  ];

  static String getHijriMonthName(int monthNumber, {required String language}) {
    final idx = (monthNumber - 1).clamp(0, 11);
    return language == 'ar' ? hijriMonthsAr[idx] : hijriMonthsEn[idx];
  }

  static String getGregorianMonthName(
    int monthNumber, {
    required String language,
  }) {
    final idx = (monthNumber - 1).clamp(0, 11);
    return language == 'ar' ? gregorianMonthsAr[idx] : gregorianMonthsEn[idx];
  }

  static String getWeekdayName(int weekday, {required String language}) {
    final idx = (weekday - 1).clamp(0, 6);
    return language == 'ar' ? weekdaysAr[idx] : weekdaysEn[idx];
  }

  /// Converts a Gregorian calendar date to an integer Julian Day Number.
  static int gregorianToJdn(int year, int month, int day) {
    final a = (14 - month) ~/ 12;
    final y = year + 4800 - a;
    final m = month + 12 * a - 3;
    return day +
        (153 * m + 2) ~/ 5 +
        365 * y +
        y ~/ 4 -
        y ~/ 100 +
        y ~/ 400 -
        32045;
  }

  /// Converts an integer Julian Day Number to a Gregorian [DateTime].
  static DateTime jdnToGregorian(int jdn) {
    final a = jdn + 32044;
    final b = (4 * a + 3) ~/ 146097;
    final c = a - (146097 * b) ~/ 4;
    final d = (4 * c + 3) ~/ 1461;
    final e = c - (1461 * d) ~/ 4;
    final m = (5 * e + 2) ~/ 153;
    final day = e - (153 * m + 2) ~/ 5 + 1;
    final month = m + 3 - 12 * (m ~/ 10);
    final year = 100 * b + d - 4800 + (m ~/ 10);
    return DateTime(year, month, day);
  }

  /// Converts an Islamic date to a JDN using the official Umm al-Qura table
  /// for 1400–1500 AH, falling back to the civil/tabular calendar outside it.
  static int islamicToJdn(int year, int month, int day) {
    if (year >= _ummAlQuraStartYear && year <= _ummAlQuraEndYear) {
      int jdn = _ummAlQuraYearStartJdns[year - _ummAlQuraStartYear];
      for (int m = 1; m < month; m++) {
        jdn += getHijriMonthLength(year, m);
      }
      return jdn + day - 1;
    }
    return day +
        (29.5 * (month - 1)).ceil() +
        (year - 1) * 354 +
        (3 + 11 * year) ~/ 30 +
        _islamicEpochJdn -
        1;
  }

  /// Converts a JDN to an Islamic date using the official Umm al-Qura table
  /// for 1400–1500 AH, falling back to the civil/tabular calendar outside it.
  static ({int year, int month, int day}) jdnToIslamic(int jdn) {
    if (jdn >= _ummAlQuraStartJdn && jdn < _ummAlQuraYearStartJdns.last) {
      int low = 0;
      int high = _ummAlQuraMonthMasks.length - 1;
      while (low < high) {
        final mid = (low + high + 1) >> 1;
        if (_ummAlQuraYearStartJdns[mid] <= jdn) {
          low = mid;
        } else {
          high = mid - 1;
        }
      }
      final year = _ummAlQuraStartYear + low;
      int remaining = jdn - _ummAlQuraYearStartJdns[low];
      for (int month = 1; month <= 12; month++) {
        final length = getHijriMonthLength(year, month);
        if (remaining < length) {
          return (year: year, month: month, day: remaining + 1);
        }
        remaining -= length;
      }
    }

    final l0 = jdn - _islamicEpochJdn + 10632;
    final n = (l0 - 1) ~/ 10631;
    final l1 = l0 - 10631 * n + 354;
    final j =
        ((10985 - l1) ~/ 5316) * ((50 * l1) ~/ 17719) +
        (l1 ~/ 5670) * ((43 * l1) ~/ 15238);
    final l2 =
        l1 -
        ((30 - j) ~/ 15) * ((17719 * j) ~/ 50) -
        (j ~/ 16) * ((15238 * j) ~/ 43) +
        29;
    final month = (24 * l2) ~/ 709;
    final day = l2 - (709 * month) ~/ 24;
    final year = 30 * n + j - 30;
    return (year: year, month: month, day: day);
  }

  /// Returns true when the given Hijri year has 355 days (Dhu al-Hijjah = 30
  /// in the tabular calendar).
  static bool isHijriLeapYear(int year) => ((11 * year + 14) % 30) < 11;

  /// Returns the number of days in the specified Hijri month and year using
  /// Umm al-Qura for 1400–1500 AH and tabular rules outside that range.
  static int getHijriMonthLength(int year, int month) {
    if (year >= _ummAlQuraStartYear && year <= _ummAlQuraEndYear) {
      final mask = _ummAlQuraMonthMasks[year - _ummAlQuraStartYear];
      return (mask & (1 << (month - 1))) != 0 ? 30 : 29;
    }
    if (month == 12) {
      return isHijriLeapYear(year) ? 30 : 29;
    }
    return month.isOdd ? 30 : 29;
  }

  /// Converts a Gregorian [DateTime] into a localized [HijriDateModel] offline.
  static HijriDateModel fromGregorian(
    DateTime date, {
    required String language,
  }) {
    final localDate = DateTime(date.year, date.month, date.day);
    final jdn = gregorianToJdn(localDate.year, localDate.month, localDate.day);
    final hijri = jdnToIslamic(jdn);
    final dd = hijri.day.toString().padLeft(2, '0');
    final mm = hijri.month.toString().padLeft(2, '0');

    return HijriDateModel(
      date: '$dd-$mm-${hijri.year}',
      format: 'DD-MM-YYYY',
      day: HijriDayModel(
        title: getWeekdayName(localDate.weekday, language: language),
        number: hijri.day,
      ),
      month: HijriMonthModel(
        number: hijri.month,
        title: getHijriMonthName(hijri.month, language: language),
      ),
      year: '${hijri.year}',
    );
  }

  /// Computes today's Hijri date, Ramadan status, and next Ramadan date offline.
  static RamadanCheckData calculateRamadanCheck({
    required String language,
    DateTime? now,
  }) {
    final currentDate = now ?? DateTime.now();
    final hijriDate = fromGregorian(currentDate, language: language);
    final isRamadan = hijriDate.monthNumber == 9;
    final nextRamadanYear = hijriDate.monthNumber < 9
        ? hijriDate.yearNumber
        : hijriDate.yearNumber + 1;
    final nextRamadanGreg = jdnToGregorian(islamicToJdn(nextRamadanYear, 9, 1));
    final dd = nextRamadanGreg.day.toString().padLeft(2, '0');
    final mm = nextRamadanGreg.month.toString().padLeft(2, '0');

    return RamadanCheckData(
      isRamadan: isRamadan,
      hijriDate: hijriDate,
      nextRamadan: NextRamadanModel(
        date: '$dd-$mm-${nextRamadanGreg.year}',
        timeLeft: '',
      ),
    );
  }

  /// Calculates occasions list from current Hijri date
  static List<OccasionItemModel> calculateOccasions(
    HijriDateModel currentHijri, {
    required String language,
    DateTime? now,
  }) {
    final isArabic = language == 'ar';
    final currentDate = now ?? DateTime.now();
    final todayJdn = gregorianToJdn(
      currentDate.year,
      currentDate.month,
      currentDate.day,
    );
    final curYear = currentHijri.yearNumber;

    final result = <OccasionItemModel>[];

    for (final raw in IslamicEventRawModel.allEvents) {
      int targetYear = curYear;
      int targetJdn = islamicToJdn(targetYear, raw.month, raw.day);
      if (targetJdn < todayJdn) {
        targetYear = curYear + 1;
        targetJdn = islamicToJdn(targetYear, raw.month, raw.day);
      }

      final dayDifference = targetJdn - todayJdn;
      final targetDateTime = jdnToGregorian(targetJdn);

      final title = isArabic ? raw.nameAr : raw.nameEn;
      final description = isArabic ? raw.descriptionAr : raw.descriptionEn;
      final monthName = getHijriMonthName(raw.month, language: language);
      final hijriDateStr =
          '${raw.day} $monthName $targetYear ${isArabic ? 'هـ' : 'AH'}';

      final gregMonthName = getGregorianMonthName(
        targetDateTime.month,
        language: language,
      );
      final gregorianDateStr =
          '${targetDateTime.day} $gregMonthName ${targetDateTime.year}';

      result.add(
        OccasionItemModel(
          id: raw.id,
          title: title,
          gregorianDate: gregorianDateStr,
          hijriDate: hijriDateStr,
          daysRemaining: dayDifference,
          description: description,
          iconType: raw.iconType,
          targetDateTime: targetDateTime,
          hijriMonth: raw.month,
          hijriDay: raw.day,
          hijriYear: targetYear,
        ),
      );
    }

    // Sort ascending by days remaining
    result.sort((a, b) => a.daysRemaining.compareTo(b.daysRemaining));
    return result;
  }

  /// Generates a calendar grid for a given Hijri month.
  /// [startWeekdayOffset]: 0 for Friday, 1 for Saturday, 2 for Sunday, etc.
  /// Defaults to the actual Friday-first weekday offset of day 1 of the month.
  static List<CalendarGridCell> generateHijriMonthGrid({
    required int monthNumber,
    required int yearNumber,
    required int activeDay,
    int? startWeekdayOffset,
  }) {
    final safeMonth = monthNumber.clamp(1, 12);
    final daysInCurrentMonth = getHijriMonthLength(yearNumber, safeMonth);
    final prevMonth = safeMonth == 1 ? 12 : safeMonth - 1;
    final prevYear = safeMonth == 1 ? yearNumber - 1 : yearNumber;
    final daysInPrevMonth = getHijriMonthLength(prevYear, prevMonth);

    final resolvedOffset =
        startWeekdayOffset ??
        (jdnToGregorian(islamicToJdn(yearNumber, safeMonth, 1)).weekday + 2) %
            7;

    final cells = <CalendarGridCell>[];

    // Leading days from previous month
    final leadingCount = resolvedOffset % 7;
    for (int i = leadingCount - 1; i >= 0; i--) {
      cells.add(
        CalendarGridCell(
          dayNumber: daysInPrevMonth - i,
          isCurrentMonth: false,
          isActive: false,
        ),
      );
    }

    // Days in current month
    for (int day = 1; day <= daysInCurrentMonth; day++) {
      cells.add(
        CalendarGridCell(
          dayNumber: day,
          isCurrentMonth: true,
          isActive: day == activeDay,
        ),
      );
    }

    // Trailing days from next month to complete rows (multiples of 7)
    final trailingCount = (7 - (cells.length % 7)) % 7;
    for (int day = 1; day <= trailingCount; day++) {
      cells.add(
        CalendarGridCell(
          dayNumber: day,
          isCurrentMonth: false,
          isActive: false,
        ),
      );
    }

    return cells;
  }

  /// Generates a calendar grid for a given Gregorian month
  static List<CalendarGridCell> generateGregorianMonthGrid({
    required int year,
    required int month,
    required int activeDay,
  }) {
    final firstDayOfMonth = DateTime(year, month);
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final daysInPrevMonth = DateTime(year, month, 0).day;

    // Convert weekday (Monday=1, Sunday=7) to Friday-first (Friday=0, Saturday=1, Sunday=2, Monday=3, etc.)
    // Friday (5) -> 0, Saturday (6) -> 1, Sunday (7) -> 2, Monday (1) -> 3, Tuesday (2) -> 4, Wednesday (3) -> 5, Thursday (4) -> 6
    final startOffset = (firstDayOfMonth.weekday + 2) % 7;

    final cells = <CalendarGridCell>[];

    // Previous month days
    for (int i = startOffset - 1; i >= 0; i--) {
      cells.add(
        CalendarGridCell(
          dayNumber: daysInPrevMonth - i,
          isCurrentMonth: false,
          isActive: false,
        ),
      );
    }

    // Current month days
    for (int day = 1; day <= daysInMonth; day++) {
      cells.add(
        CalendarGridCell(
          dayNumber: day,
          isCurrentMonth: true,
          isActive: day == activeDay,
        ),
      );
    }

    // Next month days
    final trailing = (7 - (cells.length % 7)) % 7;
    for (int day = 1; day <= trailing; day++) {
      cells.add(
        CalendarGridCell(
          dayNumber: day,
          isCurrentMonth: false,
          isActive: false,
        ),
      );
    }

    return cells;
  }
}

class CalendarGridCell {
  final int dayNumber;
  final bool isCurrentMonth;
  final bool isActive;

  const CalendarGridCell({
    required this.dayNumber,
    required this.isCurrentMonth,
    required this.isActive,
  });
}
