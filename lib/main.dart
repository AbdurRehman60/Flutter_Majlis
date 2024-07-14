import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/All_Majlis/all_majlis_screen.dart';
import 'package:majlisapp/UI/screens/Creat_Majlis/Widgets/submit_screen_creat.dart';
import 'package:majlisapp/UI/screens/Creat_Majlis/creat_majlis_screen.dart';
import 'package:majlisapp/UI/screens/Edit_Majlis_Screen/edit_majlis_screen.dart';
import 'package:majlisapp/UI/screens/Majlis_View_Screen/majlis_view_screen.dart';
import 'package:majlisapp/UI/screens/Splash/splash_screen.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';
import 'package:majlisapp/providers/user_provider.dart';
import 'package:provider/provider.dart';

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
          home: const EditMajlisScreen()),
    );
  }
}
