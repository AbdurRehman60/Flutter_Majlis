class User {
  final String id;
  final String email;
  final String? password;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? otp;
  final DateTime? otpExpires;

  User({
    required this.id,
    required this.email,
    this.password,
    required this.createdAt,
    required this.updatedAt,
    this.otp,
    this.otpExpires,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] as String,
      email: json['email'] as String,
      password: json['password'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      otp: json['otp'] as String?,
      otpExpires: json['otpExpires'] != null
          ? DateTime.parse(json['otpExpires'] as String)
          : null,
    );
  }
}
