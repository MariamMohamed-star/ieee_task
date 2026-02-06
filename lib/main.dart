import 'package:flutter/material.dart';
import 'package:ieee_task/screens/profileCard.dart';
import 'package:ieee_task/screens/restaurant.dart';
import 'package:ieee_task/screens/whatsapp.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const whatsapp(),
    );
  }
}
