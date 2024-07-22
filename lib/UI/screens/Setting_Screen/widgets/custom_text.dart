import 'package:flutter/material.dart';

import '../../../../constants/color_theme.dart';
import '../../../../constants/text_theme.dart';

class CustomTextWidget extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final bool isHeading;
  final bool isBiggerHeading;
  final bool isSubtext;
  final bool isSubtextbody;

  // ignore: use_super_parameters
  const CustomTextWidget({
    Key? key,
    required this.text,
    this.textAlign,
    this.isHeading = false,
    this.isSubtext = false,
    this.isBiggerHeading = false,
    this.isSubtextbody = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    TextStyle style;

    if (isHeading) {
      style = MajlisTextTheme().heading7.copyWith(
          fontFamily: 'Satoshi',
          color: MajlisColorTheme().black,
          fontWeight: FontWeight.w700,
          fontSize: screenWidth * 0.03);
    } else if (isBiggerHeading) {
      style = MajlisTextTheme().subtext.copyWith(
            fontFamily: 'Satoshi',
            color: MajlisColorTheme().darkred,
            fontWeight: FontWeight.w900,
            fontSize: screenWidth * 0.06,
          );
    } else if (isSubtext) {
      style = MajlisTextTheme().subtext.copyWith(
            fontFamily: 'Satoshi',
            color: MajlisColorTheme().richerred,
            fontWeight: FontWeight.w500,
            fontSize: screenWidth * 0.04,
          );
    } else if (isSubtextbody) {
      style = MajlisTextTheme().subtext.copyWith(
            fontFamily: 'Satoshi',
            color: MajlisColorTheme().black,
            fontWeight: FontWeight.w500,
            fontSize: screenWidth * 0.042,
          );
    } else {
      style = MajlisTextTheme().heading7.copyWith(
          fontFamily: 'Satoshi',
          color: MajlisColorTheme().grey,
          fontWeight: FontWeight.w900,
          fontSize: screenWidth * 0.025);
    }

    return Text(
      text,
      style: style,
      textAlign: textAlign,
    );
  }
}
