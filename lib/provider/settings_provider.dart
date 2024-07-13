import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:majlisapp/api_manager/dio_client.dart';
import 'package:majlisapp/api_manager/endpoints.dart';

class SignoutProvider extends ChangeNotifier {
  static final SignoutProvider _instance = SignoutProvider._internal();

  factory SignoutProvider() => _instance;

  SignoutProvider._internal();

  final DioClient _client = DioClient();

  String _status = '';

  String get status => _status;

  String _message = '';

  String get message => _message;

  void _notify() {
    notifyListeners();
  }

  // ignore: non_constant_identifier_names
  Future<void> Signout() async {
    try {
      final Response response = await _client.post(
        Endpoints.logout,
      );
      if (response.statusCode == 201) {
        _status = 'success';
        _message = 'Logout successfully';
      } else {
        _status = 'error';
        _message = response.data['message'] ?? 'Failed to logout user';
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
