import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/setting_screen.dart';
import 'package:majlisapp/constants/assets.dart';
import 'package:majlisapp/constants/color_theme.dart';

import '../../../constants/sized_box.dart';
import '../../../constants/text_theme.dart';
import '../../Widgets/custom_button.dart';

class EmailSuccessConfirmScreen extends StatelessWidget {
  const EmailSuccessConfirmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: screenWidth * 0.15,
              height: screenWidth * 0.15,
              child: Image.asset(MajlisAssets.success),
            ),
            SizedBoxes.vertical3Px,
            Text(
              'Email Sent',
              style: MajlisTextTheme().heading1.copyWith(
                  fontFamily: 'Satoshi',
                  color: MajlisColorTheme().darkgreen,
                  fontWeight: FontWeight.w900,
                  fontSize: screenWidth * 0.1,
                  letterSpacing: (-1.6)),
            ),
            Text(
              'Successfully',
              style: MajlisTextTheme().heading1.copyWith(
                  fontFamily: 'Satoshi',
                  color: MajlisColorTheme().darkgreen,
                  fontWeight: FontWeight.w900,
                  fontSize: screenWidth * 0.1,
                  letterSpacing: (-1.6)),
            ),
            SizedBoxes.verticalGargangua,
            Text(
              'You will have received an email with instructions on.',
              style: MajlisTextTheme().subtext.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.035,
                  ),
            ),
            Text(
              'how to change your password.',
              style: MajlisTextTheme().subtext.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.035,
                  ),
            ),
            SizedBoxes.verticalGargangua,
            CustomButton(
                text: 'Done',
                color: MajlisColorTheme().darkred,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const SettingScreen()),
                  );
                },
                width: screenWidth * 0.75),
          ],
        ),
      ),
    );
  }
}
