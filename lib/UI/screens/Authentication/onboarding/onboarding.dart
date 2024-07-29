import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/All_Majlis/all_majlis_screen.dart';
import 'package:majlisapp/UI/screens/Authentication/Login/login.dart';
import 'package:majlisapp/UI/screens/Authentication/SignUp/signup.dart';
import 'package:majlisapp/constants/constants_export.dart';
import '../../../Widgets/or_divider.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                height: 299,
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
                      blurRadius: 43,
                    ),
                    BoxShadow(
                      color: Color.fromRGBO(226, 141, 141, 0.23),
                      offset: Offset(0, 60),
                      blurRadius: 36,
                    ),
                    BoxShadow(
                      color: Color.fromRGBO(226, 141, 141, 0.40),
                      offset: Offset(0, 27),
                      blurRadius: 27,
                    ),
                    BoxShadow(
                      color: Color.fromRGBO(226, 141, 141, 0.46),
                      offset: Offset(0, 7),
                      blurRadius: 15,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Welcome to",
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
              Padding(
                padding: const EdgeInsets.all(32.0),
                child: Text(
                  textAlign: TextAlign.center,
                  "Stay updated on Muharram events with Majlis™️, offering details of Majalis across the US.",
                  style: MajlisTextTheme().body.copyWith(
                      fontFamily: 'Satoshi',
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      color: MajlisColorTheme().darkred,
                      height: 1.5),
                ),
              ),
              SizedBoxes.vertical15Px,
              CustomButton(
                width: 254,
                text: "Get Started",
                color: MajlisColorTheme().darkred,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUp(),
                    ),
                  );
                },
                elevation: 20,
              ),
              SizedBoxes.vertical15Px,
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 78.0),
                child: OrDivider(),
              ),
              SizedBoxes.vertical15Px,
              Material(
                elevation: 5,
                borderRadius: BorderRadius.circular(12),
                child: CustomButton(
                  width: 254,
                  text: "Sign In to Exisiting Account",
                  color: MajlisColorTheme().tracesofember,
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const Login(),
                      ),
                    );
                  },
                  textColor: MajlisColorTheme().darkred,
                  elevation: 20,
                ),
              ),
              SizedBoxes.verticalGargangua,
              Text(
                "Don’t want to make an account?",
                style: MajlisTextTheme().body.copyWith(
                    fontFamily: 'Satoshi',
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: MajlisColorTheme().darkred),
              ),
              SizedBoxes.vertical10Px,
              TextButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return const AllMajlisScreen();
                      },
                    ),
                  );
                },
                child: Text(
                  "Continue as Guest",
                  style: MajlisTextTheme().body.copyWith(
                        fontFamily: 'Satoshi',
                        fontWeight: FontWeight.w900,
                        fontSize: 15,
                        color: MajlisColorTheme().richerred,
                      ),
                ),
              )
            ],
          ),
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Image.asset(
              MajlisAssets.bottomlogo,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
