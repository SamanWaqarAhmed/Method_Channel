// import Flutter
// import UIKit
//
// @main
// @objc class AppDelegate: FlutterAppDelegate {
//   override func application(
//     _ application: UIApplication,
//     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
//   ) -> Bool {
//     GeneratedPluginRegistrant.register(with: self)
//     return super.application(application, didFinishLaunchingWithOptions: launchOptions)
//   }
// }
import UIKit
import Flutter

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {

    let controller : FlutterViewController = window?.rootViewController as! FlutterViewController

    let batteryChannel = FlutterMethodChannel(
      name: "com.mfsys.ca.method_channel.method_channel",
      binaryMessenger: controller.binaryMessenger)
batteryChannel.setMethodCallHandler { (call: FlutterMethodCall, result: @escaping FlutterResult) in
    switch call.method {
    case "getBatteryLevel":
        self.receiveBatteryLevel(result: result)
    case "getDeviceModel":
        self.receiveDeviceName(result: result)
    case "sendUser"    :
        if let args = call.arguments as? [String: Any] {
           let name = args["name"] as? String
           let age = args["age"] as? Int
               result("Received: \(name ?? "") age \(age ?? 0)")
             }
    case "getList":
        self.getList(result: result)

    default:
        result(FlutterMethodNotImplemented)
     }
    }
}
    GeneratedPluginRegistrant.register(with: self)

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  private func receiveBatteryLevel(result: FlutterResult) {
    UIDevice.current.isBatteryMonitoringEnabled = true
    let batteryLevel = UIDevice.current.batteryLevel

    if batteryLevel < 0 {
      result(FlutterError(
        code: "UNAVAILABLE",
        message: "Battery info unavailable",
        details: nil))
    } else {
      result(Int(batteryLevel * 100))
    }
  }
  private func getList(result: FlutterResult) {

      let fontFamilies = UIFont.familyNames
      var fontList: [String] = []

      for family in fontFamilies {
          fontList.append(family)
      }

      result(fontList)
  }

}
