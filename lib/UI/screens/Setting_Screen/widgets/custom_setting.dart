import 'package:flutter/material.dart';
import 'package:majlisapp/constants/assets.dart';
import 'package:majlisapp/constants/color_theme.dart';
import '../../../../../../constants/sized_box.dart';
import '../../../../../../constants/text_theme.dart';

class CustomSetting extends StatelessWidget {
  final String name;
  final Image? image;
  final VoidCallback? onPressed;
  final Color? textcolor;
  final bool showChevron;

  const CustomSetting(
      {super.key,
      required this.image,
      this.onPressed,
      required this.name,
      this.textcolor,
      this.showChevron = true});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final containerHeight = MediaQuery.of(context).size.height * 0.08;
    final padding = EdgeInsets.symmetric(horizontal: screenWidth * 0.05);
    return Container(
      width: screenWidth * 0.9,
      height: containerHeight,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: MajlisColorTheme().white,
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(0, 0, 0, 0.15),
            spreadRadius: 5,
            blurRadius: 20,
            offset: Offset(0, 20),
          ),
        ],
      ),
      child: Padding(
        padding: padding,
        child: Row(
          mainAxisAlignment:
              showChevron ? MainAxisAlignment.start : MainAxisAlignment.center,
          children: [
            if (image != null)
              SizedBox(
                width: containerHeight * 0.5,
                height: containerHeight * 0.5,
                child: image,
              ),
            SizedBoxes.horizontal10Px,
            Text(
              name,
              style: MajlisTextTheme().heading7.copyWith(
                  fontFamily: 'Satoshi',
                  color: textcolor ?? MajlisColorTheme().black,
                  fontWeight: FontWeight.w700,
                  fontSize: screenWidth * 0.04,
                  letterSpacing: -0.96),
            ),
            if (showChevron) const Spacer(),
            if (showChevron) ...[
              GestureDetector(
                onTap: onPressed,
                child: SizedBox(
                  width: containerHeight * 0.5,
                  height: containerHeight * 0.5,
                  child: Image.asset(MajlisAssets.chevronright),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
