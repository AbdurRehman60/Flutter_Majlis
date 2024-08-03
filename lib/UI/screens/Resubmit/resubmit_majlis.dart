import 'package:flutter/foundation.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:images_picker/images_picker.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/Widgets/custom_textfields.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:uuid/uuid.dart';
import '../../../../models/update_event_model.dart';
import '../../../../providers/creat_majlis_provider.dart';
import '../../../../providers/user_provider.dart';

import 'package:http/http.dart' as http;

import '../../Widgets/custom_textfiled.dart';
import '../Location/Get_Location_Screen.dart';
import '../home/homescreen.dart';

class ResubmitMajlis extends StatefulWidget {
  const ResubmitMajlis(
      {super.key,
        required this.rejectionReason,
      required this.flyerLink,
      required this.majlisName,
      required this.status,
      required this.date,
      required this.time,
      required this.maulanaName,
      required this.address,
      required this.language,
      required this.gender,
      required this.eventid});

  final String rejectionReason;
  final String status;
  final String flyerLink;
  final String majlisName;
  final String date;
  final String gender;
  final String language;
  final String address;
  final String time;
  final String maulanaName;
  final String eventid;

  @override
  State<ResubmitMajlis> createState() => _ResubmitMajlisState();
}

class _ResubmitMajlisState extends State<ResubmitMajlis> {
  var uuid = const Uuid();
  String _sessionToken = '1234567890';
  List<dynamic> _placeList = [];

  late TextEditingController dateController;
  late TextEditingController timeController;
  late TextEditingController maulanaNameController;
  late TextEditingController majlisNameController;
  late TextEditingController addressController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String? selectedGender;
  String? selectedLanguage;
  LatLng? selectedLocation;
  List<File?>? images = [];

  @override
  void initState() {
    super.initState();
    dateController = TextEditingController(text: widget.date);
    timeController = TextEditingController(text: widget.time);
    maulanaNameController = TextEditingController(text: widget.maulanaName);
    addressController = TextEditingController(text: widget.address);
    selectedGender = widget.gender;
    selectedLanguage = widget.language;
    addressController.addListener(() {
      _onChanged();
    });
    majlisNameController = TextEditingController(text: widget.majlisName);
  }

  String _formatDate(String date) {
    final DateTime parsedDate = DateTime.parse(date);
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return formatter.format(parsedDate);
  }

  _onChanged() {
    // ignore: unnecessary_null_comparison
    if (_sessionToken == null) {
      setState(() {
        _sessionToken = uuid.v4();
      });
    }
    getSuggestion(addressController.text);
  }

