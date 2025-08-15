import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import '../../../data/models/admin_model.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_endpoints.dart';

part 'admin_event.dart';
part 'admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  final ApiClient _apiClient;

  AdminBloc({required ApiClient apiClient})
      : _apiClient = apiClient,
        super(const AdminState.initial()) {
    on<AdminDashboardLoadRequested>(_onAdminDashboardLoadRequested);
    on<AdminSystemHealthLoadRequested>(_onAdminSystemHealthLoadRequested);
    on<AdminUserStatisticsLoadRequested>(_onAdminUserStatisticsLoadRequested);
    on<AdminAlertStatisticsLoadRequested>(_onAdminAlertStatisticsLoadRequested);
    on<AdminModerationStatisticsLoadRequested>(_onAdminModerationStatisticsLoadRequested);
    on<AdminLogsLoadRequested>(_onAdminLogsLoadRequested);
    on<AdminPerformanceMetricsLoadRequested>(_onAdminPerformanceMetricsLoadRequested);
    on<AdminExportDataRequested>(_onAdminExportDataRequested);
  }

  Future<void> _onAdminDashboardLoadRequested(
    AdminDashboardLoadRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(const AdminState.loading());

    try {
      final response = await _apiClient.get(ApiEndpoints.adminDashboard);
      final metrics = DashboardMetrics.fromJson(response.data);
      
      emit(AdminState.dashboardLoaded(metrics: metrics));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAdminSystemHealthLoadRequested(
    AdminSystemHealthLoadRequested event,
    Emitter<AdminState> emit,
  ) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminSystemHealth);
      final systemHealth = SystemHealthModel.fromJson(response.data);
      
      emit(AdminState.systemHealthLoaded(systemHealth: systemHealth));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAdminUserStatisticsLoadRequested(
    AdminUserStatisticsLoadRequested event,
    Emitter<AdminState> emit,
  ) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminStatsUsers);
      final userStats = UserStatistics.fromJson(response.data);
      
      emit(AdminState.userStatisticsLoaded(statistics: userStats));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAdminAlertStatisticsLoadRequested(
    AdminAlertStatisticsLoadRequested event,
    Emitter<AdminState> emit,
  ) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminStatsAlerts);
      final alertStats = AlertStatistics.fromJson(response.data);
      
      emit(AdminState.alertStatisticsLoaded(statistics: alertStats));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAdminModerationStatisticsLoadRequested(
    AdminModerationStatisticsLoadRequested event,
    Emitter<AdminState> emit,
  ) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminStatsModeration);
      final moderationStats = ModerationStatistics.fromJson(response.data);
      
      emit(AdminState.moderationStatisticsLoaded(statistics: moderationStats));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAdminLogsLoadRequested(
    AdminLogsLoadRequested event,
    Emitter<AdminState> emit,
  ) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.adminLogsRecent,
        queryParameters: {
          'limit': event.limit,
          'level': event.level,
        },
      );
      
      final logs = (response.data as List)
          .map((json) => LogEntryModel.fromJson(json))
          .toList();
      
      emit(AdminState.logsLoaded(logs: logs));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAdminPerformanceMetricsLoadRequested(
    AdminPerformanceMetricsLoadRequested event,
    Emitter<AdminState> emit,
  ) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.adminPerformanceMetrics);
      final metrics = PerformanceMetrics.fromJson(response.data);
      
      emit(AdminState.performanceMetricsLoaded(metrics: metrics));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAdminExportDataRequested(
    AdminExportDataRequested event,
    Emitter<AdminState> emit,
  ) async {
    emit(const AdminState.exporting());

    try {
      final endpoint = event.dataType == 'users' 
          ? ApiEndpoints.adminExportUsers
          : ApiEndpoints.adminExportAlerts;
          
      final response = await _apiClient.get(
        endpoint,
        queryParameters: {
          'format': event.format,
          'startDate': event.startDate?.toIso8601String(),
          'endDate': event.endDate?.toIso8601String(),
        },
      );
      
      emit(AdminState.dataExported(
        data: response.data,
        format: event.format,
        dataType: event.dataType,
      ));
    } catch (e) {
      emit(AdminState.error(message: _getErrorMessage(e)));
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 401) {
        return 'Vous devez être connecté en tant qu\'administrateur.';
      } else if (error.response?.statusCode == 403) {
        return 'Vous n\'avez pas les droits d\'administration.';
      } else if (error.response?.statusCode >= 500) {
        return 'Erreur du serveur. Veuillez réessayer plus tard.';
      }
    }
    return 'Une erreur s\'est produite lors du chargement des données.';
  }
}