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
  final String? userid;
  final String country;
  final String city;
  final String state;

  UpdateEvent({
    required this.majlisName,
    required this.id,
    this.userid,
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
      'userid': userid,
      'country': country,
      'city': city,
      'state': state,
    };
  }

  factory UpdateEvent.fromJson(Map<String, dynamic> json) {
    return UpdateEvent(
      majlisName: json['majlisName'] ?? "",
      id: json['_id'] ?? '',
      userid: json['userid'] ?? '',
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
