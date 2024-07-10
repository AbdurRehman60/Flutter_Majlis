import 'package:flutter/material.dart';
import 'package:majlisapp/UI/features/screens/home/homescreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Majlis App',
        theme: ThemeData(),
        debugShowCheckedModeBanner: false,
        home: const HomeScreen());
  }
}
