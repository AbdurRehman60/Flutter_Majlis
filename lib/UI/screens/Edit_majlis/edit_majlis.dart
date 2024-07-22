import 'package:intl/intl.dart';
import 'package:majlisapp/UI/screens/Edit_majlis/widgets/submit_edited_majlis.dart';
import 'package:majlisapp/constants/constants_export.dart';
import '../../Widgets/custom_button.dart';
import '../All_Majlis/widgets/flyer_link.dart';

class EditMajlis extends StatefulWidget {
  const EditMajlis(
      {super.key,
        required this.flyerLink,
        required this.majlisName,
      required this.date,
      required this.time,
      required this.maulanaName,
      required this.address,
      required this.language,
      required this.gender,
      required this.eventid});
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
  State<EditMajlis> createState() => _EditMajlisState();
}

class _EditMajlisState extends State<EditMajlis> {
  String _formatDate(String date) {
    final DateTime parsedDate = DateTime.parse(date);
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return formatter.format(parsedDate);
  }

  @override
  Widget build(BuildContext context) {

    final formattedDate = _formatDate(widget.date);

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SubmitEditedMajlis(
                    flyerLink: widget.flyerLink,
                    majlisName: widget.majlisName,
                    address: widget.address,
                    language: widget.language,
                    time: widget.time,
                    gender: widget.gender,
                    date: widget.date,
                    speaker: widget.maulanaName, eventid: widget.eventid,
                  ),
                ),
              );
            },
            icon: Image.asset(
              MajlisAssets.edit,
              width: 14,
              height: 14,
            ),
            label: Text(
              "Suggest Edits",
              style: MajlisTextTheme().body.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  fontFamily: 'Satoshi',
                  color: MajlisColorTheme().richerred),
            ),
          )
        ],
        title: Text(
          "Return",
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
          padding: const EdgeInsets.all(23),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "OTP (Open to Public)",
                style: MajlisTextTheme().heading7.copyWith(
                      fontWeight: FontWeight.w500,
                      color: MajlisColorTheme().richerred,
                    ),
              ),
              SizedBoxes.vertical10Px,
              Text(
                "Majlis @ ${widget.address}",
                style: MajlisTextTheme().heading2.copyWith(
                      fontWeight: FontWeight.w700,
                      color: MajlisColorTheme().darkred,
                    ),
              ),
              SizedBoxes.vertical10Px,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    widget.gender,
                    style: MajlisTextTheme().heading6.copyWith(
                          fontWeight: FontWeight.w700,
                          color: MajlisColorTheme().black,
                        ),
                  ),
                  Row(
                    children: [
                      Image.asset(
                        MajlisAssets.langauge,
                        width: 18,
                      ),
                      SizedBoxes.horizontal2Px,
                      Text(
                        widget.language,
                        style: MajlisTextTheme().heading7.copyWith(
                              fontWeight: FontWeight.w700,
                              color: MajlisColorTheme().ricepaddy,
                            ),
                      ),
                    ],
                  )
                ],
              ),
              SizedBoxes.vertical3Px,
              const Divider(
                color: Color.fromARGB(255, 90, 89, 89),
              ),
              SizedBoxes.vertical10Px,
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        textAlign: TextAlign.left,
                        "Date",
                        style: MajlisTextTheme().heading6.copyWith(
                              fontWeight: FontWeight.w700,
                              color: MajlisColorTheme().darkred,
                            ),
                      ),
                      SizedBoxes.vertical10Px,
                      Text(
                        formattedDate,
                        style: MajlisTextTheme().heading6.copyWith(
                              fontWeight: FontWeight.w500,
                              color: MajlisColorTheme().black,
                            ),
                      ),
                    ],
                  ),
                  SizedBoxes.horizontalExtrasbigGargangua,
                  Column(
                    children: [
                      Text(
                        "Time",
                        style: MajlisTextTheme().heading6.copyWith(
                              fontWeight: FontWeight.w700,
                              color: MajlisColorTheme().darkred,
                            ),
                      ),
                      SizedBoxes.vertical10Px,
                      Text(
                        widget.time,
                        style: MajlisTextTheme().heading6.copyWith(
                              fontWeight: FontWeight.w500,
                              color: MajlisColorTheme().black,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBoxes.verticalBig,
              Text(
                "Maulana",
                style: MajlisTextTheme().heading6.copyWith(
                      fontWeight: FontWeight.w700,
                      color: MajlisColorTheme().darkred,
                    ),
              ),
              SizedBoxes.vertical10Px,
              Text(
                widget.maulanaName,
                style: MajlisTextTheme().heading7.copyWith(
                      fontWeight: FontWeight.w500,
                      color: MajlisColorTheme().black,
                    ),
              ),
              SizedBoxes.verticalBig,
              Text(
                "Address",
                style: MajlisTextTheme().heading6.copyWith(
                      fontWeight: FontWeight.w700,
                      color: MajlisColorTheme().darkred,
                    ),
              ),
              SizedBoxes.vertical10Px,
              Text(
                widget.address,
                style: MajlisTextTheme().heading7.copyWith(
                      fontWeight: FontWeight.w500,
                      color: MajlisColorTheme().black,
                    ),
              ),
              SizedBoxes.verticalGargangua,
              Center(
                child: CustomButton(
                    text: "Get Directions",
                    color: MajlisColorTheme().darkred,
                    onPressed: () {},
                    width: 300),
              ),
              SizedBoxes.vertical15Px,
              Text(
                "Flyer",
                style: MajlisTextTheme().heading6.copyWith(
                      fontWeight: FontWeight.w700,
                      color: MajlisColorTheme().darkred,
                    ),
              ),
              SizedBoxes.vertical15Px,
              Center(
                child: CustomButton(
                  text: "Link to Flyer",
                  color: MajlisColorTheme().darkred,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FlyerScreen(flyerLink: widget.flyerLink),
                      ),
                    );
                  },
                  width: 300,
                ),
              ),
              SizedBoxes.verticalBig,
              Text(
                "Notes from Host",
                style: MajlisTextTheme().heading6.copyWith(
                      fontWeight: FontWeight.w700,
                      color: MajlisColorTheme().darkred,
                    ),
              ),
              SizedBoxes.vertical10Px,
              Text(
                "Kindly make sure to arrive on time to avoid any inconvenience. Take care of your belongings, the management will not be responsible for anything.",
                style: MajlisTextTheme().body.copyWith(
                      fontWeight: FontWeight.w600,
                      color: MajlisColorTheme().black,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
