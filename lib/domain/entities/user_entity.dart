import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String phone;
  final String? profilePicture;
  final bool isAdmin;
  final bool isModerator;
  final bool isActive;
  final double? latitude;
  final double? longitude;
  final String? fcmToken;
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserEntity({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.phone,
    this.profilePicture,
    required this.isAdmin,
    required this.isModerator,
    required this.isActive,
    this.latitude,
    this.longitude,
    this.fcmToken,
    required this.createdAt,
    required this.updatedAt,
  });

  String get fullName => '$firstName $lastName';

  bool get hasLocation => latitude != null && longitude != null;

  @override
  List<Object?> get props => [
        id,
        email,
        firstName,
        lastName,
        phone,
        profilePicture,
        isAdmin,
        isModerator,
        isActive,
        latitude,
        longitude,
        fcmToken,
        createdAt,
        updatedAt,
      ];
}