// ignore_for_file: unused_local_variable

import 'package:flutter_svg/svg.dart';
import 'package:majlisapp/UI/screens/Authentication/Login/widgets/forgot_password.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_contactus.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/constants/constants_export.dart';

import 'package:majlisapp/providers/user_provider.dart';
import 'package:provider/provider.dart';

class ContactusSettingScreen extends StatelessWidget {
  const ContactusSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final containerHeight = MediaQuery.of(context).size.height * 0.08;
    final padding = EdgeInsets.symmetric(horizontal: screenWidth * 0.05);

    final userProvider = Provider.of<UserProvider>(context, listen: false);
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: const EdgeInsets.all(23),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomSettingScreensTopbar(
              showButton: false,
              title_text: 'Contact us',
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            SizedBoxes.verticalBig,
            Row(
              children: [
                SizedBox(
                    width: 46,
                    height: 50,
                    child: Image.asset(MajlisAssets.contactusred)),
                SizedBoxes.horizontal10Px,
                Text(
                  'In case of any issues or problems,please\ncontact us using the following options:',
                  style: MajlisTextTheme().subtext.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().black,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      letterSpacing: -0.96),
                ),
              ],
            ),
            SizedBoxes.verticalBig,
            CustomContactus(
              title: 'Chat on WhatsApp',
              subtitle: 'Typically replies in few hours',
              image: SvgPicture.asset(
                MajlisAssets.whatsapp,
              ),
              textcolor: MajlisColorTheme().greenwhatsap,
              onPressed: () {
                userProvider.launchWhatsap();
              },
            ),
            SizedBoxes.verticalBig,
            CustomContactus(
                title: 'Email Us',
                subtitle: 'support@majlisnearby.com',
                image: SvgPicture.asset(MajlisAssets.email),
                textcolor: MajlisColorTheme().darkred,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ForgotPassword()),
                  );
                }),
            SizedBoxes.verticalBig,
          ],
        ),
      ),
    );
  }
}
