import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:flutter/material.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:country_state_city/country_state_city.dart' as csc;
import '../../../../Widgets/custom_button.dart';
import '../../../../Widgets/custom_textfields.dart';

class OnboardingFormLast extends StatefulWidget {
  const OnboardingFormLast({super.key});

  @override
  State<OnboardingFormLast> createState() => _OnboardingFormLastState();
}

class _OnboardingFormLastState extends State<OnboardingFormLast> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _streetAddressController = TextEditingController();
  final TextEditingController _postalCodeController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();



  @override
  void initState() {
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Padding(
        padding: const EdgeInsets.only(left: 22.0, right: 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Almost there...",
              style: MajlisTextTheme().heading3.copyWith(
                color: MajlisColorTheme().darkred,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                fontFamily: 'Satoshi',
              ),
            ),
            SizedBoxes.vertical15Px,
            Text(
              "Your Address",
              style: MajlisTextTheme().heading3.copyWith(
                color: MajlisColorTheme().darkred,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                fontFamily: 'Satoshi',
              ),
            ),
            SizedBoxes.vertical26Px,
            CountryStateCityPicker(
              country: _countryController,
              state: _stateController,
              city: _cityController,
              dialogColor:  MajlisColorTheme().white,

              textFieldDecoration:InputDecoration(

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                      color: Colors.transparent,
                      width: 40
                  ),
                ),

                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 40
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 40
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 10.0),
                prefixIcon: Icon(Icons.location_off_outlined),

                filled: true,
                fillColor: const Color.fromARGB(153, 255, 255, 255),
                suffixIcon: const Icon(Icons.keyboard_arrow_down_outlined),

              ),
            ),

            SizedBoxes.vertical10Px,
            CustomTextField(
              controller: _streetAddressController,
              labelText: "Street Address",
              prefixIcon: Icon(Icons.location_on),
              filled: true,
              fillColor: const Color.fromARGB(153, 255, 255, 255),
            ),
            SizedBoxes.vertical15Px,
            CustomTextField(
              controller: _postalCodeController,
              labelText: "Postal Code",
              prefixIcon: Icon(Icons.local_post_office),
              filled: true,
              fillColor: const Color.fromARGB(153, 255, 255, 255),
            ),
            SizedBoxes.vertical26Px,
            Center(
              child: CustomButton(
                text: "Sign Up",
                color: MajlisColorTheme().darkred,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
