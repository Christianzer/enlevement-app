part of 'admin_bloc.dart';

@freezed
class AdminState with _$AdminState {
  const factory AdminState.initial() = AdminInitial;
  const factory AdminState.loading() = AdminLoading;
  const factory AdminState.dashboardLoaded({required DashboardMetrics metrics}) = AdminDashboardLoaded;
  const factory AdminState.systemHealthLoaded({required SystemHealthModel systemHealth}) = AdminSystemHealthLoaded;
  const factory AdminState.userStatisticsLoaded({required UserStatistics statistics}) = AdminUserStatisticsLoaded;
  const factory AdminState.alertStatisticsLoaded({required AlertStatistics statistics}) = AdminAlertStatisticsLoaded;
  const factory AdminState.moderationStatisticsLoaded({required ModerationStatistics statistics}) = AdminModerationStatisticsLoaded;
  const factory AdminState.logsLoaded({required List<LogEntryModel> logs}) = AdminLogsLoaded;
  const factory AdminState.performanceMetricsLoaded({required PerformanceMetrics metrics}) = AdminPerformanceMetricsLoaded;
  const factory AdminState.exporting() = AdminExporting;
  const factory AdminState.dataExported({
    required dynamic data,
    required String format,
    required String dataType,
  }) = AdminDataExported;
  const factory AdminState.error({required String message}) = AdminError;
}