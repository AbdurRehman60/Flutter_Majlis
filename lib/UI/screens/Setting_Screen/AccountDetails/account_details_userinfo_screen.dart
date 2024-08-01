import 'package:flutter/material.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDeletion/account_delete_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDetails/account_details_update.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_text.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:provider/provider.dart';

import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../../providers/user_provider.dart';

class AccountDetailsUserinfoScreen extends StatefulWidget {
  const AccountDetailsUserinfoScreen({super.key});

  @override
  State<AccountDetailsUserinfoScreen> createState() =>
      _AccountDetailsUserinfoScreenState();
}

class _AccountDetailsUserinfoScreenState
    extends State<AccountDetailsUserinfoScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      userProvider.getUserData(userProvider.user!.userDetails.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          final user = userProvider.user;
          return SafeArea(
            minimum: EdgeInsets.all(screenWidth * 0.06),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomSettingScreensTopbar(
                    showButton: false,
                    title_text: 'My Account',
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  SizedBoxes.verticalBig,
                  Row(
                    children: [
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: MajlisTextTheme().subtext.copyWith(
                              fontSize: screenWidth * 0.06,
                              fontFamily: 'Satoshi',
                              fontWeight: FontWeight.w700,
                              color: MajlisColorTheme().darkred),
                          children: [
                            const TextSpan(
                              text: "@",
                            ),
                            TextSpan(
                              text: user?.name ?? '',
                              style: TextStyle(
                                  fontFamily: 'Satoshi',
                                  color: MajlisColorTheme().black,
                                  fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      TextButton(
                        child: Text(
                          'EDIT',
                          style: MajlisTextTheme().subtext.copyWith(
                                fontFamily: 'Satoshi',
                                color: MajlisColorTheme().darkred,
                                fontWeight: FontWeight.w900,
                                fontSize: screenWidth * 0.04,
                              ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const AccountDetailsUpdate()),
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBoxes.vertical3Px,
                  Text(
                    user?.email ?? '',
                    style: MajlisTextTheme().subtext.copyWith(
                          fontFamily: 'Satoshi',
                          color: MajlisColorTheme().richerred,
                          fontWeight: FontWeight.w700,
                          fontSize: screenWidth * 0.04,
                        ),
                  ),
                  SizedBoxes.verticalBig,
                  const CustomTextWidget(
                    text: 'Contact Information',
                    isHeading: true,
                  ),
                  SizedBoxes.vertical22Px,
                  const CustomTextWidget(text: 'Your Phone Number'),
                  SizedBoxes.verticalMicro,
                  CustomTextWidget(
                    text: user?.phoneNumber ?? '',
                    isSubtext: true,
                  ),
                  SizedBoxes.verticalBig,
                  const CustomTextWidget(
                    text: 'Personal Information',
                    isHeading: true,
                  ),
                  SizedBoxes.vertical22Px,
                  const CustomTextWidget(text: 'Name'),
                  SizedBoxes.verticalMicro,
                  CustomTextWidget(
                    text: user?.name ?? '',
                    isSubtext: true,
                  ),
                  SizedBoxes.vertical22Px,
                  const CustomTextWidget(text: 'Country'),
                  SizedBoxes.verticalMicro,
                  CustomTextWidget(
                    text: user?.country ?? '',
                    isSubtext: true,
                  ),
                  SizedBoxes.vertical22Px,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const CustomTextWidget(text: 'State'),
                      const CustomTextWidget(text: 'City'),
                      SizedBoxes.verticalTiny,
                    ],
                  ),
                  SizedBoxes.verticalMicro,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomTextWidget(
                        text: user?.state ?? '',
                        isSubtext: true,
                      ),
                      CustomTextWidget(
                        text: user?.city ?? '',
                        isSubtext: true,
                      ),
                      SizedBoxes.verticalTiny,
                    ],
                  ),
                  SizedBoxes.vertical22Px,
                  const CustomTextWidget(text: 'Street Address'),
                  SizedBoxes.verticalMicro,
                  CustomTextWidget(
                    text: user?.address ?? '',
                    isSubtext: true,
                  ),
                  SizedBoxes.verticalBig,
                  Text(
                    'DANGER ZONE',
                    style: MajlisTextTheme().subtext.copyWith(
                          fontFamily: 'Satoshi',
                          color: MajlisColorTheme().lightred,
                          fontWeight: FontWeight.w900,
                          fontSize: screenWidth * 0.06,
                        ),
                  ),
                  SizedBoxes.vertical10Px,
                  Text(
                    'Deleting your account is an irreversible process and all your subscriptions and data will be lost.',
                    style: MajlisTextTheme().subtext.copyWith(
                          fontFamily: 'Satoshi',
                          color: MajlisColorTheme().lightred,
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth * 0.04,
                        ),
                  ),
                  SizedBoxes.vertical10Px,
                  CustomButton(
                      text: 'Delete Account',
                      color: MajlisColorTheme().darkred,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const AccountDeleteScreen()),
                        );
                      },
                      width: screenWidth * 0.95),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
