import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String email,
    required String firstName,
    required String lastName,
    required String phone,
    String? profilePicture,
    String? role,
    bool? isActive,
    bool? isVerified,
    String? fcmToken,
    LocationModel? location,
    List<EmergencyContactModel>? emergencyContacts,
    UserPreferencesModel? preferences,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastSeen,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}

@freezed
class LocationModel with _$LocationModel {
  const factory LocationModel({
    required double latitude,
    required double longitude,
    String? address,
    String? city,
    String? country,
    DateTime? updatedAt,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);
}

@freezed
class EmergencyContactModel with _$EmergencyContactModel {
  const factory EmergencyContactModel({
    required String id,
    required String name,
    required String phone,
    String? relationship,
    bool? isPrimary,
  }) = _EmergencyContactModel;

  factory EmergencyContactModel.fromJson(Map<String, dynamic> json) =>
      _$EmergencyContactModelFromJson(json);
}

@freezed
class UserPreferencesModel with _$UserPreferencesModel {
  const factory UserPreferencesModel({
    @Default(true) bool notificationsEnabled,
    @Default(true) bool locationEnabled,
    @Default(false) bool darkMode,
    @Default('fr') String language,
    @Default(false) bool biometricEnabled,
    @Default(10000.0) double alertRadius,
    List<String>? preferredAlertTypes,
  }) = _UserPreferencesModel;

  factory UserPreferencesModel.fromJson(Map<String, dynamic> json) =>
      _$UserPreferencesModelFromJson(json);
}