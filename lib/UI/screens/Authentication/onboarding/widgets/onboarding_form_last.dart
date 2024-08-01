// ignore_for_file: use_build_context_synchronously

import 'package:country_state_city_pro/country_state_city_pro.dart';
import 'package:provider/provider.dart';
import 'package:majlisapp/constants/constants_export.dart';
import '../../../../../providers/user_provider.dart';
import '../../../../Widgets/custom_button.dart';
import '../../../home/homescreen.dart';

class OnboardingFormLast extends StatefulWidget {
  const OnboardingFormLast({
    super.key,
    required this.name,
    required this.gender,
    required this.preferredLanguage,
    this.phoneNumber,
  });

  final String name;
  final String gender;
  final String preferredLanguage;
  final String? phoneNumber;

  @override
  State<OnboardingFormLast> createState() => _OnboardingFormLastState();
}

class _OnboardingFormLastState extends State<OnboardingFormLast> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _streetAddressController =
      TextEditingController();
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
    final userProvider = Provider.of<UserProvider>(context);
    final currentUser = userProvider.user;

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
            SizedBoxes.vertical15Px,
            FormField(
              builder: (FormFieldState state) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    CountryStateCityPicker(
                      country: _countryController,
                      state: _stateController,
                      city: _cityController,
                      dialogColor: MajlisColorTheme().white,
                      textFieldDecoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                            width: 20,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                            width: 20,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: const BorderSide(
                            color: Colors.transparent,
                            width: 20,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 10.0),
                        prefixIcon: Image.asset(MajlisAssets.location),
                        filled: true,
                        fillColor: const Color.fromARGB(153, 255, 255, 255),
                        suffixIcon:
                            const Icon(Icons.keyboard_arrow_down_outlined),
                      ),
                    ),
                    if (state.hasError)
                      Padding(
                        padding: const EdgeInsets.only(top: 5),
                        child: Text(
                          state.errorText ?? '',
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                );
              },
              validator: (value) {
                if (_countryController.text.isEmpty ||
                    _stateController.text.isEmpty ||
                    _cityController.text.isEmpty) {
                  return 'Please select country, state, and city';
                }
                return null;
              },
            ),
            SizedBoxes.vertical15Px,
            SizedBox(
              height: 68,
              child: TextFormField(
                controller: _streetAddressController,
                decoration: InputDecoration(
                  labelText: "Street Address",
                  prefixIcon: Image.asset(MajlisAssets.location),
                  filled: true,
                  fillColor: const Color.fromARGB(153, 255, 255, 255),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Street address is required';
                  }
                  return null;
                },
              ),
            ),
            SizedBoxes.vertical15Px,
            SizedBox(
              height: 68,
              child: TextFormField(
                controller: _postalCodeController,
                decoration: InputDecoration(
                  labelText: "Postal Code",
                  prefixIcon: Image.asset(MajlisAssets.location),
                  filled: true,
                  fillColor: const Color.fromARGB(153, 255, 255, 255),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Postal code is required';
                  } else if (value.length != 5) {
                    return 'Postal code must be 5 characters long';
                  }
                  return null;
                },
                maxLength: 6,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
              ),
            ),
            SizedBoxes.vertical15Px,
            Center(
              child: CustomButton(
                width: 254,
                text: "Sign Up",
                color: MajlisColorTheme().darkred,
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    final updatedUserData = {
                      'name': widget.name,
                      'gender': widget.gender,
                      'preferredLanguage': widget.preferredLanguage,
                      'phoneNumber': widget.phoneNumber,
                      'country': _countryController.text,
                      'state': _stateController.text,
                      'city': _cityController.text,
                      'address': _streetAddressController.text,
                      'postalCode': _postalCodeController.text,
                    };

                    await userProvider.updateUser(
                        currentUser!.userDetails.id, updatedUserData);

                    if (userProvider.status == 'success') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(userProvider.message)),
                      );
                    }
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
