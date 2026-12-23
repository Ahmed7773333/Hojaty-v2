import Cocoa
import Foundation
import ServiceManagement

/// macOS Menu Bar extra (`NSStatusItem`) showing the countdown to the next prayer,
/// quick Azan mute, launch-at-login toggle, and window restore.
final class HojatyMenuBarController: NSObject {
  static let shared = HojatyMenuBarController()

  static let appGroupId = "2CG8TH9V69.group.com.saddaq.hojaty"

  private var statusItem: NSStatusItem?
  private var refreshTimer: Timer?

  private var nextPrayerInfoItem: NSMenuItem?
  private var stopAzanItem: NSMenuItem?
  private var launchAtLoginItem: NSMenuItem?

  private struct ScheduleSlot: Codable {
    let key: String
    let nameAr: String
    let nameEn: String
    let timeFormattedAr: String
    let timeFormattedEn: String
    let timestampMs: Int64

    var targetDate: Date {
      Date(timeIntervalSince1970: TimeInterval(timestampMs) / 1000.0)
    }
  }

  func setup() {
    guard statusItem == nil else { return }

    let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    if let button = item.button {
      button.image = NSImage(
        systemSymbolName: "moon.stars.fill",
        accessibilityDescription: "Hojaty"
      )
      button.imagePosition = .imageLeading
      button.title = " حچتي"
    }

    let menu = NSMenu()

    let infoItem = NSMenuItem(title: "مواقيت الصلاة — حچتي", action: nil, keyEquivalent: "")
    infoItem.isEnabled = false
    menu.addItem(infoItem)
    self.nextPrayerInfoItem = infoItem

    menu.addItem(.separator())

    let openItem = NSMenuItem(
      title: "فتح حچتي",
      action: #selector(openMainWindow),
      keyEquivalent: "o"
    )
    openItem.target = self
    menu.addItem(openItem)

    let stopItem = NSMenuItem(
      title: "إيقاف الأذان",
      action: #selector(stopAzan),
      keyEquivalent: "s"
    )
    stopItem.target = self
    stopItem.isEnabled = HojatyAzanPlayer.shared.isPlaying
    menu.addItem(stopItem)
    self.stopAzanItem = stopItem

    menu.addItem(.separator())

    let loginItem = NSMenuItem(
      title: "تشغيل عند تسجيل الدخول",
      action: #selector(toggleLaunchAtLogin),
      keyEquivalent: ""
    )
    loginItem.target = self
    loginItem.state = (SMAppService.mainApp.status == .enabled) ? .on : .off
    menu.addItem(loginItem)
    self.launchAtLoginItem = loginItem

    menu.addItem(.separator())

    let quitItem = NSMenuItem(
      title: "إنهاء حچتي",
      action: #selector(quitApp),
      keyEquivalent: "q"
    )
    quitItem.target = self
    menu.addItem(quitItem)

    item.menu = menu
    self.statusItem = item

    HojatyAzanPlayer.shared.onPlaybackStateChanged = { [weak self] isPlaying in
      DispatchQueue.main.async {
        self?.stopAzanItem?.isEnabled = isPlaying
      }
    }

    refresh()
    refreshTimer?.invalidate()
    refreshTimer = Timer.scheduledTimer(withTimeInterval: 30.0, repeats: true) { [weak self] _ in
      self?.refresh()
    }
  }

  func refresh() {
    DispatchQueue.main.async { [weak self] in
      guard let self = self, let button = self.statusItem?.button else { return }

      self.stopAzanItem?.isEnabled = HojatyAzanPlayer.shared.isPlaying
      self.launchAtLoginItem?.state = (SMAppService.mainApp.status == .enabled) ? .on : .off

      guard let defaults = UserDefaults(suiteName: Self.appGroupId),
            defaults.bool(forKey: "is_initialized") else {
        button.title = " حچتي"
        self.nextPrayerInfoItem?.title = "مواقيت الصلاة — حچتي"
        return
      }

      let isArabic = (defaults.string(forKey: "language") ?? "ar") == "ar"
      let now = Date()

      if let json = defaults.string(forKey: "prayer_schedule_json"),
         let data = json.data(using: .utf8),
         let slots = try? JSONDecoder().decode([ScheduleSlot].self, from: data),
         let next = slots.filter({ $0.targetDate > now }).sorted(by: { $0.timestampMs < $1.timestampMs }).first {
        let name = isArabic ? next.nameAr : next.nameEn
        let time = isArabic ? next.timeFormattedAr : next.timeFormattedEn
        let remaining = Self.formatRemaining(from: now, to: next.targetDate)
        button.title = " \(name) \(remaining)"
        self.nextPrayerInfoItem?.title = "\(name) • \(time) (\(remaining))"
        return
      }

      let tsMs = (defaults.object(forKey: "next_prayer_timestamp_ms") as? NSNumber)?.int64Value ?? 0
      let targetDate = Date(timeIntervalSince1970: TimeInterval(tsMs) / 1000.0)
      if tsMs > 0, targetDate > now {
        let name = isArabic
          ? (defaults.string(forKey: "next_prayer_name_ar") ?? "")
          : (defaults.string(forKey: "next_prayer_name_en") ?? "")
        let time = defaults.string(forKey: "next_prayer_time_formatted") ?? ""
        let remaining = Self.formatRemaining(from: now, to: targetDate)
        button.title = " \(name) \(remaining)"
        self.nextPrayerInfoItem?.title = "\(name) • \(time) (\(remaining))"
      } else {
        button.title = " حچتي"
        self.nextPrayerInfoItem?.title = isArabic ? "افتح التطبيق لتحديث المواقيت" : "Open app to update prayer times"
      }
    }
  }

  private static func formatRemaining(from now: Date, to target: Date) -> String {
    let totalMinutes = max(0, Int(target.timeIntervalSince(now) / 60.0))
    let hours = totalMinutes / 60
    let minutes = totalMinutes % 60
    return String(format: "%02d:%02d", hours, minutes)
  }

  @objc private func openMainWindow() {
    NSApp.activate(ignoringOtherApps: true)
    for window in NSApp.windows where window is MainFlutterWindow {
      window.makeKeyAndOrderFront(self)
      break
    }
  }

  @objc private func stopAzan() {
    HojatyAzanPlayer.shared.stop()
  }

  @objc private func toggleLaunchAtLogin() {
    do {
      if SMAppService.mainApp.status == .enabled {
        try SMAppService.mainApp.unregister()
      } else {
        try SMAppService.mainApp.register()
      }
    } catch {
      print("Failed to toggle Launch at Login: \(error)")
    }
    launchAtLoginItem?.state = (SMAppService.mainApp.status == .enabled) ? .on : .off
  }

  @objc private func quitApp() {
    NSApp.terminate(nil)
  }
}
