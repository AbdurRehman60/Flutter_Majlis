import 'package:flutter/material.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting.dart';
import 'package:majlisapp/UI/screens/change_password/changepassword.dart';

import 'package:majlisapp/constants/assets.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:majlisapp/providers/settings_provider.dart';
import 'package:provider/provider.dart';

import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final signoutProvider =
        Provider.of<SignoutProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBoxes.verticalMedium,
            Text(
              'Settings',
              style: MajlisTextTheme().heading1.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().darkred,
                    fontWeight: FontWeight.w900,
                    fontSize: screenWidth * 0.1,
                  ),
            ),
            SizedBoxes.verticalBig,
            CustomSetting(
              image: Image.asset(MajlisAssets.accicon),
              name: 'Shazad Abid',
              onPressed: () {},
            ),
            SizedBoxes.verticalBig,
            CustomSetting(
                image: Image.asset(MajlisAssets.chngepass),
                name: 'Change Password',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const Changepassword()),
                  );
                }),
            SizedBoxes.verticalBig,
            CustomSetting(
                image: Image.asset(MajlisAssets.contactus),
                name: 'Contact Us',
                onPressed: () {}),
            SizedBoxes.verticalBig,
            SizedBox(
              width: screenWidth * 0.9,
              height: 43,
              child: CustomButton(
                text: 'Sign Out',
                color: Colors.white,
                textColor: MajlisColorTheme().darkred,
                // image: Image.asset(MajlisAssets.signout),
                onPressed: () {
                  signoutProvider.Signout();
                },
                width: 200,
                height: 40,
              ),
            ),
            SizedBoxes.verticalBig,
            CustomSetting(
                image: Image.asset(MajlisAssets.privpolicy),
                name: 'Privacy Policy',
                onPressed: () {}),
            SizedBoxes.verticalBig,
            CustomSetting(
                image: Image.asset(MajlisAssets.termofuse),
                name: 'Terms of Use',
                onPressed: () {}),
            SizedBoxes.verticalBig,
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(bottom: screenHeight * 0.02),
        child: Image.asset(
          MajlisAssets.bottomlogo,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
