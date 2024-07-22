// ignore_for_file: use_build_context_synchronously

import 'package:majlisapp/UI/Widgets/custom_textfields.dart';
import 'package:provider/provider.dart';
import 'package:majlisapp/constants/constants_export.dart';
import '../../../../../providers/user_provider.dart';
import '../../../../Widgets/custom_button.dart';

class ResetPassword extends StatefulWidget {
  const ResetPassword({super.key, required this.email});
  final String email;

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  final List<TextEditingController> _controllers =
      List.generate(4, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (index) => FocusNode());

  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    newPasswordController.dispose();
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

  void _resetPassword(UserProvider userProvider) async {
    String otp = _controllers.map((controller) => controller.text).join();
    String newPassword = newPasswordController.text;

    if (otp.length == 4 && newPassword.isNotEmpty) {
      await userProvider.resetPassword(widget.email, otp, newPassword);
      if (userProvider.status == 'success') {
        Navigator.of(context).popUntil((route) => route.isFirst);
      } else {
        _showErrorDialog(userProvider.message);
      }
    } else {
      _showErrorDialog('Please enter a valid OTP and new password.');
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: MajlisColorTheme().black,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color.fromRGBO(226, 141, 141, 0.01),
                    offset: Offset(0, 168),
                    blurRadius: 47,
                  ),
                  BoxShadow(
                      color: Color.fromRGBO(226, 141, 141, 0.07),
                      offset: Offset(0, 107),
                      blurRadius: 43),
                  BoxShadow(
                      color: Color.fromRGBO(226, 141, 141, 0.23),
                      offset: Offset(0, 60),
                      blurRadius: 36),
                  BoxShadow(
                      color: Color.fromRGBO(226, 141, 141, 0.40),
                      offset: Offset(0, 27),
                      blurRadius: 27),
                  BoxShadow(
                      color: Color.fromRGBO(226, 141, 141, 0.46),
                      offset: Offset(0, 7),
                      blurRadius: 15),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Never Lose Track of Any",
                    style: MajlisTextTheme().heading3.copyWith(
                        fontFamily: 'Satoshi',
                        color: MajlisColorTheme().richerred,
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        letterSpacing: -0.96),
                  ),
                  SizedBoxes.vertical26Px,
                  Image.asset(MajlisAssets.majlisapplogo),
                ],
              ),
            ),
            SizedBoxes.vertical15Px,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: MajlisColorTheme().tracesofember,
                          border: Border.all(
                              width: 1, color: MajlisColorTheme().white)),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Icon(
                          Icons.arrow_back_ios_rounded,
                          color: MajlisColorTheme().darkred,
                        ),
                      ),
                    ),
                    SizedBoxes.horizontal10Px,
                    Text(
                      "Return",
                      style: MajlisTextTheme().body.copyWith(
                            fontFamily: 'Satoshi',
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                            color: MajlisColorTheme().darkred,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBoxes.vertical15Px,
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Text(
                  "Reset Password",
                  style: MajlisTextTheme().heading3.copyWith(
                        color: MajlisColorTheme().darkred,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Satoshi',
                      ),
                ),
              ),
            ),
            SizedBoxes.vertical15Px,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                "Enter the 4-digit OTP (One-Time Password) that we have sent to ${widget.email}",
                style: MajlisTextTheme().subtext.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                    color: MajlisColorTheme().darkred),
              ),
            ),
            SizedBoxes.vertical15Px,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(4, (index) {
                return Row(
                  children: [
                    SizedBox(
                      width: 50,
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
                                fontSize: 24,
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
                    if (index < 3) const SizedBox(width: 40),
                  ],
                );
              }),
            ),
            SizedBoxes.verticalBig,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: CustomTextField(
                filled: true,
                fillColor: const Color.fromARGB(153, 255, 255, 255),
                controller: newPasswordController,
                prefixIcon: Image.asset(
                  MajlisAssets.pwdicon,
                  height: 8,
                  width: 8,
                ),
                labelText: "Password",
                obscureText: true,
                validator: validatePassword,
                labelStyle: MajlisTextTheme().body.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Satoshi'),
              ),
            ),
            SizedBoxes.verticalBig,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: CustomTextField(
                filled: true,
                fillColor: const Color.fromARGB(153, 255, 255, 255),
                controller: confirmPasswordController,
                prefixIcon: Image.asset(
                  MajlisAssets.pwdicon,
                  height: 8,
                  width: 8,
                ),
                labelText: "Confirm Password",
                obscureText: true,
                validator: validatePassword,
                labelStyle: MajlisTextTheme().body.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Satoshi'),
              ),
            ),
            SizedBoxes.vertical15Px,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Consumer<UserProvider>(
                builder: (context, userProvider, child) {
                  return userProvider.isLoading
                      ? const CircularProgressIndicator()
                      : CustomButton(
                          text: "Reset Password",
                          color: MajlisColorTheme().darkred,
                          onPressed: () => _resetPassword(userProvider),
                          width: 254,
                        );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Image.asset(
          MajlisAssets.bottomlogo,
          fit: BoxFit.cover,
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
}
