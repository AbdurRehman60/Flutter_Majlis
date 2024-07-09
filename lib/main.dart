import 'package:flutter/material.dart';
import 'package:majlisapp/UI/Dashboard_Screen/dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Majlis App',
        theme: ThemeData(),
        debugShowCheckedModeBanner: false,
        home: const DashboardScreen());
  }
}
