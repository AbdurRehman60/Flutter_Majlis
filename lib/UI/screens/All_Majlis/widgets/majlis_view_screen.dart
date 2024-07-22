// ignore_for_file: use_build_context_synchronously

import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/polyline_get_driection/get_Deriction.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:provider/provider.dart';
import '../../../../providers/save_majlis_provider.dart';
import '../../../../providers/user_provider.dart';

class MajlisViewScreen extends StatefulWidget {
  const MajlisViewScreen(
      {super.key,
      required this.eventid,
      required this.date,
      required this.time,
      required this.maulanaName,
      required this.address,
      required this.language,
      required this.gender});

  final String eventid;
  final String date;
  final String gender;
  final String language;
  final String address;
  final String time;
  final String maulanaName;

  @override
  State<MajlisViewScreen> createState() => _MajlisViewScreenState();
}

class _MajlisViewScreenState extends State<MajlisViewScreen> {
  bool isBookmarked = false;
  String? errorMessage;
  LatLng? destinationLatLng;

  String _formatDate(String date) {
    final DateTime parsedDate = DateTime.parse(date);
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return formatter.format(parsedDate);
  }

  void _addBookmark() async {
    final savedProvider = Provider.of<SavedProvider>(context, listen: false);
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    String userId = userProvider.user?.id ?? '';

    try {
      await savedProvider.addBookmark(userId, widget.eventid);
      setState(() {
        isBookmarked = true;
        errorMessage = null;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
      _showErrorDialog(errorMessage!);
    }
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _getDirections() async {
    List<Location> locations = await locationFromAddress(widget.address);
    if (locations.isNotEmpty) {
      LatLng latLng =
          LatLng(locations.first.latitude, locations.first.longitude);
      setState(() {
        destinationLatLng = latLng;
      });

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GetDrictionCurrentLoction(destination: latLng),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final formattedDate = _formatDate(widget.date);

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: _addBookmark,
            icon: Material(
              elevation: 4,
              color: MajlisColorTheme().white,
              borderRadius: BorderRadius.circular(8),
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: 37,
                height: 37,
                child: isBookmarked
                    ? Icon(Icons.bookmark, color: MajlisColorTheme().darkred)
                    : Image.asset(MajlisAssets.saved),
              ),
            ),
          ),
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
                  onPressed: _getDirections,
                  width: 300,
                ),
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
                  onPressed: () {},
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
