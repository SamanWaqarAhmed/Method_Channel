import 'package:flutter/services.dart';

class ApiServices {
  static const platform = MethodChannel('com.mfsys.ca.method_channel.method_channel');
  static Future<String> getApiData() async{
    try{
      final String result = await platform.invokeMethod('getApiData');
      return result;
    }on PlatformException catch (e) {
      return "Failed to get device model: ${e.message}";
    }
  }
}