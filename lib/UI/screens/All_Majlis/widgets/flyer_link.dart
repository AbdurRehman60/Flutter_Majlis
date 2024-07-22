import 'package:majlisapp/constants/constants_export.dart';

class FlyerScreen extends StatelessWidget {
  final String flyerLink;

  const FlyerScreen({super.key, required this.flyerLink});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: MajlisColorTheme().white
        ),
        automaticallyImplyLeading: true,
        title: Text('Flyer', style: MajlisTextTheme().body.copyWith(color: MajlisColorTheme().white, fontFamily: 'Satoshi', fontSize: 24, fontWeight: FontWeight.w600 )),
        backgroundColor: MajlisColorTheme().darkred,
      ),
      body: Center(
        child: flyerLink.isNotEmpty
            ? Image.network(flyerLink)
            : const Text('No flyer available'),
      ),
    );
  }
}
