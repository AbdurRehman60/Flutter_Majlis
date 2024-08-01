// ignore_for_file: non_constant_identifier_names

class Endpoints {
  Endpoints._();

  // Ports
  static const String serverPort = "5000";

  // Base URL
  static const String baseUrl = "http://192.168.0.106"; // saneha

  // Specific URLs
  static const String serverURL =
      "https://buildd-majlis-nearby-backend.vercel.app";

  // static const String serverURL = "$baseUrl:$serverPort";

  // receiveTimeout
  static const Duration receiveTimeout = Duration(milliseconds: 15000);

  // connectTimeout
  static const Duration connectionTimeout = Duration(milliseconds: 15000);

  // auth endpoints
  static const String signup = '/api/register';
  static const String login = '/api/login';
  static const String isLoggedIn = '/api/isLoggedIn';
  static const String logout = '/api/signout';
  static const String verifyOtp = '/api/verify-otp';

  static String updateUser(String id) => '/api/users/$id';
  static const String resetPasswordRequest = '/api/request-password-reset';
  static const String resetPassword = '/api/reset-password';

  //events
  static const String createMajlis =
      'https://buildd-majlis-nearby-backend.vercel.app/api/events';
  static const String getAllEvents = '/api/events';

  static String getEventByID(String id) => '/api/events/$id';

  static String myMajlis(String userId) => '/api/events/user/$userId';

  static String updateEvent(String userid) => '/api/events/$userid';
  static String deleteEvent(String Id) => '/api/events/$Id';


  static String deleteuseracc(String id) => '/api/users/$id';
  static String userupdatedata(String id) => '/api/users/$id';
  static String getuserdata(String id) => '/api/users/$id';

  //bookmarks a majlis
  static String saveMajlis = 'https://buildd-majlis-nearby-backend.vercel.app/api/bookmarks';

  static String fetchAllSavedMajlis(String userId) => 'https://buildd-majlis-nearby-backend.vercel.app/api/bookmarks/user/$userId';

}
