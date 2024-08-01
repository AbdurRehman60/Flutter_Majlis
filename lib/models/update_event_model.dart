import 'dart:developer';

class UpdateEvent {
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
  final String? flyerLink;
  final String userId;
  final String name;
  final String country;
  final String city;
  final String state;

  UpdateEvent({
    required this.majlisName,
    required this.id,
    required this.userId,
    required this.name,
    required this.date,
    required this.time,
    required this.maulanaName,
    required this.status,
    required this.language,
    required this.gender,
    required this.address,
    required this.mapCoordinates,
    this.flyerLink,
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
      'name': name,
      'userId': userId,
      'country': country,
      'city': city,
      'state': state,
    };
  }

  factory UpdateEvent.fromJson(Map<String, dynamic> json) {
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
    return UpdateEvent(
      majlisName: json['majlisName'] ?? "",
      id: json['_id'] ?? '',
      userId: userId,
      name: userName,
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      maulanaName: json['maulanaName'] ?? '',
      status: json['status'] ?? '',
      language: json['language'] ?? '',
      gender: json['gender'] ?? '',
      address: json['address'] ?? '',
      mapCoordinates: json['mapCoordinates'] ?? '',
      flyerLink: json['flyerLink'],
      country: json['country'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
    );
  }
}
