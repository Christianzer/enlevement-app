// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateAlertRequestImpl _$$CreateAlertRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$CreateAlertRequestImpl(
      personName: json['personName'] as String,
      personAge: (json['personAge'] as num).toInt(),
      description: json['description'] as String,
      lastSeenLocation: json['lastSeenLocation'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      alertType: json['alertType'] as String,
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
      'alertType': instance.alertType,
    };

_$UpdateAlertRequestImpl _$$UpdateAlertRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateAlertRequestImpl(
      description: json['description'] as String?,
      status: json['status'] as String?,
      resolution: json['resolution'] as String?,
    );

Map<String, dynamic> _$$UpdateAlertRequestImplToJson(
        _$UpdateAlertRequestImpl instance) =>
    <String, dynamic>{
      'description': instance.description,
      'status': instance.status,
      'resolution': instance.resolution,
    };

_$UpdateUserRequestImpl _$$UpdateUserRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateUserRequestImpl(
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      phone: json['phone'] as String?,
      profilePicture: json['profilePicture'] as String?,
    );

Map<String, dynamic> _$$UpdateUserRequestImplToJson(
        _$UpdateUserRequestImpl instance) =>
    <String, dynamic>{
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phone': instance.phone,
      'profilePicture': instance.profilePicture,
    };

_$BroadcastNotificationRequestImpl _$$BroadcastNotificationRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$BroadcastNotificationRequestImpl(
      title: json['title'] as String,
      message: json['message'] as String,
      type: json['type'] as String,
      actionUrl: json['actionUrl'] as String?,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$BroadcastNotificationRequestImplToJson(
        _$BroadcastNotificationRequestImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'type': instance.type,
      'actionUrl': instance.actionUrl,
      'data': instance.data,
    };

_$SystemMessageRequestImpl _$$SystemMessageRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$SystemMessageRequestImpl(
      title: json['title'] as String,
      message: json['message'] as String,
      userIds:
          (json['userIds'] as List<dynamic>).map((e) => e as String).toList(),
      actionUrl: json['actionUrl'] as String?,
      data: json['data'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$SystemMessageRequestImplToJson(
        _$SystemMessageRequestImpl instance) =>
    <String, dynamic>{
      'title': instance.title,
      'message': instance.message,
      'userIds': instance.userIds,
      'actionUrl': instance.actionUrl,
      'data': instance.data,
    };

_$AlertSearchRequestImpl _$$AlertSearchRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$AlertSearchRequestImpl(
      page: (json['page'] as num?)?.toInt(),
      limit: (json['limit'] as num?)?.toInt(),
      search: json['search'] as String?,
      status: json['status'] as String?,
      alertType: json['alertType'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      radius: (json['radius'] as num?)?.toDouble(),
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
    );

Map<String, dynamic> _$$AlertSearchRequestImplToJson(
        _$AlertSearchRequestImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'limit': instance.limit,
      'search': instance.search,
      'status': instance.status,
      'alertType': instance.alertType,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'radius': instance.radius,
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
    };

_$LocationUpdateRequestImpl _$$LocationUpdateRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$LocationUpdateRequestImpl(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$LocationUpdateRequestImplToJson(
        _$LocationUpdateRequestImpl instance) =>
    <String, dynamic>{
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'timestamp': instance.timestamp?.toIso8601String(),
    };

_$FcmTokenUpdateRequestImpl _$$FcmTokenUpdateRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$FcmTokenUpdateRequestImpl(
      fcmToken: json['fcmToken'] as String,
      deviceType: json['deviceType'] as String?,
      deviceId: json['deviceId'] as String?,
    );

Map<String, dynamic> _$$FcmTokenUpdateRequestImplToJson(
        _$FcmTokenUpdateRequestImpl instance) =>
    <String, dynamic>{
      'fcmToken': instance.fcmToken,
      'deviceType': instance.deviceType,
      'deviceId': instance.deviceId,
    };
