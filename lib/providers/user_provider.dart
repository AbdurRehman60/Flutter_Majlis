// ignore_for_file: non_constant_identifier_names, deprecated_member_use, unused_element

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:majlisapp/UI/screens/Splash/shared_perfs_helper.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user_model.dart';
import 'package:majlisapp/api_manager/dio_client.dart';
import 'package:majlisapp/api_manager/endpoints.dart';

class UserProvider extends ChangeNotifier {
  factory UserProvider() => _instance;

  UserProvider._internal();

  static final UserProvider _instance = UserProvider._internal();

  final DioClient _client = DioClient();

  User? _user;

  User? get user => _user;

  User? _id;

  User? get id => _id;

  String _status = '';

  String get status => _status;

  String _message = '';
  bool get isGuest => _user == null;

  String get message => _message;

  final bool _isLoading = false;

  bool get isLoading => _isLoading;

  void _notify() {
    notifyListeners();
  }

  void _resetToGuest() {
    _user = null;
    _status = 'guest';
    _message = 'You are now a guest user.';
    _notify();
  }

  Future<void> Signout(String id) async {
    try {
      final Response response =
          await _client.post(Endpoints.logout, data: {'userId': id});

      if (kDebugMode) {
        print('Response data: ${response.data}');
      }
      if (response.statusCode == 200) {
        await SharedPrefsHelper.clearLoginStatus();
        _user = null;
        _status = 'verified';
        _message = 'Logout successfully';
        if (kDebugMode) {
          print('Logout successful');
        }
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to logout user';
        if (kDebugMode) {
          print('Logout failed: $_message');
        }
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> register(String email, String password) async {
    try {
      final Response response = await _client.post(
        Endpoints.signup,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 201) {
        // print(user?.flag);
        _status = 'otp_sent';
        _message = 'OTP sent to your email. Please verify.';
        _id = User(
          userDetails: UserDetails(response.data['userId'] as String),
          email: email,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to register user';
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> verifyOTP(String userId, String otp) async {
    try {
      final Response response = await _client.post(
        Endpoints.verifyOtp,
        data: {
          'userId': userId,
          'otp': otp,
        },
      );

      if (response.statusCode == 200) {
        _user = User.fromJson(response.data['user'] as Map<String, dynamic>);
        _status = 'verified';
        _message = 'User verified successfully';
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to verify OTP';
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> checkLoginStatus() async {
    try {
      final Response response = await _client.get(Endpoints.isLoggedIn);

      if (response.statusCode == 200 && response.data['user'] != null) {
        _user = User.fromJson(response.data['user'] as Map<String, dynamic>);
        _status = 'logged_in';
        _message = response.data['message'];
      } else {
        _user = null;
        _status = 'logged_out';
        _message = response.data['message'];
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> updateUser(
      String id, Map<String, dynamic> updatedUserData) async {
    if (_user == null) {
      _status = 'error';
      _message = 'User not logged in';
      _notify();
      return;
    }
    try {
      final Response response = await _client.patch(
        Endpoints.updateUser(id),
        data: updatedUserData,
      );

      if (response.statusCode == 200) {
        _user = User.fromJson(response.data as Map<String, dynamic>);
        _status = 'success';
        _message = 'User updated successfully';
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to update user';
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> requestPasswordReset(String email) async {
    try {
      final Response response = await _client.post(
        Endpoints.resetPasswordRequest,
        data: {
          'email': email,
        },
      );

      if (response.statusCode == 200) {
        _status = 'otp_sent';
        _message = 'OTP sent to your email. Please verify.';
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to send OTP';
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> resetPassword(
      String email, String otp, String newPassword) async {
    _notify();
    try {
      final Response response = await _client.post(
        Endpoints.resetPassword,
        data: {
          'email': email,
          'otp': otp,
          'newPassword': newPassword,
        },
      );

      if (response.statusCode == 200) {
        _status = 'success';
        _message = 'Password reset successfully';
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to reset password';
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> launchWhatsap() async {
    await whatsapp();
  }

  Future<void> launchEmail() async {
    await sendEmail();
  }

  Future<void> DeleteUser(String id) async {
    try {
      final Response response =
          await _client.delete(Endpoints.deleteuseracc(id));

      if (response.statusCode == 200) {
        _status = 'Deleted';
        _message = 'Account Deleted successfully';
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to delete Account';
        if (kDebugMode) {
          print('Error: ${response.data}');
        }
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> getUserData(String id) async {
    if (_user == null) {
      _status = 'error';
      _message = 'User not logged in';
      _notify();
      return;
    }

    try {
      final Response response = await _client.get(
        Endpoints.getuserdata(id),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        _user = User.fromJson(data['user']);
        _status = 'success';
        _message = 'User data retrieved successfully';
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to retrive user';
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  Future<void> login(String email, String password) async {
    try {
      final Response response = await _client.post(
        Endpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        _user = User.fromJson(response.data['user'] as Map<String, dynamic>);
        _status = 'success';
        _message = 'User logged in successfully';
        await SharedPrefsHelper.saveLoginStatus(true); // Save login status
        await SharedPrefsHelper.saveUserDetails(
            _user!.toJson()); // Save user details
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to log in user';
      }
    } on DioException catch (e) {
      _status = 'error';
      _message = 'Network error: ${e.message}';
    } catch (e) {
      _status = 'error';
      _message = 'An error occurred: ${e.toString()}';
    }
    _notify();
  }

  void setUser(User user) {
    _user = user;
    _notify();
  }

  Future<void> whatsapp() async {
    String contact = "+14693964939";
    String text = 'Hi, I need assistance';
    String androidUrl = "whatsapp://send?phone=$contact&text=$text";
    String iosUrl = "https://wa.me/$contact?text=${Uri.encodeComponent(text)}";

    String webUrl = 'https://api.whatsapp.com/send/?phone=$contact&text=hi';

    try {
      if (Platform.isIOS) {
        if (await canLaunch(iosUrl)) {
          await launch(iosUrl);
        } else {
          throw 'Could not launch iOS URL';
        }
      } else {
        if (await canLaunch(androidUrl)) {
          await launch(androidUrl);
        } else {
          throw 'Could not launch Android URL';
        }
      }
    } catch (e) {
      await launch(webUrl, forceSafariVC: false, forceWebView: false);
    }
  }

  Future<void> sendEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'majlisnearbyofficial@gmail.com',
      queryParameters: {'subject': 'Support Request', 'body': 'Hi,'},
    );

    if (await canLaunch(emailLaunchUri.toString())) {
      await launch(emailLaunchUri.toString());
    } else {
      throw 'Could not launch email client';
    }
  }
}
