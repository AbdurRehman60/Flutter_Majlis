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

  String _status = '';
  String get status => _status;

  String _message = '';
  String get message => _message;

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
        _user = User.fromJson(response.data as Map<String, dynamic>);
        _status = 'success';
        _message = 'User registered successfully';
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
        print(message);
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

}
