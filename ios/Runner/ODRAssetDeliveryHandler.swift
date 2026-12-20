import Flutter
import Foundation
import UIKit
import QuickLook

class ODRAssetDeliveryHandler: NSObject, UIDocumentInteractionControllerDelegate {
    static let shared = ODRAssetDeliveryHandler()

    private var downloadingRequests: [String: NSBundleResourceRequest] = [:]
    private var accessedRequests: [String: NSBundleResourceRequest] = [:]
    private var progressTimers: [String: Timer] = [:]
    private var methodChannel: FlutterMethodChannel?
    private var documentInteractionController: UIDocumentInteractionController?

    func setup(channel: FlutterMethodChannel) {
        self.methodChannel = channel
        channel.setMethodCallHandler { [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) in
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
            let path = resolvePackPath(packName: packName)
            result(path)

        case "openPdf":
            guard let filePath = args?["filePath"] as? String, !filePath.isEmpty else {
                result(FlutterError(code: "INVALID_PATH", message: "File path is required", details: nil))
                return
            }
            openPdf(filePath: filePath, result: result)

        default:
            result(FlutterMethodNotImplemented)
        }
    }

    // MARK: - Status
    private func getAssetPackStatus(packName: String, result: @escaping FlutterResult) {
        // 1. Check if currently downloading
        if let request = downloadingRequests[packName] {
            let total = request.progress.totalUnitCount
            let downloaded = request.progress.completedUnitCount
            result([
                "status": "DOWNLOADING",
                "isDownloaded": false,
                "assetsPath": NSNull(),
                "bytesDownloaded": downloaded,
                "totalBytes": total
            ])
            return
        }

        // 2. Check retained ODR request or already resolved local path
        if let existingPath = resolvePackPath(packName: packName) {
            result([
                "status": "COMPLETED",
                "isDownloaded": true,
                "assetsPath": existingPath,
                "bytesDownloaded": 0,
                "totalBytes": 0
            ])
            return
        }

        // 3. Check On-Demand Resources local availability and retain request if available
        let request = NSBundleResourceRequest(tags: [packName])
        request.conditionallyBeginAccessingResources { [weak self] (isAvailable) in
            DispatchQueue.main.async {
                guard let self = self else {
                    result([
                        "status": "NOT_INSTALLED",
                        "isDownloaded": false,
                        "assetsPath": NSNull(),
                        "bytesDownloaded": 0,
                        "totalBytes": 0
                    ])
                    return
                }

                if isAvailable {
                    self.accessedRequests[packName] = request
                    let path = self.resolvePackPath(packName: packName)
                    if let validPath = path {
                        result([
                            "status": "COMPLETED",
                            "isDownloaded": true,
                            "assetsPath": validPath,
                            "bytesDownloaded": 0,
                            "totalBytes": 0
                        ])
                    } else {
                        result([
                            "status": "NOT_INSTALLED",
                            "isDownloaded": false,
                            "assetsPath": NSNull(),
                            "bytesDownloaded": 0,
                            "totalBytes": 0
                        ])
                    }
                } else {
                    result([
                        "status": "NOT_INSTALLED",
                        "isDownloaded": false,
                        "assetsPath": NSNull(),
                        "bytesDownloaded": 0,
                        "totalBytes": 0
                    ])
                }
            }
        }
    }

    // MARK: - Download
    private func startDownload(packName: String, result: @escaping FlutterResult) {
        if downloadingRequests[packName] != nil {
            result(true)
            return
        }

        // If already retained & available, emit completion immediately
        if let existingPath = resolvePackPath(packName: packName) {
            result(true)
            DispatchQueue.main.async { [weak self] in
                self?.methodChannel?.invokeMethod("onDownloadProgress", arguments: [
                    "packName": packName,
                    "status": "COMPLETED",
                    "bytesDownloaded": 0,
                    "totalBytes": 0,
                    "assetsPath": existingPath,
                    "errorCode": NSNull()
                ])
            }
            return
        }

        let request = NSBundleResourceRequest(tags: [packName])
        request.loadingPriority = NSBundleResourceRequestLoadingPriorityUrgent
        downloadingRequests[packName] = request

        // Start progress observation
        progressTimers[packName]?.invalidate()
        let timer = Timer.scheduledTimer(withTimeInterval: 0.25, repeats: true) { [weak self] _ in
            guard let self = self, let req = self.downloadingRequests[packName] else { return }
            let completed = req.progress.completedUnitCount
            let total = req.progress.totalUnitCount

            self.methodChannel?.invokeMethod("onDownloadProgress", arguments: [
                "packName": packName,
                "status": "DOWNLOADING",
                "bytesDownloaded": completed,
                "totalBytes": total,
                "assetsPath": NSNull(),
                "errorCode": NSNull()
            ])
        }
        progressTimers[packName] = timer

        request.beginAccessingResources { [weak self] (error) in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.progressTimers[packName]?.invalidate()
                self.progressTimers.removeValue(forKey: packName)

                // Guard against requests canceled while in flight
                guard self.downloadingRequests[packName] === request else { return }
                self.downloadingRequests.removeValue(forKey: packName)

                if let error = error as NSError? {
                    self.methodChannel?.invokeMethod("onDownloadProgress", arguments: [
                        "packName": packName,
                        "status": "FAILED",
                        "bytesDownloaded": 0,
                        "totalBytes": 0,
                        "assetsPath": NSNull(),
                        "errorCode": error.code
                    ])
                } else {
                    self.accessedRequests[packName] = request
                    let finalPath = self.resolvePackPath(packName: packName)
                    if let validPath = finalPath {
                        self.methodChannel?.invokeMethod("onDownloadProgress", arguments: [
                            "packName": packName,
                            "status": "COMPLETED",
                            "bytesDownloaded": request.progress.totalUnitCount,
                            "totalBytes": request.progress.totalUnitCount,
                            "assetsPath": validPath,
                            "errorCode": NSNull()
                        ])
                    } else {
                        self.methodChannel?.invokeMethod("onDownloadProgress", arguments: [
                            "packName": packName,
                            "status": "FAILED",
                            "bytesDownloaded": 0,
                            "totalBytes": 0,
                            "assetsPath": NSNull(),
                            "errorCode": -1
                        ])
                    }
                }
            }
        }

