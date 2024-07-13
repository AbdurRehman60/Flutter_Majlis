import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/constants/constants_export.dart';

class CustomSettingScreensTopbar extends StatelessWidget {
  // ignore: non_constant_identifier_names
  final String? title_text;
  final bool showButton;
  final VoidCallback? onPressed;

  const CustomSettingScreensTopbar(
      // ignore: non_constant_identifier_names
      {super.key,
      // ignore: non_constant_identifier_names
      this.title_text,
      this.showButton = true,
      this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Colors.white.withOpacity(0.5),
          ),
          child: SizedBox(
            width: 10,
            height: 18,
            child: Image.asset(MajlisAssets.chevronleft),
          ),
        ),
        SizedBoxes.horizontalTiny,
        Text(
          'Return',
          style: MajlisTextThemeSatoshi().heading7.copyWith(
              fontFamily: 'Satoshi',
              color: MajlisColorTheme().darkred,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.96),
        ),
        const Spacer(),
        if (showButton)
          SizedBox(
            width: 140,
            height: 35,
            child: CustomButton(
              text: 'Save Changes',
              color: MajlisColorTheme().darkred,
              onPressed: onPressed ?? () {},
              width: 200,
              height: 40,
            ),
          ),
      ],
    );
  }
}
