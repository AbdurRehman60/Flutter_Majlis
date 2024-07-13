import 'package:majlisapp/UI/Widgets/searchbar.dart';
import 'package:majlisapp/UI/screens/All_Majlis/widgets/bottom_model_sheet.dart';
import 'package:majlisapp/UI/screens/All_Majlis/widgets/majlis_card.dart';
import 'package:majlisapp/UI/screens/Creat_Majlis/creat_majlis_screen.dart';
import 'package:majlisapp/constants/constants_export.dart';

class AllMajlisScreen extends StatefulWidget {
  const AllMajlisScreen({super.key});

  @override
  State<AllMajlisScreen> createState() => _AllMajlisScreenState();
}

class _AllMajlisScreenState extends State<AllMajlisScreen> {
  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return const BottomSheetContent();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: MajlisColorTheme().tracesofember,
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 82, horizontal: 23),
            child: Column(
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
                    const CustomSearchBar(),
                    InkWell(
                      onTap: () => _showBottomSheet(context),
                      child: Stack(
                        children: [
                          Container(
                            width: 100, // adjust the size as needed
                            height: 40,
                            decoration: BoxDecoration(
                              color: MajlisColorTheme().richerred,
                              shape: BoxShape.rectangle,
                              border: Border.all(
                                  color: MajlisColorTheme().richerred,
                                  width: 2),
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(8)),
                            ),
                            child: const Center(
                              child: Text(
                                'Filters',
                                style: TextStyle(
                                  fontSize: 17,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const Positioned(
                            top: 7,
                            left: 3,
                            child: Icon(
                              Icons.filter_list_alt,
                              size: 24,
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
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TabBar(
                    indicator: BoxDecoration(
                      color: MajlisColorTheme().darkred,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    labelColor: MajlisColorTheme().white,
                    unselectedLabelColor: MajlisColorTheme().darkred,
                    indicatorSize: TabBarIndicatorSize.tab,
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
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  'Saturday, July 7 2024',
                                  style: MajlisTextTheme().heading6.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: MajlisColorTheme().darkred,
                                      ),
                                ),
                              ],
                            ),
                            const EventCard(
                              title: 'Majlis @ Islamic Institute of NY',
                              time: '3:45 pm',
                              speaker: 'Maulana ABC',
                              language: 'Urdu',
                            ),
                            const EventCard(
                              title: 'Majlis @ Islamic Institute of NY',
                              time: '3:45 pm',
                              speaker: 'Maulana ABC',
                              language: 'Urdu',
                            ),
                            const EventCard(
                              title: 'Majlis @ Islamic Institute of NY',
                              time: '3:45 pm',
                              speaker: 'Maulana ABC',
                              language: 'Urdu',
                            ),
                          ],
                        ),
                      ),
                      const Center(child: Text('My Majalis Content')),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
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
