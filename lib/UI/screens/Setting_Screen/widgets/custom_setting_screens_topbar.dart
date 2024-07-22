// ignore_for_file: non_constant_identifier_names

import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/constants/constants_export.dart';

class CustomSettingScreensTopbar extends StatelessWidget {
  final String? title_text;
  final bool showButton;
  final VoidCallback? onPressed;
  final VoidCallback? onPressedSaveButton;

  const CustomSettingScreensTopbar(
      {super.key,
      this.title_text,
      this.showButton = true,
      this.onPressedSaveButton,
      this.onPressed});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBoxes.verticalBig,
        Row(
          children: [
            GestureDetector(
              onTap: onPressed,
              child: IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Material(
                  elevation: 4,
                  color: MajlisColorTheme().white,
                  borderRadius: BorderRadius.circular(8),
                  clipBehavior: Clip.hardEdge,
                  child: SizedBox(
                    width: 34,
                    height: 34,
                    child: Icon(
                      Icons.arrow_back_ios_rounded,
                      color: MajlisColorTheme().darkred,
                    ),
                  ),
                ),
              ),
            ),
            SizedBoxes.horizontal10Px,
            Text(
              "Return",
              style: MajlisTextTheme().body.copyWith(
                    fontFamily: 'Satoshi',
                    fontWeight: FontWeight.w700,
                    fontSize: screenWidth * 0.05,
                    color: MajlisColorTheme().darkred,
                  ),
            ),
            const Spacer(),
            if (showButton)
              Center(
                child: SizedBox(
                  width: 140,
                  height: 35,
                  child: CustomButton(
                    text: 'Save Changes',
                    color: MajlisColorTheme().darkred,
                    onPressed: onPressedSaveButton ?? () {},
                    width: screenWidth * 0.28,
                    height: 33,
                  ),
                ),
              ),
          ],
        ),
        Text(
          title_text!,
          style: MajlisTextTheme().heading1.copyWith(
              fontFamily: 'Satoshi',
              color: MajlisColorTheme().darkred,
              fontWeight: FontWeight.w900,
              fontSize: screenWidth * 0.08,
              letterSpacing: (-1.6)),
        )
      ],
    );
  }
}
