import 'package:dio/dio.dart';
import '../models/user_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';

abstract class UserDataSource {
  Future<UserModel> getMe();
  Future<UserModel> updateMe(UpdateUserRequest request);
  Future<void> updateLocation(double latitude, double longitude);
  Future<void> updateFcmToken(String fcmToken);
  Future<List<UserModel>> getNearbyUsers(double latitude, double longitude, double radiusKm);
}

class UserDataSourceImpl implements UserDataSource {
  final ApiClient _apiClient;

  UserDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<UserModel> getMe() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.usersMe);
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<UserModel> updateMe(UpdateUserRequest request) async {
    try {
      final response = await _apiClient.patch(
        ApiEndpoints.usersMe,
        data: request.toJson(),
      );
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> updateLocation(double latitude, double longitude) async {
    try {
      await _apiClient.patch(
        ApiEndpoints.usersLocation,
        data: {
          'latitude': latitude,
          'longitude': longitude,
        },
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> updateFcmToken(String fcmToken) async {
    try {
      await _apiClient.patch(
        ApiEndpoints.usersFcmToken,
        data: {'fcmToken': fcmToken},
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<UserModel>> getNearbyUsers(double latitude, double longitude, double radiusKm) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.usersNearby,
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'radius': radiusKm,
        },
      );
      final List<dynamic> data = response.data;
      return data.map((json) => UserModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    switch (e.response?.statusCode) {
      case 400:
        return Exception('Données invalides');
      case 401:
        return Exception('Non autorisé');
      case 403:
        return Exception('Accès interdit');
      case 404:
        return Exception('Utilisateur non trouvé');
      case 500:
        return Exception('Erreur serveur interne');
      default:
        return Exception('Erreur de connexion');
    }
  }
}