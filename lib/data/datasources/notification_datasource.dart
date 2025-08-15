import 'package:dio/dio.dart';
import '../models/notification_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';

abstract class NotificationDataSource {
  Future<List<NotificationModel>> getNotifications({int page = 1, int limit = 20});
  Future<int> getUnreadCount();
  Future<void> markAsRead(String id);
  Future<void> markAllAsRead();
  Future<void> deleteNotification(String id);
  Future<void> broadcastNotification(BroadcastNotificationRequest request);
  Future<void> sendSystemMessage(SystemMessageRequest request);
}

class NotificationDataSourceImpl implements NotificationDataSource {
  final ApiClient _apiClient;

  NotificationDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<List<NotificationModel>> getNotifications({int page = 1, int limit = 20}) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.notifications,
        queryParameters: {
          'page': page,
          'limit': limit,
        },
      );
      final List<dynamic> data = response.data['data'] ?? response.data;
      return data.map((json) => NotificationModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<int> getUnreadCount() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.notificationsUnreadCount);
      return response.data['count'] ?? 0;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _apiClient.patch(ApiEndpoints.notificationRead(id));
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      await _apiClient.patch(ApiEndpoints.notificationsMarkAllRead);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteNotification(String id) async {
    try {
      await _apiClient.delete('/notifications/$id');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> broadcastNotification(BroadcastNotificationRequest request) async {
    try {
      await _apiClient.post(
        ApiEndpoints.notificationsBroadcast,
        data: request.toJson(),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> sendSystemMessage(SystemMessageRequest request) async {
    try {
      await _apiClient.post(
        ApiEndpoints.notificationsSystemMessage,
        data: request.toJson(),
      );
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
        return Exception('Notification non trouvée');
      case 500:
        return Exception('Erreur serveur interne');
      default:
        return Exception('Erreur de connexion');
    }
  }
}