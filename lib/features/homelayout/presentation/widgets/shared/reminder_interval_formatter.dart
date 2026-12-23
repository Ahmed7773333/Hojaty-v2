import 'package:hojaty/core/utils/extensions/context_extensions.dart';
import 'package:material_ui/material_ui.dart';

String formatReminderInterval(BuildContext context, int minutes) {
  switch (minutes) {
    case 30:
      return context.strings.reminderEveryHalfHour;
    case 60:
      return context.strings.reminderEveryOneHour;
    case 90:
      return context.strings.reminderEveryOneAndHalfHours;
    case 120:
      return context.strings.reminderEveryTwoHours;
    case 150:
      return context.strings.reminderEveryTwoAndHalfHours;
    default:
      final hours = minutes ~/ 60;
      final hasHalf = minutes % 60 == 30;
      return hasHalf
          ? context.strings.reminderEveryHoursAndHalf(hours)
          : context.strings.reminderEveryHours(hours);
  }
}
