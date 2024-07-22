// ignore_for_file: use_build_context_synchronously

import 'package:majlisapp/UI/screens/Authentication/Login/widgets/forgot_password.dart';
import 'package:majlisapp/UI/screens/Authentication/SignUp/signup.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:provider/provider.dart';
import '../../../../../providers/user_provider.dart';
import '../../../../Widgets/custom_button.dart';
import '../../../../Widgets/custom_textfields.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.only(left: 22, right: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return const SignUp();
                    },
                  ),
                );              },
              child: Row(
                children: [
                  Icon(
                    Icons.arrow_back_ios_new_outlined,
                    color: MajlisColorTheme().darkred,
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
            SizedBoxes.vertical26Px,
            Text(
              "Welcome Back!",
              style: MajlisTextTheme().heading3.copyWith(
                    color: MajlisColorTheme().darkred,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Satoshi',
                  ),
            ),
            SizedBoxes.vertical26Px,
            CustomTextField(
              controller: emailController,
              prefixIcon: const Icon(Icons.email_outlined),
              labelText: "Email Address",
              validator: validateEmail,
              labelStyle: MajlisTextTheme().body.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Satoshi',
                  ),
              filled: true,
              fillColor: const Color.fromARGB(153, 255, 255, 255),
            ),
            SizedBoxes.verticalMedium,
            CustomTextField(
              controller: passwordController,
              prefixIcon: Image.asset(
                MajlisAssets.pwdicon,
                height: 8,
                width: 8,
              ),
              filled: true,
              fillColor: const Color.fromARGB(153, 255, 255, 255),
              labelText: "Password",
              obscureText: true,
              validator: validatePassword,
              labelStyle: MajlisTextTheme().body.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'Satoshi',
                  ),
            ),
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
                          fontSize: 14.5,
                        ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotPassword(),
                      ),
                    );
                  },
                ),
              ],
            ),
            SizedBoxes.verticalBig,
            Center(
              child: CustomButton(
                width: 254,
                text: "Sign In",
                color: MajlisColorTheme().darkred,
                onPressed: () => _login(context),
              ),
            ),
            SizedBoxes.verticalBig,
            Center(
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: MajlisTextTheme().subtext.copyWith(
                        fontSize: 14,
                        fontFamily: 'Satoshi',
                        fontWeight: FontWeight.w400,
                        color: MajlisColorTheme().darkred,
                      ),
                  children: const [
                    TextSpan(
                      text: "By Clicking “Sign In”, you agree to our ",
                    ),
                    TextSpan(
                      text: "Terms of Use",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextSpan(
                      text: " and ",
                    ),
                    TextSpan(
                      text: "Privacy Policy",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _login(BuildContext context) async {
    if (_formKey.currentState?.validate() ?? false) {
      final String email = emailController.text;
      final String password = passwordController.text;
      final userProvider = Provider.of<UserProvider>(context, listen: false);

      await userProvider.login(email, password);

      if (userProvider.status == 'success') {
        Navigator.of(context).pushReplacementNamed('/home');
      } else if (userProvider.status == 'error') {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor: MajlisColorTheme().black,
              content: Row(
                children: [
                  Icon(
                    Icons.error,
                    color: MajlisColorTheme().darkred,
                    size: 30,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      '    Incorrect Email or\n        Password',
                      style: TextStyle(
                          fontFamily: 'Satoshi',
                          color: MajlisColorTheme().white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                Center(
                  child: CustomButton(
                    text: 'Try Again',
                    color: MajlisColorTheme().darkred,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    width: double.infinity,
                  ),
                ),
              ],
            );
          },
        );
      }
    }
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    } else if (!value.contains('@')) {
      return 'Invalid email format';
    }
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    return null;
  }
}
