import 'package:majlisapp/constants/constants_export.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Divider(
              color: MajlisColorTheme().black,
              thickness: 1.5,
            ),
          ),
        ),
        SizedBoxes.horizontalMicro,
        Text('or',
            style: MajlisTextTheme().heading6.copyWith(
                fontFamily: 'Satoshi',
                fontWeight: FontWeight.w500,
                color: MajlisColorTheme().darkred,
                fontSize: 15)),
        SizedBoxes.horizontalMicro,
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Divider(
              color: MajlisColorTheme().black,
              thickness: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
