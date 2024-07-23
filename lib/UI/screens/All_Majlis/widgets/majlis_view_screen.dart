// ignore_for_file: use_build_context_synchronously

import 'package:flutter_svg/svg.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';
import '../../../../api_manager/endpoints.dart';
import '../../../../models/create_majlis_model.dart';
import '../../../../providers/save_majlis_provider.dart';
import '../../../../providers/user_provider.dart';
import '../../Authentication/onboarding/onboarding.dart';
import '../../polyline_get_driection/get_Deriction.dart';
import 'flyer_link.dart';

class MajlisViewScreen extends StatefulWidget {
  const MajlisViewScreen({
    super.key,
    required this.flyerLink,
    required this.eventid,
    required this.date,
    required this.time,
    required this.maulanaName,
    required this.address,
    required this.language,
    required this.gender,
  });

  final String flyerLink;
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
  String? bookmarkId;
  LatLng? destinationLatLng;
  List<Bookmark> _savedEvents = [];

  @override
  void initState() {
    super.initState();
    _checkIfBookmarked();
  }

  Future<void> _checkIfBookmarked() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    String userId = userProvider.user?.id ?? '';

    if (userId.isNotEmpty) {
      await fetchBookmarksByUserId(userId);
      bool isEventBookmarked =
          _savedEvents.any((bookmark) => bookmark.event.id == widget.eventid);
      setState(() {
        isBookmarked = isEventBookmarked;
        if (isEventBookmarked) {
          bookmarkId = _savedEvents
              .firstWhere((bookmark) => bookmark.event.id == widget.eventid)
              .id;
        }
      });
    }
  }

  Future<void> fetchBookmarksByUserId(String userId) async {
    try {
      final response = await Dio().get(Endpoints.fetchAllSavedMajlis(userId));
      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        var jsonResponse = response.data;
        if (jsonResponse['data'] is List) {
          _savedEvents = (jsonResponse['data'] as List)
              .map((json) => Bookmark.fromJson(json))
              .toList();
          setState(() {
            _savedEvents = _savedEvents;
          });
        } else {
          throw Exception('Unexpected response format: data is not a list');
        }
      } else {
        throw Exception(
            'Failed to fetch saved events: unexpected response format');
      }
    } catch (error) {
      if (error is DioException) {
        debugPrint('*** DioError ***');
        debugPrint('uri: ${error.requestOptions.uri}');
        debugPrint('statusCode: ${error.response?.statusCode}');
        debugPrint('headers: ${error.response?.headers}');
        debugPrint('data: ${error.response?.data}');
      } else {
        debugPrint('*** Unknown Error ***');
        debugPrint(error.toString());
      }
      rethrow;
    }
  }

  String _formatDate(String date) {
    final DateTime parsedDate = DateTime.parse(date);
    final DateFormat formatter = DateFormat('dd MMM yyyy');
    return formatter.format(parsedDate);
  }

  void _toggleBookmark() async {
    final savedProvider = Provider.of<SavedProvider>(context, listen: false);
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    String userId = userProvider.user?.id ?? '';

    if (userId.isEmpty) {
      _showLoginDialog();
      return;
    }

    try {
      if (isBookmarked) {
        await savedProvider.deleteBookmark(bookmarkId!);
        if (savedProvider.message == 'Bookmark deleted successfully') {
          setState(() {
            isBookmarked = false;
            bookmarkId = null;
            errorMessage = null;
          });
        } else {
          throw Exception(savedProvider.message);
        }
      } else {
        await savedProvider.addBookmark(userId, widget.eventid);
        if (savedProvider.message == 'Bookmark added successfully') {
          final newBookmark = savedProvider.bookmarks.last;
          setState(() {
            isBookmarked = true;
            bookmarkId = newBookmark.id;
            errorMessage = null;
          });
          showDialog(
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
                        'Successfully \n Event Bookmarked',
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
                      },
                      width: double.infinity,
                    ),
                  ),
                ],
              );
            },
          );
        } else {
          throw Exception(savedProvider.message);
        }
      }
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
      });
      _showErrorDialog(errorMessage!);
    }
  }

  void _showLoginDialog() {
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              backgroundColor: MajlisColorTheme().black,
              content: Row(
                children: [
                  Icon(
                    Icons.error,
                    color: MajlisColorTheme().darkred,
                    size: 30,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'To use this feature, Login first',
                      style: TextStyle(
                          fontFamily: 'Satoshi',
                          color: MajlisColorTheme().white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                Center(
                  child: CustomButton(
                    text: 'Login',
                    color: MajlisColorTheme().darkred,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return const Onboarding();
                          },
                        ),
                      );
                    },
                    width: double.infinity,
                  ),
                ),
              ],
            ));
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
    final userProvider = Provider.of<UserProvider>(context);
    final String userId = userProvider.user?.id ?? '';

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      appBar: AppBar(
        backgroundColor: MajlisColorTheme().tracesofember,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: MajlisColorTheme().white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 4,
                    offset: const Offset(0, 2), // changes position of shadow
                  ),
                ],
              ),
              child: IconButton(
                onPressed: _toggleBookmark,
                icon: isBookmarked
                    ? Icon(Icons.bookmark, color: MajlisColorTheme().darkred)
                    : Icon(Icons.bookmark_border,
                        color: MajlisColorTheme().darkred),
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
                    onPressed: () {
                      if (userId == "") {
                        _showLoginDialog();
                      } else {
                        _getDirections();
                      }
                    },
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
                        builder: (context) =>
                            FlyerScreen(flyerLink: widget.flyerLink),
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
