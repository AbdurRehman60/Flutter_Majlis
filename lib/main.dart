import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/Authentication/Login/login.dart';
import 'package:majlisapp/UI/screens/Splash/splash_screen.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';
import 'package:majlisapp/providers/creat_majlis_provider.dart';
import 'package:majlisapp/providers/save_majlis_provider.dart';
import 'package:majlisapp/providers/user_provider.dart';
import 'package:provider/provider.dart';

import 'UI/screens/All_Majlis/widgets/bottom_model_sheet.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => EventProvider()),
        ChangeNotifierProvider(create: (_) => SavedProvider()),
        ChangeNotifierProvider(create: (_) => FilterProvider()),
      ],
      child: MaterialApp(
          routes: {
            '/home': (context) => const HomeScreen(),
            '/loginScreen': (context) => const Login(),
          },
          title: 'Majlis Nearby',
          theme: ThemeData(),
          debugShowCheckedModeBanner: false,
          home: const SplashScreen()),
    );
  }
}