  void getSuggestion(String input) async {
    const String PLACES_API_KEY = "AIzaSyDO2VyNH8vC2ZhZX8BhwpkvzxKaSLAE0ic";

    try {
      String baseURL =
          'https://maps.googleapis.com/maps/api/place/autocomplete/json';
      String request =
          '$baseURL?input=$input&key=$PLACES_API_KEY&sessiontoken=$_sessionToken';
      var response = await http.get(Uri.parse(request));
      var data = json.decode(response.body);
      if (kDebugMode) {
        print('mydata');
        print(data);
      }
      if (response.statusCode == 200) {
        setState(() {
          _placeList = json.decode(response.body)['predictions'];
        });
      } else {
        throw Exception('Failed to load predictions');
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    print("this is the rejection reason ${widget.rejectionReason}");
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CustomButton(
              text: 'Resubmit',
              color: MajlisColorTheme().darkred,
              onPressed: _submitForm,
              width: 100,
              height: 40,
            ),
          )
        ],
        title: Text(
          "Cancel",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: MajlisColorTheme().darkred,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Material(
            elevation: 4,
            color: MajlisColorTheme().white,
            borderRadius: BorderRadius.circular(8),
            clipBehavior: Clip.hardEdge,
            child: SizedBox(
              width: 37,
              height: 37,
              child: Icon(
                Icons.arrow_back_ios_rounded,
                color: MajlisColorTheme().darkred,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Resubmit Majlis',
                  style: MajlisTextTheme().heading1.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.vertical10Px,
                RichText(
                  text: TextSpan(
                    style: MajlisTextTheme().body.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                    ),
                    children: const [
                      TextSpan(
                        text: "STATUS ",
                      ),
                      TextSpan(
                        text: "REJECTED",
                        style: TextStyle(
                          color: Color(0xFFED3737),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBoxes.vertical15Px,
                RichText(
                  textAlign: TextAlign.justify,
                  text: TextSpan(
                    style: MajlisTextTheme().body.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      color: Colors.black
                    ),
                    children: [
                      TextSpan(
                        text: "Reason: ",
                      ),
                      TextSpan(

                        text: widget.rejectionReason,
                        style: const TextStyle(
                            color: Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 14
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBoxes.vertical15Px,

                Text(
                  ' Your Majlis will be OTP',
                  style: MajlisTextTheme().headline.copyWith(
                        fontWeight: FontWeight.w600,
                        color: MajlisColorTheme().black,
                      ),
                ),
                SizedBoxes.verticalMicro,
                Text(
                  ' Open to Public',
                  style: MajlisTextTheme().small.copyWith(
                        fontWeight: FontWeight.w500,
                        color: MajlisColorTheme().richerred,
                        fontStyle: FontStyle.italic,
                      ),
                ),

                SizedBoxes.vertical26Px,
                Text(
                  'Date & Time*',
                  style: MajlisTextTheme().heading6.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.vertical10Px,
                Row(
                  children: [
                    Card(
                      elevation: 5,
                      child: Container(
                        height: 42,
                        width: 150,
                        decoration: BoxDecoration(
                          color: MajlisColorTheme().white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: _pickDate,
                                child: Icon(
                                  Icons.calendar_month_outlined,
                                  color: MajlisColorTheme().darkred,
                                ),
                              ),
                              SizedBoxes.horizontalMedium,
                              Expanded(
                                child: IgnorePointer(
                                  child: TextFormField(
                                    controller: dateController,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: widget.date,
                                      hintStyle: TextStyle(
                                        fontSize: 16,
                                        color: MajlisColorTheme().darkred,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Card(
                      elevation: 5,
                      child: Container(
                        height: 42,
                        width: 142,
                        decoration: BoxDecoration(
                          color: MajlisColorTheme().white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: _pickTime,
                                child: Icon(
                                  Icons.access_time_outlined,
                                  color: MajlisColorTheme().darkred,
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(left: 8, top: 5),
                                  child: TextFormField(
                                    controller: timeController,
                                    decoration: InputDecoration(
                                      border: InputBorder.none,
                                      hintText: widget.time,
                                      hintStyle: TextStyle(
                                        fontSize: 16,
                                        color: MajlisColorTheme().darkred,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                SizedBoxes.vertical26Px,
                Text(
                  'Majlis Name*',
                  style: MajlisTextTheme().heading6.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.vertical10Px,
                CustomTextField(
                  controller: majlisNameController,
                  prefixIcon: const Icon(Icons.person_pin_sharp,
                      color: Color(0xFF860010)),
                  hintText: widget.majlisName,
                  hintStyle: const TextStyle(color: Color(0xFF860010)),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Majlis name is required'
                      : null,
                ),
                SizedBoxes.vertical26Px,
                Text(
                  'Maulana*',
                  style: MajlisTextTheme().heading6.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.vertical10Px,
                CustomTextField(
                  controller: maulanaNameController,
                  prefixIcon: const Icon(Icons.person_pin_sharp,
                      color: Color(0xFF860010)),
                  hintText: widget.maulanaName,
                  hintStyle: const TextStyle(color: Color(0xFF860010)),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Maulana name is required'
                      : null,
                ),
                SizedBoxes.vertical26Px,
                Row(
                  children: [
                    Text(
                      'Gender*',
                      style: MajlisTextTheme().heading6.copyWith(
                            fontWeight: FontWeight.w800,
                            color: MajlisColorTheme().darkred,
                          ),
                    ),
                    SizedBoxes.horizontalExtrasGargangua,
                    Text(
                      'Language*',
                      style: MajlisTextTheme().heading6.copyWith(
                            fontWeight: FontWeight.w800,
                            color: MajlisColorTheme().darkred,
                          ),
                    ),
                  ],
                ),
                SizedBoxes.vertical10Px,
                Row(
                  children: [
                    Material(
                      borderRadius: BorderRadius.circular(10),
                      elevation: 4,
                      child: SizedBox(
                        height: 50,
                        width: 150,
                        child: DropdownButtonFormField<String>(
                          value: selectedGender,
                          decoration: InputDecoration(
                            labelText: widget.gender,
                            labelStyle: MajlisTextTheme().body.copyWith(
                                fontSize: 12,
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
                            fillColor: const Color.fromARGB(153, 255, 255, 255),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down_outlined),
                          items: ['Male', 'Female', 'Both']
                              .map((gender) => DropdownMenuItem<String>(
                                    value: gender,
                                    child: Text(gender),
                                  ))
                              .toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedGender = newValue;
                            });
                          },
                          validator: (value) =>
                              value == null ? 'Gender is required' : null,
                        ),
                      ),
                    ),
                    SizedBoxes.horizontal10Px,
                    Material(
                      borderRadius: BorderRadius.circular(10),
                      elevation: 4,
                      child: SizedBox(
                        height: 50,
                        width: 150,
                        child: DropdownButtonFormField<String>(
                          value: selectedLanguage,
                          decoration: InputDecoration(
                            labelText: widget.language,
                            labelStyle: MajlisTextTheme().body.copyWith(
                                fontSize: 12,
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
                            fillColor: const Color.fromARGB(153, 255, 255, 255),
                          ),
                          icon: const Icon(Icons.keyboard_arrow_down_outlined),
                          items: ['English', 'Urdu', "Hindi"]
                              .map((lang) => DropdownMenuItem<String>(
                                    value: lang,
                                    child: Text(lang),
                                  ))
                              .toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedLanguage = newValue;
                            });
                          },
                          validator: (value) =>
                              value == null ? 'Language is required' : null,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBoxes.vertical26Px,
                Text(
                  'Address',
                  style: MajlisTextTheme().heading6.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.vertical10Px,
                Text(
                  'Write the full address of the location, or pinpoint the location from the map.',
                  style: MajlisTextTheme().heading7.copyWith(
                        fontWeight: FontWeight.w500,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.verticalBig,
                CustomTextField1(
                  controller: addressController,
                  prefixIcon:
                      const Icon(Icons.location_pin, color: Color(0xFF860010)),
                  hintText: "Complete Address",
                  hintStyle: const TextStyle(
                      color: Color(0xFF860010), fontWeight: FontWeight.w400),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Address is required'
                      : null,
                  suggestions: _placeList
                      .map((place) => place['description'] as String)
                      .toList(),
                  onSuggestionSelected: (selectedSuggestion) {
                    addressController.text = selectedSuggestion;
                    _onChanged();
                  },
                ),
                SizedBoxes.vertical15Px,
                Text(
                  'or',
                  style: MajlisTextTheme().heading6.copyWith(
                        fontWeight: FontWeight.w600,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.vertical15Px,
                GestureDetector(
                  onTap: () async {
                    Map<String, dynamic>? result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GetLocationScreen(),
                      ),
                    );

                    if (result != null && result['position'] != null) {
                      LatLng position = result['position'] as LatLng;
                      String address = result['address'] as String;

                      setState(() {
                        selectedLocation = position;
                        addressController.text = address;
                      });
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: MajlisColorTheme().darkred,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.location_on_outlined,
                            color: MajlisColorTheme().white),
                        SizedBoxes.horizontal15Px,
                        Text(
                          'Point on Map',
                          style: MajlisTextTheme().heading7.copyWith(
                                color: MajlisColorTheme().white,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBoxes.vertical26Px,
                Text(
                  'Upload Flyer',
                  style: MajlisTextTheme().heading6.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
                      ),
                ),
                SizedBoxes.vertical15Px,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(images!.length + 1, (index) {
                      if (index < images!.length) {
                        return Stack(
                          children: [
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              width: 100,
                              height: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                image: DecorationImage(
                                  image: FileImage(images![index]!),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    images?.removeAt(index);
                                  });
                                },
                                child: Icon(
                                  Icons.close,
                                  color: MajlisColorTheme().white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        return GestureDetector(
                          onTap: _pickImages,
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              color: MajlisColorTheme().darkred,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.add_a_photo,
                                color: MajlisColorTheme().white,
                                size: 40,
                              ),
                            ),
                          ),
                        );
                      }
                    }),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null && pickedDate != selectedDate) {
      setState(() {
        selectedDate = pickedDate;
        dateController.text = "${selectedDate!.toLocal()}".split(' ')[0];
      });
    }
  }

  Future<void> _pickTime() async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
          child: child!,
        );
      },
    );
    if (pickedTime != null && pickedTime != selectedTime) {
      setState(() {
        selectedTime = pickedTime;
        // Convert pickedTime to 24-hour format
        final int hour = pickedTime.hour;
        final int minute = pickedTime.minute;
        timeController.text = '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
      });
    }
  }
  Future<void> _pickImages() async {
    List<Media>? pickedImages = await ImagesPicker.pick(
      count: 5,
      pickType: PickType.image,
    );
    if (pickedImages != null) {
      setState(() {
        images = pickedImages.map((media) => File(media.path)).toList();
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final eventProvider = Provider.of<EventProvider>(context, listen: false);
      final username = userProvider.user?.name ?? '';

      final event = UpdateEvent(
          majlisName: widget.majlisName,
          id: widget.eventid,
          date: dateController.text,
          time: timeController.text,
          maulanaName: maulanaNameController.text,
          gender: selectedGender!,
          language: selectedLanguage!,
          address: addressController.text,
          userId: userProvider.user?.userDetails.id ?? '',
          status: 'In Review',
          mapCoordinates: '0,0',
          flyerLink: '',
          country: '',
          city: '',
          state: '',
          name: username);

      String flyerLink = images?.isNotEmpty == true ? images!.first!.path : '';

      eventProvider
          .updateEvent(
              event, flyerLink, userProvider.user?.userDetails.id ?? '')
          .then((_) {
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
                      'Successfully \n Event Resubmitted',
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
                          builder: (context) => const HomeScreen(),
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
      }).catchError((error) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to update event')));
      });
    }
  }
}
