// ignore_for_file: use_build_context_synchronously

import 'package:intl/intl.dart';
import 'package:majlisapp/UI/screens/All_Majlis/widgets/my_majlis_eventcard.dart';
import 'package:majlisapp/UI/screens/Authentication/onboarding/onboarding.dart';
import 'package:majlisapp/UI/screens/Resubmit/resubmit_majlis.dart';
import 'package:provider/provider.dart';
import 'package:majlisapp/constants/constants_export.dart';
import '../../../providers/creat_majlis_provider.dart';
import '../../../providers/user_provider.dart';
import '../../Widgets/custom_button.dart';
import '../../Widgets/searchbar.dart';
import '../Creat_Majlis/creat_majlis_screen.dart';
import '../bottom_nav/bottom_bar.dart';
import '../home/homescreen.dart';
import 'widgets/majlis_card.dart';
import 'widgets/majlis_view_screen.dart';
import 'widgets/bottom_model_sheet.dart';
import '../Edit_majlis/edit_majlis.dart';
import '../Setting_Screen/setting_screen.dart';

class AllMajlisScreen extends StatefulWidget {
  const AllMajlisScreen({super.key});

  @override
  State<AllMajlisScreen> createState() => _AllMajlisScreenState();
}

class _AllMajlisScreenState extends State<AllMajlisScreen> {
  int _currentIndex = 1;
  final bool _isLoggedIn = true;
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    String userId = userProvider.user?.userDetails.id ?? '';

