import BackgroundAssets
import Cocoa
import FlutterMacOS
import Foundation
import System

/// Native macOS bridge for Apple-Hosted Background Assets (`AssetPackManager`, macOS 26+)
/// and sandbox-safe PDF opening via `NSWorkspace`.
final class BackgroundAssetDeliveryHandler: NSObject {
  static let shared = BackgroundAssetDeliveryHandler()

  private var methodChannel: FlutterMethodChannel?
  private var downloadTasks: [String: Task<Void, Never>] = [:]
  private var statusTasks: [String: Task<Void, Never>] = [:]
  private let stateLock = NSLock()

  func setup(channel: FlutterMethodChannel) {
    self.methodChannel = channel
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call, result: result)
    }
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let args = call.arguments as? [String: Any]
    let packName = args?["packName"] as? String ?? "quran_hafs"

    switch call.method {
    case "getAssetPackStatus":
      getAssetPackStatus(packName: packName, result: result)

    case "startDownload":
      startDownload(packName: packName, result: result)

    case "cancelDownload":
      cancelDownload(packName: packName, result: result)

    case "removeAssetPack":
      removeAssetPack(packName: packName, result: result)

    case "getAssetPackPath":
      DispatchQueue.global(qos: .userInitiated).async { [weak self] in
        let path = self?.resolvePackPath(packName: packName)
        DispatchQueue.main.async {
          result(path)
        }
      }

    case "openPdf":
      guard let filePath = args?["filePath"] as? String, !filePath.isEmpty else {
        result(
          FlutterError(
            code: "INVALID_PATH",
            message: "File path is required",
            details: nil
          )
        )
        return
      }
      openPdf(filePath: filePath, result: result)

    default:
      result(FlutterMethodNotImplemented)
    }
  }

  // MARK: - Status
  private func getAssetPackStatus(packName: String, result: @escaping FlutterResult) {
    if isDownloading(packName: packName) {
      result([
        "status": "DOWNLOADING",
        "isDownloaded": false,
        "assetsPath": NSNull(),
        "bytesDownloaded": 0,
        "totalBytes": 0,
      ])
      return
    }

    DispatchQueue.global(qos: .userInitiated).async { [weak self] in
      guard let self = self else {
        DispatchQueue.main.async {
          result([
            "status": "NOT_INSTALLED",
            "isDownloaded": false,
            "assetsPath": NSNull(),
            "bytesDownloaded": 0,
            "totalBytes": 0,
          ])
        }
        return
      }

      if let existingPath = self.resolvePackPath(packName: packName) {
        DispatchQueue.main.async {
          result([
            "status": "COMPLETED",
            "isDownloaded": true,
            "assetsPath": existingPath,
            "bytesDownloaded": 0,
            "totalBytes": 0,
          ])
        }
        return
      }

      DispatchQueue.main.async {
        result([
          "status": "NOT_INSTALLED",
          "isDownloaded": false,
          "assetsPath": NSNull(),
          "bytesDownloaded": 0,
          "totalBytes": 0,
        ])
      }
    }
  }

  // MARK: - Download
  private func startDownload(packName: String, result: @escaping FlutterResult) {
    if isDownloading(packName: packName) {
      result(true)
      return
    }

    // Emit immediate completion if already available locally.
    if let existingPath = resolvePackPath(packName: packName) {
      result(true)
      emitProgress(
        packName: packName,
        status: "COMPLETED",
        bytesDownloaded: 0,
        totalBytes: 0,
        assetsPath: existingPath,
        errorCode: nil
      )
      return
    }

    guard isManagedAssetPackRuntimeAvailable else {
      result(false)
      emitProgress(
        packName: packName,
        status: "FAILED",
        bytesDownloaded: 0,
        totalBytes: 0,
        assetsPath: nil,
        errorCode: -3
      )
      return
    }

    let applePackID = assetPackID(for: packName)
    let statusTask = Task { [weak self] in
      guard let self = self else { return }
      let updates = AssetPackManager.shared.statusUpdates(forAssetPackWithID: applePackID)
      for await update in updates {
        if Task.isCancelled { break }
        switch update {
        case .began:
          self.emitProgress(
            packName: packName,
            status: "PENDING",
            bytesDownloaded: 0,
            totalBytes: 0,
            assetsPath: nil,
            errorCode: nil
          )
        case .paused:
          self.emitProgress(
            packName: packName,
            status: "PENDING",
            bytesDownloaded: 0,
            totalBytes: 0,
            assetsPath: nil,
            errorCode: nil
          )
        case .downloading(_, let progress):
          self.emitProgress(
            packName: packName,
            status: "DOWNLOADING",
            bytesDownloaded: progress.completedUnitCount,
            totalBytes: progress.totalUnitCount,
            assetsPath: nil,
            errorCode: nil
          )
        case .finished:
          let resolved = self.resolvePackPath(packName: packName)
          if let validPath = resolved {
            self.emitProgress(
              packName: packName,
              status: "COMPLETED",
              bytesDownloaded: 1,
              totalBytes: 1,
              assetsPath: validPath,
              errorCode: nil
            )
          } else {
            self.emitProgress(
              packName: packName,
              status: "FAILED",
              bytesDownloaded: 0,
              totalBytes: 0,
              assetsPath: nil,
              errorCode: -1
            )
          }
          break
        case .failed(_, let error):
          let nsError = error as NSError
          self.emitProgress(
            packName: packName,
            status: "FAILED",
            bytesDownloaded: 0,
            totalBytes: 0,
            assetsPath: nil,
            errorCode: nsError.code
          )
          break
        @unknown default:
          break
        }
      }
    }

    let downloadTask = Task { [weak self] in
      guard let self = self else { return }
      defer {
        self.clearTasks(packName: packName)
      }

      do {
        let assetPack = try await self.fetchAssetPack(packName: packName)
        try await AssetPackManager.shared.ensureLocalAvailability(of: assetPack)

        if Task.isCancelled { return }

        if let finalPath = self.resolvePackPath(packName: packName) {
          self.emitProgress(
            packName: packName,
            status: "COMPLETED",
            bytesDownloaded: 1,
            totalBytes: 1,
            assetsPath: finalPath,
            errorCode: nil
          )
        } else {
          self.emitProgress(
            packName: packName,
            status: "FAILED",
            bytesDownloaded: 0,
            totalBytes: 0,
            assetsPath: nil,
            errorCode: -1
          )
        }
      } catch is CancellationError {
        self.emitProgress(
          packName: packName,
          status: "CANCELED",
          bytesDownloaded: 0,
          totalBytes: 0,
          assetsPath: nil,
          errorCode: nil
        )
      } catch {
        let nsError = error as NSError
        self.emitProgress(
          packName: packName,
          status: "FAILED",
          bytesDownloaded: 0,
          totalBytes: 0,
          assetsPath: nil,
          errorCode: nsError.code
        )
      }
    }

    stateLock.lock()
    statusTasks[packName] = statusTask
    downloadTasks[packName] = downloadTask
    stateLock.unlock()

    result(true)
  }

  private func fetchAssetPack(packName: String) async throws -> AssetPack {
    return try await AssetPackManager.shared.assetPack(withID: assetPackID(for: packName))
  }

  // MARK: - Cancel
  private func cancelDownload(packName: String, result: @escaping FlutterResult) {
    clearTasks(packName: packName, cancel: true)
    emitProgress(
      packName: packName,
      status: "CANCELED",
      bytesDownloaded: 0,
      totalBytes: 0,
      assetsPath: nil,
      errorCode: nil
    )
    result(true)
  }

  // MARK: - Remove
  private func removeAssetPack(packName: String, result: @escaping FlutterResult) {
    clearTasks(packName: packName, cancel: true)

    Task {
      if isManagedAssetPackRuntimeAvailable {
        try? await AssetPackManager.shared.remove(assetPackWithID: assetPackID(for: packName))
      }

      // Clean any local fallback folder if present.
      let fm = FileManager.default
      for searchDir in [FileManager.SearchPathDirectory.applicationSupportDirectory, .documentDirectory] {
        if let baseUrl = fm.urls(for: searchDir, in: .userDomainMask).first {
          let packFolder = baseUrl
            .appendingPathComponent("asset_packs")
            .appendingPathComponent(packName)
          if fm.fileExists(atPath: packFolder.path) {
            try? fm.removeItem(at: packFolder)
          }
        }
      }

      DispatchQueue.main.async {
        result(true)
      }
    }
  }

  /// Maps internal pack name (e.g. `quran_hafs`, `book_elbaz_001`) to Apple's
  /// reverse-DNS `assetPackID` format (`com.wolfdev.hojaty.pack.quran.hafs`)
  /// because App Store Connect rejects underscores in asset pack identifiers.
  private func assetPackID(for packName: String) -> String {
    let suffix = packName
      .lowercased()
      .replacingOccurrences(of: "_", with: ".")
    return "com.wolfdev.hojaty.pack.\(suffix)"
  }

  private var isManagedAssetPackRuntimeAvailable: Bool {
    #if DEBUG
    if ProcessInfo.processInfo.environment["ENABLE_MACOS_BACKGROUND_ASSETS"] != "1" {
      return false
    }
    #endif
    let extUrl = Bundle.main.bundleURL
      .appendingPathComponent("Contents/Extensions/HojatyAssetDownloaderExtension.appex")
    return FileManager.default.fileExists(atPath: extUrl.path)
  }

  // MARK: - Resolve Path
  private func resolvePackPath(packName: String) -> String? {
    let fm = FileManager.default

    // 1. Embedded inside Bundle.main (e.g., local test bundle)
    if let bundledPath = Bundle.main.path(forResource: packName, ofType: nil),
       fm.fileExists(atPath: bundledPath) {
      return bundledPath
    }

    // 2. Local fallback folders (Application Support or Documents / asset_packs / <packName>)
    for searchDir in [FileManager.SearchPathDirectory.applicationSupportDirectory, .documentDirectory] {
      if let baseUrl = fm.urls(for: searchDir, in: .userDomainMask).first {
        let localPackFolder = baseUrl
          .appendingPathComponent("asset_packs")
          .appendingPathComponent(packName)
        if fm.fileExists(atPath: localPackFolder.path),
           let items = try? fm.contentsOfDirectory(atPath: localPackFolder.path),
           !items.isEmpty {
          return localPackFolder.path
        }
      }
    }

    // 3. Apple-Hosted Background Assets (macOS 26+ Release / TestFlight, or Debug with ENABLE_MACOS_BACKGROUND_ASSETS=1)
    if isManagedAssetPackRuntimeAvailable {
      let applePackID = assetPackID(for: packName)
      if #available(macOS 26.4, *) {
        if AssetPackManager.shared.assetPackIsAvailableLocally(withID: applePackID),
           let url = try? AssetPackManager.shared.url(for: FilePath(packName)),
           fm.fileExists(atPath: url.path) {
          return url.path
        }
      } else if let url = try? AssetPackManager.shared.url(for: FilePath(packName)),
                fm.fileExists(atPath: url.path),
                let items = try? fm.contentsOfDirectory(atPath: url.path),
                !items.isEmpty {
        return url.path
      }
    }

    return nil
  }

  // MARK: - Open PDF (App Sandbox safe via NSWorkspace)
  private func openPdf(filePath: String, result: @escaping FlutterResult) {
    let fileUrl = URL(fileURLWithPath: filePath)
    guard FileManager.default.fileExists(atPath: filePath) else {
      result(
        FlutterError(
          code: "NOT_FOUND",
          message: "PDF file does not exist",
          details: nil
        )
      )
      return
    }

    DispatchQueue.main.async {
      let opened = NSWorkspace.shared.open(fileUrl)
      result(opened)
    }
  }

  // MARK: - Helpers
  private func isDownloading(packName: String) -> Bool {
    stateLock.lock()
    defer { stateLock.unlock() }
    return downloadTasks[packName] != nil
  }

  private func clearTasks(packName: String, cancel: Bool = false) {
    stateLock.lock()
    let dl = downloadTasks.removeValue(forKey: packName)
    let st = statusTasks.removeValue(forKey: packName)
    stateLock.unlock()

    if cancel {
      dl?.cancel()
    }
    st?.cancel()
  }

  private func emitProgress(
    packName: String,
    status: String,
    bytesDownloaded: Int64,
    totalBytes: Int64,
    assetsPath: String?,
    errorCode: Int?
  ) {
    DispatchQueue.main.async { [weak self] in
      let assetsValue: Any = assetsPath ?? NSNull()
      let errorValue: Any = errorCode ?? NSNull()
      self?.methodChannel?.invokeMethod(
        "onDownloadProgress",
        arguments: [
          "packName": packName,
          "status": status,
          "bytesDownloaded": bytesDownloaded,
          "totalBytes": totalBytes,
          "assetsPath": assetsValue,
          "errorCode": errorValue,
        ]
      )
    }
  }
}
