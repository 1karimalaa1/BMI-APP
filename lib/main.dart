import 'package:bmi_app/screens/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:bmi_app/screens/home_screen.dart';

void main() {
  runApp(BMIApp());
}

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
      initialRoute: "Homescreen",
      routes: {
        "Homescreen": (context) => HomeScreen(),
        "ResultScreen": (context) => ResultScreen(),
      },
    );
  }
}
