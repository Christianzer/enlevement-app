import 'package:freezed_annotation/freezed_annotation.dart';
import 'user_model.dart';

part 'alert_model.freezed.dart';
part 'alert_model.g.dart';

@freezed
class AlertModel with _$AlertModel {
  const factory AlertModel({
    required String id,
    required String personName,
    required int personAge,
    required String description,
    required String lastSeenLocation,
    required double latitude,
    required double longitude,
    required String photo,
    required String status,
    required String type,
    required String userId,
    UserModel? user,
    String? resolution,
    int? viewsCount,
    int? sharesCount,
    bool? isVerified,
    bool? isFlagged,
    List<String>? additionalPhotos,
    Map<String, dynamic>? metadata,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
  }) = _AlertModel;

  factory AlertModel.fromJson(Map<String, dynamic> json) =>
      _$AlertModelFromJson(json);
}

@freezed
class CreateAlertRequest with _$CreateAlertRequest {
  const factory CreateAlertRequest({
    required String personName,
    required int personAge,
    required String description,
    required String lastSeenLocation,
    required double latitude,
    required double longitude,
    required String type,
    String? additionalInfo,
  }) = _CreateAlertRequest;

  factory CreateAlertRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateAlertRequestFromJson(json);
}

@freezed
class AlertsListResponse with _$AlertsListResponse {
  const factory AlertsListResponse({
    required List<AlertModel> alerts,
    required int total,
    required int page,
    required int limit,
    required int totalPages,
    bool? hasNext,
    bool? hasPrev,
  }) = _AlertsListResponse;

  factory AlertsListResponse.fromJson(Map<String, dynamic> json) =>
      _$AlertsListResponseFromJson(json);
}

@freezed
class AlertStatusUpdate with _$AlertStatusUpdate {
  const factory AlertStatusUpdate({
    required String status,
    String? resolution,
    Map<String, dynamic>? metadata,
  }) = _AlertStatusUpdate;

  factory AlertStatusUpdate.fromJson(Map<String, dynamic> json) =>
      _$AlertStatusUpdateFromJson(json);
}