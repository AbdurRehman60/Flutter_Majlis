// ignore_for_file: use_build_context_synchronously

import 'package:majlisapp/UI/screens/Authentication/Login/widgets/reset_password.dart';
import 'package:provider/provider.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/Widgets/custom_textfields.dart';
import 'package:majlisapp/constants/constants_export.dart';

import '../../../../../providers/user_provider.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController emailController = TextEditingController();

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
            SizedBoxes.vertical26Px,
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Text(
                  "Forgot Password?",
                  style: MajlisTextTheme().heading3.copyWith(
                        color: MajlisColorTheme().darkred,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'Satoshi',
                      ),
                ),
              ),
            ),
            SizedBoxes.vertical26Px,
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22.0),
                child: Text(
                  "Enter the email address associated with your account and we will send instructions for resetting your password.",
                  style: MajlisTextTheme().heading3.copyWith(
                        color: MajlisColorTheme().darkred,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        fontFamily: 'Satoshi',
                      ),
                ),
              ),
            ),
            SizedBoxes.vertical26Px,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0),
              child: CustomTextField(
                prefixIcon: const Icon(Icons.email_outlined),
                controller: emailController,
                labelText: "Email address",
                filled: true,
                fillColor: const Color.fromARGB(153, 255, 255, 255),
                validator: validateEmail,
              ),
            ),
            SizedBoxes.vertical26Px,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Consumer<UserProvider>(
                builder: (context, userProvider, child) {
                  return userProvider.isLoading
                      ? const CircularProgressIndicator()
                      : CustomButton(
                          text: "Send Email",
                          color: MajlisColorTheme().darkred,
                          onPressed: () async {
                            await userProvider
                                .requestPasswordReset(emailController.text);
                            if (userProvider.status == 'otp_sent') {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ResetPassword(
                                      email: emailController.text),
                                ),
                              );
                            } else {
                              showDialog(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: Text(userProvider.status == 'otp_sent'
                                      ? 'Success'
                                      : 'Error'),
                                  content: Text(userProvider.message),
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
                          },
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

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    } else if (!value.contains('@')) {
      return 'Invalid email format';
    }
    return null;
  }
}
