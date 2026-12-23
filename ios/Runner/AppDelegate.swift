import Flutter
import UIKit
import UserNotifications
import AVFoundation

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {

    private static let channelAsset = "com.wolfdev.hojaty/asset_delivery"
    private static let channelCompass = "com.wolfdev.hojaty/compass"
    private static let channelFlip = "com.wolfdev.hojaty/azan_flip"
    private static let channelNotification = "com.wolfdev.hojaty/notifications"
    private static let channelHifzPlatform = "com.wolfdev.hojaty/hifz_platform"

    private var flipMethodChannel: FlutterMethodChannel?
    private var notificationMethodChannel: FlutterMethodChannel?
    private var hifzPlatformChannel: FlutterMethodChannel?
    private var hifzAudioRecorder: AVAudioRecorder?
    private var hifzRecordingPath: String?
    private var channelsConfigured = false

    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        HojatyNotificationManager.shared.setupNotificationCategories()
        UNUserNotificationCenter.current().delegate = HojatyNotificationManager.shared

        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .default, options: [])
            try session.setActive(true)
        } catch {
            print("Failed to set AVAudioSession category: \(error)")
        }
        application.beginReceivingRemoteControlEvents()

        let result = super.application(application, didFinishLaunchingWithOptions: launchOptions)

        if let controller = window?.rootViewController as? FlutterViewController {
            setupChannels(messenger: controller.binaryMessenger)
        }

        return result
    }

    func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
        GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
        setupChannels(messenger: engineBridge.applicationRegistrar.messenger())
    }

    func setupChannels(messenger: FlutterBinaryMessenger) {
        guard !channelsConfigured else { return }
        channelsConfigured = true

        // 1. Asset Delivery (On-Demand Resources)
        let assetChannel = FlutterMethodChannel(name: AppDelegate.channelAsset, binaryMessenger: messenger)
        ODRAssetDeliveryHandler.shared.setup(channel: assetChannel)

        // 2. Compass Sensor
        let compassChannel = FlutterEventChannel(name: AppDelegate.channelCompass, binaryMessenger: messenger)
        HojatyCompassHandler.shared.register(channel: compassChannel)

        // 2b. Tilawa Offline Recitation Engine
        TilawaChannelHandler.shared.attach(messenger: messenger)

        // 3. Notifications & Alarms Channel
        notificationMethodChannel = FlutterMethodChannel(name: AppDelegate.channelNotification, binaryMessenger: messenger)
        notificationMethodChannel?.setMethodCallHandler { (call, result) in
            let args = call.arguments as? [String: Any]

            switch call.method {
            case "init":
                HojatyNotificationManager.shared.setupNotificationCategories()
                result(true)

            case "requestPermission":
                HojatyNotificationManager.shared.requestPermission { granted in
                    result(granted)
                }

            case "schedulePrayer":
                let id = args?["id"] as? Int ?? 100
                let triggerTimeMillis = (args?["triggerTimeMillis"] as? NSNumber)?.int64Value ?? 0
                let title = args?["title"] as? String ?? ""
                let body = args?["body"] as? String ?? ""
                let soundId = args?["soundId"] as? String
                let soundPath = args?["soundPath"] as? String

                HojatyNotificationManager.shared.schedulePrayer(
                    id: id,
                    triggerTimeMillis: triggerTimeMillis,
                    title: title,
                    body: body,
                    soundId: soundId,
                    soundPath: soundPath
                )
                result(true)

            case "cancelAllPrayers":
                HojatyNotificationManager.shared.cancelAllPrayers()
                result(true)

            case "schedulePrePrayer":
                let id = args?["id"] as? Int ?? 150
                let triggerTimeMillis = (args?["triggerTimeMillis"] as? NSNumber)?.int64Value ?? 0
                let title = args?["title"] as? String ?? ""
                let body = args?["body"] as? String ?? ""

                HojatyNotificationManager.shared.schedulePrePrayer(
                    id: id,
                    triggerTimeMillis: triggerTimeMillis,
                    title: title,
                    body: body
                )
                result(true)

            case "cancelAllPrePrayers":
                HojatyNotificationManager.shared.cancelAllPrePrayers()
                result(true)

            case "scheduleSalawat":
                let enabled = args?["enabled"] as? Bool ?? true
                let intervalMinutes = args?["intervalMinutes"] as? Int
                HojatyNotificationManager.shared.setSalawatEnabled(
                    enabled,
                    intervalMinutes: intervalMinutes
                )
                result(true)

            case "scheduleAyahReminder":
                let enabled = args?["enabled"] as? Bool ?? true
                let intervalMinutes = args?["intervalMinutes"] as? Int
                let rawAyahs = args?["ayahs"] as? [[String: Any]] ?? []
                let ayahs: [[String: String]] = rawAyahs.map { item in
                    [
                        "id": item["id"] as? String ?? "",
                        "title": item["title"] as? String ?? "",
                        "body": item["body"] as? String ?? ""
                    ]
                }
                HojatyNotificationManager.shared.setAyahReminderEnabled(
                    enabled,
                    ayahs: ayahs,
                    intervalMinutes: intervalMinutes
                )
                result(true)

            case "scheduleOccasion":
                let id = args?["id"] as? Int ?? 200
                let triggerTimeMillis = (args?["triggerTimeMillis"] as? NSNumber)?.int64Value ?? 0
                let title = args?["title"] as? String ?? ""
                let body = args?["body"] as? String ?? ""

                HojatyNotificationManager.shared.scheduleOccasion(
                    id: id,
                    triggerTimeMillis: triggerTimeMillis,
                    title: title,
                    body: body
                )
                result(true)

            case "cancelAllOccasions":
                HojatyNotificationManager.shared.cancelAllOccasions()
                result(true)

            case "scheduleHifz":
                let id = args?["id"] as? Int ?? 401
                let triggerTimeMillis = (args?["triggerTimeMillis"] as? NSNumber)?.int64Value ?? 0
                let title = args?["title"] as? String ?? ""
                let body = args?["body"] as? String ?? ""
                let surahId = args?["surahId"] as? Int ?? 0
                HojatyNotificationManager.shared.scheduleHifz(
                    id: id,
                    triggerTimeMillis: triggerTimeMillis,
                    title: title,
                    body: body,
                    surahId: surahId
                )
                result(true)

            case "cancelAllHifz":
                HojatyNotificationManager.shared.cancelAllHifz()
                result(true)

            case "showTestNotification":
                let soundId = args?["soundId"] as? String
                let soundPath = args?["soundPath"] as? String
                let title = args?["title"] as? String ?? "اختبار تنبيه الصلاة والأذان"
                let body = args?["body"] as? String ?? "حان الآن وقت صلاة الظهر - حي على الصلاة"

                HojatyNotificationManager.shared.showTestNotification(
                    soundId: soundId,
                    soundPath: soundPath,
                    title: title,
                    body: body
                )
                result(true)

            case "showTestPreAdhanNotification":
                let title = args?["title"] as? String ?? "اقترب موعد صلاة الظهر"
                let body = args?["body"] as? String ?? "فاضل 5 دقائق على صلاة الظهر، استعد للصلاة"

                HojatyNotificationManager.shared.showTestPreAdhanNotification(
                    title: title,
                    body: body
                )
                result(true)

            case "showTestSalawatNotification":
                let title = args?["title"] as? String ?? "الصلاة على النبي ﷺ"
                let body = args?["body"] as? String ?? "اللهم صلِّ وسلِّم وبارك على سيدنا محمد وعلى آله وصحبه أجمعين"

                HojatyNotificationManager.shared.showTestSalawatNotification(
                    title: title,
                    body: body
                )
                result(true)

            case "stopAllAudio":
                HojatyAzanPlayer.shared.stop()
                HojatyFlipDetector.shared.stop()
                result(true)

            default:
                result(FlutterMethodNotImplemented)
            }
        }

        // 4. Azan Flip & Native Player Channel
        flipMethodChannel = FlutterMethodChannel(name: AppDelegate.channelFlip, binaryMessenger: messenger)
        flipMethodChannel?.setMethodCallHandler { (call, result) in
            let args = call.arguments as? [String: Any]

            switch call.method {
            case "startFlipDetector":
                let notifId = args?["notificationId"] as? Int
                HojatyFlipDetector.shared.start(notificationId: notifId)
                result(true)

            case "stopFlipDetector":
                HojatyFlipDetector.shared.stop()
                HojatyAzanPlayer.shared.stop()
                result(true)

            case "playAzanNative":
                let soundPath = args?["soundPath"] as? String
                let soundId = args?["soundId"] as? String
                HojatyAzanPlayer.shared.play(soundPath: soundPath, soundId: soundId)
                result(true)

            case "stopAzanNative":
                HojatyAzanPlayer.shared.stop()
                result(true)

            case "isAzanNativePlaying":
                result(HojatyAzanPlayer.shared.isPlaying)

            default:
                result(FlutterMethodNotImplemented)
            }
        }

        // Flip detector callback to Flutter
        HojatyFlipDetector.shared.onAzanStoppedCallback = { [weak self] notifId in
            DispatchQueue.main.async {
                self?.flipMethodChannel?.invokeMethod(
                    "onAzanStoppedByFlip",
                    arguments: ["notificationId": notifId as Any]
                )
            }
        }

        // 5. Hifz Platform Channel (Wakelock & iCloud Backup Exclusion)
        hifzPlatformChannel = FlutterMethodChannel(name: AppDelegate.channelHifzPlatform, binaryMessenger: messenger)
        hifzPlatformChannel?.setMethodCallHandler { [weak self] (call, result) in
            guard let self = self else {
                result(FlutterError(code: "DISPOSED", message: "AppDelegate unavailable", details: nil))
                return
            }
            let args = call.arguments as? [String: Any]
            switch call.method {
            case "setWakelock":
                let enabled = args?["enabled"] as? Bool ?? false
                DispatchQueue.main.async {
                    UIApplication.shared.isIdleTimerDisabled = enabled
                }
                result(true)
            case "excludeFromBackup":
                if let path = args?["path"] as? String {
                    var url = URL(fileURLWithPath: path)
                    var resourceValues = URLResourceValues()
                    resourceValues.isExcludedFromBackup = true
                    do {
                        try url.setResourceValues(resourceValues)
                    } catch {
                        // Ignore if directory does not exist yet
                    }
                }
                result(true)
            case "requestMicPermission":
                if #available(iOS 17.0, *) {
                    AVAudioApplication.requestRecordPermission { granted in
                        DispatchQueue.main.async {
                            result(granted)
                        }
                    }
                } else {
                    AVAudioSession.sharedInstance().requestRecordPermission { granted in
                        DispatchQueue.main.async {
                            result(granted)
                        }
                    }
                }
            case "startRecording":
                guard let outputPath = args?["outputPath"] as? String, !outputPath.isEmpty else {
                    result(FlutterError(code: "INVALID_PATH", message: "outputPath is required", details: nil))
                    return
                }
                let url = URL(fileURLWithPath: outputPath)
                let parent = url.deletingLastPathComponent()
                try? FileManager.default.createDirectory(at: parent, withIntermediateDirectories: true)
                do {
                    let session = AVAudioSession.sharedInstance()
                    try session.setCategory(.playAndRecord, mode: .default, options: [.defaultToSpeaker])
                    try session.setActive(true)
                    let settings: [String: Any] = [
                        AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                        AVSampleRateKey: 44100,
                        AVNumberOfChannelsKey: 1,
                        AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
                    ]
                    self.hifzAudioRecorder?.stop()
                    let recorder = try AVAudioRecorder(url: url, settings: settings)
                    recorder.isMeteringEnabled = true
                    recorder.prepareToRecord()
                    let started = recorder.record()
                    self.hifzAudioRecorder = recorder
                    self.hifzRecordingPath = outputPath
                    result(started)
                } catch {
                    try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [])
                    result(FlutterError(code: "RECORD_START_FAILED", message: error.localizedDescription, details: nil))
                }
            case "stopRecording":
                let path = self.hifzRecordingPath
                self.hifzAudioRecorder?.stop()
                self.hifzAudioRecorder = nil
                self.hifzRecordingPath = nil
                try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [])
                result(path)
            case "getAmplitude":
                if let recorder = self.hifzAudioRecorder, recorder.isRecording {
                    recorder.updateMeters()
                    let db = recorder.averagePower(forChannel: 0)
                    let normalized = max(0.0, min(1.0, Double((db + 55.0) / 55.0)))
                    result(normalized)
                } else {
                    result(0.0)
                }
            default:
                result(FlutterMethodNotImplemented)
            }
        }
    }
}
