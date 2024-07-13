import 'package:images_picker/images_picker.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/Widgets/custom_textfields.dart';
import 'package:majlisapp/constants/constants_export.dart';

class CreatMajlisScreen extends StatefulWidget {
  const CreatMajlisScreen({super.key});

  @override
  State<CreatMajlisScreen> createState() => _CreatMajlisScreenState();
}

class _CreatMajlisScreenState extends State<CreatMajlisScreen> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController dateController = TextEditingController();
    DateTime? selectedDate;
    TimeOfDay? selectedTime;
    final timeController = TextEditingController();
    String? selectedGender;
    String? selectedlang;
    List<File?>? images = [];

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: CustomButton(
              text: 'Submit for Verification',
              color: MajlisColorTheme().darkred,
              onPressed: () {},
              width: 200,
              height: 40,
            ),
          )
        ],
        title: Text(
          "Cancel",
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: MajlisColorTheme().darkred),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create Majlis',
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
                              onTap: () async {
                                final DateTime? picked = await showDatePicker(
                                  context: context,
                                  initialDate: selectedDate ?? DateTime.now(),
                                  firstDate: DateTime(2022),
                                  lastDate: DateTime(2030),
                                );
                                if (picked != null) {
                                  setState(() {
                                    selectedDate = picked;
                                    dateController.text =
                                        '${picked.day}-${picked.month}-${picked.year}';
                                  });
                                }
                              },
                              child: Icon(
                                Icons.calendar_month_outlined,
                                color: MajlisColorTheme().darkred,
                              ),
                            ),
                            SizedBoxes.horizontalMedium,
                            Expanded(
                              child: TextField(
                                controller: dateController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Select Date',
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
                              onTap: () async {
                                final TimeOfDay? picked = await showTimePicker(
                                  context: context,
                                  initialTime: selectedTime ?? TimeOfDay.now(),
                                );
                                if (picked != null) {
                                  setState(() {
                                    selectedTime = picked;
                                    timeController.text =
                                        '${picked.hour}:${picked.minute}';
                                  });
                                }
                              },
                              child: Icon(
                                Icons.access_time_outlined,
                                color: MajlisColorTheme().darkred,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 8, top: 5),
                                child: TextField(
                                  controller: timeController,
                                  decoration: InputDecoration(
                                    border: InputBorder.none,
                                    hintText: 'Select Time',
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
              const CustomTextField(
                prefixIcon:
                    Icon(Icons.person_pin_sharp, color: Color(0xFF860010)),
                hintText: "Name of Maulana",
                hintStyle: TextStyle(color: Color(0xFF860010)),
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
                          labelText: '--Select--',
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
                        value: selectedlang,
                        decoration: InputDecoration(
                          labelText: '--Select--',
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
                            .map((gender) => DropdownMenuItem<String>(
                                  value: gender,
                                  child: Text(gender),
                                ))
                            .toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedlang = newValue;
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
              const CustomTextField(
                prefixIcon:
                    Icon(Icons.location_on_outlined, color: Color(0xFF860010)),
                hintText: "Full Address",
                hintStyle: TextStyle(color: Color(0xFF860010)),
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
                    onTap: () async {
                      final List<Media>? res = await ImagesPicker.pick(
                        count: 20, // Allow up to 20 images to be picked
                        pickType: PickType.image,
                      );

                      if (res != null) {
                        for (var media in res) {
                          images.add(File(media.path));
                        }
                        setState(() {}); // Update the UI
                      }
                    },
                    child: Stack(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width *
                              0.22, // adjust the size as needed
                          height: 40,
                          decoration: BoxDecoration(
                            color: MajlisColorTheme().darkred,
                            shape: BoxShape.rectangle,
                            border: Border.all(
                                color: MajlisColorTheme().richerred, width: 2),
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
    );
  }
}
