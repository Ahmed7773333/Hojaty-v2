import BackgroundAssets
import ExtensionFoundation
import StoreKit

@main
struct HojatyAssetDownloaderExtension: StoreDownloaderExtension {
  func shouldDownload(_ assetPack: AssetPack) -> Bool {
    return true
  }
}
