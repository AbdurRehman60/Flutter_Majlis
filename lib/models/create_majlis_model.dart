import 'package:majlisapp/models/save_majlis_model.dart';

class Event {
  final String majlisName;
  final String? id;
  final String date;
  final String time;
  final String maulanaName;
  final String status;
  final String language;
  final String gender;
  final String address;
  final String mapCoordinates;
  final String flyerLink;
  final String? userId;
  final String country;
  final String city;
  final String state;

  Event({
    required this.majlisName,
    this.id,
    this.userId,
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

  Map<String, dynamic> toJson() {
    return {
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

  factory Event.fromJson(Map<String, dynamic> json) {
    if (json.isEmpty) {
      throw ArgumentError('Invalid JSON data for Event');
    }
    return Event(
      majlisName: json['majlisName'] ?? '',
      id: json['_id'],
      userId: json['userId'],
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      maulanaName: json['maulanaName'] ?? '',
      status: json['status'] ?? '',
      language: json['language'] ?? '',
      gender: json['gender'] ?? '',
      address: json['address'] ?? '',
      mapCoordinates: json['mapCoordinates'] ?? '',
      flyerLink: json['flyerLink'] ?? '',
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
    );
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
      id: json['_id'],
      userId: json['user'],
      event: Event.fromJson(json['event']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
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



class UpcomingSavedBookmark {
  final String id;
  final String userId;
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

    return UpcomingSavedBookmark(
      id: json['_id'],
      userId: json['user'],
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      language: json['language'] ?? '',
      gender: json['gender'] ?? '',
      address: json['address'] ?? '',
      majlisName: json['majlisName'] ?? '',
      maulanaName: json['maulanaName'] ?? '',
      flyerLink: json['flyerLink'] ?? '',
    );


  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'user': userId,
      'date': date,
      'time': time,
      'maulanaName': maulanaName,
      'language': language,
      'gender': gender,
      'address': address,
      'majslisName': majlisName,
      'flyerLink': flyerLink,

    };
  }
}
