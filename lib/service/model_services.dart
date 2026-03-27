import 'package:flutter/services.dart';

class ModelServices  {
  static const platform = MethodChannel('com.mfsys.ca.method_channel.method_channel');
  static Future<String> getDeviceModel() async {
    try {
      final String result = await platform.invokeMethod('getDeviceModel');
      return result;
    } on PlatformException catch (e) {
      return "Failed to get device model: ${e.message}";
    }
  }
}