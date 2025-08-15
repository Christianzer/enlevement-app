import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import '../constants/api_endpoints.dart';
import '../constants/app_constants.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    // Skip auth for login/register endpoints
    if (_isAuthEndpoint(options.path)) {
      return handler.next(options);
    }

    final prefs = await SharedPreferences.getInstance();
    final accessToken = prefs.getString(AppConstants.authTokenKey);

    if (accessToken != null) {
      // Check if token is expired
      if (JwtDecoder.isExpired(accessToken)) {
        // Try to refresh token
        final refreshed = await _refreshToken();
        if (refreshed) {
          final newToken = prefs.getString(AppConstants.authTokenKey);
          options.headers['Authorization'] = 'Bearer $newToken';
        } else {
          // Redirect to login
          await _logout();
          return handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.unknown,
              error: 'Token expired and refresh failed',
            ),
          );
        }
      } else {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
    }

    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // Token invalide, essayer de le rafraîchir
      final refreshed = await _refreshToken();
      if (refreshed) {
        // Retry the original request
        final prefs = await SharedPreferences.getInstance();
        final newToken = prefs.getString(AppConstants.authTokenKey);
        err.requestOptions.headers['Authorization'] = 'Bearer $newToken';
        
        try {
          final response = await Dio().fetch(err.requestOptions);
          return handler.resolve(response);
        } catch (e) {
          log('Retry request failed: $e');
        }
      }
      
      // Refresh failed, logout user
      await _logout();
    }
    
    handler.next(err);
  }

  bool _isAuthEndpoint(String path) {
    final authPaths = [
      ApiEndpoints.login,
      ApiEndpoints.register,
      ApiEndpoints.refresh,
    ];
    return authPaths.contains(path);
  }

  Future<bool> _refreshToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final refreshToken = prefs.getString(AppConstants.refreshTokenKey);
      
      if (refreshToken == null || JwtDecoder.isExpired(refreshToken)) {
        return false;
      }

      final dio = Dio();
      dio.options.baseUrl = ApiEndpoints.baseUrl;
      
      final response = await dio.post(
        ApiEndpoints.refresh,
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200) {
        final data = response.data;
        await prefs.setString(AppConstants.authTokenKey, data['accessToken']);
        await prefs.setString(AppConstants.refreshTokenKey, data['refreshToken']);
        return true;
      }
    } catch (e) {
      log('Token refresh failed: $e');
    }
    
    return false;
  }

  Future<void> _logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(AppConstants.authTokenKey);
      await prefs.remove(AppConstants.refreshTokenKey);
      await prefs.remove(AppConstants.userDataKey);
      
      // Here you would typically navigate to login screen
      // This should be handled by a navigation service or bloc
      log('User logged out due to token expiration');
    } catch (e) {
      log('Logout failed: $e');
    }
  }
}