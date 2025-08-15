part of 'admin_bloc.dart';

abstract class AdminEvent extends Equatable {
  const AdminEvent();

  @override
  List<Object?> get props => [];
}

class AdminDashboardLoadRequested extends AdminEvent {
  const AdminDashboardLoadRequested();
}

class AdminSystemHealthLoadRequested extends AdminEvent {
  const AdminSystemHealthLoadRequested();
}

class AdminUserStatisticsLoadRequested extends AdminEvent {
  const AdminUserStatisticsLoadRequested();
}

class AdminAlertStatisticsLoadRequested extends AdminEvent {
  const AdminAlertStatisticsLoadRequested();
}

class AdminModerationStatisticsLoadRequested extends AdminEvent {
  const AdminModerationStatisticsLoadRequested();
}

class AdminLogsLoadRequested extends AdminEvent {
  final int limit;
  final String? level;

  const AdminLogsLoadRequested({
    this.limit = 100,
    this.level,
  });

  @override
  List<Object?> get props => [limit, level];
}

class AdminPerformanceMetricsLoadRequested extends AdminEvent {
  const AdminPerformanceMetricsLoadRequested();
}

class AdminExportDataRequested extends AdminEvent {
  final String dataType; // 'users' or 'alerts'
  final String format; // 'json', 'csv', 'excel'
  final DateTime? startDate;
  final DateTime? endDate;

  const AdminExportDataRequested({
    required this.dataType,
    required this.format,
    this.startDate,
    this.endDate,
  });

  @override
  List<Object?> get props => [dataType, format, startDate, endDate];
}