import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_model.freezed.dart';
part 'admin_model.g.dart';

@freezed
class DashboardMetrics with _$DashboardMetrics {
  const factory DashboardMetrics({
    required int totalUsers,
    required int activeUsers,
    required int totalAlerts,
    required int activeAlerts,
    required int resolvedAlerts,
    required int pendingModerations,
    required int flaggedAlerts,
    required double averageResponseTime,
    Map<String, int>? alertsByType,
    Map<String, int>? alertsByStatus,
    Map<String, int>? usersByRegion,
    List<HotspotModel>? hotspots,
    DateTime? lastUpdated,
  }) = _DashboardMetrics;

  factory DashboardMetrics.fromJson(Map<String, dynamic> json) =>
      _$DashboardMetricsFromJson(json);
}

@freezed
class SystemHealthModel with _$SystemHealthModel {
  const factory SystemHealthModel({
    required String status,
    required double cpuUsage,
    required double memoryUsage,
    required double diskUsage,
    required int activeConnections,
    required double responseTime,
    Map<String, dynamic>? services,
    DateTime? lastCheck,
  }) = _SystemHealthModel;

  factory SystemHealthModel.fromJson(Map<String, dynamic> json) =>
      _$SystemHealthModelFromJson(json);
}

@freezed
class UserStatistics with _$UserStatistics {
  const factory UserStatistics({
    required int total,
    required int active,
    required int verified,
    required int newToday,
    required int newThisWeek,
    required int newThisMonth,
    Map<String, int>? byRole,
    Map<String, int>? byRegion,
    Map<String, int>? byAge,
    DateTime? lastUpdated,
  }) = _UserStatistics;

  factory UserStatistics.fromJson(Map<String, dynamic> json) =>
      _$UserStatisticsFromJson(json);
}

@freezed
class AlertStatistics with _$AlertStatistics {
  const factory AlertStatistics({
    required int total,
    required int active,
    required int resolved,
    required int falseAlarms,
    required int newToday,
    required int newThisWeek,
    required int newThisMonth,
    required double averageResolutionTime,
    Map<String, int>? byType,
    Map<String, int>? byStatus,
    Map<String, int>? byRegion,
    DateTime? lastUpdated,
  }) = _AlertStatistics;

  factory AlertStatistics.fromJson(Map<String, dynamic> json) =>
      _$AlertStatisticsFromJson(json);
}

@freezed
class ModerationStatistics with _$ModerationStatistics {
  const factory ModerationStatistics({
    required int totalActions,
    required int approved,
    required int rejected,
    required int pending,
    required int flagged,
    required double averageProcessingTime,
    Map<String, int>? actionsByModerator,
    Map<String, int>? actionsByType,
    DateTime? lastUpdated,
  }) = _ModerationStatistics;

  factory ModerationStatistics.fromJson(Map<String, dynamic> json) =>
      _$ModerationStatisticsFromJson(json);
}

@freezed
class HotspotModel with _$HotspotModel {
  const factory HotspotModel({
    required String id,
    required double latitude,
    required double longitude,
    required String name,
    required int alertCount,
    required double riskScore,
    String? description,
    DateTime? lastAlert,
  }) = _HotspotModel;

  factory HotspotModel.fromJson(Map<String, dynamic> json) =>
      _$HotspotModelFromJson(json);
}

@freezed
class LogEntryModel with _$LogEntryModel {
  const factory LogEntryModel({
    required String id,
    required String level,
    required String message,
    required String source,
    String? userId,
    String? alertId,
    Map<String, dynamic>? metadata,
    DateTime? timestamp,
  }) = _LogEntryModel;

  factory LogEntryModel.fromJson(Map<String, dynamic> json) =>
      _$LogEntryModelFromJson(json);
}

@freezed
class PerformanceMetrics with _$PerformanceMetrics {
  const factory PerformanceMetrics({
    required double averageResponseTime,
    required double p95ResponseTime,
    required double p99ResponseTime,
    required int requestsPerSecond,
    required double errorRate,
    required int activeUsers,
    Map<String, double>? endpointMetrics,
    DateTime? timestamp,
  }) = _PerformanceMetrics;

  factory PerformanceMetrics.fromJson(Map<String, dynamic> json) =>
      _$PerformanceMetricsFromJson(json);
}