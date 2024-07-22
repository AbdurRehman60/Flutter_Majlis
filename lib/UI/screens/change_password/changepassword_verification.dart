// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';
import 'package:majlisapp/constants/assets.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:majlisapp/constants/sized_box.dart';
import 'package:majlisapp/constants/text_theme.dart';
import 'package:majlisapp/providers/user_provider.dart';
import 'package:provider/provider.dart';
import '../../Widgets/custom_button.dart';

class ChangePasswordEmailVerification extends StatefulWidget {
  const ChangePasswordEmailVerification(
      {super.key, required this.email, required this.newPassword});

  final String email;
  final String newPassword;

  @override
  State<ChangePasswordEmailVerification> createState() =>
      _ChangePasswordEmailVerificationState();
}

class _ChangePasswordEmailVerificationState
    extends State<ChangePasswordEmailVerification> {
  final List<TextEditingController> _controllers =
      List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _handleInput(String value, int index) {
    if (value.isNotEmpty && index < 3) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  Future<void> _verifyOtp() async {
    final otp = _controllers.map((controller) => controller.text).join();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    await userProvider.resetPassword(widget.email, otp, widget.newPassword);

    final message = userProvider.message;
    if (userProvider.status == 'success') {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            backgroundColor: Colors.white,
            title: Column(
              children: [
                SvgPicture.asset(
                  MajlisAssets.done,
                  height: 50,
                  width: 50,
                ),
                SizedBoxes.verticalMedium,
                const Center(
                  child: Text(
                    'Successfully \n Event Creat',
                    style: TextStyle(
                      fontFamily: 'Satoshi',
                      fontWeight: FontWeight.w900,
                      color: Color.fromRGBO(0, 207, 120, 1),
                      fontSize: 23,
                    ),
                  ),
                ),
              ],
            ),
            actions: <Widget>[
              Center(
                child: CustomButton(
                  text: 'Done',
                  color: MajlisColorTheme().richerred,
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                  width: double.infinity,
                ),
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

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    // ignore: unused_local_variable
    final screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: const EdgeInsets.all(23),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomSettingScreensTopbar(
                title_text: 'Email Verification',
                showButton: false,
              ),
              SizedBoxes.vertical26Px,
              Text(
                "Enter the 4-digit OTP (One-Time Password) that we have sent to ${widget.email}",
                style: MajlisTextTheme().subtext.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.035,
                    color: MajlisColorTheme().darkred),
              ),
              SizedBoxes.vertical26Px,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  return Row(
                    children: [
                      SizedBox(
                        width: screenWidth * 0.12,
                        child: Material(
                          elevation: 6,
                          borderRadius: BorderRadius.circular(10),
                          child: TextFormField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            maxLength: 1,
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            style: MajlisTextTheme().heading3.copyWith(
                                  color: MajlisColorTheme().darkred,
                                  fontSize: screenWidth * 0.08,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Satoshi',
                                ),
                            decoration: InputDecoration(
                              counterText: '',
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: MajlisColorTheme().white,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: MajlisColorTheme().darkred,
                                ),
                              ),
                            ),
                            onChanged: (value) => _handleInput(value, index),
                          ),
                        ),
                      ),
                      if (index < 3) SizedBox(width: screenWidth * 0.05),
                    ],
                  );
                }),
              ),
              SizedBoxes.vertical26Px,
              Center(
                child: CustomButton(
                  width: screenWidth * 0.6,
                  text: "Verify",
                  color: MajlisColorTheme().darkred,
                  onPressed: _verifyOtp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
