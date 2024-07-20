import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../api_manager/dio_client.dart';
import '../api_manager/endpoints.dart';
import '../models/save_majlis_model.dart';

class SavedProvider extends ChangeNotifier {
  SavedProvider._internal();

  static final SavedProvider _instance = SavedProvider._internal();

  factory SavedProvider() => _instance;

  final DioClient _client = DioClient();

  final List<Bookmark> _bookmarks = [];

  List<Bookmark> get bookmarks => _bookmarks;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String _message = '';

  String get message => _message;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setMessage(String message) {
    _message = message;
    notifyListeners();
  }

  void _addBookmark(Bookmark bookmark) {
    _bookmarks.add(bookmark);
    notifyListeners();
  }

  Future<void> addBookmark(String userId, String eventId) async {
    _setLoading(true);

    try {
      final Response response = await _client.post(
        Endpoints.saveMajlis,
        data: {
          'userId': userId,
          'eventId': eventId,
        },
      );

      if (response.statusCode == 201) {
        final newBookmark = Bookmark.fromJson(response.data);
        _addBookmark(newBookmark);
        _setMessage('Bookmark added successfully');
      } else {
        _setMessage(response.data['error'] ?? 'Failed to add bookmark');
      }
    } on DioException catch (e) {
      _setMessage('Network error: ${e.message}');
    } catch (e) {
      _setMessage('An error occurred: ${e.toString()}');
    }

    _setLoading(false);
  }
}
