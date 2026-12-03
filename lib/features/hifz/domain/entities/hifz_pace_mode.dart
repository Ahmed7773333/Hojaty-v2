/// Pacing presets for adjusting daily portion density while preserving thematic stations.
enum HifzPaceMode {
  relaxed,
  balanced,
  intensive;

  static HifzPaceMode fromName(String? value) {
    for (final mode in values) {
      if (mode.name == value) return mode;
    }
    return HifzPaceMode.balanced;
  }
}

/// Scheduling anchor for the daily Hifz memorization reminder.
enum HifzReminderMode {
  fixedTime,
  afterFajr,
  afterMaghrib,
  afterIsha;

  static HifzReminderMode fromName(String? value) {
    for (final mode in values) {
      if (mode.name == value) return mode;
    }
    return HifzReminderMode.fixedTime;
  }
}

