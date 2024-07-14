import 'package:flutter_svg/svg.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/constants/constants_export.dart';

class SubmitedScreen extends StatefulWidget {
  const SubmitedScreen({
    super.key,
  });

  @override
  State<SubmitedScreen> createState() => _SubmitedScreenState();
}

class _SubmitedScreenState extends State<SubmitedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(MajlisAssets.tick),
            Text(
              "Successfully Submitted",
              style: MajlisTextTheme().heading1.copyWith(
                    fontWeight: FontWeight.w800,
                    color: MajlisColorTheme().success,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical26Px,
            Text(
              "Your Majlis titled [MAJLIS NAME] has been successfully submitted for verification. ",
              style: MajlisTextTheme().small.copyWith(
                    fontWeight: FontWeight.w800,
                    color: MajlisColorTheme().black,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical26Px,
            Text(
              "It takes can take up to 36 hours for your Majlis to appear on the app, if it is approved.",
              style: MajlisTextTheme().small.copyWith(
                    fontWeight: FontWeight.w500,
                    color: MajlisColorTheme().black,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical26Px,
            Text(
              "In case of any discrepancy, you will be informed through email, and the Majlis will not be published.",
              style: MajlisTextTheme().small.copyWith(
                    fontWeight: FontWeight.w500,
                    color: MajlisColorTheme().richerred,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBoxes.vertical26Px,
            CustomButton(
              text: "Return Home",
              color: MajlisColorTheme().darkred,
              onPressed: () {},
              width: 300,
            )
          ],
        ),
      ),
    );
  }
}
