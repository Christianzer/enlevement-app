import 'dart:io';
import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<UserEntity> getCurrentUser();
  Future<UserEntity> updateProfile({
    String? firstName,
    String? lastName,
    String? phone,
    File? profilePicture,
  });
  Future<void> updateLocation(double latitude, double longitude);
  Future<void> updateFcmToken(String fcmToken);
  Future<List<UserEntity>> getNearbyUsers(double latitude, double longitude, double radiusKm);
  Future<void> updateProfilePicture(File image);
  Future<void> deleteAccount();
}