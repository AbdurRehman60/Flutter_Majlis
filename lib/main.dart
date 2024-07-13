import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:majlisapp/UI/screens/All_Majlis/all_majlis_screen.dart';
import 'package:majlisapp/provider/settings_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  await initializeDateFormatting(); // Initialize the intl package
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SignoutProvider()),
      ],
      child: MaterialApp(
          // routes: {
          //   '/home': (context) => const HomeScreen(),
          // },
          title: 'Majlis Nearby',
          theme: ThemeData(),
          debugShowCheckedModeBanner: false,
          home: const AllMajlisScreen()),
    );
  }
}
