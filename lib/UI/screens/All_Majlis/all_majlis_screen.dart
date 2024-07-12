import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:majlisapp/constants/constants_export.dart';

class AllMajlisScreen extends StatefulWidget {
  const AllMajlisScreen({super.key});

  @override
  State<AllMajlisScreen> createState() => _AllMajlisScreenState();
}

class _AllMajlisScreenState extends State<AllMajlisScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 82, horizontal: 23),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'All Majalis',
                  style: MajlisTextTheme().heading1.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                Icon(
                  Icons.add_circle,
                  color: MajlisColorTheme().richerred,
                  size: 35,
                )
              ],
            ),
            SizedBoxes.vertical15Px,
            Text(
              'These are Majalis from across the United States.',
              style: MajlisTextTheme().heading7.copyWith(
                    fontWeight: FontWeight.w500,
                    color: MajlisColorTheme().darkred,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
