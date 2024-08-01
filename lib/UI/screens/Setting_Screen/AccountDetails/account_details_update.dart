import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/Widgets/custom_textfields.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/setting_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/widgets/custom_setting_screens_topbar.dart';
import 'package:majlisapp/constants/color_theme.dart';
import 'package:provider/provider.dart';

import '../../../../constants/assets.dart';
import '../../../../constants/sized_box.dart';
import '../../../../constants/text_theme.dart';
import '../../../../providers/user_provider.dart';

class AccountDetailsUpdate extends StatefulWidget {
  const AccountDetailsUpdate({super.key});

  @override
  State<AccountDetailsUpdate> createState() => _AccountDetailsUpdateState();
}

class _AccountDetailsUpdateState extends State<AccountDetailsUpdate> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController streetAddressController = TextEditingController();
  final TextEditingController postalCodeController = TextEditingController();
  final TextEditingController genderController = TextEditingController();
  final TextEditingController languageController = TextEditingController();

  String? _selectedGender;
  String? _selectedLang;

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final user = userProvider.user;

    if (user != null) {
      nameController.text = user.name ?? '';
      emailController.text = user.email;
      contactNumberController.text = user.phoneNumber ?? '';
      countryController.text = user.country ?? '';
      stateController.text = user.state ?? '';
      cityController.text = user.city ?? '';
      postalCodeController.text = user.postalCode ?? '';
      _selectedGender = user.gender;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    contactNumberController.dispose();
    countryController.dispose();
    stateController.dispose();
    cityController.dispose();
    streetAddressController.dispose();
    postalCodeController.dispose();
    genderController.dispose();
    languageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final userProvider = Provider.of<UserProvider>(context);
    final currentUser = userProvider.user?.userDetails.id;

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: SafeArea(
        minimum: const EdgeInsets.all(23),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomSettingScreensTopbar(
                  showButton: true,
                  title_text: 'Edit Account',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  onPressedSaveButton: () async {
                    if (_formKey.currentState?.validate() ?? false) {
                      Map<String, dynamic> updatedFields = {};

                      if (nameController.text.isNotEmpty) {
                        updatedFields['name'] = nameController.text;
                      }
                      if (emailController.text.isNotEmpty) {
                        updatedFields['email'] = emailController.text;
                      }
                      if (contactNumberController.text.isNotEmpty) {
                        updatedFields['phoneNumber'] =
                            contactNumberController.text;
                      }
                      if (countryController.text.isNotEmpty) {
                        updatedFields['country'] = countryController.text;
                      }
                      if (stateController.text.isNotEmpty) {
                        updatedFields['state'] = stateController.text;
                      }
                      if (cityController.text.isNotEmpty) {
                        updatedFields['city'] = cityController.text;
                      }
                      if (streetAddressController.text.isNotEmpty) {
                        updatedFields['streetAddress'] =
                            streetAddressController.text;
                      }
                      if (postalCodeController.text.isNotEmpty) {
                        updatedFields['postalCode'] = postalCodeController.text;
                      }
                      if (_selectedGender != null &&
                          _selectedGender!.isNotEmpty) {
                        updatedFields['gender'] = _selectedGender!;
                      }
                      if (_selectedLang != null && _selectedLang!.isNotEmpty) {
                        updatedFields['language'] = _selectedLang!;
                      }

                      if (updatedFields.isNotEmpty) {
                        await userProvider.updateUser(
                            currentUser!, updatedFields);
                      }

                      final message = userProvider.message;
                      if (userProvider.status == 'success') {
                        showDialog(
                          // ignore: use_build_context_synchronously
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              backgroundColor: Colors.white,
                              title: Column(
                                children: [
                                  SvgPicture.asset(
                                    MajlisAssets.done,
                                    height: 50,
                                    width: 50,
                                  ),
                                  SizedBoxes.verticalMedium,
                                  const Center(
                                    child: Text(
                                      'Successfully \n Submitted',
                                      style: TextStyle(
                                        fontFamily: 'Satoshi',
                                        fontWeight: FontWeight.w900,
                                        color: Color.fromRGBO(0, 207, 120, 1),
                                        fontSize: 23,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              actions: <Widget>[
                                Center(
                                  child: CustomButton(
                                    text: 'Done',
                                    color: MajlisColorTheme().richerred,
                                    onPressed: () {
                                      Navigator.pop(context);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const SettingScreen(),
                                        ),
                                      );
                                    },
                                    width: double.infinity,
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      } else {
                        // ignore: use_build_context_synchronously
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(message)),
                        );
                      }
                    }
                  },
                ),
                SizedBoxes.verticalBig,
                Row(
                  children: [
                    RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: MajlisTextTheme().subtext.copyWith(
                            fontSize: screenWidth * 0.06,
                            fontFamily: 'Satoshi',
                            fontWeight: FontWeight.w700,
                            color: MajlisColorTheme().darkred),
                        children: [
                          TextSpan(
                            text: "@",
                            style: TextStyle(
                              color: MajlisColorTheme().darkred,
                            ),
                          ),
                          TextSpan(
                            text: userProvider.user!.name,
                            style: TextStyle(
                                fontFamily: 'Satoshi',
                                color: MajlisColorTheme().black,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBoxes.verticalTiny,
                Text(
                  userProvider.user!.email,
                  style: MajlisTextTheme().heading7.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().darkred,
                      fontWeight: FontWeight.w700,
                      fontSize: screenWidth * 0.04),
                ),
                SizedBoxes.verticalBig,
                Text(
                  'Personal Information',
                  style: MajlisTextTheme().heading7.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().black,
                      fontWeight: FontWeight.w700,
                      fontSize: screenWidth * 0.025),
                ),
                SizedBoxes.vertical22Px,
                CustomTextField(
                  controller: nameController,
                  fillColor: MajlisColorTheme().white,
                  prefixIcon: Image.asset(
                    MajlisAssets.pwdicon,
                    height: screenWidth * 0.025,
                    width: screenWidth * 0.025,
                  ),
                  labelText: 'Name',
                  labelStyle: MajlisTextTheme().body.copyWith(
                      fontSize: screenWidth * 0.032,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Satoshi'),
                ),
                SizedBoxes.vertical22Px,
                CustomTextField(
                  controller: emailController,
                  fillColor: MajlisColorTheme().white,
                  prefixIcon: Image.asset(
                    MajlisAssets.pwdicon,
                    height: screenWidth * 0.025,
                    width: screenWidth * 0.025,
                  ),
                  labelText: 'Email Address',
                  labelStyle: MajlisTextTheme().body.copyWith(
                      fontSize: screenWidth * 0.032,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Satoshi'),
                ),
                SizedBoxes.verticalBig,
                Text(
                  'Contact Information',
                  style: MajlisTextTheme().heading7.copyWith(
                      fontFamily: 'Satoshi',
                      color: MajlisColorTheme().black,
                      fontWeight: FontWeight.w700,
                      fontSize: screenWidth * 0.025),
                ),
                SizedBoxes.vertical22Px,
                CustomTextField(
                  controller: contactNumberController,
                  fillColor: MajlisColorTheme().white,
                  prefixIcon: const Icon(Icons.local_phone_outlined),
                  labelText: 'Phone Number',
                  labelStyle: MajlisTextTheme().body.copyWith(
                      fontSize: screenWidth * 0.032,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Satoshi'),
                ),
                SizedBoxes.verticalBig,
                Text(
                  'Other Details',
                  style: MajlisTextTheme().heading7.copyWith(
                        fontFamily: 'Satoshi',
                        color: MajlisColorTheme().black,
                        fontWeight: FontWeight.w700,
                        fontSize: screenWidth * 0.025,
                      ),
                ),
                SizedBoxes.vertical22Px,
                Material(
                  borderRadius: BorderRadius.circular(10),
                  elevation: 4,
                  child: SizedBox(
                    height: screenWidth * 0.12,
                    child: DropdownButtonFormField<String>(
                      style: MajlisTextTheme()
                          .body
                          .copyWith(fontSize: 10.5, color: Colors.black),
                      value: _selectedGender,
                      decoration: InputDecoration(
                        labelText: '--Select Gender--*',
                        labelStyle: MajlisTextTheme().body.copyWith(
                            fontSize: screenWidth * 0.032,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Satoshi'),
                        prefixIcon: Image.asset(
                          MajlisAssets.gender,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: MajlisColorTheme().white,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: MajlisColorTheme().black,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: MajlisColorTheme().white,
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down_outlined),
                      items: ['Male', 'Female', 'Other'].map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _selectedGender = newValue;
                        });
                      },
                    ),
                  ),
                ),
                SizedBoxes.verticalBig,
                Material(
                  borderRadius: BorderRadius.circular(10),
                  elevation: 4,
                  child: SizedBox(
                    height: screenWidth * 0.12,
                    child: DropdownButtonFormField<String>(
                      style: MajlisTextTheme()
                          .body
                          .copyWith(fontSize: 10.5, color: Colors.black),
                      value: _selectedLang,
                      decoration: InputDecoration(
                        labelText: '--Select Language--*',
                        labelStyle: MajlisTextTheme().body.copyWith(
                            fontSize: screenWidth * 0.003,
                            fontWeight: FontWeight.w400,
                            fontFamily: 'Satoshi'),
                        prefixIcon: Image.asset(
                          MajlisAssets.language,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: MajlisColorTheme().white,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: MajlisColorTheme().black,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        filled: true,
                        fillColor: MajlisColorTheme().white,
                      ),
                      icon: const Icon(Icons.keyboard_arrow_down_outlined),
                      items: [
                        'English',
                        'Spanish',
                      ]
                          .map((lang) => DropdownMenuItem<String>(
                                value: lang,
                                child: Text(lang),
                              ))
                          .toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedLang = newValue;
                        });
                      },
                    ),
                  ),
                ),
                SizedBoxes.verticalBig,
                CustomTextField(
                  controller: streetAddressController,
                  fillColor: MajlisColorTheme().white,
                  prefixIcon: const Icon(Icons.local_post_office),
                  labelText: 'Street Address',
                  labelStyle: MajlisTextTheme().body.copyWith(
                      fontSize: screenWidth * 0.032,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Satoshi'),
                ),
                SizedBoxes.verticalBig,
                CustomTextField(
                  controller: postalCodeController,
                  fillColor: const Color.fromARGB(153, 255, 255, 255),
                  prefixIcon: const Icon(Icons.local_post_office),
                  labelText: 'Postal Code',
                  validator: (value) {
                    if (value?.length != 5) {
                      return 'Postal code must be 5 characters long';
                    }
                    return null;
                  },
                  labelStyle: MajlisTextTheme().body.copyWith(
                      fontSize: screenWidth * 0.032,
                      fontWeight: FontWeight.w400,
                      fontFamily: 'Satoshi'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
