import 'package:dio/dio.dart';
import '../models/admin_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';

abstract class AdminDataSource {
  Future<DashboardModel> getDashboard();
  Future<SystemHealthModel> getSystemHealth();
  Future<UserStatsModel> getUserStats();
  Future<AlertStatsModel> getAlertStats();
  Future<ModerationStatsModel> getModerationStats();
  Future<String> exportUsers();
  Future<String> exportAlerts();
  Future<List<LogModel>> getRecentLogs();
  Future<List<AlertModel>> getFlaggedAlerts();
  Future<PerformanceMetricsModel> getPerformanceMetrics();
}

class AdminDataSourceImpl implements AdminDataSource {
  final ApiClient _apiClient;

  AdminDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<DashboardModel> getDashboard() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminDashboard);
      return DashboardModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<SystemHealthModel> getSystemHealth() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminSystemHealth);
      return SystemHealthModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<UserStatsModel> getUserStats() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminStatsUsers);
      return UserStatsModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AlertStatsModel> getAlertStats() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminStatsAlerts);
      return AlertStatsModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<ModerationStatsModel> getModerationStats() async {
    try {
      final response = await _apiClient.get('/admin/statistics/moderation');
      return ModerationStatsModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String> exportUsers() async {
    try {
      final response = await _apiClient.get('/admin/export/users');
      return response.data['downloadUrl'];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String> exportAlerts() async {
    try {
      final response = await _apiClient.get('/admin/export/alerts');
      return response.data['downloadUrl'];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<LogModel>> getRecentLogs() async {
    try {
      final response = await _apiClient.get('/admin/logs/recent');
      final List<dynamic> data = response.data;
      return data.map((json) => LogModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AlertModel>> getFlaggedAlerts() async {
    try {
      final response = await _apiClient.get('/admin/alerts/flagged');
      final List<dynamic> data = response.data;
      return data.map((json) => AlertModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<PerformanceMetricsModel> getPerformanceMetrics() async {
    try {
      final response = await _apiClient.get('/admin/performance/metrics');
      return PerformanceMetricsModel.fromJson(response.data);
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
        return Exception('Accès administrateur requis');
      case 404:
        return Exception('Ressource non trouvée');
      case 500:
        return Exception('Erreur serveur interne');
      default:
        return Exception('Erreur de connexion');
    }
  }
}