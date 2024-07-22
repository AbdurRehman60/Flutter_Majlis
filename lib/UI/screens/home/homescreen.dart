import 'package:flutter_svg/flutter_svg.dart';
import 'package:jhijri/_src/_jHijri.dart';
import 'package:majlisapp/UI/screens/All_Majlis/all_majlis_screen.dart';
import 'package:majlisapp/UI/screens/Setting_Screen/setting_screen.dart';
import 'package:majlisapp/UI/screens/home/widgets/saved_card.dart';
import 'package:majlisapp/UI/screens/home/widgets/upcoming_card.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:provider/provider.dart';
import '../../../providers/creat_majlis_provider.dart';
import '../../../providers/user_provider.dart';
import '../bottom_nav/bottom_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final bool _isLoggedIn = true;

  @override
  void initState() {
    super.initState();
    _fetchSavedEvents();
  }

  Future<void> _fetchSavedEvents() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final eventProvider = Provider.of<EventProvider>(context, listen: false);
    final userId = userProvider.user?.id;
    if (userId != null) {
      await eventProvider.fetchBookmarksByUserId(userId);
    }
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
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final eventProvider = Provider.of<EventProvider>(context);
    final username = userProvider.user?.name ?? '';
    HijriDate hijriDate = HijriDate.now();
    String getIslamicMonthName(String urduMonthName) {
      const monthMapping = {
        "محرم": "Muharram",
        "صفر": "Safar",
        "ربيع الأول": "Rabi' al-awwal",
        "ربيع الآخر": "Rabi' al-Thani",
        "جمادى الأولى": "Jumada al-awwal",
        "جمادى الآخرة": "Jumada al-Thani",
        "رجب": "Rajab",
        "شعبان": "Sha'ban",
        "رمضان": "Ramadan",
        "شوال": "Shawwal",
        "ذو القعدة": "Dhuʻl-Qiʻdah",
        "ذو الحجة": "Dhuʻl-Hijjah"
      };
      return monthMapping[urduMonthName] ?? urduMonthName;
    }

    String islamicMonth = getIslamicMonthName(hijriDate.monthName);
    int islamicDay = hijriDate.day;
    int islamicYear = hijriDate.year;
    String islamicDate = '$islamicYear ${islamicMonth.padLeft(2, '0')} ${islamicDay.toString().padLeft(2, '0')}';

    return Scaffold(
      backgroundColor: MajlisColorTheme().tracesofember,
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 82, horizontal: 23),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Hi, $username',
                    style: MajlisTextTheme().heading3.copyWith(
                      fontWeight: FontWeight.w800,
                      color: MajlisColorTheme().darkred,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) {
                            return const SettingScreen();
                          },
                        ),
                      );
                    },
                    child: SvgPicture.asset(
                      MajlisAssets.profileicon,
                    ),
                  ),
                ],
              ),
              SizedBoxes.verticalMicro,
              Text(
                islamicDate,
                style: MajlisTextTheme().heading5.copyWith(
                  fontWeight: FontWeight.w400,
                  color: MajlisColorTheme().darkred,
                ),
              ),
              SizedBoxes.verticalGargangua,
              UpcomingEventCard(
                title: "Majlis @ Central Park",
                host: "@Sajjad",
                time: "3:45 pm",
                startsIn: "35",
                ontap: () {},
              ),
              SizedBoxes.verticalGargangua,
              Card(
                color: MajlisColorTheme().white,
                child: Column(
                  children: eventProvider.savedEvents?.map((bookmark) {
                    return SavedEventCard(
                      title: bookmark.event.majlisName,
                      host: bookmark.event.maulanaName,
                      time: bookmark.event.time,
                      startsIn: bookmark.event.date,
                      tags: [bookmark.event.address, bookmark.event.language, bookmark.event.gender],
                      ontap: () {},
                    );
                  }).toList() ?? [],
                ),
              ),
            ],
          ),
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
    );
  }
}
