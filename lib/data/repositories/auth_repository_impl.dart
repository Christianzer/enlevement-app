import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_datasource.dart';
import '../models/auth_model.dart';
import '../models/user_model.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/network_exception.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource _authDataSource;
  final SharedPreferences _prefs;
  final LocalAuthentication _localAuth;

  AuthRepositoryImpl({
    required AuthDataSource authDataSource,
    required SharedPreferences prefs,
    required LocalAuthentication localAuth,
  })  : _authDataSource = authDataSource,
        _prefs = prefs,
        _localAuth = localAuth;

  @override
  Future<UserEntity> login(String email, String password) async {
    try {
      final request = LoginRequest(email: email, password: password);
      final response = await _authDataSource.login(request);
      
      await saveUserSession(
        _userModelToEntity(response.user),
        response.accessToken,
        response.refreshToken,
      );
      
      return _userModelToEntity(response.user);
    } catch (e) {
      throw NetworkException(message: 'Erreur de connexion: ${e.toString()}');
    }
  }

  @override
  Future<UserEntity> register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
  }) async {
    try {
      final request = RegisterRequest(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
      );
      final response = await _authDataSource.register(request);
      
      await saveUserSession(
        _userModelToEntity(response.user),
        response.accessToken,
        response.refreshToken,
      );
      
      return _userModelToEntity(response.user);
    } catch (e) {
      throw NetworkException(message: 'Erreur d\'inscription: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _authDataSource.logout();
    } catch (e) {
      // Continue même si l'API échoue
    } finally {
      await clearUserSession();
    }
  }

  @override
  Future<UserEntity> getCurrentUser() async {
    try {
      final userModel = await _authDataSource.getProfile();
      return _userModelToEntity(userModel);
    } catch (e) {
      throw NetworkException(message: 'Erreur de récupération du profil: ${e.toString()}');
    }
  }

  @override
  Future<bool> refreshToken() async {
    try {
      final refreshToken = _prefs.getString(AppConstants.refreshTokenKey);
      if (refreshToken == null) return false;

      final request = RefreshTokenRequest(refreshToken: refreshToken);
      final response = await _authDataSource.refreshToken(request);
      
      await _prefs.setString(AppConstants.authTokenKey, response.accessToken);
      await _prefs.setString(AppConstants.refreshTokenKey, response.refreshToken);
      
      return true;
    } catch (e) {
      await clearUserSession();
      return false;
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = _prefs.getString(AppConstants.authTokenKey);
    return token != null;
  }

  @override
  Future<void> saveUserSession(UserEntity user, String accessToken, String refreshToken) async {
    await _prefs.setString(AppConstants.authTokenKey, accessToken);
    await _prefs.setString(AppConstants.refreshTokenKey, refreshToken);
    await _prefs.setString(AppConstants.userDataKey, user.id);
  }

  @override
  Future<void> clearUserSession() async {
    await _prefs.remove(AppConstants.authTokenKey);
    await _prefs.remove(AppConstants.refreshTokenKey);
    await _prefs.remove(AppConstants.userDataKey);
    await _prefs.remove(AppConstants.biometricEnabledKey);
  }

  @override
  Future<bool> authenticateWithBiometrics() async {
    try {
      if (!await isBiometricAvailable()) return false;
      
      return await _localAuth.authenticate(
        localizedReason: 'Veuillez vous authentifier pour continuer',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> isBiometricAvailable() async {
    try {
      final isAvailable = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();
      final availableBiometrics = await _localAuth.getAvailableBiometrics();
      
      return isAvailable && isDeviceSupported && availableBiometrics.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<void> enableBiometricAuth() async {
    await _prefs.setBool(AppConstants.biometricEnabledKey, true);
  }

  @override
  Future<void> disableBiometricAuth() async {
    await _prefs.setBool(AppConstants.biometricEnabledKey, false);
  }

  UserEntity _userModelToEntity(UserModel model) {
    return UserEntity(
      id: model.id,
      email: model.email,
      firstName: model.firstName,
      lastName: model.lastName,
      phone: model.phone,
      profilePicture: model.profilePicture,
      isAdmin: model.isAdmin,
      isModerator: model.isModerator,
      isActive: model.isActive,
      latitude: model.latitude,
      longitude: model.longitude,
      fcmToken: model.fcmToken,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }
}