import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/Authentication/onboarding/onboarding.dart';
import 'package:majlisapp/UI/screens/Authentication/onboarding/onboarding_last.dart';
import 'package:majlisapp/UI/screens/Authentication/onboarding/widgets/onboarding_one_form.dart';
import 'package:majlisapp/UI/screens/Splash/splash_screen.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';
import 'package:majlisapp/providers/user_provider.dart';
import 'package:provider/provider.dart';

import 'UI/screens/Authentication/onboarding/onboarding_one.dart';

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
      ],
      child: MaterialApp(
          routes: {
            '/home': (context) => const HomeScreen(),
          },
          title: 'Majlis Nearby',
          theme: ThemeData(),
          debugShowCheckedModeBanner: false,
          home: const OnboardingLast()),
    );
  }
}
