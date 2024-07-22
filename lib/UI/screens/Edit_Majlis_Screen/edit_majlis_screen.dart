// import 'package:flutter/material.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:majlisapp/UI/Widgets/custom_button.dart';
// import 'package:majlisapp/constants/assets.dart';
// import 'package:majlisapp/constants/color_theme.dart';
// import 'package:majlisapp/constants/sized_box.dart';
// import 'package:majlisapp/constants/text_theme.dart';
//
// import '../All_Majlis/widgets/flyer_link.dart';
//
// class EditMajlisScreen extends StatefulWidget {
//   const EditMajlisScreen({super.key, required this.flyerLink});
//   final String flyerLink;
//
//   @override
//   State<EditMajlisScreen> createState() => _EditMajlisScreenState();
// }
//
// class _EditMajlisScreenState extends State<EditMajlisScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: MajlisColorTheme().tracesofember,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         actions: [
//           InkWell(
//             onTap: () {},
//             child: Padding(
//               padding: const EdgeInsets.only(right: 15),
//               child: Row(
//                 children: [
//                   SvgPicture.asset(
//                     MajlisAssets.editmarker,
//                   ),
//                   SizedBoxes.horizontalMicro,
//                   Text(
//                     "Suggest Edits",
//                     style: MajlisTextTheme().heading6.copyWith(
//                           fontWeight: FontWeight.w700,
//                           color: MajlisColorTheme().darkred,
//                         ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//         title: Text(
//           "Return",
//           style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w600,
//               color: MajlisColorTheme().darkred),
//         ),
//         leading: IconButton(
//           onPressed: () {
//             Navigator.of(context).pop();
//           },
//           icon: Material(
//             elevation: 4,
//             color: MajlisColorTheme().white,
//             borderRadius: BorderRadius.circular(8),
//             clipBehavior: Clip.hardEdge,
//             child: SizedBox(
//               width: 37,
//               height: 37,
//               child: Icon(
//                 Icons.arrow_back_ios_rounded,
//                 color: MajlisColorTheme().darkred,
//               ),
//             ),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(23),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 "OTP (Open to Public)",
//                 style: MajlisTextTheme().heading7.copyWith(
//                       fontWeight: FontWeight.w500,
//                       color: MajlisColorTheme().richerred,
//                     ),
//               ),
//               SizedBoxes.vertical10Px,
//               Text(
//                 "Majlis @ Islamic Center NY",
//                 style: MajlisTextTheme().heading2.copyWith(
//                       fontWeight: FontWeight.w700,
//                       color: MajlisColorTheme().darkred,
//                     ),
//               ),
//               SizedBoxes.vertical10Px,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "Men and Women",
//                     style: MajlisTextTheme().heading6.copyWith(
//                           fontWeight: FontWeight.w700,
//                           color: MajlisColorTheme().black,
//                         ),
//                   ),
//                   Row(
//                     children: [
//                       Image.asset(
//                         MajlisAssets.langauge,
//                         width: 18,
//                       ),
//                       SizedBoxes.horizontal2Px,
//                       Text(
//                         "URDU",
//                         style: MajlisTextTheme().heading7.copyWith(
//                               fontWeight: FontWeight.w700,
//                               color: MajlisColorTheme().ricepaddy,
//                             ),
//                       ),
//                     ],
//                   )
//                 ],
//               ),
//               SizedBoxes.vertical3Px,
//               const Divider(
//                 color: Color.fromARGB(255, 90, 89, 89),
//               ),
//               SizedBoxes.vertical10Px,
//               Row(
//                 children: [
//                   Text(
//                     "Date",
//                     style: MajlisTextTheme().heading6.copyWith(
//                           fontWeight: FontWeight.w700,
//                           color: MajlisColorTheme().darkred,
//                         ),
//                   ),
//                   SizedBoxes.horizontalExtrasbigGargangua,
//                   Text(
//                     "Time",
//                     style: MajlisTextTheme().heading6.copyWith(
//                           fontWeight: FontWeight.w700,
//                           color: MajlisColorTheme().darkred,
//                         ),
//                   ),
//                 ],
//               ),
//               SizedBoxes.vertical10Px,
//               Row(
//                 children: [
//                   Text(
//                     "Saturday, July 7 2024",
//                     style: MajlisTextTheme().heading6.copyWith(
//                           fontWeight: FontWeight.w500,
//                           color: MajlisColorTheme().black,
//                         ),
//                   ),
//                   SizedBoxes.horizontal24Px,
//                   Text(
//                     "3:45 pm",
//                     style: MajlisTextTheme().heading6.copyWith(
//                           fontWeight: FontWeight.w500,
//                           color: MajlisColorTheme().black,
//                         ),
//                   ),
//                 ],
//               ),
//               SizedBoxes.verticalBig,
//               Text(
//                 "Maulana",
//                 style: MajlisTextTheme().heading6.copyWith(
//                       fontWeight: FontWeight.w700,
//                       color: MajlisColorTheme().darkred,
//                     ),
//               ),
//               SizedBoxes.vertical10Px,
//               Text(
//                 "Seyyed Hossein Nasr",
//                 style: MajlisTextTheme().heading7.copyWith(
//                       fontWeight: FontWeight.w500,
//                       color: MajlisColorTheme().black,
//                     ),
//               ),
//               SizedBoxes.verticalBig,
//               Text(
//                 "Address",
//                 style: MajlisTextTheme().heading6.copyWith(
//                       fontWeight: FontWeight.w700,
//                       color: MajlisColorTheme().darkred,
//                     ),
//               ),
//               SizedBoxes.vertical10Px,
//               Text(
//                 "Islamic Cultural Center New York (ICCNY)\n\n1711 3rd Ave,\nNew York, NY 10029",
//                 style: MajlisTextTheme().heading7.copyWith(
//                       fontWeight: FontWeight.w500,
//                       color: MajlisColorTheme().black,
//                     ),
//               ),
//               SizedBoxes.verticalGargangua,
//               CustomButton(
//                   text: "Get Directions",
//                   color: MajlisColorTheme().darkred,
//                   onPressed: () {},
//                   width: 300),
//               SizedBoxes.vertical15Px,
//               Text(
//                 "Flyer",
//                 style: MajlisTextTheme().heading6.copyWith(
//                       fontWeight: FontWeight.w700,
//                       color: MajlisColorTheme().darkred,
//                     ),
//               ),
//               SizedBoxes.vertical15Px,
//               CustomButton(
//                 text: "Link to Flyer",
//                 color: MajlisColorTheme().darkred,
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => FlyerScreen(flyerLink: widget.flyerLink),
//                       ),
//                     );
//                 },
//                 width: 300,
//               ),
//               SizedBoxes.verticalBig,
//               Text(
//                 "Notes from Host",
//                 style: MajlisTextTheme().heading6.copyWith(
//                       fontWeight: FontWeight.w700,
//                       color: MajlisColorTheme().darkred,
//                     ),
//               ),
//               SizedBoxes.vertical10Px,
//               Text(
//                 "Kindly make sure to arrive on time to avoid any inconvenience. Take care of your belongings, the management will not be responsible for anything.",
//                 style: MajlisTextTheme().body.copyWith(
//                       fontWeight: FontWeight.w600,
//                       color: MajlisColorTheme().black,
//                     ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
