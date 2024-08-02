import 'package:majlisapp/models/save_majlis_model.dart';
import 'dart:developer';


class Event {
  final String majlisName;
  final String id;
  final String date;
  final String time;
  final String maulanaName;
  final String status;
  final String language;
  final String gender;
  final String address;
  final String mapCoordinates;
  final String flyerLink;
  final String userId;
  final String name;
  final String country;
  final String city;
  final String state;
  final String? rejectionReason;

  Event({
    this.rejectionReason,
    required this.userId,
    required this.name,
    required this.majlisName,
    required this.id,
    required this.date,
    required this.time,
    required this.maulanaName,
    required this.status,
    required this.language,
    required this.gender,
    required this.address,
    required this.mapCoordinates,
    required this.flyerLink,
    required this.country,
    required this.city,
    required this.state,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    log('Parsing Event from JSON: $json');

    if (json.isEmpty) {
      throw ArgumentError('Invalid JSON data for Event');
    }

    final user = json['user'];
    String userId = '';
    String userName = '';

    if (user is Map<String, dynamic>) {
      if (user['id'] is Map<String, dynamic>) {
        userId = user['id']['_id'] as String? ?? '';
      } else if (user['id'] is String) {
        userId = user['id'];
      }
      userName = user['name'] as String? ?? '';
    } else if (user is String) {
      userId = user;
      userName = '';
    } else {
      log('Unexpected type for user: ${user.runtimeType}');
    }

    return Event(
      rejectionReason: json['rejectionReason'] as String? ?? '',
      majlisName: json['majlisName'] as String? ?? '',
      userId: userId,
      name: userName,
      id: json['_id'] as String,
      date: json['date'] as String? ?? '',
      time: json['time'] as String? ?? '',
      maulanaName: json['maulanaName'] as String? ?? '',
      status: json['status'] as String? ?? '',
      language: json['language'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      address: json['address'] as String? ?? '',
      mapCoordinates: json['mapCoordinates'] as String? ?? '',
      flyerLink: json['flyerLink'] as String? ?? '',
      country: json['country'] as String? ?? '',
      city: json['city'] as String? ?? '',
      state: json['state'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'majlisName': majlisName,
      'id': id,
      'date': date,
      'time': time,
      'maulanaName': maulanaName,
      'status': status,
      'language': language,
      'gender': gender,
      'address': address,
      'mapCoordinates': mapCoordinates,
      'flyerLink': flyerLink,
      'userId': userId,
      'country': country,
      'city': city,
      'state': state,
    };
  }
}

class Bookmark {
  final String id;
  final String userId;
  final Event event;
  final DateTime createdAt;
  final DateTime updatedAt;

  Bookmark({
    required this.id,
    required this.userId,
    required this.event,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Bookmark.fromJson(Map<String, dynamic> json) {
    if (json.isEmpty) {
      throw ArgumentError('Invalid JSON data for Bookmark');
    }

    return Bookmark(
      id: json['_id'] as String? ?? '',
      userId: json['user'] as String? ?? '',
      event: Event.fromJson(json['event'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': userId,
      'event': event.toJson(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  BookmarkEvent toBookmarkEvent() {
    return BookmarkEvent(
      id: id,
      userId: userId,
      eventId: event.id ?? '',
    );
  }
}

// File path: lib/models/create_majlis_model.dart
class UpcomingSavedBookmark {
  final String id;
  final String userId;
  final String name;
  final String maulanaName;
  final String majlisName;
  final String time;
  final String date;
  final String address;
  final String language;
  final String gender;
  final String flyerLink;

  UpcomingSavedBookmark({
    required this.id,
    required this.userId,
    required this.name,
    required this.majlisName,
    required this.date,
    required this.time,
    required this.maulanaName,
    required this.address,
    required this.language,
    required this.gender,
    required this.flyerLink,
  });

  factory UpcomingSavedBookmark.fromJson(Map<String, dynamic> json) {
    if (json.isEmpty) {
      throw ArgumentError('Invalid JSON data for Bookmark');
    }

    final user = json['user'];
    String userId = '';
    String userName = '';

    if (user is Map<String, dynamic>) {
      userId = user['_id'] as String? ?? '';
      userName = user['name'] as String? ?? '';
    } else if (user is String) {
      userId = user;
    } else {
      throw ArgumentError('Unexpected type for user: ${user.runtimeType}');
    }

    return UpcomingSavedBookmark(
      id: json['_id'] as String? ?? '',
      userId: userId,
      name: userName,
      date: json['date'] as String? ?? '',
      time: json['time'] as String? ?? '',
      language: json['language'] as String? ?? '',
      gender: json['gender'] as String? ?? '',
      address: json['address'] as String? ?? '',
      majlisName: json['majlisName'] as String? ?? '',
      maulanaName: json['maulanaName'] as String? ?? '',
      flyerLink: json['flyerLink'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': {
        '_id': userId,
        'name': name,
      },
      'date': date,
      'time': time,
      'maulanaName': maulanaName,
      'language': language,
      'gender': gender,
      'address': address,
      'majlisName': majlisName,
      'flyerLink': flyerLink,
    };
  }
}




