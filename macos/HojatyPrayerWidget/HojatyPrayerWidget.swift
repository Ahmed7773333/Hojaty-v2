import SwiftUI
import WidgetKit

struct HojatyPrayerWidget: Widget {
  let kind: String = "HojatyPrayerWidget"

  var body: some WidgetConfiguration {
    StaticConfiguration(kind: kind, provider: PrayerTimelineProvider()) { entry in
      HojatyPrayerWidgetView(entry: entry)
    }
    .configurationDisplayName("مواقيت الصلاة - حچتي")
    .description("عدّاد تنازلي مباشر لموعد الصلاة القادمة")
    .supportedFamilies([.systemMedium, .systemSmall])
    .contentMarginsDisabled()
  }
}

@main
struct HojatyPrayerWidgetBundle: WidgetBundle {
  var body: some Widget {
    HojatyPrayerWidget()
  }
}
