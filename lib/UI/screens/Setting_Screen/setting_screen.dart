// // ignore_for_file: use_build_context_synchronously

// import 'package:flutter/material.dart';
// import 'package:majlisapp/UI/screens/All_Majlis/all_majlis_screen.dart';
// import 'package:majlisapp/UI/screens/Setting_Screen/AccountDeletion/TermsAndUse/terms_and_use_screen.dart';
// import 'package:majlisapp/UI/screens/Setting_Screen/AccountDetails/account_details_userinfo_screen.dart';
// import 'package:majlisapp/UI/screens/Setting_Screen/PrivacyPolicy/privacy_policy_screen.dart';
// import 'package:majlisapp/UI/screens/Setting_Screen/contactus_setting_screen.dart';
// import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_contactus.dart';
// import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting.dart';
// import 'package:majlisapp/UI/screens/bottom_nav/bottom_bar.dart';
// import 'package:majlisapp/UI/screens/change_password/changepassword.dart';
// import 'package:majlisapp/UI/screens/home/homescreen.dart';

// import 'package:majlisapp/constants/assets.dart';
// import 'package:majlisapp/constants/color_theme.dart';

// import 'package:provider/provider.dart';

// import '../../../../constants/sized_box.dart';
// import '../../../../constants/text_theme.dart';
// import '../../../providers/user_provider.dart';
// import '../Authentication/Login/widgets/login_form.dart';

// class SettingScreen extends StatelessWidget {
//   const SettingScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     int _currentIndex = 2;
//     final bool _isLoggedIn = true;
//     int _selectedTabIndex = 0;

//     void _navigateToDashboard() {
//       Navigator.of(context).push(
//         MaterialPageRoute(
//           builder: (context) {
//             return const HomeScreen();
//           },
//         ),
//       );
//     }

//     void _navigateToAllMajalis() {
//       Navigator.of(context).push(
//         MaterialPageRoute(
//           builder: (context) {
//             return const AllMajlisScreen();
//           },
//         ),
//       );
//     }

//     void _navigateToSettings() {
//       Navigator.of(context).push(
//         MaterialPageRoute(
//           builder: (context) {
//             return const SettingScreen();
//           },
//         ),
//       );
//     }

//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;

//     final userProvider = Provider.of<UserProvider>(context, listen: false);

//     return Scaffold(
//         backgroundColor: MajlisColorTheme().tracesofember,
//         body: SafeArea(
//           minimum: EdgeInsets.all(screenWidth * 0.05),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBoxes.verticalBig,
//               Text(
//                 'Settings',
//                 style: MajlisTextTheme().heading1.copyWith(
//                       fontFamily: 'Satoshi',
//                       color: MajlisColorTheme().darkred,
//                       fontWeight: FontWeight.w900,
//                       fontSize: screenWidth * 0.1,
//                     ),
//               ),
//               SizedBoxes.verticalBig,
//               CustomContactus(
//                 title: '@${userProvider.user!.name}',
//                 subtitle: 'Account Details',
//                 image: Image.asset(MajlisAssets.account),
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) =>
//                             const AccountDetailsUserinfoScreen()),
//                   );
//                 },
//               ),
//               SizedBoxes.verticalBig,
//               CustomSetting(
//                   image: Image.asset(MajlisAssets.chngepass),
//                   name: 'Change Password',
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const Changepassword()),
//                     );
//                   }),
//               SizedBoxes.verticalBig,
//               CustomSetting(
//                   image: Image.asset(MajlisAssets.contactus),
//                   name: 'Contact Us',
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const ContactusSettingScreen()),
//                     );
//                   }),
//               SizedBoxes.verticalBig,
//               InkWell(
//                 onTap: () async {
//                   await userProvider.Signout(userProvider.user!.id);
//                   final message = userProvider.message;
//                   if (userProvider.status == 'verified') {
//                     showDialog(
//                       context: context,
//                       builder: (BuildContext context) {
//                         return AlertDialog(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(16),
//                           ),
//                           backgroundColor: MajlisColorTheme().white,
//                           title: Text(
//                             'Success',
//                             style: TextStyle(
//                               fontFamily: 'Satoshi',
//                               fontWeight: FontWeight.bold,
//                               color: MajlisColorTheme().green,
//                               fontSize: 18,
//                             ),
//                           ),
//                           content: const Row(
//                             children: [
//                               Icon(
//                                 Icons.check_circle,
//                                 color: Colors.green,
//                                 size: 30,
//                               ),
//                               SizedBox(width: 10),
//                               Expanded(
//                                 child: Text(
//                                   'Signout Successfully',
//                                   style: TextStyle(
//                                     fontFamily: 'Satoshi',
//                                     color: Colors.black,
//                                     fontSize: 16,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           actions: <Widget>[
//                             TextButton(
//                               child: const Text(
//                                 'OK',
//                                 style: TextStyle(
//                                   fontFamily: 'Satoshi',
//                                   fontWeight: FontWeight.w600,
//                                   color: Colors.blue,
//                                   fontSize: 16,
//                                 ),
//                               ),
//                               onPressed: () {
//                                 Navigator.of(context).pop();
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => const LoginForm(),
//                                   ),
//                                 );
//                               },
//                             ),
//                           ],
//                         );
//                       },
//                     );
//                   } else {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text(message)),
//                     );
//                   }
//                 },
//                 child: CustomSetting(
//                   image: Image.asset(MajlisAssets.signout),
//                   name: 'Sign Out',
//                   showChevron: false,
//                   textcolor: MajlisColorTheme().darkred,
//                 ),
//               ),
//               SizedBoxes.verticalBig,
//               CustomSetting(
//                   image: Image.asset(MajlisAssets.privpolicy),
//                   name: 'Privacy Policy',
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const PrivacyPolicyScreen()),
//                     );
//                   }),
//               SizedBoxes.verticalBig,
//               CustomSetting(
//                   image: Image.asset(MajlisAssets.termofuse),
//                   name: 'Terms of Use',
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (context) => const TermsAndUseScreen()),
//                     );
//                   }),
//               SizedBoxes.verticalBig,
//             ],
//           ),
//         ),
//         bottomNavigationBar: Padding(
//           padding: EdgeInsets.only(bottom: screenHeight * 0.02),
//           child: Image.asset(
//             MajlisAssets.bottomlogo,
//             fit: BoxFit.cover,
//           ),
//         ));

//   }
// }

// ignore_for_file: use_build_context_synchronously, library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/All_Majlis/all_majlis_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDeletion/TermsAndUse/terms_and_use_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDetails/account_details_userinfo_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/PrivacyPolicy/privacy_policy_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/contactus_setting_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_contactus.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting.dart';
import 'package:majlisapp/UI/screens/bottom_nav/bottom_bar.dart';
import 'package:majlisapp/UI/screens/change_password/changepassword.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';

import '../../../../constants/assets.dart';
import '../../../../constants/color_theme.dart';

import 'package:provider/provider.dart';

import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../providers/user_provider.dart';
import '../Authentication/Login/widgets/login_form.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  int _currentIndex = 2;
  bool _isLoggedIn = true;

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
              image: Image.asset(MajlisAssets.account),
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
                await userProvider.Signout(userProvider.user!.id);
                final message = userProvider.message;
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
                                'Signout Successfully',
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
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginForm(),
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