    Future.microtask(() {
      Provider.of<EventProvider>(context, listen: false).fetchAllEvents();
      if (userId.isNotEmpty) {
        Provider.of<EventProvider>(context, listen: false)
            .fetchMyMajlis(userId);
      }
    });
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return const BottomSheetContent();
      },
    );
  }

  void _navigateToDashboard() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final String userId = userProvider.user?.userDetails.id ?? '';
    if (userId == "") {
      _showLoginDialog();
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return const HomeScreen();
          },
        ),
      );
    }
  }

  void _navigateToAllMajalis() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) {
          return const AllMajlisScreen();
        },
      ),
    );
  }

  void _navigateToSettings() {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final String userId = userProvider.user?.userDetails.id ?? '';
    if (userId == "") {
      _showLoginDialog();
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) {
            return const SettingScreen();
          },
        ),
      );
    }
  }

  void _showLoginDialog() {
    showDialog(
      // ignore: use_build_context_synchronously
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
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
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final String userId = userProvider.user?.userDetails.id ?? '';

    DateTime now = DateTime.now();
    String formattedDate = DateFormat('EEEE, MMMM d yyyy').format(now);
    List<Widget> tabs = [
      const Tab(text: 'All'),
    ];
    List<Widget> tabViews = [
      _buildAllMajalisTabView(context),
    ];

    if (userId != "") {
      tabs.add(const Tab(text: 'My Majalis'));
      tabViews.add(_buildMyMajalisTabView(context));
    }

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        backgroundColor: MajlisColorTheme().tracesofember,
        body: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Majalis',
                    style: MajlisTextTheme().heading3.copyWith(
                          fontWeight: FontWeight.w600,
                          color: MajlisColorTheme().darkred,
                        ),
                  ),
                  InkWell(
                    onTap: () {
                      if (userId == "") {
                        _showLoginDialog();
                      } else {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) {
                              return const CreatMajlisScreen();
                            },
                          ),
                        );
                      }
                    },
                    child: Icon(
                      Icons.add_circle,
                      color: MajlisColorTheme().richerred,
                      size: 35,
                    ),
                  )
                ],
              ),
              SizedBoxes.vertical15Px,
              Text(
                'These are Majalis from across the United States.',
                style: MajlisTextTheme().heading7.copyWith(
                      fontWeight: FontWeight.w500,
                      color: MajlisColorTheme().darkred,
                    ),
              ),
              SizedBoxes.vertical15Px,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomSearchBar(
                    onChanged: (value) {
                      if (_selectedTabIndex == 0) {
                        Provider.of<EventProvider>(context, listen: false)
                            .filterEvents(value);
                      } else {
                        Provider.of<EventProvider>(context, listen: false)
                            .filterMyEvents(value);
                      }
                    },
                  ),
                  SizedBoxes.horizontalTiny,
                  InkWell(
                    onTap: () => _showBottomSheet(context),
                    child: Stack(
                      children: [
                        Container(
                          width: MediaQuery.of(context).size.width * 0.22,
                          height: 45,
                          decoration: BoxDecoration(
                            color: MajlisColorTheme().richerred,
                            shape: BoxShape.rectangle,
                            border: Border.all(
                                color: MajlisColorTheme().richerred, width: 2),
                            borderRadius:
                                const BorderRadius.all(Radius.circular(8)),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.only(left: 20, top: 8),
                            child: Text(
                              'Filters',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const Positioned(
                          top: 10,
                          left: 2,
                          child: Icon(
                            Icons.filter_list_alt,
                            size: 20,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              SizedBoxes.vertical15Px,
              Container(
                decoration: BoxDecoration(
                  color: MajlisColorTheme().white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: MajlisColorTheme().darkred,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  dividerColor: Colors.transparent,
                  labelColor: MajlisColorTheme().white,
                  unselectedLabelColor: MajlisColorTheme().darkred,
                  indicatorSize: TabBarIndicatorSize.tab,
                  onTap: (index) {
                    setState(() {
                      _selectedTabIndex = index;
                    });

                    if (index == 1 && userId == "") {
                      _showLoginDialog();
                    }
                  },
                  tabs: tabs,
                ),
              ),
              SizedBoxes.vertical22Px,
              Text(
                formattedDate,
                style: MajlisTextTheme().heading1.copyWith(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: MajlisColorTheme().darkred,
                    fontFamily: 'Satoshi'),
              ),
              Expanded(
                child: TabBarView(
                  children: tabViews,
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _isLoggedIn
            ? BottomNavigationBarWidget(
                currentIndex: _currentIndex,
                onTap: (index) {
                  setState(() {
                    _currentIndex = index;
                  });

                  switch (index) {
                    case 0:
                      _navigateToDashboard();
                      break;
                    case 1:
                      _navigateToAllMajalis();
                      break;
                    case 2:
                      _navigateToSettings();
                      break;
                  }
                },
                navigateToDashboard: _navigateToDashboard,
                navigateToAllMajalis: _navigateToAllMajalis,
                navigateToSettings: _navigateToSettings,
              )
            : null,
      ),
    );
  }

  Widget _buildAllMajalisTabView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          final events = eventProvider.events;
          if (events == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            child: Column(
              children: events.map((event) {
                return EventCard(
                  name: event.majlisName,
                  date: event.date,
                  title: event.address,
                  time: event.time,
                  speaker: event.maulanaName,
                  language: event.language,
                  gender: event.gender,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) {
                          return MajlisViewScreen(
                            flyerLink: event.flyerLink ?? '',
                            eventid: event.id ?? '',
                            date: event.date,
                            time: event.time,
                            language: event.language,
                            gender: event.gender,
                            maulanaName: event.maulanaName,
                            address: event.address,
                          );
                        },
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMyMajalisTabView(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Consumer<EventProvider>(
        builder: (context, eventProvider, child) {
          final myEvents = eventProvider.filteredMyEvents;
          if (myEvents == null) {
            return const Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            child: Column(
              children: myEvents.map((event) {
                return MyMajlisEventCard(
                  status: event.status,
                  name: event.majlisName,
                  date: event.date,
                  title: event.address,
                  time: event.time,
                  speaker: event.maulanaName,
                  language: event.language,
                  gender: event.gender,
                  onPressed: () {
                    if (event.status == 'Rejected') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ResubmitMajlis(
                            rejectionReason: event.rejectionReason ?? '',
                            status: event.status,
                            flyerLink: event.flyerLink ?? '',
                            majlisName: event.majlisName,
                            eventid: event.id ?? '',
                            date: event.date,
                            time: event.time,
                            language: event.language,
                            gender: event.gender,
                            maulanaName: event.maulanaName,
                            address: event.address,
                          ),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditMajlis(
                            flyerLink: event.flyerLink ?? '',
                            majlisName: event.majlisName,
                            eventid: event.id ?? '',
                            date: event.date,
                            time: event.time,
                            language: event.language,
                            gender: event.gender,
                            maulanaName: event.maulanaName,
                            address: event.address,
                          ),
                        ),
                      );
                    }
                  },
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

class BottomSheetContent extends StatelessWidget {
  const BottomSheetContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const FilterBottomSheet();
  }
}
