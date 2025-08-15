import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:local_auth/local_auth.dart';
import '../../../data/models/auth_model.dart';
import '../../../data/models/user_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_endpoints.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final ApiClient _apiClient;
  final LocalAuthentication _localAuth;
  final SharedPreferences _prefs;

  AuthBloc({
    required ApiClient apiClient,
    required LocalAuthentication localAuth,
    required SharedPreferences prefs,
  })  : _apiClient = apiClient,
        _localAuth = localAuth,
        _prefs = prefs,
        super(const AuthState.initial()) {
    on<AuthCheckRequested>(_onAuthCheckRequested);
    on<AuthLoginRequested>(_onAuthLoginRequested);
    on<AuthRegisterRequested>(_onAuthRegisterRequested);
    on<AuthBiometricLoginRequested>(_onAuthBiometricLoginRequested);
    on<AuthLogoutRequested>(_onAuthLogoutRequested);
    on<AuthTokenRefreshRequested>(_onAuthTokenRefreshRequested);
  }

  Future<void> _onAuthCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      final accessToken = _prefs.getString(AppConstants.authTokenKey);
      final userDataJson = _prefs.getString(AppConstants.userDataKey);

      if (accessToken != null && userDataJson != null) {
        // Check if biometric is enabled and available
        final biometricEnabled = _prefs.getBool(AppConstants.biometricEnabledKey) ?? false;
        if (biometricEnabled && await _localAuth.canCheckBiometrics) {
          emit(const AuthState.biometricRequired());
          return;
        }

        // Verify token with server
        final response = await _apiClient.get(ApiEndpoints.profile);
        final user = UserModel.fromJson(response.data);
        
        emit(AuthState.authenticated(user: user));
      } else {
        emit(const AuthState.unauthenticated());
      }
    } catch (e) {
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> _onAuthLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      final response = await _apiClient.post(
        ApiEndpoints.login,
        data: LoginRequest(
          email: event.email,
          password: event.password,
        ).toJson(),
      );

      final authResponse = AuthResponse.fromJson(response.data);
      
      // Store tokens and user data
      await _prefs.setString(AppConstants.authTokenKey, authResponse.accessToken);
      await _prefs.setString(AppConstants.refreshTokenKey, authResponse.refreshToken);
      await _prefs.setString(AppConstants.userDataKey, authResponse.user.toString());

      emit(AuthState.authenticated(user: authResponse.user));
    } catch (e) {
      emit(AuthState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAuthRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      final response = await _apiClient.post(
        ApiEndpoints.register,
        data: RegisterRequest(
          email: event.email,
          password: event.password,
          firstName: event.firstName,
          lastName: event.lastName,
          phone: event.phone,
        ).toJson(),
      );

      final authResponse = AuthResponse.fromJson(response.data);
      
      // Store tokens and user data
      await _prefs.setString(AppConstants.authTokenKey, authResponse.accessToken);
      await _prefs.setString(AppConstants.refreshTokenKey, authResponse.refreshToken);
      await _prefs.setString(AppConstants.userDataKey, authResponse.user.toString());

      emit(AuthState.authenticated(user: authResponse.user));
    } catch (e) {
      emit(AuthState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAuthBiometricLoginRequested(
    AuthBiometricLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      final isAuthenticated = await _localAuth.authenticate(
        localizedReason: 'Veuillez vous authentifier pour continuer',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (isAuthenticated) {
        // Get stored user data
        final userDataJson = _prefs.getString(AppConstants.userDataKey);
        if (userDataJson != null) {
          final response = await _apiClient.get(ApiEndpoints.profile);
          final user = UserModel.fromJson(response.data);
          emit(AuthState.authenticated(user: user));
        } else {
          emit(const AuthState.unauthenticated());
        }
      } else {
        emit(const AuthState.biometricRequired());
      }
    } catch (e) {
      emit(AuthState.error(message: 'Échec de l\'authentification biométrique'));
    }
  }

  Future<void> _onAuthLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      // Call logout API
      await _apiClient.post(ApiEndpoints.logout);
      
      // Clear local storage
      await _prefs.remove(AppConstants.authTokenKey);
      await _prefs.remove(AppConstants.refreshTokenKey);
      await _prefs.remove(AppConstants.userDataKey);

      emit(const AuthState.unauthenticated());
    } catch (e) {
      // Even if API call fails, clear local data
      await _prefs.remove(AppConstants.authTokenKey);
      await _prefs.remove(AppConstants.refreshTokenKey);
      await _prefs.remove(AppConstants.userDataKey);
      
      emit(const AuthState.unauthenticated());
    }
  }

  Future<void> _onAuthTokenRefreshRequested(
    AuthTokenRefreshRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final refreshToken = _prefs.getString(AppConstants.refreshTokenKey);
      if (refreshToken == null) {
        emit(const AuthState.unauthenticated());
        return;
      }

      final response = await _apiClient.post(
        ApiEndpoints.refresh,
        data: RefreshTokenRequest(refreshToken: refreshToken).toJson(),
      );

      final refreshResponse = RefreshTokenResponse.fromJson(response.data);
      
      // Update stored tokens
      await _prefs.setString(AppConstants.authTokenKey, refreshResponse.accessToken);
      await _prefs.setString(AppConstants.refreshTokenKey, refreshResponse.refreshToken);

      // Get updated user profile
      final userResponse = await _apiClient.get(ApiEndpoints.profile);
      final user = UserModel.fromJson(userResponse.data);
      
      emit(AuthState.authenticated(user: user));
    } catch (e) {
      emit(const AuthState.unauthenticated());
    }
  }

  String _getErrorMessage(dynamic error) {
    // Handle different types of errors and return user-friendly messages
    return 'Une erreur s\'est produite. Veuillez réessayer.';
  }
}