import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required String id,
    required String title,
    required String body,
    required String type,
    required String userId,
    String? alertId,
    String? imageUrl,
    Map<String, dynamic>? data,
    bool? isRead,
    int? priority,
    DateTime? createdAt,
    DateTime? readAt,
    DateTime? expiresAt,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}

@freezed
class NotificationsListResponse with _$NotificationsListResponse {
  const factory NotificationsListResponse({
    required List<NotificationModel> notifications,
    required int total,
    required int page,
    required int limit,
    required int totalPages,
    bool? hasNext,
    bool? hasPrev,
  }) = _NotificationsListResponse;

  factory NotificationsListResponse.fromJson(Map<String, dynamic> json) =>
      _$NotificationsListResponseFromJson(json);
}

@freezed
class UnreadCountResponse with _$UnreadCountResponse {
  const factory UnreadCountResponse({
    required int count,
  }) = _UnreadCountResponse;

  factory UnreadCountResponse.fromJson(Map<String, dynamic> json) =>
      _$UnreadCountResponseFromJson(json);
}

@freezed
class BroadcastNotificationRequest with _$BroadcastNotificationRequest {
  const factory BroadcastNotificationRequest({
    required String title,
    required String body,
    String? imageUrl,
    Map<String, dynamic>? data,
    List<String>? targetUserIds,
    String? targetRole,
    double? targetLatitude,
    double? targetLongitude,
    double? targetRadius,
  }) = _BroadcastNotificationRequest;

  factory BroadcastNotificationRequest.fromJson(Map<String, dynamic> json) =>
      _$BroadcastNotificationRequestFromJson(json);
}