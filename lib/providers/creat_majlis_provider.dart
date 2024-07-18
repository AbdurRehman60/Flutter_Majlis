import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import '../api_manager/dio_client.dart';
import '../api_manager/endpoints.dart';
import '../models/create_majlis_model.dart';

class EventProvider with ChangeNotifier {
  final DioClient _dioClient = DioClient();

  List<Event>? _events;
  Event? _singleEvent;

  List<Event>? get events => _events;

  Event? get singleEvent => _singleEvent;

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

  Future<List<Event>> fetchAllEvents() async {
    try {
      final response = await Dio()
          .get('https://buildd-majlis-nearby-backend.vercel.app/api/events');
      var jsonResponse = response.data;

      if (jsonResponse is Map<String, dynamic> &&
          jsonResponse['statusCode'] == 200) {
        if (jsonResponse['data'] is List) {
          List<dynamic> data = jsonResponse['data'];
          print(jsonResponse);

          List<Event> events =
              data.map((event) => Event.fromJson(event)).toList();

          events.forEach((event) => print(event.maulanaName));

          _events = events;
          notifyListeners();

          return events;
        } else {
          throw Exception(
              'Unexpected response format: missing data key or data is not a list');
        }
      } else {
        throw Exception(
            'Failed to load events: unexpected response format or status code not 200');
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

  Future<void> fetchEventById(String id) async {
    try {
      final response = await _dioClient.get(Endpoints.getEventByID(id));
      if (response.statusCode == 200 && response.data is Map<String, dynamic>) {
        _singleEvent = Event.fromJson(response.data);
        notifyListeners();
      } else {
        throw Exception('Failed to fetch event: unexpected response format');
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
}
