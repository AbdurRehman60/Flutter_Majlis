import 'package:majlisapp/UI/screens/Splash/shared_perfs_helper.dart';
import 'package:majlisapp/constants/constants_export.dart';
import 'package:provider/provider.dart';
import '../../../providers/user_provider.dart';
import '../Authentication/onboarding/onboarding.dart';
import '../../../models/user_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    final bool isLoggedIn = await SharedPrefsHelper.getLoginStatus();
    final userDetails = await SharedPrefsHelper.getUserDetails();

    Timer(const Duration(seconds: 3), () {
      if (isLoggedIn && userDetails != null) {
        final userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.setUser(User.fromJson(userDetails));
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const Onboarding(),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Image.asset(MajlisAssets.majlisapplogo),
      ),
    );
  }
}
