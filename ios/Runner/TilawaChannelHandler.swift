import AVFoundation
import Flutter
import Foundation
import Tilawa

private final class TilawaStreamHandler: NSObject, FlutterStreamHandler {
    var onSinkChanged: ((FlutterEventSink?) -> Void)?

    func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        onSinkChanged?(events)
        return nil
    }

    func onCancel(withArguments arguments: Any?) -> FlutterError? {
        onSinkChanged?(nil)
        return nil
    }
}

/// Native iOS bridge wrapping the SwiftPM `Tilawa` SDK behind dedicated Flutter channels.
final class TilawaChannelHandler {
    static let shared = TilawaChannelHandler()

    private static let methodsChannelName = "com.wolfdev.hojaty/tilawa_methods"
    private static let eventsChannelName = "com.wolfdev.hojaty/tilawa_events"
    private static let progressChannelName = "com.wolfdev.hojaty/tilawa_progress"

    private var methodChannel: FlutterMethodChannel?
    private var eventsChannel: FlutterEventChannel?
    private var progressChannel: FlutterEventChannel?

    private let eventsStreamHandler = TilawaStreamHandler()
    private let progressStreamHandler = TilawaStreamHandler()

    private var eventSink: FlutterEventSink?
    private var progressSink: FlutterEventSink?

    private var tilawa: Tilawa?
    private var activeSession: TilawaSession?
    private var activeMicrophone: Microphone?
    private var eventsTask: Task<Void, Never>?

    private var cacheDirectory: URL {
        FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("tilawa")
    }

    private init() {
        eventsStreamHandler.onSinkChanged = { [weak self] sink in
            self?.eventSink = sink
        }
        progressStreamHandler.onSinkChanged = { [weak self] sink in
            self?.progressSink = sink
        }
    }

    func attach(messenger: FlutterBinaryMessenger) {
        methodChannel = FlutterMethodChannel(
            name: Self.methodsChannelName,
            binaryMessenger: messenger
        )
        methodChannel?.setMethodCallHandler { [weak self] call, result in
            self?.handleMethodCall(call, result: result)
        }

        eventsChannel = FlutterEventChannel(
            name: Self.eventsChannelName,
            binaryMessenger: messenger
        )
        eventsChannel?.setStreamHandler(eventsStreamHandler)

        progressChannel = FlutterEventChannel(
            name: Self.progressChannelName,
            binaryMessenger: messenger
        )
        progressChannel?.setStreamHandler(progressStreamHandler)
    }

    private func handleMethodCall(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
        switch call.method {
        case "checkModelStatus":
            handleCheckModelStatus(result: result)
        case "initialize":
            handleInitialize(result: result)
        case "startMemorization":
            handleStartMemorization(call: call, result: result)
        case "stopSession":
            handleStopSession(result: result)
        case "clearModelCache":
            handleClearModelCache(result: result)
        case "dispose":
            handleDispose(result: result)
        default:
            result(FlutterMethodNotImplemented)
        }
    }

    private func handleCheckModelStatus(result: @escaping FlutterResult) {
        let dir = cacheDirectory
        let isInitialized = self.tilawa != nil
        DispatchQueue.global(qos: .utility).async {
            var totalBytes: Int64 = 0
            var hasModel = false
            var hasReference = false
            let fm = FileManager.default
            if let enumerator = fm.enumerator(
                at: dir,
                includingPropertiesForKeys: [.isRegularFileKey, .fileSizeKey],
                options: [.skipsHiddenFiles]
            ) {
                for case let fileURL as URL in enumerator {
                    guard let values = try? fileURL.resourceValues(forKeys: [.isRegularFileKey, .fileSizeKey]),
                          values.isRegularFile == true else {
                        continue
                    }
                    totalBytes += Int64(values.fileSize ?? 0)
                    let name = fileURL.lastPathComponent.lowercased()
                    if name.hasSuffix(".onnx") { hasModel = true }
                    if name.contains("ref") && name.hasSuffix(".json") { hasReference = true }
                }
            }
            let payload: [String: Any] = [
                "isAvailable": true,
                "isDownloaded": hasModel && hasReference,
                "cachedBytes": totalBytes,
                "isInitialized": isInitialized,
            ]
            DispatchQueue.main.async {
                result(payload)
            }
        }
    }

    private func handleInitialize(result: @escaping FlutterResult) {
        if tilawa != nil {
            emitWarmupReady()
            result(true)
            return
        }

        Task {
            do {
                var options = TilawaOptions(
                    tier: .auto,
                    telemetry: false,
                    onProgress: { [weak self] progress in
                        let payload: [String: Any] = [
                            "stage": progress.stage,
                            "loaded": progress.loaded,
                            "total": progress.total,
                            "fraction": progress.fraction,
                            "isReady": false,
                        ]
                        DispatchQueue.main.async {
                            self?.progressSink?(payload)
                        }
                    }
                )
                options.cacheDirectory = self.cacheDirectory
                let engine = try await Tilawa.create(options)
                await MainActor.run {
                    self.tilawa = engine
                    self.emitWarmupReady()
                    result(true)
                }
            } catch let error as TilawaError {
                await MainActor.run {
                    result(
                        FlutterError(
                            code: error.name,
                            message: error.message,
                            details: error.stage ?? error.reason
                        )
                    )
                }
            } catch {
                await MainActor.run {
                    result(
                        FlutterError(
                            code: "TilawaLoadError",
                            message: error.localizedDescription,
                            details: "model"
                        )
                    )
                }
            }
        }
    }

