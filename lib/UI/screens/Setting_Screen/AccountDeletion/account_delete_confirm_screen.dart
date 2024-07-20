import 'package:flutter/material.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/Authentication/SignUp/widgets/signup_form.dart';

import 'package:majlisapp/constants/color_theme.dart';

import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';

class AccountDeleteConfirmScreen extends StatelessWidget {
  const AccountDeleteConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          children: [
            SizedBoxes.vertical100Px,
            Text(
              '- Request Submitted -',
              style: MajlisTextTheme().heading7.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w700,
                    fontSize: screenWidth * 0.04,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical15Px,
            Text(
              'You have been signed out of all your devices.',
              style: MajlisTextTheme().heading2.copyWith(
                  fontFamily: 'Satoshi',
                  color: MajlisColorTheme().black,
                  fontWeight: FontWeight.w700,
                  fontSize: screenWidth * 0.08,
                  letterSpacing: (-1.2)),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical50Px,
            Text(
              'Your request has been submitted. Your account data has been erased completely.',
              style: MajlisTextTheme().subtext.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.04,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical115Px,
            CustomButton(
                text: 'Done',
                color: MajlisColorTheme().darkred,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUpForm()),
                  );
                },
                width: screenWidth * 0.85)
          ],
        ),
      ),
    );
  }
}
