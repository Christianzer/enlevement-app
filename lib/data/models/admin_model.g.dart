// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardMetricsImpl _$$DashboardMetricsImplFromJson(
        Map<String, dynamic> json) =>
    _$DashboardMetricsImpl(
      totalUsers: (json['totalUsers'] as num).toInt(),
      activeUsers: (json['activeUsers'] as num).toInt(),
      totalAlerts: (json['totalAlerts'] as num).toInt(),
      activeAlerts: (json['activeAlerts'] as num).toInt(),
      resolvedAlerts: (json['resolvedAlerts'] as num).toInt(),
      pendingModerations: (json['pendingModerations'] as num).toInt(),
      flaggedAlerts: (json['flaggedAlerts'] as num).toInt(),
      averageResponseTime: (json['averageResponseTime'] as num).toDouble(),
      alertsByType: (json['alertsByType'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      alertsByStatus: (json['alertsByStatus'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      usersByRegion: (json['usersByRegion'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      hotspots: (json['hotspots'] as List<dynamic>?)
          ?.map((e) => HotspotModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$DashboardMetricsImplToJson(
        _$DashboardMetricsImpl instance) =>
    <String, dynamic>{
      'totalUsers': instance.totalUsers,
      'activeUsers': instance.activeUsers,
      'totalAlerts': instance.totalAlerts,
      'activeAlerts': instance.activeAlerts,
      'resolvedAlerts': instance.resolvedAlerts,
      'pendingModerations': instance.pendingModerations,
      'flaggedAlerts': instance.flaggedAlerts,
      'averageResponseTime': instance.averageResponseTime,
      'alertsByType': instance.alertsByType,
      'alertsByStatus': instance.alertsByStatus,
      'usersByRegion': instance.usersByRegion,
      'hotspots': instance.hotspots,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };

_$SystemHealthModelImpl _$$SystemHealthModelImplFromJson(
        Map<String, dynamic> json) =>
    _$SystemHealthModelImpl(
      status: json['status'] as String,
      cpuUsage: (json['cpuUsage'] as num).toDouble(),
      memoryUsage: (json['memoryUsage'] as num).toDouble(),
      diskUsage: (json['diskUsage'] as num).toDouble(),
      activeConnections: (json['activeConnections'] as num).toInt(),
      responseTime: (json['responseTime'] as num).toDouble(),
      services: json['services'] as Map<String, dynamic>?,
      lastCheck: json['lastCheck'] == null
          ? null
          : DateTime.parse(json['lastCheck'] as String),
    );

Map<String, dynamic> _$$SystemHealthModelImplToJson(
        _$SystemHealthModelImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'cpuUsage': instance.cpuUsage,
      'memoryUsage': instance.memoryUsage,
      'diskUsage': instance.diskUsage,
      'activeConnections': instance.activeConnections,
      'responseTime': instance.responseTime,
      'services': instance.services,
      'lastCheck': instance.lastCheck?.toIso8601String(),
    };

_$UserStatisticsImpl _$$UserStatisticsImplFromJson(Map<String, dynamic> json) =>
    _$UserStatisticsImpl(
      total: (json['total'] as num).toInt(),
      active: (json['active'] as num).toInt(),
      verified: (json['verified'] as num).toInt(),
      newToday: (json['newToday'] as num).toInt(),
      newThisWeek: (json['newThisWeek'] as num).toInt(),
      newThisMonth: (json['newThisMonth'] as num).toInt(),
      byRole: (json['byRole'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      byRegion: (json['byRegion'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      byAge: (json['byAge'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$UserStatisticsImplToJson(
        _$UserStatisticsImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'active': instance.active,
      'verified': instance.verified,
      'newToday': instance.newToday,
      'newThisWeek': instance.newThisWeek,
      'newThisMonth': instance.newThisMonth,
      'byRole': instance.byRole,
      'byRegion': instance.byRegion,
      'byAge': instance.byAge,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };

_$AlertStatisticsImpl _$$AlertStatisticsImplFromJson(
        Map<String, dynamic> json) =>
    _$AlertStatisticsImpl(
      total: (json['total'] as num).toInt(),
      active: (json['active'] as num).toInt(),
      resolved: (json['resolved'] as num).toInt(),
      falseAlarms: (json['falseAlarms'] as num).toInt(),
      newToday: (json['newToday'] as num).toInt(),
      newThisWeek: (json['newThisWeek'] as num).toInt(),
      newThisMonth: (json['newThisMonth'] as num).toInt(),
      averageResolutionTime: (json['averageResolutionTime'] as num).toDouble(),
      byType: (json['byType'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      byStatus: (json['byStatus'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      byRegion: (json['byRegion'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$AlertStatisticsImplToJson(
        _$AlertStatisticsImpl instance) =>
    <String, dynamic>{
      'total': instance.total,
      'active': instance.active,
      'resolved': instance.resolved,
      'falseAlarms': instance.falseAlarms,
      'newToday': instance.newToday,
      'newThisWeek': instance.newThisWeek,
      'newThisMonth': instance.newThisMonth,
      'averageResolutionTime': instance.averageResolutionTime,
      'byType': instance.byType,
      'byStatus': instance.byStatus,
      'byRegion': instance.byRegion,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };

_$ModerationStatisticsImpl _$$ModerationStatisticsImplFromJson(
        Map<String, dynamic> json) =>
    _$ModerationStatisticsImpl(
      totalActions: (json['totalActions'] as num).toInt(),
      approved: (json['approved'] as num).toInt(),
      rejected: (json['rejected'] as num).toInt(),
      pending: (json['pending'] as num).toInt(),
      flagged: (json['flagged'] as num).toInt(),
      averageProcessingTime: (json['averageProcessingTime'] as num).toDouble(),
      actionsByModerator:
          (json['actionsByModerator'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      actionsByType: (json['actionsByType'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ),
      lastUpdated: json['lastUpdated'] == null
          ? null
          : DateTime.parse(json['lastUpdated'] as String),
    );

Map<String, dynamic> _$$ModerationStatisticsImplToJson(
        _$ModerationStatisticsImpl instance) =>
    <String, dynamic>{
      'totalActions': instance.totalActions,
      'approved': instance.approved,
      'rejected': instance.rejected,
      'pending': instance.pending,
      'flagged': instance.flagged,
      'averageProcessingTime': instance.averageProcessingTime,
      'actionsByModerator': instance.actionsByModerator,
      'actionsByType': instance.actionsByType,
      'lastUpdated': instance.lastUpdated?.toIso8601String(),
    };

_$HotspotModelImpl _$$HotspotModelImplFromJson(Map<String, dynamic> json) =>
    _$HotspotModelImpl(
      id: json['id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      name: json['name'] as String,
      alertCount: (json['alertCount'] as num).toInt(),
      riskScore: (json['riskScore'] as num).toDouble(),
      description: json['description'] as String?,
      lastAlert: json['lastAlert'] == null
          ? null
          : DateTime.parse(json['lastAlert'] as String),
    );

Map<String, dynamic> _$$HotspotModelImplToJson(_$HotspotModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'name': instance.name,
      'alertCount': instance.alertCount,
      'riskScore': instance.riskScore,
      'description': instance.description,
      'lastAlert': instance.lastAlert?.toIso8601String(),
    };

_$LogEntryModelImpl _$$LogEntryModelImplFromJson(Map<String, dynamic> json) =>
    _$LogEntryModelImpl(
      id: json['id'] as String,
      level: json['level'] as String,
      message: json['message'] as String,
      source: json['source'] as String,
      userId: json['userId'] as String?,
      alertId: json['alertId'] as String?,
      metadata: json['metadata'] as Map<String, dynamic>?,
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$LogEntryModelImplToJson(_$LogEntryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'message': instance.message,
      'source': instance.source,
      'userId': instance.userId,
      'alertId': instance.alertId,
      'metadata': instance.metadata,
      'timestamp': instance.timestamp?.toIso8601String(),
    };

_$PerformanceMetricsImpl _$$PerformanceMetricsImplFromJson(
        Map<String, dynamic> json) =>
    _$PerformanceMetricsImpl(
      averageResponseTime: (json['averageResponseTime'] as num).toDouble(),
      p95ResponseTime: (json['p95ResponseTime'] as num).toDouble(),
      p99ResponseTime: (json['p99ResponseTime'] as num).toDouble(),
      requestsPerSecond: (json['requestsPerSecond'] as num).toInt(),
      errorRate: (json['errorRate'] as num).toDouble(),
      activeUsers: (json['activeUsers'] as num).toInt(),
      endpointMetrics: (json['endpointMetrics'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      timestamp: json['timestamp'] == null
          ? null
          : DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$PerformanceMetricsImplToJson(
        _$PerformanceMetricsImpl instance) =>
    <String, dynamic>{
      'averageResponseTime': instance.averageResponseTime,
      'p95ResponseTime': instance.p95ResponseTime,
      'p99ResponseTime': instance.p99ResponseTime,
      'requestsPerSecond': instance.requestsPerSecond,
      'errorRate': instance.errorRate,
      'activeUsers': instance.activeUsers,
      'endpointMetrics': instance.endpointMetrics,
      'timestamp': instance.timestamp?.toIso8601String(),
    };
