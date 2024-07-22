// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:majlisapp/UI/screens/All_Majlis/all_majlis_screen.dart';
import 'package:majlisapp/UI/screens/Authentication/onboarding/onboarding.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDeletion/TermsAndUse/terms_and_use_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDetails/account_details_userinfo_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/PrivacyPolicy/privacy_policy_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/contactus_setting_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_contactus.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting.dart';
import 'package:majlisapp/UI/screens/bottom_nav/bottom_bar.dart';
import 'package:majlisapp/UI/screens/change_password/changepassword.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../constants/assets.dart';
import '../../../../constants/color_theme.dart';

import 'package:provider/provider.dart';

import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../providers/user_provider.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  int _currentIndex = 2;
  final bool _isLoggedIn = true;

  void _navigateToDashboard() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return const HomeScreen();
        },
      ),
    );
  }

  void _navigateToAllMajalis() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return const AllMajlisScreen();
        },
      ),
    );
  }

  void _navigateToSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return const SettingScreen();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBoxes.verticalBig,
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
            CustomContactus(
              title: '@${userProvider.user!.name}',
              subtitle: 'Account Details',
              image: SvgPicture.asset(MajlisAssets.profileicon),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          const AccountDetailsUserinfoScreen()),
                );
              },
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
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ContactusSettingScreen()),
                  );
                }),
            SizedBoxes.verticalBig,
            InkWell(
              onTap: () async {
                // Sign out the user
                await userProvider.Signout(userProvider.user!.id);

                // Clear user-related data from SharedPreferences
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();

                if (userProvider.status == 'verified') {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        backgroundColor: MajlisColorTheme().white,
                        title: Text(
                          'Success',
                          style: TextStyle(
                            fontFamily: 'Satoshi',
                            fontWeight: FontWeight.bold,
                            color: MajlisColorTheme().green,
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
                                'Sign out Successfully',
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
                              Navigator.of(context).pop();
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (context) => const Onboarding(),
                                ),
                                (Route<dynamic> route) =>
                                    false, // Remove all previous routes
                              );
                            },
                          ),
                        ],
                      );
                    },
                  );
                } else {
                  // Show a SnackBar if the status is not 'verified'
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(userProvider.message)),
                  );
                }
              },
              child: CustomSetting(
                image: Image.asset(MajlisAssets.signout),
                name: 'Sign Out',
                showChevron: false,
                textcolor: MajlisColorTheme().darkred,
              ),
            ),
            SizedBoxes.verticalBig,
            CustomSetting(
                image: Image.asset(MajlisAssets.privpolicy),
                name: 'Privacy Policy',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const PrivacyPolicyScreen()),
                  );
                }),
            SizedBoxes.verticalBig,
            CustomSetting(
                image: Image.asset(MajlisAssets.termofuse),
                name: 'Terms of Use',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const TermsAndUseScreen()),
                  );
                }),
            SizedBoxes.verticalBig,
          ],
        ),
      ),
      bottomNavigationBar: _isLoggedIn
          ? BottomNavigationBarWidget(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              navigateToDashboard: _navigateToDashboard,
              navigateToAllMajalis: _navigateToAllMajalis,
              navigateToSettings: _navigateToSettings,
            )
          : null,
    );
  }
}
