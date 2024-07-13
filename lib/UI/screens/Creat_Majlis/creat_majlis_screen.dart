import 'package:flutter_svg/svg.dart';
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

    @override
    void initState() {
      super.initState();
      selectedDate = DateTime.now();
      dateController.text =
          '${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}';
    }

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
              child: SvgPicture.asset(
                'assets/icons/left-arrow.svg',
                width: 9.33,
                height: 18.67,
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
                style: MajlisTextTheme().heading5.copyWith(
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
                                padding:
                                    const EdgeInsets.only(left: 10, top: 5),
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
                style: MajlisTextTheme().heading5.copyWith(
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
