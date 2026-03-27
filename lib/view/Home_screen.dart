import 'package:flutter/material.dart';
import 'package:method_channel/service/api_services.dart';
import 'package:method_channel/service/model_services.dart';
import '../service/battery_service.dart';
import '../service/data_services.dart';
import 'api_data_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _ScreenState();
}

class _ScreenState extends State<HomeScreen> {
  String _batteryLevel = "";
  String _deviceModel = "";
  String _userData='';
  bool   _isBatteryVisible = false;
  bool   _isDeviceVisible  = false;
  bool   _isDataVisible  = false;
  bool   _isListVisible  = false;

  String data  =  "";

  Future<void> _getBatteryLevel() async {
    final level = await BatteryService.getBatteryLevel();
    setState(() {
      if (_isBatteryVisible) {
        _isBatteryVisible = false;
      } else {
        _batteryLevel = level;
        _isBatteryVisible=true;
      }
    });
  }

  Future<void> _getDeviceModel() async {
    final model = await ModelServices.getDeviceModel();
    setState(() {
        if (_isDeviceVisible) {
          _isDeviceVisible = false;
        } else {
          _deviceModel = model;
          _isDeviceVisible=true;
        }
    });
  }

  Future<void> _sendUserData() async {
    final data = await DataServices.sendUserData();
    setState(() {
      if (_isDataVisible) {
        _isDataVisible = false;
      }else {
        _userData = data.toString();
        _isDataVisible = true;
      }
    });
  }

  Future<void> _getApiData() async {
    final response = await ApiServices.getApiData();
    setState(() {
      data = response;
    });
  }

  Future<void> _getList() async {
    final list= await DataServices.getList();
    setState(() {
      if (_isListVisible) {
        _isListVisible = false;
      }else {
        data = list.toString();
        _isListVisible = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Battery Level"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _getBatteryLevel,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Get Battery Level"),
            ),

            const SizedBox(height: 20),

            if (_isBatteryVisible)
              Text(
                "Battery Level: $_batteryLevel",
                style: const TextStyle(fontSize: 22),
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _getDeviceModel,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Get Device Model"),
            ),

            const SizedBox(height: 20),

            if (_isDeviceVisible)
              Text(
                "Device Model: $_deviceModel",
                style: const TextStyle(fontSize: 22),
              ),

            const SizedBox(height: 20),

         ElevatedButton(
           onPressed: () async {
             await _getApiData();
             Navigator.push(context,
               MaterialPageRoute(
                 builder: (context) => SecondScreen(apiData: data),
               ),
             );
           },
           style: OutlinedButton.styleFrom(
             side: const BorderSide(color: Colors.black),
             shape: RoundedRectangleBorder(
               borderRadius: BorderRadius.circular(30),
             ),
           ),
           child: Text("Fetch API DATA"),
         ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: _sendUserData,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("User Data"),
            ),

            const SizedBox(height: 20),

            if (_isDataVisible)
              Text(
                "Data: $_userData",
                style: const TextStyle(fontSize: 22),
              ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _getList,
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.black),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Font List"),
             ),

            const SizedBox(height: 20),

            if (_isListVisible)
              Text(
                "data: $data",
                style: const TextStyle(fontSize: 22),
              ),
          ],
        ),
      ),
    );
  }
}
