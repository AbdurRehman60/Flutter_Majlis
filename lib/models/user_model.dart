class UserDetails {
  final String id;

  UserDetails(this.id);
}

class User {
  final UserDetails userDetails;
  final String email;
  final String? password;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? otp;
  final DateTime? otpExpires;
  final String? gender;
  final String? preferredLanguage;
  final String? phoneNumber;
  final String? country;
  final String? state;
  final String? city;
  final String? address;
  final String? postalCode;
  final String? location;
  final String? name;

  User({
    required this.userDetails,
    required this.email,
    this.password,
    required this.createdAt,
    required this.updatedAt,
    this.otp,
    this.otpExpires,
    this.gender,
    this.preferredLanguage,
    this.phoneNumber,
    this.country,
    this.state,
    this.city,
    this.address,
    this.postalCode,
    this.location,
    this.name,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userDetails: UserDetails(json['_id'] as String),
      email: json['email'] as String,
      password: json['password'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      otp: json['otp'] as String?,
      otpExpires: json['otpExpires'] != null
          ? DateTime.parse(json['otpExpires'] as String)
          : null,
      gender: json['gender'] as String?,
      preferredLanguage: json['preferredLanguage'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      country: json['country'] as String?,
      state: json['state'] as String?,
      city: json['city'] as String?,
      address: json['address'] as String?,
      postalCode: json['postalCode'] as String?,
      location: json['location'] as String?,
      name: json['name'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': userDetails.id,
      'email': email,
      'password': password,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'otp': otp,
      'otpExpires': otpExpires?.toIso8601String(),
      'gender': gender,
      'preferredLanguage': preferredLanguage,
      'phoneNumber': phoneNumber,
      'country': country,
      'state': state,
      'city': city,
      'address': address,
      'postalCode': postalCode,
      'location': location,
      'name': name,
    };
  }
}
