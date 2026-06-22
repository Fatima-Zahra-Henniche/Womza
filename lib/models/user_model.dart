class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String phone;
  final String role;
  final String country;
  final String region;
  final String city;
  final String description;
  final String profileImage;

  UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    required this.country,
    required this.region,
    required this.city,
    required this.description,
    required this.profileImage,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      fullName: map['fullName'] ?? '',
      email: map['email'] ?? '',
      phone: map['phone'] ?? '',
      role: map['role'] ?? '',
      country: map['country'] ?? '',
      region: map['region'] ?? '',
      city: map['city'] ?? '',
      description: map['description'] ?? '',
      profileImage: map['profileImage'] ?? '',
    );
  }
}
