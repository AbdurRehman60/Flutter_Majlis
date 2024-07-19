class Event {
  // final String name;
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
  final String? userid;

  Event({
    // required this.name,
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
    required this.flyerLink,
  });

  Map<String, dynamic> toJson() {
    return {
      // 'name': name,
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
    };
  }

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      // name: json['name'] ?? "",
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
      flyerLink: json['flyerLink'] ?? '',
    );
  }
}
