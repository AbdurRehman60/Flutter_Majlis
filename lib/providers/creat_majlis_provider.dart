import 'package:dio/dio.dart';
import '../api_manager/dio_client.dart';
import '../api_manager/endpoints.dart';
import '../constants/constants_export.dart';
import '../models/create_majlis_model.dart';
import '../models/update_event_model.dart';

class EventProvider with ChangeNotifier {
  final DioClient _dioClient = DioClient();

  Event? _id;

  Event? get id => _id;

  List<Event>? _events;
  List<Event>? _filteredEvents;
  Event? _singleEvent;

  List<Event>? get events => _filteredEvents;
  Event? get singleEvent => _singleEvent;

  List<Event>? _myEvents;
  List<Event>? _filteredMyEvents;
  List<Event>? get myEvents => _myEvents;
  List<Event>? get filteredMyEvents => _filteredMyEvents;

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
      final response = await _dioClient.post(
        Endpoints.createMajlis,
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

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
          List<Event> events =
          data.map((event) => Event.fromJson(event)).toList();
          for (var event in events) {
            print(event.id);
          }

          _events = events;
          _filteredEvents = events;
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

  Future<void> fetchMyMajlis(String userId) async {
    try {
      final response = await Dio().get(
        'https://buildd-majlis-nearby-backend.vercel.app/api/events/user/$userId',
        options: Options(
          sendTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
        ),
      );

      var jsonResponse = response.data;

      if (jsonResponse is Map<String, dynamic> &&
          jsonResponse['statusCode'] == 200) {
        if (jsonResponse['data'] is List) {
          List<dynamic> data = jsonResponse['data'];
          List<Event> events =
          data.map((event) => Event.fromJson(event)).toList();
          _myEvents = events;
          _filteredMyEvents = events;
          notifyListeners();
        } else {
          throw Exception('Unexpected response format: data is not a list');
        }
      } else {
        throw Exception('Failed to fetch events: ${jsonResponse['message']}');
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

  void filterEvents(String query) {
    if (query.isEmpty) {
      _filteredEvents = _events;
    } else {
      _filteredEvents = _events?.where((event) {
        return event.address.toLowerCase().contains(query.toLowerCase()) ||
            event.maulanaName.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  void filterMyEvents(String query) {
    if (query.isEmpty) {
      _filteredMyEvents = _myEvents;
    } else {
      _filteredMyEvents = _myEvents?.where((event) {
        return event.address.toLowerCase().contains(query.toLowerCase()) ||
            event.maulanaName.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    notifyListeners();
  }

  Future<void> updateEvent(UpdateEvent event, String flyerPath, String userId) async {
    final Map<String, dynamic> updates = event.toJson();
    FormData formData = FormData.fromMap(updates);

    if (flyerPath.isNotEmpty) {
      formData.files.add(
        MapEntry(
          'flyerLink',
          await MultipartFile.fromFile(flyerPath, filename: 'flyer.jpg'),
        ),
      );
    }

    try {
      final response = await _dioClient.patch(
        Endpoints.updateEvent(event.id),
        data: formData,
        options: Options(contentType: 'multipart/form-data'),
      );

      if (response.statusCode == 200) {
        int index = _events?.indexWhere((e) => e.id == event.id) ?? -1;
        if (index != -1) {
          _events?[index] = Event.fromJson(response.data);
          _filteredEvents = _events;
        }

        index = _myEvents?.indexWhere((e) => e.id == event.id) ?? -1;
        if (index != -1) {
          _myEvents?[index] = Event.fromJson(response.data);
          _filteredMyEvents = _myEvents;
        }

        notifyListeners();
      } else {
        throw Exception('Failed to update event');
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