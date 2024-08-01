import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_text.dart';
import 'package:majlisapp/constants/color_theme.dart';

import '../../../../constants/sized_box.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: const EdgeInsets.all(23),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomSettingScreensTopbar(
                onPressed: () {
                  Navigator.pop(context);
                },
                title_text: 'Privacy Policy',
                showButton: false,
              ),
              SizedBoxes.vertical15Px,
              const CustomTextWidget(
                text: 'Effective Date: July 1st, 2024',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                textAlign: TextAlign.justify,
                text: 'Thank you for using “Majlis Nearby & Majlis Near Me” '
                    '("Majlis Nearby & Majlis Near Me", "we", "us", "our")! '
                    'This Privacy Policy ("Notice") describes how we collect, use, disclose, '
                    'and safeguard your information when You ("You," "Your,"or "User") use our '
                    'mobile application “Majlis Nearby & Majlis Near Me” (the"App") or our Website. '
                    'Please read this policy carefully to understand our practices regarding your personal'
                    ' data and how we will treat it.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '1. Information We Collect ',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text: 'a. Personal Information: We may collect personally '
                    'identifiable information that you provide to us, such as your name,'
                    ' email address, phone number, and any '
                    'other information you choose to provide.',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'b. Non-Personal Information: We may also collect non-personal information about you, '
                    'such as device information (e.g., make, model, operating system), usage information '
                    '(e.g., app interactions, preferences), and demographic data',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'c. 3rd Party Information: We may also ask you to give us access to'
                    ' contacts in your device, only if you chose to use our app or services to create an '
                    'event using our app to invite your contacts. ',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '2. How We Use Your Information',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    'a. We may use the information collected in the following ways:',
                isSubtext: true,
              ),
              const CustomTextWidget(
                text: '- To provide and maintain the App;',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    ' - To personalize your experience and improve our services;',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    '- To respond to your inquiries, customer service requests, or support needs; ',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    'To send you updates, newsletters, marketing materials, and other information related to the App.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '3. Disclosure of Your Information',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text: 'a. We may disclose your information: ',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    '- To third-party service providers who help us operate and manage the App;',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    '- To comply with legal obligations or enforce our policies;',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text: '- With your consent or at your direction. ',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '4. Security of Your Information',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'a. We take reasonable measures to protect your information from unauthorized access, '
                    'alteration, disclosure, or destruction. However, no method of transmission over the internet '
                    'or electronic storage is completely secure',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '5. Children’s Privacy ',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'a. The App is not intended for use by children under the age of 13. We '
                    'do not knowingly collect personal information from children under 13 years old. '
                    'If you are a parent or guardian and believe that your child has provided us with personal '
                    'information, please contact us so we can delete it.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '6. Changes to This Privacy Policy ',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text: 'a. We may update our Privacy Policy from time to time. '
                    'We will notify you of any changes by posting the new Privacy Policy on this page. '
                    'You are advised to review this Privacy Policy periodically for any changes.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '7. Contact Us ',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    'a. If you have any questions or concerns about this Privacy Policy, please contact us at:',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text: 'support@MajlisNearby.com',
                isSubtext: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: '8. Consent  ',
                isBiggerHeading: true,
              ),
              SizedBoxes.vertical10Px,
              const CustomTextWidget(
                text:
                    'a. By using the App, you agree to the collection and use of your information as outlined in this Privacy Policy.',
                isSubtextbody: true,
              ),
              SizedBoxes.vertical15Px,
              const CustomTextWidget(
                text:
                    'This Privacy Policy was last updated on July 7th, 2024. ',
                isSubtext: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
