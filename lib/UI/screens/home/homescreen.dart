import 'package:flutter_svg/svg.dart';
import 'package:jhijri/_src/_jHijri.dart';
import 'package:majlisapp/UI/Widgets/custom_button.dart';
import 'package:majlisapp/UI/screens/Creat_Majlis/creat_majlis_screen.dart';
import 'package:majlisapp/UI/screens/home/widgets/saved_card.dart';
import 'package:majlisapp/UI/screens/home/widgets/upcoming_card.dart';
import 'package:majlisapp/constants/constants_export.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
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
    String islamicDate = '$islamicMonth $islamicDay, $islamicYear AH';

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
                    'Hi, Shahzad!',
                    style: MajlisTextTheme().heading1.copyWith(
                          fontWeight: FontWeight.w800,
                          color: MajlisColorTheme().darkred,
                        ),
                  ),
                  InkWell(
                    onTap: () {},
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
                  children: [
                    SavedEventCard(
                      title: "Majlis @ Central Park",
                      host: "@Sajjad",
                      time: "3:45 pm",
                      startsIn: "35",
                      tags: const ['NEW YORK', 'URDU', 'MAULANA XYZ'],
                      ontap: () {},
                    ),
                    SavedEventCard(
                      title: "Majlis @ Downtown Brooklyn",
                      host: "@Sajjad",
                      time: "3:45 pm",
                      startsIn: "2 hours, 31 ",
                      tags: const ['NEW YORK', 'URDU', 'MAULANA XYZ'],
                      ontap: () {},
                    ),

                    CustomButton(text: "Create", color: MajlisColorTheme().darkred, onPressed: (){
                     Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>const CreatMajlisScreen(),
                        ),
                      );}, width: 120)
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
