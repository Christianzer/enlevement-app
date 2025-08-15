import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_models.freezed.dart';
part 'request_models.g.dart';

// Alert Request Models
@freezed
class CreateAlertRequest with _$CreateAlertRequest {
  const factory CreateAlertRequest({
    required String personName,
    required int personAge,
    required String description,
    required String lastSeenLocation,
    required double latitude,
    required double longitude,
    required String alertType,
  }) = _CreateAlertRequest;

  factory CreateAlertRequest.fromJson(Map<String, Object?> json) =>
      _$CreateAlertRequestFromJson(json);
}

@freezed
class UpdateAlertRequest with _$UpdateAlertRequest {
  const factory UpdateAlertRequest({
    String? description,
    String? status,
    String? resolution,
  }) = _UpdateAlertRequest;

  factory UpdateAlertRequest.fromJson(Map<String, Object?> json) =>
      _$UpdateAlertRequestFromJson(json);
}

// User Request Models
@freezed
class UpdateUserRequest with _$UpdateUserRequest {
  const factory UpdateUserRequest({
    String? firstName,
    String? lastName,
    String? phone,
    String? profilePicture,
  }) = _UpdateUserRequest;

  factory UpdateUserRequest.fromJson(Map<String, Object?> json) =>
      _$UpdateUserRequestFromJson(json);
}

// Notification Request Models
@freezed
class BroadcastNotificationRequest with _$BroadcastNotificationRequest {
  const factory BroadcastNotificationRequest({
    required String title,
    required String message,
    required String type,
    String? actionUrl,
    Map<String, dynamic>? data,
  }) = _BroadcastNotificationRequest;

  factory BroadcastNotificationRequest.fromJson(Map<String, Object?> json) =>
      _$BroadcastNotificationRequestFromJson(json);
}

@freezed
class SystemMessageRequest with _$SystemMessageRequest {
  const factory SystemMessageRequest({
    required String title,
    required String message,
    required List<String> userIds,
    String? actionUrl,
    Map<String, dynamic>? data,
  }) = _SystemMessageRequest;

  factory SystemMessageRequest.fromJson(Map<String, Object?> json) =>
      _$SystemMessageRequestFromJson(json);
}

// Search and Filter Models
@freezed
class AlertSearchRequest with _$AlertSearchRequest {
  const factory AlertSearchRequest({
    int? page,
    int? limit,
    String? search,
    String? status,
    String? alertType,
    double? latitude,
    double? longitude,
    double? radius,
    DateTime? startDate,
    DateTime? endDate,
  }) = _AlertSearchRequest;

  factory AlertSearchRequest.fromJson(Map<String, Object?> json) =>
      _$AlertSearchRequestFromJson(json);
}

@freezed
class LocationUpdateRequest with _$LocationUpdateRequest {
  const factory LocationUpdateRequest({
    required double latitude,
    required double longitude,
    DateTime? timestamp,
  }) = _LocationUpdateRequest;

  factory LocationUpdateRequest.fromJson(Map<String, Object?> json) =>
      _$LocationUpdateRequestFromJson(json);
}

@freezed
class FcmTokenUpdateRequest with _$FcmTokenUpdateRequest {
  const factory FcmTokenUpdateRequest({
    required String fcmToken,
    String? deviceType,
    String? deviceId,
  }) = _FcmTokenUpdateRequest;

  factory FcmTokenUpdateRequest.fromJson(Map<String, Object?> json) =>
      _$FcmTokenUpdateRequestFromJson(json);
}