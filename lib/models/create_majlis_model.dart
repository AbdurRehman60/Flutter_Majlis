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
  final String? flyerLink;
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
    this.flyerLink,
    required this.country,
    required this.city,
    required this.state,
  });

  Map<String, dynamic> toJson() {
    return {
      'majlisName': majlisName,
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
    return Event(
      majlisName: json['majlisName'] ?? "",
      id: json['_id'] ?? '',
      userId: json['userId'] ?? '',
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
