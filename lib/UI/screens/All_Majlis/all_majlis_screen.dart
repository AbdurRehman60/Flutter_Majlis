import 'package:majlisapp/UI/screens/All_Majlis/widgets/majlis_card.dart';
import 'package:majlisapp/UI/screens/All_Majlis/widgets/majlis_view_screen.dart';
import 'package:majlisapp/UI/screens/Edit_majlis/edit_majlis.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/setting_screen.dart';
import 'package:provider/provider.dart';
import 'package:majlisapp/constants/constants_export.dart';
import '../../../providers/creat_majlis_provider.dart';
import '../../../providers/user_provider.dart';
import '../../Widgets/searchbar.dart';
import '../Creat_Majlis/creat_majlis_screen.dart';
import '../bottom_nav/bottom_bar.dart';
import '../home/homescreen.dart';
import 'widgets/bottom_model_sheet.dart';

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
    String userId = userProvider.user?.id ?? '';

    Future.microtask(() {
      Provider.of<EventProvider>(context, listen: false)
          .fetchAllEvents()
          .then((_) {});
      Provider.of<EventProvider>(context, listen: false)
          .fetchMyMajlis(userId)
          .then((_) {});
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
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return const HomeScreen();
        },
      ),
    );
  }

  void _navigateToAllMajalis() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return const AllMajlisScreen();
        },
      ),
    );
  }

  void _navigateToSettings() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) {
          return const SettingScreen();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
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
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return const CreatMajlisScreen();
                          },
                        ),
                      );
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
                          top: 12,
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
                  labelColor: MajlisColorTheme().white,
                  unselectedLabelColor: MajlisColorTheme().darkred,
                  indicatorSize: TabBarIndicatorSize.tab,
                  onTap: (index) {
                    setState(() {
                      _selectedTabIndex = index;
                    });
                  },
                  tabs: const [
                    Tab(
                      text: 'All',
                    ),
                    Tab(text: 'My Majalis'),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Consumer<EventProvider>(
                        builder: (context, eventProvider, child) {
                          final events = eventProvider.events;
                          if (events == null) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                          return SingleChildScrollView(
                            child: Column(
                              children: events.map((event) {
                                return EventCard(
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
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Consumer<EventProvider>(
                        builder: (context, eventProvider, child) {
                          final myEvents = eventProvider.filteredMyEvents;
                          if (myEvents == null) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                          return SingleChildScrollView(
                            child: Column(
                              children: myEvents.map((event) {
                                return EventCard(
                                  date: event.date,
                                  title: event.address,
                                  time: event.time,
                                  speaker: event.maulanaName,
                                  language: event.language,
                                  gender: event.gender,
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => EditMajlis(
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
                                  },
                                );
                              }).toList(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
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
                },
                navigateToDashboard: _navigateToDashboard,
                navigateToAllMajalis: _navigateToAllMajalis,
                navigateToSettings: _navigateToSettings,
              )
            : null,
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
