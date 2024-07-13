import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';

import 'package:majlisapp/constants/sized_box.dart';
import '../../../constants/assets.dart';
import '../../../constants/color_theme.dart';
import '../../../constants/text_theme.dart';
import '../../Widgets/custom_textfields.dart';

class Changepassword extends StatelessWidget {
  const Changepassword({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = EdgeInsets.all(screenWidth * 0.05);

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: padding,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBoxes.verticalMedium,
              CustomSettingScreensTopbar(
                title_text: 'Return',
                showButton: true,
                onPressed: () {},
              ),
              SizedBoxes.vertical3Px,
              Text(
                'Change Password',
                style: MajlisTextTheme().heading1.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().darkred,
                    fontWeight: FontWeight.w900,
                    fontSize: screenWidth * 0.1,
                    letterSpacing: (-1.6)),
              ),
              SizedBoxes.verticalBig,
              Text(
                'Old Password',
                style: MajlisTextTheme().heading7.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().black,
                      //fontWeight: FontWeight.w700,
                      //fontSize: 12,
                    ),
              ),
              SizedBoxes.vertical22Px,
              CustomTextField(
                prefixIcon: Image.asset(
                  MajlisAssets.pwdicon,
                ),
                labelText: "Password",
                obscureText: true,
                filled: true,
                fillColor: const Color.fromARGB(153, 255, 255, 255),
                labelStyle: MajlisTextTheme().body.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Satoshi'),
              ),
              SizedBoxes.vertical22Px,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    child: Text(
                      'Forgot Password?',
                      style: MajlisTextTheme().subtext.copyWith(
                            fontFamily: 'Satoshi',
                            color: MajlisColorTheme().darkred,
                            fontWeight: FontWeight.w900,
                            fontSize: screenWidth * 0.04,
                          ),
                    ),
                    onPressed: () {
                      // Implement forgot password functionality here
                    },
                  ),
                ],
              ),
              Text(
                'New Password',
                style: MajlisTextTheme().heading7.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().black,
                      //fontWeight: FontWeight.w700,
                      //fontSize: 12,
                    ),
              ),
              SizedBoxes.vertical22Px,
              CustomTextField(
                prefixIcon: Image.asset(
                  MajlisAssets.pwdicon,
                  height: screenHeight * 0.03,
                  width: screenWidth * 0.03,
                ),
                labelText: "Password",
                obscureText: true,
                labelStyle: MajlisTextTheme().body.copyWith(
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Satoshi'),
              ),
              SizedBoxes.verticalBig,
              Text(
                'Confirm New Password',
                style: MajlisTextTheme().heading7.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().black,
                      //fontWeight: FontWeight.w700,
                      //fontSize: 12,
                    ),
              ),
              SizedBoxes.vertical22Px,
              CustomTextField(
                prefixIcon: Image.asset(
                  MajlisAssets.pwdicon,
                  height: screenHeight * 0.03,
                  width: screenWidth * 0.03,
                ),
                labelText: "Password",
                obscureText: true,
                labelStyle: MajlisTextTheme().body.copyWith(
                    fontSize: screenWidth * 0.04,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Satoshi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
