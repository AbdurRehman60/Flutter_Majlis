// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDeletion/account_delete_confirm_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:provider/provider.dart';

import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../../providers/user_provider.dart';

class AccountDeleteRequestScreen extends StatelessWidget {
  const AccountDeleteRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future<void> onSubmitPressed(UserProvider userProvider) async {
      await userProvider.DeleteUser(userProvider.user!.userDetails.id);

      final message = userProvider.message;
      if (userProvider.status == 'Deleted') {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor: MajlisColorTheme().white,
              title: Text(
                'Deleted',
                style: TextStyle(
                  fontFamily: 'Satoshi',
                  fontWeight: FontWeight.bold,
                  color: MajlisColorTheme().richerred,
                  fontSize: 18,
                ),
              ),
              content: const Row(
                children: [
                  Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 30,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Account Deleted Successfully',
                      style: TextStyle(
                        fontFamily: 'Satoshi',
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                TextButton(
                  child: const Text(
                    'OK',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                      fontSize: 16,
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(); // Close the dialog
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const AccountDeleteConfirmScreen(),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      }
    }

    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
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
            SizedBoxes.vertical115Px,
            Text(
              'Submit Request',
              style: MajlisTextTheme().heading2.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w700,
                    fontSize: screenWidth * 0.08,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.verticalBig,
            Text(
              'Your account has been verified. You can now proceed to account deletion',
              style: MajlisTextTheme().subtext.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.04,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical22Px,
            Text(
              ' Note that this action is irreversible',
              style: MajlisTextTheme().subtext.copyWith(
                    fontFamily: 'Satoshi',
                    color: MajlisColorTheme().black,
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.04,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical115Px,
            Consumer<UserProvider>(
              builder: (context, userProvider, child) {
                return CustomButton(
                  width: screenWidth * 0.6,
                  text: "Verify",
                  color: MajlisColorTheme().darkred,
                  onPressed: () => onSubmitPressed(userProvider),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
