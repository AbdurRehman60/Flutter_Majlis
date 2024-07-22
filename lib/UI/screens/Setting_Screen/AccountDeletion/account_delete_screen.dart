// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDeletion/account_deletion_email_ver_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:provider/provider.dart';

import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../../providers/user_provider.dart';

class AccountDeleteScreen extends StatelessWidget {
  const AccountDeleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          children: [
            SizedBoxes.verticalBig,
            CustomSettingScreensTopbar(
              title_text: 'Delete Account',
              showButton: false,
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            const SizedBox(
              height: 115,
            ),
            Text(
              'Account deletion requests take 1-2 business days to process. Upon submission, you will be signed out of your Majlis Nearby account on all device',
              style: MajlisTextTheme().subtext.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.04,
                  ),
            ),
            SizedBoxes.vertical10Px,
            Text(
              'Once the process is complete, all your data will be permanently erased from our servers. This action is irreversible.',
              style: MajlisTextTheme().subtext.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.04,
                  ),
            ),
            SizedBoxes.vertical10Px,
            Center(
              child: Text(
                'Before you submit a request, we have to make sure if it’s really you.',
                style: MajlisTextTheme().subtext.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().black,
                      fontWeight: FontWeight.w400,
                      fontSize: screenWidth * 0.04,
                    ),
              ),
            ),
            const SizedBox(
              height: 105,
            ),
            Consumer<UserProvider>(
              builder: (context, userProvider, child) {
                return userProvider.isLoading
                    ? const CircularProgressIndicator()
                    : CustomButton(
                        text: "Continue",
                        color: MajlisColorTheme().darkred,
                        onPressed: () async {
                          await userProvider
                              .requestPasswordReset(userProvider.user!.email);
                          if (userProvider.status == 'otp_sent') {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const AccountDeletionEmailVerScreen(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(userProvider.message),
                              ),
                            );
                          }
                        },
                        width: screenWidth * 0.8,
                      );
              },
            ),
          ],
        ),
      ),
    );
  }
}