    private func handleStartMemorization(call: FlutterMethodCall, result: @escaping FlutterResult) {
        guard let engine = tilawa else {
            result(FlutterError(code: "TilawaLoadError", message: "Tilawa engine is not initialized", details: "model"))
            return
        }
        let args = call.arguments as? [String: Any] ?? [:]
        let surah = args["surah"] as? Int ?? 1
        let fromAyah = args["fromAyah"] as? Int ?? 1
        let toAyah = args["toAyah"] as? Int ?? fromAyah
        let confirmMode = args["confirm"] as? String ?? "next-word"
        let confirmDelayMs = (args["confirmDelayMs"] as? NSNumber)?.doubleValue ?? 2500.0
        let minConfidence = (args["minConfidence"] as? NSNumber)?.doubleValue ?? 0.6
        let countSelfCorrections = args["countSelfCorrections"] as? Bool ?? false
        let pronunciation = args["pronunciation"] as? Bool ?? false

        let confirm: SessionPolicy.Confirm = confirmMode == "delay"
            ? .delay(ms: confirmDelayMs)
            : .nextWord
        let policy = SessionPolicy(
            confirm: confirm,
            minConfidence: minConfidence,
            countSelfCorrections: countSelfCorrections,
            pronunciation: pronunciation ? .all : nil
        )
        let passage = Passage(surah: surah, fromAyah: fromAyah, toAyah: toAyah)

        Task {
            await self.stopActiveSessionInternal()
            do {
                let session = try await engine.startMemorization(passage, policy: policy)
                self.activeSession = session
                self.eventsTask = Task { [weak self] in
                    do {
                        for try await event in session.events {
                            let json = event.json
                            DispatchQueue.main.async {
                                self?.eventSink?(json)
                            }
                        }
                    } catch let error as TilawaError {
                        DispatchQueue.main.async {
                            self?.eventSink?(
                                FlutterError(
                                    code: error.name,
                                    message: error.message,
                                    details: error.reason ?? error.stage
                                )
                            )
                        }
                    } catch {
                        DispatchQueue.main.async {
                            self?.eventSink?(
                                FlutterError(
                                    code: "TilawaError",
                                    message: error.localizedDescription,
                                    details: nil
                                )
                            )
                        }
                    }
                }
                let microphone = try await engine.listen(session)
                self.activeMicrophone = microphone
                await MainActor.run {
                    result(true)
                }
            } catch let error as TilawaError {
                await self.stopActiveSessionInternal()
                await MainActor.run {
                    result(
                        FlutterError(
                            code: error.name,
                            message: error.message,
                            details: error.reason ?? error.stage
                        )
                    )
                }
            } catch {
                await self.stopActiveSessionInternal()
                await MainActor.run {
                    result(
                        FlutterError(
                            code: "TilawaError",
                            message: error.localizedDescription,
                            details: nil
                        )
                    )
                }
            }
        }
    }

    private func handleStopSession(result: @escaping FlutterResult) {
        Task {
            await self.stopActiveSessionInternal()
            await MainActor.run {
                result(true)
            }
        }
    }

    private func handleClearModelCache(result: @escaping FlutterResult) {
        let dir = cacheDirectory
        Task {
            await self.stopActiveSessionInternal()
            if let engine = self.tilawa {
                await engine.dispose()
                self.tilawa = nil
            }
            try? FileManager.default.removeItem(at: dir)
            await MainActor.run {
                result(true)
            }
        }
    }

    private func handleDispose(result: @escaping FlutterResult) {
        Task {
            await self.stopActiveSessionInternal()
            if let engine = self.tilawa {
                await engine.dispose()
                self.tilawa = nil
            }
            await MainActor.run {
                result(true)
            }
        }
    }

    private func stopActiveSessionInternal() async {
        let mic = activeMicrophone
        let session = activeSession
        let task = eventsTask
        activeMicrophone = nil
        activeSession = nil
        eventsTask = nil

        if let mic {
            _ = try? await mic.stop()
        }
        session?.dispose()
        task?.cancel()

        // Restore playback category so just_audio and Azan player keep working seamlessly.
        let audioSession = AVAudioSession.sharedInstance()
        try? audioSession.setCategory(.playback, mode: .default, options: [])
        try? audioSession.setActive(true)
    }

    private func emitWarmupReady() {
        let payload: [String: Any] = [
            "stage": "warmup",
            "loaded": 1,
            "total": 1,
            "fraction": 1.0,
            "isReady": true,
        ]
        DispatchQueue.main.async { [weak self] in
            self?.progressSink?(payload)
        }
    }
}

