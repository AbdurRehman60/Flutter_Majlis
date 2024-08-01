// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/AccountDeletion/account_delete_request_screen.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:provider/provider.dart';
import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../../providers/user_provider.dart';
import '../../../Widgets/custom_button.dart';
import '../widgets/custom_setting_screens_topbar.dart';

class AccountDeletionEmailVerScreen extends StatefulWidget {
  const AccountDeletionEmailVerScreen({super.key});

  @override
  State<AccountDeletionEmailVerScreen> createState() =>
      _AccountDeletionEmailVerScreenState();
}

class _AccountDeletionEmailVerScreenState
    extends State<AccountDeletionEmailVerScreen> {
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

  Future<void> onVerifyPressed(UserProvider userProvider) async {
    String otp = _controllers.map((e) => e.text).join();
    await userProvider.verifyOTP(otp, userProvider.user!.userDetails.id);
    final message = userProvider.message;
    if (userProvider.status == 'verified') {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const AccountDeleteRequestScreen(),
        ),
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
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: EdgeInsets.all(screenWidth * 0.05),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                "Email Verification",
                style: MajlisTextTheme().heading3.copyWith(
                      color: MajlisColorTheme().darkred,
                      fontSize: screenWidth * 0.06,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Satoshi',
                    ),
              ),
              SizedBoxes.vertical26Px,
              Text(
                "Enter the 4-digit OTP (One-Time Password) that we have sent to @${userProvider.user!.name}",
                style: MajlisTextTheme().subtext.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: screenWidth * 0.025,
                    color: MajlisColorTheme().darkred),
              ),
              SizedBoxes.vertical26Px,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  return Row(
                    children: [
                      SizedBox(
                        width: screenWidth * 0.15,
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
                                  fontSize: screenWidth * 0.06,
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
                      if (index < 3) SizedBox(width: screenWidth * 0.04),
                    ],
                  );
                }),
              ),
              SizedBoxes.vertical56Px,
              Center(
                child: Consumer<UserProvider>(
                  builder: (context, userProvider, child) {
                    return CustomButton(
                      width: screenWidth * 0.6,
                      text: "Verify",
                      color: MajlisColorTheme().darkred,
                      onPressed: () => onVerifyPressed(userProvider),
                    );
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
