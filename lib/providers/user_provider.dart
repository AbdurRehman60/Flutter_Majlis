import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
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

  String get message => _message;

  final bool _isLoading = false;

  bool get isLoading => _isLoading;

  void _notify() {
    notifyListeners();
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
        _status = 'otp_sent';
        _message = 'OTP sent to your email. Please verify.';
        _id = User(
          id: response.data['userId'] as String,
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
}
