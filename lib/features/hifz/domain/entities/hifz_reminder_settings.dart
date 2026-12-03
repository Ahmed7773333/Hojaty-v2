import 'package:equatable/equatable.dart';
import 'package:hojaty/features/hifz/domain/entities/hifz_pace_mode.dart';

/// User preferences for Hifz reminders, reciter, and road pacing.
class HifzReminderSettings extends Equatable {
  final bool dailyReminderEnabled;
  final int reminderHour;
  final int reminderMinute;
  final HifzReminderMode reminderMode;
  final bool reviewAlertEnabled;
  final bool streakSaverEnabled;
  final HifzPaceMode paceMode;

  const HifzReminderSettings({
    this.dailyReminderEnabled = true,
    this.reminderHour = 20,
    this.reminderMinute = 0,
    this.reminderMode = HifzReminderMode.fixedTime,
    this.reviewAlertEnabled = true,
    this.streakSaverEnabled = true,
    this.paceMode = HifzPaceMode.balanced,
  });

  HifzReminderSettings copyWith({
    bool? dailyReminderEnabled,
    int? reminderHour,
    int? reminderMinute,
    HifzReminderMode? reminderMode,
    bool? reviewAlertEnabled,
    bool? streakSaverEnabled,
    HifzPaceMode? paceMode,
  }) {
    return HifzReminderSettings(
      dailyReminderEnabled: dailyReminderEnabled ?? this.dailyReminderEnabled,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      reminderMode: reminderMode ?? this.reminderMode,
      reviewAlertEnabled: reviewAlertEnabled ?? this.reviewAlertEnabled,
      streakSaverEnabled: streakSaverEnabled ?? this.streakSaverEnabled,
      paceMode: paceMode ?? this.paceMode,
    );
  }

  @override
  List<Object?> get props => [
        dailyReminderEnabled,
        reminderHour,
        reminderMinute,
        reminderMode,
        reviewAlertEnabled,
        streakSaverEnabled,
        paceMode,
      ];
}

