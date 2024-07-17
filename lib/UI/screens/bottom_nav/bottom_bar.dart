import 'package:majlisapp/constants/constants_export.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final Function() navigateToDashboard;
  final Function() navigateToAllMajalis;
  final Function() navigateToSettings;

  const BottomNavigationBarWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.navigateToDashboard,
    required this.navigateToAllMajalis,
    required this.navigateToSettings,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:  const BoxDecoration(
        color: Color.fromARGB(153, 255, 255, 255),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.0),
          topRight: Radius.circular(25.0),
        ),

      ),
      child: SizedBox(
        height: 60,
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: currentIndex,
          onTap: (index) {
            onTap(index);
            switch (index) {
              case 0:
                navigateToDashboard();
                break;
              case 1:
                navigateToAllMajalis();
                break;
              case 2:
                navigateToSettings();
                break;
            }
          },
          selectedItemColor: currentIndex == 0 ? MajlisColorTheme().richerred : MajlisColorTheme().darkred,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home_filled,
                color: currentIndex == 0 ? MajlisColorTheme().richerred: Colors.grey, // Active icon color for Dashboard
              ),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.manage_search_outlined,
                color: currentIndex == 1 ? MajlisColorTheme().richerred : Colors.grey,
              ),
              label: 'All Majalis',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.settings,
                color: currentIndex == 2 ? MajlisColorTheme().richerred : Colors.grey,
              ),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
