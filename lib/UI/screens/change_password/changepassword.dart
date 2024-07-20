import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/Authentication/Login/widgets/forgot_password.dart';

import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/UI/screens/change_password/changepassword_verification.dart';

import 'package:majlisapp/constants/sized_box.dart';
import 'package:provider/provider.dart';
import '../../../constants/assets.dart';
import '../../../constants/color_theme.dart';
import '../../../constants/text_theme.dart';
import '../../../providers/user_provider.dart';
import '../../Widgets/custom_textfields.dart';

class Changepassword extends StatefulWidget {
  const Changepassword({super.key});

  @override
  State<Changepassword> createState() => _ChangepasswordState();
}

class _ChangepasswordState extends State<Changepassword> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = EdgeInsets.all(screenWidth * 0.05);
    // ignore: unused_local_variable
    String newPassword;

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: padding,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSettingScreensTopbar(
                  title_text: 'Change Password',
                  showButton: true,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  onPressedSaveButton: () {
                    _sendOtp(context);
                  },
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
                SizedBoxes.verticalBig,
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
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ForgotPassword()),
                        );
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
                  validator: validatePassword,
                  obscureText: true,
                  controller: passwordController,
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
                  validator: validatePassword,
                  controller: confirmPasswordController,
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
      ),
    );
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    } else if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    } else if (value != confirmPasswordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  Future<void> _sendOtp(BuildContext context) async {
    if (_formKey.currentState?.validate() ?? false) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      await userProvider.requestPasswordReset(userProvider.user!.email);
      Navigator.push(
        // ignore: use_build_context_synchronously
        context,
        MaterialPageRoute(
          builder: (context) => ChangePasswordEmailVerification(
            email: userProvider.user!.email,
            newPassword: passwordController.text,
          ),
        ),
      );
    }
  }
}
