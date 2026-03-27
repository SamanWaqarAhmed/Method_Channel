import 'package:flutter/services.dart';

class BatteryService {
  static const platform = MethodChannel('com.mfsys.ca.method_channel.method_channel');

  static Future<String> getBatteryLevel() async {
    try {
      final int result = await platform.invokeMethod('getBatteryLevel');
      return "$result%";
    } on PlatformException catch (e) {
      return "Failed to get battery level: ${e.message}";
    }
  }
}