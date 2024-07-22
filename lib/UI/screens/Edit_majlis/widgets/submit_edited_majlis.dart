import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:majlisapp/UI/screens/home/homescreen.dart';
import 'package:provider/provider.dart';
import 'package:images_picker/images_picker.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/Widgets/custom_textfields.dart';
import 'package:majlisapp/constants/constants_export.dart';
import '../../../../models/update_event_model.dart';
import '../../../../providers/creat_majlis_provider.dart';
import '../../../../providers/user_provider.dart';

class SubmitEditedMajlis extends StatefulWidget {
  const SubmitEditedMajlis({
    super.key,
    required this.majlisName,
    required this.address,
    required this.time,
    required this.date,
    required this.language,
    required this.gender,
    required this.speaker,
    required this.eventid,
  });
  final String majlisName;
  final String eventid;
  final String date;
  final String address;
  final String time;
  final String speaker;
  final String language;
  final String gender;

  @override
  State<SubmitEditedMajlis> createState() => _SubmitEditedMajlisState();
}

class _SubmitEditedMajlisState extends State<SubmitEditedMajlis> {
  late TextEditingController nameController;
  late TextEditingController dateController;
  late TextEditingController timeController;
  late TextEditingController maulanaNameController;
  late TextEditingController addressController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String? selectedGender;
  String? selectedLanguage;
  List<File?>? images = [];

  @override
  void initState() {
    super.initState();
    dateController = TextEditingController(text: widget.date);
    timeController = TextEditingController(text: widget.time);
    maulanaNameController = TextEditingController(text: widget.speaker);
    addressController = TextEditingController(text: widget.address);
    selectedGender = widget.gender;
    selectedLanguage = widget.language;
  }

  String _formatDate(String date) {
    final DateTime parsedDate = DateTime.parse(date);
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return formatter.format(parsedDate);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CustomButton(
              text: 'Submit Changes',
              color: MajlisColorTheme().darkred,
              onPressed: _submitForm,
              width: 150,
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
                  'Edit Majlis',
                  style: MajlisTextTheme().heading1.copyWith(
                        fontWeight: FontWeight.w800,
                        color: MajlisColorTheme().darkred,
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
                                child: TextFormField(
                                  controller: dateController,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: _formatDate(widget.date),
                                    hintStyle: TextStyle(
                                      fontSize: 16,
                                      color: MajlisColorTheme().darkred,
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
                  hintText: widget.speaker,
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
                          items: ['Male', 'Female', 'Other']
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
                CustomTextField(
                  controller: addressController,
                  prefixIcon: const Icon(Icons.location_on_outlined,
                      color: Color(0xFF860010)),
                  hintText: widget.address,
                  hintStyle: const TextStyle(color: Color(0xFF860010)),
                  validator: (value) => value == null || value.isEmpty
                      ? 'Address is required'
                      : null,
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
                CustomButton(
                  text: "Point on Map",
                  color: MajlisColorTheme().darkred,
                  onPressed: () {},
                  width: 310,
                ),
                SizedBoxes.vertical26Px,
                Row(
                  children: [
                    Text(
                      'Upload Flyer (Optional)',
                      style: MajlisTextTheme().heading6.copyWith(
                            fontWeight: FontWeight.w800,
                            color: MajlisColorTheme().darkred,
                          ),
                    ),
                    SizedBoxes.horizontalBig,
                    InkWell(
                      onTap: _pickImages,
                      child: Stack(
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width * 0.22,
                            height: 40,
                            decoration: BoxDecoration(
                              color: MajlisColorTheme().darkred,
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                  color: MajlisColorTheme().richerred,
                                  width: 2),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(8)),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.only(left: 20, top: 8),
                              child: Text(
                                'upload',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const Positioned(
                            top: 12,
                            left: 2,
                            child: Icon(
                              Icons.upload_file_outlined,
                              size: 20,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2022),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        selectedDate = picked;
        dateController.text = '${picked.year}-${picked.month}-${picked.day}';
      });
    }
  }

  void _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        selectedTime = picked;
        timeController.text = '${picked.hour}:${picked.minute}';
      });
    }
  }

  void _pickImages() async {
    final List<Media>? res = await ImagesPicker.pick(
      count: 20,
      pickType: PickType.image,
    );

    if (res != null) {
      for (var media in res) {
        images?.add(File(media.path));
      }
      setState(() {});
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      final eventProvider = Provider.of<EventProvider>(context, listen: false);

      final event = UpdateEvent(
        majlisName: widget.majlisName,
        id: widget.eventid,
        date: dateController.text,
        time: timeController.text,
        maulanaName: maulanaNameController.text,
        gender: selectedGender!,
        language: selectedLanguage!,
        address: addressController.text,
        userid: userProvider.user?.id ?? '',
        status: 'In Review',
        mapCoordinates: '0,0',
        flyerLink: '', country: '', city: '', state: '',
        // name: nameController.text,
      );

      String flyerLink = images?.isNotEmpty == true ? images!.first!.path : '';

      eventProvider
          .updateEvent(event, flyerLink, userProvider.user?.id ?? '')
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
