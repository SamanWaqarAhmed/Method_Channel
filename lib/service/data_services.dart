import 'package:flutter/services.dart';

class DataServices {
  static const platform = MethodChannel('com.mfsys.ca.method_channel.method_channel');

  static Future<dynamic>sendUserData() async {
    try {
      final result = await platform.invokeMethod(
        'sendUser',
        {
          "name": "xyz",
          "age": 28,
        },);
      return(result);
    }on PlatformException catch (e) {
      return "Failed to get data: ${e.message}";
    }
  }


  static Future<dynamic> getList() async {
    try {
      final List<dynamic> fonts = await platform.invokeMethod('getList');
      return(fonts);
    } on PlatformException catch (e) {
      print("Error: ${e.message}");
    }
  }
}