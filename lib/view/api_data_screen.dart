import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  final String apiData;

  const SecondScreen({required this.apiData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("API Data")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Text(
            apiData,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
