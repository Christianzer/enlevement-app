import 'dart:io';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> login(String email, String password);
  Future<UserEntity> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
  });
  Future<void> logout();
  Future<UserEntity> getCurrentUser();
  Future<bool> refreshToken();
  Future<bool> isLoggedIn();
  Future<void> saveUserSession(UserEntity user, String accessToken, String refreshToken);
  Future<void> clearUserSession();
  Future<bool> authenticateWithBiometrics();
  Future<bool> isBiometricAvailable();
  Future<void> enableBiometricAuth();
  Future<void> disableBiometricAuth();
}