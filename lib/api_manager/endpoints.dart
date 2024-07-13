class Endpoints {
  Endpoints._();

  // Ports
  static const String serverPort = "5000";

  // Base URL
  static const String baseUrl = "http://192.168.0.106"; // saneha

  // Specific URLs
  static const String serverURL = "https://buildd-majlis-nearby-backend.vercel.app";
  // static const String serverURL = "$baseUrl:$serverPort";

  // receiveTimeout
  static const Duration receiveTimeout = Duration(milliseconds: 15000);

  // connectTimeout
  static const Duration connectionTimeout = Duration(milliseconds: 15000);

  // auth endpoints
  static const String signup = '/api/register';
  static const String login = '/api/login';
  static const String isloggedin= '/api/isLoggedIn';
  static const String logout= '/api/signout';



}
