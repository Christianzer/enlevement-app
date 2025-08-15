// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'alert_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AlertModelImpl _$$AlertModelImplFromJson(Map<String, dynamic> json) =>
    _$AlertModelImpl(
      id: json['id'] as String,
      personName: json['personName'] as String,
      personAge: (json['personAge'] as num).toInt(),
      description: json['description'] as String,
      lastSeenLocation: json['lastSeenLocation'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      photo: json['photo'] as String,
      status: json['status'] as String,
      type: json['type'] as String,
      userId: json['userId'] as String,
      user: json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>),
      resolution: json['resolution'] as String?,
      viewsCount: (json['viewsCount'] as num?)?.toInt(),
      sharesCount: (json['sharesCount'] as num?)?.toInt(),
      isVerified: json['isVerified'] as bool?,
      isFlagged: json['isFlagged'] as bool?,
      additionalPhotos: (json['additionalPhotos'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      metadata: json['metadata'] as Map<String, dynamic>?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      resolvedAt: json['resolvedAt'] == null
          ? null
          : DateTime.parse(json['resolvedAt'] as String),
    );

Map<String, dynamic> _$$AlertModelImplToJson(_$AlertModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'personName': instance.personName,
      'personAge': instance.personAge,
      'description': instance.description,
      'lastSeenLocation': instance.lastSeenLocation,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'photo': instance.photo,
      'status': instance.status,
      'type': instance.type,
      'userId': instance.userId,
      'user': instance.user,
      'resolution': instance.resolution,
      'viewsCount': instance.viewsCount,
      'sharesCount': instance.sharesCount,
      'isVerified': instance.isVerified,
      'isFlagged': instance.isFlagged,
      'additionalPhotos': instance.additionalPhotos,
      'metadata': instance.metadata,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'resolvedAt': instance.resolvedAt?.toIso8601String(),
    };

_$CreateAlertRequestImpl _$$CreateAlertRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateAlertRequestImpl(
      personName: json['personName'] as String,
      personAge: (json['personAge'] as num).toInt(),
      description: json['description'] as String,
      lastSeenLocation: json['lastSeenLocation'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      type: json['type'] as String,
      additionalInfo: json['additionalInfo'] as String?,
    );

Map<String, dynamic> _$$CreateAlertRequestImplToJson(
        _$CreateAlertRequestImpl instance) =>
    <String, dynamic>{
      'personName': instance.personName,
      'personAge': instance.personAge,
      'description': instance.description,
      'lastSeenLocation': instance.lastSeenLocation,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'type': instance.type,
      'additionalInfo': instance.additionalInfo,
    };

_$AlertsListResponseImpl _$$AlertsListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$AlertsListResponseImpl(
      alerts: (json['alerts'] as List<dynamic>)
          .map((e) => AlertModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      hasNext: json['hasNext'] as bool?,
      hasPrev: json['hasPrev'] as bool?,
    );

Map<String, dynamic> _$$AlertsListResponseImplToJson(
        _$AlertsListResponseImpl instance) =>
    <String, dynamic>{
      'alerts': instance.alerts,
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'totalPages': instance.totalPages,
      'hasNext': instance.hasNext,
      'hasPrev': instance.hasPrev,
    };

_$AlertStatusUpdateImpl _$$AlertStatusUpdateImplFromJson(
        Map<String, dynamic> json) =>
    _$AlertStatusUpdateImpl(
      status: json['status'] as String,
      resolution: json['resolution'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$AlertStatusUpdateImplToJson(
        _$AlertStatusUpdateImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'resolution': instance.resolution,
      'metadata': instance.metadata,
    };
