import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../constants/color_theme.dart';
import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';

class CustomContactus extends StatelessWidget {
  final String title;
  final String subtitle;
  final SvgPicture image;
  final Color? textcolor;
  final Color? subtitleColor;
  final VoidCallback? onPressed;

  const CustomContactus({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    this.textcolor,
    this.subtitleColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final containerHeight = MediaQuery.of(context).size.height * 0.08;
    final padding = EdgeInsets.symmetric(horizontal: screenWidth * 0.05);
    return GestureDetector(
      onTap: onPressed,
      child: Container(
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
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: containerHeight * 0.5,
                height: containerHeight * 0.5,
                child: image,
              ),
              SizedBoxes.horizontal10Px,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBoxes.verticalLarge,
                  Text(
                    title,
                    style: MajlisTextTheme().heading7.copyWith(
                          fontFamily: 'Satoshi',
                          color: textcolor,
                          fontWeight: FontWeight.w700,
                          fontSize: screenWidth * 0.04,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: MajlisTextTheme().body.copyWith(
                          fontFamily: 'Satoshi',
                          color: subtitleColor ?? MajlisColorTheme().black,
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth * 0.03,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
