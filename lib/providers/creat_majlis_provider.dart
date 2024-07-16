import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../api_manager/dio_client.dart';
import '../api_manager/endpoints.dart';
import '../models/create_majlis_model.dart';

class EventProvider with ChangeNotifier {
  final DioClient _dioClient = DioClient();

  Future<void> createEvent(Event event, String flyerPath) async {
    final Map<String, dynamic> eventData = event.toJson();
    FormData formData = FormData.fromMap(eventData);

    if (flyerPath.isNotEmpty) {
      formData.files.add(
        MapEntry(
          'flyerLink',
          await MultipartFile.fromFile(flyerPath, filename: 'flyer.jpg'),
        ),
      );
    }

    try {
      // Print the request data
      debugPrint('*** Request Data ***');
      for (var field in formData.fields) {
        debugPrint('${field.key}: ${field.value}');
      }
      for (var file in formData.files) {
        debugPrint('${file.key}: ${file.value.filename}');
      }

      final response = await _dioClient.post(
        Endpoints.CreateMajlis,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      // Print the response
      debugPrint('*** Response ***');
      debugPrint('statusCode: ${response.statusCode}');
      debugPrint('headers: ${response.headers}');
      debugPrint('data: ${response.data}');

      if (response.statusCode == 201) {
        notifyListeners();
      } else {
        throw Exception('Failed to create event');
      }
    } catch (error) {
      if (error is DioException) {
        debugPrint('*** DioError ***');
        debugPrint('uri: ${error.requestOptions.uri}');
        debugPrint('statusCode: ${error.response?.statusCode}');
        debugPrint('headers: ${error.response?.headers}');
        debugPrint('data: ${error.response?.data}');
      } else {
        debugPrint('*** Unknown Error ***');
        debugPrint(error.toString());
      }
      rethrow;
    }
  }

  List<Event>? _events;
  Event? _singleEvent;

  List<Event>? get events => _events;
  Event? get singleEvent => _singleEvent;

  Future<void> fetchAllEvents() async {
    try {
      final response = await _dioClient.get(Endpoints.getAllEvents);
      if (response.statusCode == 200) {
        _events = (response.data as List).map((event) => Event.fromJson(event)).toList();
        notifyListeners();
      } else {
        throw Exception('Failed to fetch events');
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<void> fetchEventById(String id) async {
    try {
      final response = await _dioClient.get(Endpoints.getEventByID(id));
      if (response.statusCode == 200) {
        _singleEvent = Event.fromJson(response.data);
        notifyListeners();
      } else {
        throw Exception('Failed to fetch event');
      }
    } catch (error) {
      rethrow;
    }
  }
}