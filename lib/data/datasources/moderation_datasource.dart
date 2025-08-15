import 'package:dio/dio.dart';
import '../models/alert_model.dart';
import '../../core/constants/api_endpoints.dart';
import '../../core/network/api_client.dart';

abstract class ModerationDataSource {
  Future<List<AlertModel>> getQueue();
  Future<void> createAction(ModerationActionRequest request);
  Future<List<AlertModel>> getPending();
  Future<List<ModerationHistoryModel>> getHistory(String alertId);
  Future<void> bulkApprove(List<String> alertIds);
  Future<void> bulkReject(List<String> alertIds, String reason);
}

class ModerationDataSourceImpl implements ModerationDataSource {
  final ApiClient _apiClient;

  ModerationDataSourceImpl({required ApiClient apiClient}) : _apiClient = apiClient;

  @override
  Future<List<AlertModel>> getQueue() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.moderationQueue);
      final List<dynamic> data = response.data;
      return data.map((json) => AlertModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> createAction(ModerationActionRequest request) async {
    try {
      await _apiClient.post(
        ApiEndpoints.moderationAction,
        data: request.toJson(),
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AlertModel>> getPending() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.moderationPending);
      final List<dynamic> data = response.data;
      return data.map((json) => AlertModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<ModerationHistoryModel>> getHistory(String alertId) async {
    try {
      final response = await _apiClient.get('/moderation/history/$alertId');
      final List<dynamic> data = response.data;
      return data.map((json) => ModerationHistoryModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> bulkApprove(List<String> alertIds) async {
    try {
      await _apiClient.post(
        '/moderation/bulk-approve',
        data: {'alertIds': alertIds},
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> bulkReject(List<String> alertIds, String reason) async {
    try {
      await _apiClient.post(
        '/moderation/bulk-reject',
        data: {
          'alertIds': alertIds,
          'reason': reason,
        },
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
        return Exception('Accès modérateur requis');
      case 404:
        return Exception('Ressource non trouvée');
      case 500:
        return Exception('Erreur serveur interne');
      default:
        return Exception('Erreur de connexion');
    }
  }
}

// Models pour les requêtes de modération
class ModerationActionRequest {
  final String alertId;
  final String action; // 'approve', 'reject', 'flag'
  final String? reason;
  final String? comment;

  ModerationActionRequest({
    required this.alertId,
    required this.action,
    this.reason,
    this.comment,
  });

  Map<String, dynamic> toJson() => {
    'alertId': alertId,
    'action': action,
    if (reason != null) 'reason': reason,
    if (comment != null) 'comment': comment,
  };
}

class ModerationHistoryModel {
  final String id;
  final String action;
  final String? reason;
  final String? comment;
  final DateTime createdAt;
  final String moderatorId;
  final String moderatorName;

  ModerationHistoryModel({
    required this.id,
    required this.action,
    this.reason,
    this.comment,
    required this.createdAt,
    required this.moderatorId,
    required this.moderatorName,
  });

  factory ModerationHistoryModel.fromJson(Map<String, dynamic> json) => ModerationHistoryModel(
    id: json['id'],
    action: json['action'],
    reason: json['reason'],
    comment: json['comment'],
    createdAt: DateTime.parse(json['createdAt']),
    moderatorId: json['moderatorId'],
    moderatorName: json['moderatorName'],
  );
}