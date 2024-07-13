import 'dart:async';
import 'package:flutter/material.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';
import '../Authentication/onboarding/onboarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const Onboarding(),
        ),
      );
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.checkLoginStatus().then((_) {
        if (userProvider.status == 'User is logged in') {
          Navigator.pushReplacementNamed(context, '/home');
        }
      });
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.asset(MajlisAssets.majlisapplogo),
      ),
    );
  }
}
