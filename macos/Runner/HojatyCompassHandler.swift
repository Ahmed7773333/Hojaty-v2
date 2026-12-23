import FlutterMacOS
import Foundation

/// macOS compass channel stub: Mac hardware lacks a magnetometer,
/// so emit `NO_SENSOR` so Flutter's QiblaSensorService falls back cleanly.
final class HojatyCompassHandler: NSObject, FlutterStreamHandler {
  static let shared = HojatyCompassHandler()

  func register(channel: FlutterEventChannel) {
    channel.setStreamHandler(self)
  }

  func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
    events(
      FlutterError(
        code: "NO_SENSOR",
        message: "Compass sensor is unavailable on macOS",
        details: nil
      )
    )
    return nil
  }

  func onCancel(withArguments arguments: Any?) -> FlutterError? {
    return nil
  }
}
