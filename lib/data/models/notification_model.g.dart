// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificationModelImpl _$$NotificationModelImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      body: json['body'] as String,
      type: json['type'] as String,
      userId: json['userId'] as String,
      alertId: json['alertId'] as String?,
      imageUrl: json['imageUrl'] as String?,
      data: json['data'] as Map<String, dynamic>?,
      isRead: json['isRead'] as bool?,
      priority: (json['priority'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      readAt: json['readAt'] == null
          ? null
          : DateTime.parse(json['readAt'] as String),
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
    );

Map<String, dynamic> _$$NotificationModelImplToJson(
        _$NotificationModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'body': instance.body,
      'type': instance.type,
      'userId': instance.userId,
      'alertId': instance.alertId,
      'imageUrl': instance.imageUrl,
      'data': instance.data,
      'isRead': instance.isRead,
      'priority': instance.priority,
      'createdAt': instance.createdAt?.toIso8601String(),
      'readAt': instance.readAt?.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
    };

_$NotificationsListResponseImpl _$$NotificationsListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$NotificationsListResponseImpl(
      notifications: (json['notifications'] as List<dynamic>)
          .map((e) => NotificationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      limit: (json['limit'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      hasNext: json['hasNext'] as bool?,
      hasPrev: json['hasPrev'] as bool?,
    );

Map<String, dynamic> _$$NotificationsListResponseImplToJson(
        _$NotificationsListResponseImpl instance) =>
    <String, dynamic>{
      'notifications': instance.notifications,
      'total': instance.total,
      'page': instance.page,
      'limit': instance.limit,
      'totalPages': instance.totalPages,
      'hasNext': instance.hasNext,
      'hasPrev': instance.hasPrev,
    };

_$UnreadCountResponseImpl _$$UnreadCountResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$UnreadCountResponseImpl(
      count: (json['count'] as num).toInt(),
    );

Map<String, dynamic> _$$UnreadCountResponseImplToJson(
        _$UnreadCountResponseImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
    };

_$BroadcastNotificationRequestImpl _$$BroadcastNotificationRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$BroadcastNotificationRequestImpl(
      title: json['title'] as String,
      body: json['body'] as String,
      imageUrl: json['imageUrl'] as String?,
      data: json['data'] as Map<String, dynamic>?,
      targetUserIds: (json['targetUserIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      targetRole: json['targetRole'] as String?,
      targetLatitude: (json['targetLatitude'] as num?)?.toDouble(),
      targetLongitude: (json['targetLongitude'] as num?)?.toDouble(),
      targetRadius: (json['targetRadius'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$BroadcastNotificationRequestImplToJson(
        _$BroadcastNotificationRequestImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'body': instance.body,
      'imageUrl': instance.imageUrl,
      'data': instance.data,
      'targetUserIds': instance.targetUserIds,
      'targetRole': instance.targetRole,
      'targetLatitude': instance.targetLatitude,
      'targetLongitude': instance.targetLongitude,
      'targetRadius': instance.targetRadius,
    };
