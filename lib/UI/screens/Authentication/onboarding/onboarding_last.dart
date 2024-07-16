import 'package:majlisapp/UI/screens/Authentication/onboarding/widgets/onboarding_form_last.dart';
import 'package:majlisapp/constants/constants_export.dart';

class OnboardingLast extends StatefulWidget {
  const OnboardingLast({
    super.key,
    required this.name,
    required this.gender,
    required this.preferredLanguage,
    this.phoneNumber,
  });

  final String name;
  final String gender;
  final String preferredLanguage;
  final String? phoneNumber;

  @override
  State<OnboardingLast> createState() => _OnboardingLastState();
}

class _OnboardingLastState extends State<OnboardingLast> {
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
            OnboardingFormLast(
              name: widget.name,
              gender: widget.gender,
              preferredLanguage: widget.preferredLanguage,
              phoneNumber: widget.phoneNumber,
            ),
          ],
        ),
      ),
    );
  }
}