        result(true)
    }

    // MARK: - Cancel
    private func cancelDownload(packName: String, result: @escaping FlutterResult) {
        progressTimers[packName]?.invalidate()
        progressTimers.removeValue(forKey: packName)

        if let request = downloadingRequests.removeValue(forKey: packName) {
            request.progress.cancel()
        }

        methodChannel?.invokeMethod("onDownloadProgress", arguments: [
            "packName": packName,
            "status": "CANCELED",
            "bytesDownloaded": 0,
            "totalBytes": 0,
            "assetsPath": NSNull(),
            "errorCode": NSNull()
        ])

        result(true)
    }

    // MARK: - Remove
    private func removeAssetPack(packName: String, result: @escaping FlutterResult) {
        progressTimers[packName]?.invalidate()
        progressTimers.removeValue(forKey: packName)

        if let downloading = downloadingRequests.removeValue(forKey: packName) {
            downloading.progress.cancel()
        }

        if let accessed = accessedRequests.removeValue(forKey: packName) {
            accessed.endAccessingResources()
        }

        // Clean local documents fallback folder if exists
        let fileManager = FileManager.default
        if let docsUrl = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let packFolder = docsUrl.appendingPathComponent("asset_packs").appendingPathComponent(packName)
            if fileManager.fileExists(atPath: packFolder.path) {
                try? fileManager.removeItem(at: packFolder)
            }
        }

        result(true)
    }

    // MARK: - Resolve Path
    private func resolvePackPath(packName: String) -> String? {
        let fileManager = FileManager.default

        // 1. Check retained accessed ODR request bundle first
        if let req = accessedRequests[packName],
           let reqPath = req.bundle.path(forResource: packName, ofType: nil),
           fileManager.fileExists(atPath: reqPath) {
            return reqPath
        }

        // 2. Check inside Bundle.main (e.g. locally embedded resources)
        if let subBundlePath = Bundle.main.path(forResource: packName, ofType: nil),
           fileManager.fileExists(atPath: subBundlePath) {
            return subBundlePath
        }

        // 3. Check App Documents / asset_packs / <packName>
        if let docsUrl = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first {
            let localPackFolder = docsUrl.appendingPathComponent("asset_packs").appendingPathComponent(packName)
            if fileManager.fileExists(atPath: localPackFolder.path),
               let items = try? fileManager.contentsOfDirectory(atPath: localPackFolder.path),
               !items.isEmpty {
                return localPackFolder.path
            }
        }

        // 4. Check if folder exists directly in Bundle.main resourcePath
        if let resourcePath = Bundle.main.resourcePath {
            let directFolder = (resourcePath as NSString).appendingPathComponent(packName)
            if fileManager.fileExists(atPath: directFolder) {
                return directFolder
            }
        }

        return nil
    }

    // MARK: - Active Window Lookup (Scene-safe for iOS 15+)
    private func activeRootViewController() -> UIViewController? {
        let activeScene = UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .first(where: { $0.activationState == .foregroundActive })
            ?? UIApplication.shared.connectedScenes
                .compactMap { $0 as? UIWindowScene }
                .first
        return activeScene?.windows.first(where: { $0.isKeyWindow })?.rootViewController
            ?? activeScene?.windows.first?.rootViewController
    }

    // MARK: - Open PDF
    private func openPdf(filePath: String, result: @escaping FlutterResult) {
        let fileUrl = URL(fileURLWithPath: filePath)
        guard FileManager.default.fileExists(atPath: filePath) else {
            result(FlutterError(code: "NOT_FOUND", message: "PDF file does not exist", details: nil))
            return
        }

        guard let rootViewController = activeRootViewController() else {
            result(FlutterError(code: "NO_WINDOW", message: "Could not find root view controller", details: nil))
            return
        }

        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.documentInteractionController = UIDocumentInteractionController(url: fileUrl)
            self.documentInteractionController?.delegate = self
            let previewPresented = self.documentInteractionController?.presentPreview(animated: true) ?? false

            if !previewPresented {
                // Fallback to Open In menu
                self.documentInteractionController?.presentOptionsMenu(
                    from: rootViewController.view.bounds,
                    in: rootViewController.view,
                    animated: true
                )
            }
            result(true)
        }
    }

    func documentInteractionControllerViewControllerForPreview(_ controller: UIDocumentInteractionController) -> UIViewController {
        return activeRootViewController() ?? UIViewController()
    }
}

