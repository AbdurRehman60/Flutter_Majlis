import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../api_manager/dio_client.dart';
import '../api_manager/endpoints.dart';
import '../models/create_majlis_model.dart';
import '../models/save_majlis_model.dart';

class SavedProvider extends ChangeNotifier {
  SavedProvider._internal();

  static final SavedProvider _instance = SavedProvider._internal();

  factory SavedProvider() => _instance;

  final DioClient _client = DioClient();

  final List<BookmarkEvent> _bookmarks = [];

  List<BookmarkEvent> get bookmarks => _bookmarks;

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  String _message = '';

  String get message => _message;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _removeBookmark(String bookmarkId) {
    _bookmarks.removeWhere((bookmark) => bookmark.id == bookmarkId);
    notifyListeners();
  }

  void _setMessage(String message) {
    _message = message;
    notifyListeners();
  }

  void _addBookmark(BookmarkEvent bookmark) {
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
        final newBookmark = BookmarkEvent.fromJson(response.data);
        _addBookmark(newBookmark);
        _setMessage('Bookmark added successfully');
      } else {
        _setMessage(response.data['error'] ?? 'Failed to add bookmark');
      }
    } on DioException catch (e) {
      _setMessage('Network error: ${e.message}');
    } catch (e) {
      print(e);
      _setMessage('An error occurred: ${e.toString()}');
    }

    _setLoading(false);
  }

  Future<void> deleteBookmark(String bookmarkId) async {
    _setLoading(true);

    try {
      final Response response = await _client.delete('${Endpoints.saveMajlis}/$bookmarkId');

      // Log the full response for debugging
      print('Response status: ${response.statusCode}');
      print('Response data: ${response.data}');

      if (response.statusCode == 200) {
        _removeBookmark(bookmarkId);
        _setMessage('Bookmark deleted successfully');
      } else {
        _setMessage(response.data['error'] ?? 'Failed to delete bookmark');
      }
    } on DioException catch (e) {
      _setMessage('Network error: ${e.message}');
    } catch (e) {
      print("this is the deleteb $e");
      _setMessage('An error occurred: ${e.toString()}');
    }

    _setLoading(false);
  }

  void addBookmarkFromModel(Bookmark bookmark) {
    final bookmarkEvent = bookmark.toBookmarkEvent();
    _addBookmark(bookmarkEvent);
  }
}
