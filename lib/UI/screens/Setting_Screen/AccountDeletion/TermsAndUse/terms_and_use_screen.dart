import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';

import '../../../../../constants/constants_export.dart';
import '../../widgets/custom_text.dart';

class TermsAndUseScreen extends StatelessWidget {
  const TermsAndUseScreen({super.key});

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
                title_text: 'Terms and Use',
                showButton: false,
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Effective Date: July 1st, 2024',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
          const CustomTextWidget(
            textAlign: TextAlign.justify,
            text: 'These Terms of Use (“Terms”) apply to all websites, services, software, applications, Content, and Majlis Nearby & Majlis Near Me '
                '(as defined below) (collectively, the “Services”) provided by Majlis Nearby & Majlis Near Me '
                '("MajlisNearby & Majlis Near Me", "we", "us", "our") to you as a user of the Services ("You," "Your," or "User"). '
                'Please read these Terms carefully. In addition to these Terms, your access to and use of the Services are governed '
                'by the MajlisNearby Privacy Policy, which can be found at “Privacy Policy”, and which is incorporated into '
                'these Terms by reference. Please read these Terms and the Privacy Policy carefully.'
                '\n\nThese Terms govern Your use of the Services and constitute a binding agreement between '
                'You and Majlis Nearby and are deemed accepted by You when you access or use the Services. If You do '
                'not agree with or accept these Terms, please do not use the Services. Majlis Nearby reserves the right to revise '
                'these Terms at any time, at its sole discretion, by posting an updated version to the applicable website, application, '
                'or other Majlis Nearby property. You should visit this page periodically to review the most current Terms, because they '
                'are binding on You. By continuing to access or use the Services after updated Terms have been posted, you agree '
                'to be bound by the updated Terms. The Majlis Nearby Products may have additional terms and conditions that apply.'
                '\n\nPLEASE READ THE DISPUTE SECTION BELOW CAREFULLY AS IT WILL IMPACT YOUR RIGHTS IN THE EVENT OF A DISPUTE '
                'BETWEEN US, IN WHICH CASE ANY SUCH DISPUTE WILL BE RESOLVED THROUGH INDIVIDUAL ARBITRATION ONLY AND NOT IN COURT.'
                '\n\nMajlis Nearby reserves the right, without notice and in its sole discretion, '
                'to restrict, refuse, or terminate Your ability to use the Services, and to limit, '
                'block, or prevent access to and use of the Services without any liability to You.',
            isSubtextbody: true,
          ),
          SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Definitions',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    '“Content” means all content contained on the Website or on our app, '
                    'including all text, images, audio content, videos, designs, graphics, '
                    'information, logos,downloadable content, software, and any other content contained '
                    'therein and all related patents, copyrights, trademarks, service marks, intellectual '
                    'property and/or other proprietary information of Majlis Nearby.'
                    '\n\n“Majlis Nearby Product(s)” means and refers to any products, '
                    'including without limitation any services, purchased from Majlis Nearby or '
                    'third parties through the Website or any Majlis Nearby mobile application.'
                    '\n\n“Post or Provide” (or any derivative thereof) means to upload, post,'
                    ' transmit,share, store, submit, link to or otherwise make available on the Website.'
                    '\n\n“We,” “Us,” and “Our” mean and refer to Majlis Nearby and its parents,'
                    'subsidiaries or affiliates if any.'
                    '\n\n"You," "Your," or "User" means anyone who downloads our '
                    'app or visits our website, be an individual who uses our services '
                    'for his/her use or a business that downloads or visits our website for its collective use.'
                    '\n\n“Website” or “Websites” means any websites, web pages, and any subpages'
                    '(including any mobile websites, web pages and subpages) under MajlisNearby’s control, '
                    'whether partial or otherwise. This includes, but is not limited to, Majlis Nearby.com, any '
                    'subpages, and the website from which these Terms were accessed.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Eligibility and Account',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text: 'If You are accessing and accepting these '
                    'Terms on behalf of a company or other legal entity, You represent that '
                    'You have the authority to bind that company or legal entity to these Terms.'
                    ' You also certify that You are legally permitted to use and access the Services '
                    'and take full responsibility for the selection and use of and access to the Services. '
                    'You are responsible for ensuring that all persons who access the Website through Your '
                    'internet connection are aware of these Terms and that they comply with them. This includes '
                    'any person who is authorized to access Your account via Your login,and any additional logins'
                    ' associated with Your account. These Terms are void where prohibited by law, and the right to access'
                    ' the Services is revoked in such jurisdictions.\n\nYou must be 18 years of age or older and have a valid '
                    'credit card to purchase any Majlis Nearby Products on Our Website. If You are under the age of 18,You agree '
                    'and warrant that You have Your parent or legal guardian’s consent to access Our Website.'
                    '\n\nSome Services require You to create an account to participate in such Service.'
                    'By creating an account, You represent that (i) You are over the age of 18, (ii)You '
                    'are responsible for maintaining the confidentiality of Your account and password, and (iii) You accept '
                    'responsibility for all activities that occur underYour account, password and any logins associated with '
                    'Your account. You hereby represent that all registration information You submit is accurate, current and '
                    'complete and that You are solely responsible for the accuracy of such information. You agree to update '
                    'Your account information to keep it current and accurate.'
                    '\n\nYou agree not to impersonate or misrepresent Your affiliation with any person create aor'
                    ' entity, including using another person’s username, password or other details, to account information, '
                    'another person’s name or likeness or provide false authorized unless and only in the circumstance that '
                    'You have been login associated with another User’s account.\n\n Majlis Nearby reserves the right to accept or refuse Your application for an '
                    'account (in Our absolute and sole discretion).\n\n'
                    'As part of the Services, if you provide us with a mobile telephone number, we '
                    'may send SMS messages to You using a short code text messaging service, for example, '
                    'We may send You an SMS message to confirm Your signup when You opt in to the Service '
                    'or to provide customer service. By providing Your mobile phone number and using the '
                    'Services, You hereby affirmatively consent to Our use of your mobile phone number for '
                    'calls and texts in order to perform and improve upon the Services. We will not assess '
                    'any charges for calls or texts, but standard message charges or other charges from '
                    'Your wireless carrier may apply. We may from time to time offer You the ability to '
                    'receive special offers and other marketing content from Us via SMS, though these '
                    'messages will only be sent with your express affirmative consent. You may opt-out of '
                    'receiving text messages from Us by modifying Your account settings on the Website or '
                    'our mobile application, by emailing support@MajlisNearby.com, or responding STOP in the '
                    'case of a marketing text message.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Usage',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'You agree and warrant that You will not use the Services in a manner that is illegal '
                    'or otherwise inconsistent with these Terms. In addition, You will not use the Services '
                    'in a manner that Majlis Nearby deems, in its sole discretion, objectionable. You agree '
                    'that You will access the Services only through the interfaces provided.\n\n'
                    'You may access videos on Our Website and Services as available, for your information '
                    'and personal use, as intended through the normal functionality of Our Services, via Streaming. '
                    'Accessing and viewing Website videos for any purpose or in any manner other than Streaming '
                    'is expressly prohibited.\n\n'
                    'When using the Services, You agree not to do any of the following:\n\n• attempt to decipher, decompile, disassemble or reverse engineer or otherwise hack the Website '
                    'or any software, network or servers used to provide the Services, or to damage Our Website, services '
                    'or other property in any way;\n\n'
                    '• attempt to breach any security or authentication measures of the Website or the Services;\n\n'
                    '• avoid, bypass, remove, deactivate, impair, descramble or otherwise circumvent any technological measure '
                    'implemented by Majlis Nearby or any other third party to protect the Services or the Content;\n\n'
                    '• use the Services, Your account, or communications with other Users for any commercial purpose or solicitation;\n\n'
                    '• interfere or attempt to interfere with other Users’ use of the Services;\n\n'
                    '• impersonate or misrepresent Your affiliation with any person;\n\n'
                    '• violate any applicable law of regulation;\n\n'
                    '• defame, abuse, stalk, threaten, intimidate, harass or otherwise violate the legal rights, including such '
                    'person\'s privacy rights or rights of publicity, of any User, third parties or employee, staff or agent of Majlis Nearby;\n\n'
                    '• do anything that could disable, damage, tamper with, impair or otherwise cause interruptions to the proper '
                    'working of the Services;\n\n'
                    '• use any robot, spider, scraper or other automated means to access, data-mine, data-crawl, scrap or index '
                    'the Services in any manner;\n\n'
                    '• send spam or any other unauthorized advertisements or solicitations through or using the Services;\n\n'
                    '• attempt to harvest, collect or use addresses, phone numbers or email addresses or other contact information '
                    'of Users without consent from such Users and Majlis Nearby;\n\n'
                    '• solicit personal information (including social security numbers, credit card numbers and passwords) from Users;\n\n'
                    '• provide any false personal information in Your account, create more than one account, transfer Your account '
                    'or create an account for anyone other than Yourself; provided that it is allowed for You to create and have '
                    'multiple logins associated with Your account;\n\n'
                    '• offer any contest, sweepstakes, coupon or other promotion through Majlis Nearby;\n\n'
                    '• do anything that is illegal, infringing, fraudulent, malicious or could expose Majlis Nearby or Users to '
                    'harm or liability;\n\n'
                    '• refer a friend by providing such friend’s e-mail address to Us, unless such friend is at least 18-years old;\n\n'
                    '• allow a child under the age of 18 to provide any personal information in such child’s User Content (as defined below); or\n\n'
                    '• attempt, encourage or facilitate any of the above.\n\n'
                    'Majlis Nearby will have the right to investigate and prosecute violations of any of the above to the fullest '
                    'extent of the law. Majlis Nearby may involve and cooperate with law enforcement authorities in prosecuting '
                    'Users who violate these Terms. You acknowledge that Majlis Nearby has no obligation to monitor Your access to '
                    'or use of the Services or the Content, but has the right to do so for the purpose of operating the Services, '
                    'to ensure Your compliance with these Terms, or to comply with applicable law or the order or requirement of a '
                    'court, administrative agency or other governmental body.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Purchases of Majlis Nearby Products on Website',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'Customers who purchase Majlis Nearby Products through a Website must be over the age of 18 with '
                    'a valid credit card accepted by Majlis Nearby or other permitted payment method accepted by Majlis Nearby.\n\n'
                    'Availability:\n'
                    'We cannot guarantee availability of Majlis Nearby Products, even if We show that a particular Majlis Nearby '
                    'Product is available online or in stores. We may not have all Majlis Nearby Products available online or '
                    'in stores and We may discontinue products at any time.\n\n'
                    'Pricing:\n'
                    'Prices for Majlis Nearby Products may change at any time and Majlis Nearby does not provide price protection '
                    'or refunds in the event of a price reduction or promotional offering unless specifically stated in the terms '
                    'and conditions of that promotional offering. Majlis Nearby reserves the right to cancel an order for a Majlis '
                    'Nearby Product in the event of a typographical or other error in the price listed for the Majlis Nearby Product. '
                    'The price of a Majlis Nearby Product generally does not include delivery charges. We will charge taxes on Majlis '
                    'Nearby Products purchased when taxes are applicable. The list price displayed for any Majlis Nearby Product generally '
                    'does not include delivery charges or sales or other taxes unless specifically noted.\n\n'
                    'Delivery:\n'
                    'Majlis Nearby shall deliver the Majlis Nearby Products that You purchase to the place of delivery designated by '
                    'You using a service of delivery of your choice and at your expense. If You choose to accept any type of express '
                    'courier services for shipping, then You shall pay any additional shipping fees as well.\n\n'
                    'Refunds and Exchanges:\n'
                    'Majlis Nearby does not accept any returns or exchanges of any of our products or services.\n\n'
                    'Transactions:\n'
                    'We reserve the right to refuse any order You place with Us. We may, in Our sole discretion, limit or cancel quantities '
                    'purchased per person, per household or per order. These restrictions may include orders placed by or under the same '
                    'customer account, the same payment method, and/or orders that use the same billing and/or shipping address. We reserve '
                    'the right to limit or prohibit orders that, in Our sole discretion, appear to be placed by dealers, resellers, or distributors.\n\n'
                    'Risk of Loss:\n'
                    'All items purchased from Majlis Nearby are made pursuant to a shipment contract. This means that title and the risk of '
                    'loss for such items pass to You upon Our delivery to the carrier.\n\n'
                    'Warranty Information:\n'
                    'We do not provide any warranty on our products.\n\n'
                    'Payment Card Industry Data Security Standard and Related Standards and Regulations:\n'
                    'You acknowledge that Majlis Nearby has no control over its partners, merchants, and any third party sites which appear '
                    'or are linked to from the personal registries on the Website. Majlis Nearby has no knowledge and makes no representation, '
                    'warranty, or guarantee that such partners, merchants, or third parties are compliant with the Payment Card Industry Data '
                    'Security Standard and related standards and regulations.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Currency',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'We are based in the United States and operate with US dollars as '
                    'Our primary currency. We issue payments in US dollars. If You are purchasing Majlis Nearby '
                    'Products with a non-US credit card, You may be subject to currency exchange fees levied by Your '
                    'credit card company. Any concerns about exchange fees and rates should be directed to Your credit '
                    'card company or bank.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Taxation Consequences',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'You acknowledge that We make no claims or promises regarding any and all tax '
                    'obligations or consequences that may result from Your activities on the Website or use of the Services. '
                    'You shall have full responsibility for applicable taxes for all gift funds paid to or received by You. '
                    'You agree to indemnify, defend and hold Us harmless from any liability for, or assessment of, any claims '
                    'or penalties with respect to such taxes, including any liability for, or assessment of, withholding taxes '
                    'imposed on Us by the relevant taxing authorities with respect to any funds paid to You.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Handling Fee',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'We do not have a fee to sign-up and create an account',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Payments',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'We may use Shopify, PayPal, Klarna, After pay, Apple Pay, and/or Google Pay to process payments '
                    'for our Products or Services (collectively, "Payment Processors") at our discretion. Sending or '
                    'receiving payments for transactions made with or through the Website or Our Services is subject '
                    'to the applicable Payment Processor’s Terms of Service (e.g., "Shopify Terms of Service", "PayPal '
                    'User Agreement”, “Klarna Terms of Use”, “After pay Terms of Use”, “Apple Pay Terms of Use”, and '
                    '“Google Pay Terms of Use”). By agreeing to these terms, continuing to use the Services or purchasing '
                    'Majlis Nearby Products, You agree to the additional terms set forth in the selected Payment Processor’s '
                    'Terms of Service, as the same may be modified from time to time. As a condition of Majlis Nearby enabling '
                    'payment processing services through the Payment Processors, You agree to provide Us accurate and complete '
                    'information about You and Your business, and You authorize Us to share such information and transaction '
                    'information related to Your use of the services provided by the Payment Processors.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Interactions with Other Users',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'You are solely responsible for your interactions with other Users. Majlis Nearby reserves the right, '
                    'but has no obligation, to monitor or mediate disputes between You and other Users.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Security Components',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'You understand that the Website and software embodied within the Website may include security components '
                    'that permit digital materials to be protected, and that use of these materials is subject to usage rules set '
                    'by Majlis Nearby and/or content providers who provide content to Majlis Nearby. You may not attempt to override, '
                    'disable, circumvent or otherwise interfere with any such security components and usage'
                    ' rules embedded into the Website.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Digital Millennium Copyright Act ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'If You are a copyright owner or a direct agent thereof and believe that any User submission or other '
                    'Content infringes upon Your copyrights, You may submit a notification pursuant to the Digital Millennium '
                    'Copyright Act (“DMCA”) by providing Our designated agent at the following address with the following '
                    'information in writing:\n\n'
                    'Address:\n'
                    'Majlis Nearby, Inc.\n'
                    'Muhammad Panjwani\n'
                    '14717 Branchwest Dr.\n'
                    'Houston, TX 77082\n'
                    'Email: support@MajlisNearby.com\n\n'
                    '• a physical or electronic signature of a person authorized to act on behalf of the owner of an exclusive '
                    'right that is allegedly infringed;\n'
                    '• identification of the material claimed to have been infringed, or, if multiple copyrighted works at a single '
                    'online site are covered by a single notification, a representative list of such works at that site;\n'
                    '• identification of the material that is claimed to be infringing or to be the subject of infringing activity '
                    'and that is to be removed or access to which is to be disabled, and enough pertinent information about the location '
                    'of the material to enable Us to locate it within the site;\n'
                    '• information reasonably sufficient to permit Us to contact You, such as an address, telephone number, and, if '
                    'available, an electronic mail;\n'
                    '• a statement that You have a good faith belief that use of the material in the manner complained of is not '
                    'authorized by the copyright owner, its agent, or the law; and\n'
                    '• a statement that the information in the notification is accurate, and under penalty of perjury, that You '
                    'are authorized to act on behalf of the owner of an exclusive right that is allegedly infringed.\n\n'
                    'It is Our policy to terminate the account of any User who is the subject of repeated take down notices.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'User Content ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'Majlis Nearby may offer community features, such as forums, as part of the Services. You must be over the age '
                    'of 18 to participate in any community features. In addition, Majlis Nearby may allow You to submit information '
                    'to Majlis Nearby through forms and other manners in connection with obtaining customer support from Majlis Nearby’s '
                    'help center. You may Post or Provide reviews, comments, photos, images, logos, descriptions and other content and '
                    'submit suggestions, ideas, comments, questions, opinions and feedback (collectively, the “User Content”). You may '
                    'not Post or Provide User Content that:\n\n'
                    '• is illegal, libelous, offensive, harmful, obscene, pornographic, threatening, defamatory or invasive of privacy, '
                    'including User Content that advocates, endorses, condones or promotes racism, bigotry, hatred or physical harm of '
                    'any kind against any individual or group of individuals;\n'
                    '• exploits people in an abusive, violent or sexual manner or that promotes illegal activities or provides instructions '
                    'on how to conduct illegal activities;\n'
                    '• contains software or any other material, including without limitation photos, videos or files, that violates the '
                    'intellectual property rights (or rights of privacy or publicity) of any third party;\n'
                    '• consists of or contains software viruses, political campaigning, objectionable materials, commercial solicitation, '
                    'chain letters, mass mailings or any form of “spam”;\n'
                    '• provides any telephone numbers, street addresses, last names or email addresses of anyone other than You;\n'
                    '• furthers or promotes any criminal activity or enterprise or provides instructional information about illegal activities '
                    'including, but not limited to making or buying illegal weapons, violating someone\'s privacy, or providing or creating '
                    'computer viruses;\n'
                    '• solicits passwords or personal identifying information from other Users;\n'
                    '• involves commercial activities and/or sales without Our prior written consent, such as contests, sweepstakes, barter, '
                    'advertising, and/or pyramid schemes;\n'
                    '• includes a photograph of another person that You have posted without that person\'s consent or otherwise constitutes '
                    'an invasion of an individual\'s privacy or infringement of publicity rights; or\n'
                    '• denigrates, ridicules, or demeans another person.\n\n'
                    'Notwithstanding the foregoing, You understand that by using or visiting our Website or the Services, You may be exposed '
                    'to Content that You may deem offensive, inappropriate, indecent or objectionable.\n\n'
                    'You may not use a false e-mail address, impersonate any person or entity or otherwise Post or Provide any misleading '
                    'information or User Content that You know is false or inaccurate. Majlis Nearby reserves the right (but not the obligation) '
                    'to remove or edit such User Content, at its sole discretion.\n\n'
                    'If You do Post or Provide User Content, You grant Majlis Nearby a nonexclusive, royalty-free, perpetual, irrevocable and '
                    'fully sublicensable right to use, reproduce, modify, adapt, publish, translate, create derivative works from, distribute '
                    'and display such User Content throughout the world in any media, including, without limitation, for troubleshooting, '
                    'marketing, product development and any other commercial or non-commercial purpose in Majlis Nearby’s sole discretion, '
                    'without payment or compensation to You of any kind. You grant Majlis Nearby and Our sublicenses the right to use the '
                    'name that You submit in connection with such User Content, if We or they choose to use it.\n\n'
                    'You represent and warrant that (i) You own or otherwise control all of the rights to the User Content that You Post or '
                    'Provide; (ii) that the User Content is accurate; (iii) that use of the User Content You supply does not violate the '
                    'Terms or applicable laws, rules or regulations and will not cause injury to any person or entity; and (iv) that You will '
                    'indemnify Majlis Nearby for all claims resulting from User Content You supply. Majlis Nearby has the right but not the '
                    'obligation to monitor and edit or remove any activity or User Content. Majlis Nearby takes no responsibility and assumes '
                    'no liability for any User Content Posted or Provided by You or any third party.\n\n'
                    'Majlis Nearby does not pre-screen, review, edit or approve any User Content. The Majlis Nearby community may flag inappropriate '
                    'User Content and Majlis Nearby may, in its sole discretion, remove or disable access to any User Content. Nonetheless, '
                    'You acknowledge that Majlis Nearby is not responsible for behavior or comments of other Users on the Website.\n\n'
                    'By Posting or Providing User Content, providing registration information or otherwise sharing any information on the Website, '
                    'You represent and warrant that (i) You are the owner or otherwise have the right to publicly distribute the User Content and/or '
                    'other information; (ii) You have the necessary consent or authorization to Post or Provide such User Content and/or other '
                    'information; and (iii) such User Content and/or other information is accurate to Your knowledge.\n\n'
                    'Any User Content Posted or Provided will be considered public, and Majlis Nearby will not be responsible for the actions of '
                    'Users with regards to any public content.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Intellectual Property  ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text: 'The Services are protected under patent, copyright, '
                    'trademark, and/or other laws. Subject to Your compliance with the Terms,'
                    ' Majlis Nearby and/or its licensors provide You with a limited, non-exclusive,'
                    ' non-transferable, non-sublicensable license to access and make personal and non-commercial'
                    ' use of the Services. The Services and all Content, including, without limitation, any User '
                    'Content, remain the property of Majlis Nearby or its licensors and We do not transfer title '
                    'to any portion of the Services to You. The compilation, collection, arrangement, or assembly of '
                    'all Content is the exclusive property of Majlis Nearby and protected as well. Any code or software '
                    'code that Majlis Nearby creates, generates or displays in the Services is also protected and You may '
                    'not copy or adapt such code.\n\n'
                    'Unauthorized use of the Services may violate applicable laws and is strictly prohibited. '
                    'You may not copy the Services or any part thereof without Majlis Nearby’s prior written '
                    'authorization. Any code or software code that Majlis Nearby creates to generate or display '
                    'the Services are also protected by Majlis Nearby’s copyrights, and You may not copy or adapt such code.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Mobile Apps  ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'To use a Majlis Nearby mobile application (the “Mobile Apps”)'
                    ' You must have a mobile device that is compatible with the Mobile Apps. Majlis Nearby does not warrant that the Mobile Apps will be compatible with Your mobile device. Majlis Nearby, hereby grants You a non-exclusive, non-transferable, revocable license to use a compiled code copy of the Mobile Apps for one Majlis Nearby account on one mobile device owned or leased solely by You, for Your personal use. You acknowledge that Majlis Nearby may from time to time issue upgraded versions of the Mobile Apps, and may automatically electronically upgrade the version of the Mobile Apps that You are using on your mobile device. You consent to such automatic upgrading on Your mobile device and agree that these Terms will '
                    'apply to all such upgrades.\n\n'
                    'If You use Our Mobile Apps or interact with a website that has deployed a plugin,'
                    ' You agree that information about You and Your use of the Services, including, but not limited to, Your device, Your mobile carrier, Your internet access provider, Your physical location, and/or web pages containing Majlis Nearby plugins that load in Your browser may be communicated to Us. Further, by importing any of Your data through the Mobile Apps, You represent that You have authority to share the transferred data with Your mobile carrier or other access provider. '
                    'In the event You change or deactivate Your mobile account, You must promptly update Your Majlis Nearby account '
                    'information to ensure that Your messages are not sent to the person that acquires Your old number and failure to do so is Your responsibility. You acknowledge You are responsible for all charges and necessary permissions related to accessing Majlis Nearby through Your mobile access '
                    'provider. Therefore, You should check with Your provider to find out if the Services are available and the terms for these services for Your specific mobile devices. Finally, by using any downloadable application to enable Your use of the Services, You are explicitly confirming Your acceptance of the terms of the End User License Agreement associated with the Mobile App provided at download or installation, or as may be updated from time to time.,',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Limitation of Liability   ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'YOU ACKNOWLEDGE AND AGREE THAT, TO THE FULLEST EXTENT PERMITTED BY LAW, THE ENTIRE RISK OF USING THE SERVICES REMAINS WITH YOU AND IN NO EVENT SHALL Majlis Nearby BE LIABLE FOR ANY DAMAGES WHATSOEVER (INCLUDING, WITHOUT LIMITATION, DIRECT, INDIRECT, SPECIAL, INCIDENTAL AND CONSEQUENTIAL DAMAGES, LOST PROFITS, OR DAMAGES RESULTING FROM LOST DATA, LOST PROFITS, LOST EMPLOYMENT OPPORTUNITY OR BUSINESS INTERRUPTION, OR FOR ANY DAMAGES TO PROPERTY OF ANY KIND OR FOR PERSONAL OR BODILY INJURY OR EMOTIONAL DISTRESS) RESULTING FROM THE USE OR INABILITY TO USE THE SERVICES OR THE Majlis Nearby PRODUCTS, WHETHER BASED ON CONTRACT, WARRANTY, TORT (INCLUDING NEGLIGENCE), OR ANY OTHER LEGAL THEORY, AND WHETHER OR NOT Majlis Nearby IS ADVISED OF THE POSSIBILITY OF SUCH DAMAGES, EVEN IF A LIMITED REMEDY SET FORTH HEREIN IS FOUND TO HAVE FAILED ITS ESSENTIAL PURPOSE.\n\n'
                    'IN NO EVENT WILL Majlis Nearby’s AGGREGATE LIABILITY ARISING OUT OF OR IN CONNECTION WITH THESE TERMS OR FROM THE USE OF OR INABILITY TO USE THE SERVICES OR Majlis Nearby PRODUCTS EXCEED THE AMOUNTS YOU HAVE PAID TO Majlis Nearby FOR USE OF THE SERVICES AND THE AMOUNTS YOU PAID FOR THE Majlis Nearby PRODUCTS. THE LIMITATIONS OF DAMAGES SET FORTH ABOVE ARE FUNDAMENTAL ELEMENTS OF THE BASIS OF THE BARGAIN BETWEEN Majlis Nearby AND YOU. SOME JURISDICTIONS DO NOT ALLOW THE EXCLUSION OR LIMITATION OF LIABILITY FOR CONSEQUENTIAL OR INCIDENTAL DAMAGES, SO THE ABOVE LIMITATION MAY NOT APPLY TO YOU.\n\n'
                    'No communication of any kind between You and Majlis Nearby or a representative of Majlis Nearby shall constitute a waiver of any limitations of liability hereunder or create any additional warranty not expressly stated in the Term.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Indemnity  ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'subsidiaries, affiliates, and their respective officers, directors, successors, subsidiaries, contractors, technology providers, advertisers, employees and agents, from and against any claims, actions, losses, costs, liability or demands, including without limitation reasonable legal and accounting fees, alleging or resulting from (i) Your use of the Services, (ii) Your breach of these Terms, including Your representations and warranties herein or (iii) Your violation of any applicable laws.\n\n'
                    'Majlis Nearby reserves the right, at Your expense, to assume the exclusive defense and control of any matter for which You are required to indemnify Us and You agree to cooperate with Our defense of these claims. You agree not to settle any matter without the prior written consent of Majlis Nearby. Majlis Nearby will use reasonable efforts to notify You of any such claim, action or proceeding upon becoming aware of it.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Term and Termination ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'These Terms will remain in full force and effect while You are a User of the Services. Majlis Nearby reserves the right, at its sole discretion, to pursue all of its legal remedies, including but not limited to suspending, disabling or terminating Your account and/or Your access to and ability to use the Services and/or any other services provided to You by Majlis Nearby, at any time for any or no reason and without any notice. Even after You are no longer a User of the Services, the provisions of these Terms will remain in effect.\n\n'
                    'You may terminate this Agreement at any time by ceasing all use of the Services. All sections which by their nature should survive the expiration or termination of this Agreement shall continue in full force and effect subsequent to and notwithstanding the expiration or termination of this Agreement.',
                isSubtextbody: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                text: 'Miscellaneous ',
                isBiggerHeading: true,
              ),
              SizedBoxes.verticalBig,
              const CustomTextWidget(
                textAlign: TextAlign.justify,

                text:
                    'Privacy: See Our Privacy Policy for information and notices concerning Majlis Nearby’s collection and use of Your personal information.\n\n'
                    'Removal of Your Information: If You believe Your name and/or other personally identifiable information have been used on Our Website without Your permission and You would like to have such information removed, please send Us a request by email at support@MajlisNearby.com.\n\n'
                    'Commercial Use: Any and all commercial use of the Services by You is expressly prohibited without the written consent of Majlis Nearby. This includes but is not limited to collecting names, information, contacting Users, lead generation, and all other commercial activities. Unauthorized framing of or linking to any of the Majlis Nearby Websites is prohibited. Commercial advertisements, affiliate links, and other forms of solicitation may be removed without notice and may result in termination of access to the Services and possibly legal action.\n\n'
                    'Third-Party Links: The Services may contain links to third-party websites. These links are provided solely as a convenience and not as an endorsement by Majlis Nearby of the contents on such third-party websites. Majlis Nearby is not responsible for the content of linked third-party websites and does not make any representations regarding the content or accuracy of materials on such third-party websites. If You decide to access linked third-party websites, You do so at Your own risk.\n\n'
                    'Payment Card Industry Data Security Standard and Related Standards and Regulations: You acknowledge that Majlis Nearby has no control over its partners, merchants, and any third party sites which appear or are linked to from the personal registries on the Website. Majlis Nearby has no knowledge and makes no representation, warranty, or guarantee that such partners, merchants, or third parties are compliant with the Payment Card Industry Data Security Standard and related standards and regulations.\n\n'
                    'Governing Law: These Terms are governed by the internal substantive laws of the State of Texas. Jurisdiction for any claims arising under this agreement shall lie exclusively with the state or federal courts within Texas. If any provision of these Terms are found to be invalid by any court having competent jurisdiction, the invalidity of such provision shall not affect the validity of the remaining provisions of these Terms, which shall remain in full force and effect. No waiver of any term of these Terms shall be deemed a further or continuing waiver of such term or any other term. In addition, Majlis Nearby’s failure to enforce any term of these Terms shall not be deemed as a waiver of such term or otherwise affect Majlis Nearby’s ability to enforce such term at any point in the future.\n\n'
                    'Dispute Resolution: In the event a dispute arises between You and Majlis Nearby, please contact Majlis Nearby. Any dispute arising from or relating to the subject matter of these Terms shall be finally settled by arbitration in Houston, Texas using the English language in accordance with the Arbitration Rules and Procedures, by one commercial arbitrator with substantial experience in resolving intellectual property and commercial contract disputes, who shall be selected from the appropriate list of arbitrators in accordance with the Arbitration Rules and Procedures. The prevailing party in any arbitration or other proceeding arising under this Agreement shall be entitled to receive reimbursement of its reasonable expenses (including reasonable attorneys’ fees, expert witness fees and all other expenses) incurred in connection therewith. Judgment upon the award so rendered may be entered in a court having jurisdiction or application may be made to such court for judicial acceptance of any award and an order of enforcement, as the case may be. Notwithstanding the foregoing, each party shall have the right to institute an action in a court of proper jurisdiction for injunctive or other equitable relief pending a final decision by the arbitrator. You and Majlis Nearby agree that any cause of action arising out of or related to the Website or the Services or these Terms must commence within one (1) year after the cause of action arose; otherwise, such cause of action is permanently barred.\n\n'
                    'RIGHT TO OPT OUT OF ARBITRATION WAIVER. You may opt out of the foregoing arbitration provision of these Terms by notifying Majlis Nearby in writing within 30 days of the date You first registered for the Services or 30 days from the date these Terms were last updated. To opt out, You must send a notification to Majlis Nearby at legal@MajlisNearby.com Attention: Legal, that includes (I) Your name, account username, address, telephone number and email address, and (ii) a clear statement indicating that You do not wish to resolve claims through arbitration and demonstrating compliance with the 30-day time limit to opt out of the above arbitration provision.\n\n'
                    'Additional Terms: If You purchase and/or use any mobile applications provided by Majlis Nearby or any Majlis Nearby Product, additional terms apply, in addition to these Terms.\n\n'
                    'Waiver: No waiver of any term of these Terms shall be deemed a further or continuing waiver of such term or any other term. In addition, Majlis Nearby’s failure to enforce any term of these Terms shall not be deemed as a waiver of such term or otherwise affect Majlis Nearby’s ability to enforce such term at any point in the future.\n\n'
                    'Assignment: You may not assign or transfer these Terms, by operation of law or otherwise, without Majlis Nearby’s prior written consent. Any attempt by You to assign or transfer these Terms without such consent will be null and of no effect. Majlis Nearby may assign or transfer these Terms, in its sole discretion, without restriction. Subject to the foregoing, these Terms will bind and inure to the benefit of the parties, their successors and permitted assigns.\n\n'
                    'Headings: Headings provided in these Terms are included for reference purposes only and are not to be given any substantive effect.\n\n'
                    'Contact Information: If there are any questions regarding Majlis Nearby or this Policy, please contact Majlis Nearby at:\n'
                    'Majlis Nearby, Inc.\n'
                    'Muhammad Panjwani\n'
                    '14716 Branchwest Dr.\n'
                    'Houston, TX 77082\n'
                    'Email: support@MajlisNearby.com\n'
                    '© Majlis Nearby, Inc. 2024.\n'
                    'These terms of use were last updated on July 7th, 2024.',
                isSubtextbody: true,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
