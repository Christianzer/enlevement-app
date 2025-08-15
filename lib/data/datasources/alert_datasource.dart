import 'dart:io';
import 'package:dio/dio.dart';
import '../models/alert_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';

abstract class AlertDataSource {
  Future<AlertModel> createAlert(CreateAlertRequest request, File photo);
  Future<List<AlertModel>> getAlerts({
    int page = 1,
    int limit = 20,
    String? status,
    String? search,
  });
  Future<List<AlertModel>> getMyAlerts();
  Future<List<AlertModel>> getNearbyAlerts(double latitude, double longitude, double radiusKm);
  Future<AlertModel> getAlertById(String id);
  Future<AlertModel> updateAlert(String id, UpdateAlertRequest request);
  Future<AlertModel> updateAlertStatus(String id, String status, String? resolution);
  Future<void> shareAlert(String id);
}

class AlertDataSourceImpl implements AlertDataSource {
  final ApiClient _apiClient;

  AlertDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<AlertModel> createAlert(CreateAlertRequest request, File photo) async {
    try {
      final formData = FormData.fromMap({
        'personName': request.personName,
        'personAge': request.personAge,
        'description': request.description,
        'lastSeenLocation': request.lastSeenLocation,
        'latitude': request.latitude,
        'longitude': request.longitude,
        'alertType': request.alertType,
        'photo': await MultipartFile.fromFile(
          photo.path,
          filename: 'alert_photo.jpg',
        ),
      });

      final response = await _apiClient.post(
        ApiEndpoints.alerts,
        data: formData,
      );
      return AlertModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AlertModel>> getAlerts({
    int page = 1,
    int limit = 20,
    String? status,
    String? search,
  }) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.alerts,
        queryParameters: {
          'page': page,
          'limit': limit,
          if (status != null) 'status': status,
          if (search != null) 'search': search,
        },
      );
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => AlertModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AlertModel>> getMyAlerts() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.myAlerts);
      final List<dynamic> data = response.data;
      return data.map((json) => AlertModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AlertModel>> getNearbyAlerts(double latitude, double longitude, double radiusKm) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.alertsNearby,
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'radius': radiusKm,
        },
      );
      final List<dynamic> data = response.data;
      return data.map((json) => AlertModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AlertModel> getAlertById(String id) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.alertById(id));
      return AlertModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AlertModel> updateAlert(String id, UpdateAlertRequest request) async {
    try {
      final response = await _apiClient.patch(
        ApiEndpoints.alertById(id),
        data: request.toJson(),
      );
      return AlertModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AlertModel> updateAlertStatus(String id, String status, String? resolution) async {
    try {
      final response = await _apiClient.patch(
        ApiEndpoints.alertStatus(id),
        data: {
          'status': status,
          if (resolution != null) 'resolution': resolution,
        },
      );
      return AlertModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> shareAlert(String id) async {
    try {
      await _apiClient.post(ApiEndpoints.alertShare(id));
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
        return Exception('Alerte non trouvée');
      case 413:
        return Exception('Fichier trop volumineux');
      case 500:
        return Exception('Erreur serveur interne');
      default:
        return Exception('Erreur de connexion');
    }
  }
}