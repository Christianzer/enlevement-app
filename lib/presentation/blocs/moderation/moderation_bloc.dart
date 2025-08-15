import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import '../../../data/models/alert_model.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_endpoints.dart';

part 'moderation_event.dart';
part 'moderation_state.dart';
part 'moderation_bloc.freezed.dart';

class ModerationBloc extends Bloc<ModerationEvent, ModerationState> {
  final ApiClient _apiClient;

  ModerationBloc({required ApiClient apiClient})
      : _apiClient = apiClient,
        super(const ModerationState.initial()) {
    on<ModerationLoadPendingAlerts>(_onLoadPendingAlerts);
    on<ModerationLoadReportedAlerts>(_onLoadReportedAlerts);
    on<ModerationApproveAlert>(_onApproveAlert);
    on<ModerationRejectAlert>(_onRejectAlert);
    on<ModerationReportAlert>(_onReportAlert);
    on<ModerationDismissReport>(_onDismissReport);
    on<ModerationDeleteAlert>(_onDeleteAlert);
    on<ModerationLoadModerationStats>(_onLoadModerationStats);
    on<ModerationBulkApprove>(_onBulkApprove);
    on<ModerationBulkReject>(_onBulkReject);
  }

  Future<void> _onLoadPendingAlerts(
    ModerationLoadPendingAlerts event,
    Emitter<ModerationState> emit,
  ) async {
    emit(const ModerationState.loading());

    try {
      final response = await _apiClient.get(
        ApiEndpoints.moderationPendingAlerts,
        queryParameters: {
          'page': event.page,
          'limit': event.limit,
          'search': event.searchQuery,
        },
      );

      final alerts = (response.data['alerts'] as List)
          .map((json) => AlertModel.fromJson(json))
          .toList();

      final totalCount = response.data['totalCount'] as int;
      final hasMore = response.data['hasMore'] as bool;

      emit(ModerationState.pendingAlertsLoaded(
        alerts: alerts,
        totalCount: totalCount,
        hasMore: hasMore,
        currentPage: event.page,
      ));
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onLoadReportedAlerts(
    ModerationLoadReportedAlerts event,
    Emitter<ModerationState> emit,
  ) async {
    emit(const ModerationState.loading());

    try {
      final response = await _apiClient.get(
        ApiEndpoints.moderationReportedAlerts,
        queryParameters: {
          'page': event.page,
          'limit': event.limit,
          'search': event.searchQuery,
        },
      );

      final alerts = (response.data['alerts'] as List)
          .map((json) => AlertModel.fromJson(json))
          .toList();

      final totalCount = response.data['totalCount'] as int;
      final hasMore = response.data['hasMore'] as bool;

      emit(ModerationState.reportedAlertsLoaded(
        alerts: alerts,
        totalCount: totalCount,
        hasMore: hasMore,
        currentPage: event.page,
      ));
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onApproveAlert(
    ModerationApproveAlert event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      await _apiClient.post(
        ApiEndpoints.moderationApproveAlert(event.alertId),
        data: {
          'moderatorNotes': event.moderatorNotes,
        },
      );

      emit(ModerationState.alertApproved(
        alertId: event.alertId,
        message: 'Alerte approuvée avec succès',
      ));

      // Recharger la liste après l'action
      if (state is ModerationPendingAlertsLoaded) {
        final currentState = state as ModerationPendingAlertsLoaded;
        add(ModerationLoadPendingAlerts(
          page: currentState.currentPage,
          limit: 20,
        ));
      }
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onRejectAlert(
    ModerationRejectAlert event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      await _apiClient.post(
        ApiEndpoints.moderationRejectAlert(event.alertId),
        data: {
          'reason': event.reason,
          'moderatorNotes': event.moderatorNotes,
        },
      );

      emit(ModerationState.alertRejected(
        alertId: event.alertId,
        message: 'Alerte rejetée avec succès',
      ));

      // Recharger la liste après l'action
      if (state is ModerationPendingAlertsLoaded) {
        final currentState = state as ModerationPendingAlertsLoaded;
        add(ModerationLoadPendingAlerts(
          page: currentState.currentPage,
          limit: 20,
        ));
      }
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onReportAlert(
    ModerationReportAlert event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      await _apiClient.post(
        ApiEndpoints.moderationReportAlert(event.alertId),
        data: {
          'reason': event.reason,
          'description': event.description,
          'reporterUserId': event.reporterUserId,
        },
      );

      emit(ModerationState.alertReported(
        alertId: event.alertId,
        message: 'Alerte signalée avec succès',
      ));
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onDismissReport(
    ModerationDismissReport event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      await _apiClient.post(
        ApiEndpoints.moderationDismissReport(event.alertId),
        data: {
          'moderatorNotes': event.moderatorNotes,
        },
      );

      emit(ModerationState.reportDismissed(
        alertId: event.alertId,
        message: 'Signalement rejeté avec succès',
      ));

      // Recharger la liste après l'action
      if (state is ModerationReportedAlertsLoaded) {
        final currentState = state as ModerationReportedAlertsLoaded;
        add(ModerationLoadReportedAlerts(
          page: currentState.currentPage,
          limit: 20,
        ));
      }
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onDeleteAlert(
    ModerationDeleteAlert event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      await _apiClient.delete(
        ApiEndpoints.moderationDeleteAlert(event.alertId),
      );

      emit(ModerationState.alertDeleted(
        alertId: event.alertId,
        message: 'Alerte supprimée avec succès',
      ));

      // Recharger la liste appropriée
      if (state is ModerationPendingAlertsLoaded) {
        final currentState = state as ModerationPendingAlertsLoaded;
        add(ModerationLoadPendingAlerts(
          page: currentState.currentPage,
          limit: 20,
        ));
      } else if (state is ModerationReportedAlertsLoaded) {
        final currentState = state as ModerationReportedAlertsLoaded;
        add(ModerationLoadReportedAlerts(
          page: currentState.currentPage,
          limit: 20,
        ));
      }
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onLoadModerationStats(
    ModerationLoadModerationStats event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      final response = await _apiClient.get(ApiEndpoints.moderationStats);
      
      final stats = ModerationStats.fromJson(response.data);
      
      emit(ModerationState.statsLoaded(stats: stats));
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onBulkApprove(
    ModerationBulkApprove event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      await _apiClient.post(
        ApiEndpoints.moderationBulkApprove,
        data: {
          'alertIds': event.alertIds,
          'moderatorNotes': event.moderatorNotes,
        },
      );

      emit(ModerationState.bulkActionCompleted(
        action: 'approve',
        count: event.alertIds.length,
        message: '${event.alertIds.length} alertes approuvées avec succès',
      ));

      // Recharger la liste
      if (state is ModerationPendingAlertsLoaded) {
        final currentState = state as ModerationPendingAlertsLoaded;
        add(ModerationLoadPendingAlerts(
          page: currentState.currentPage,
          limit: 20,
        ));
      }
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onBulkReject(
    ModerationBulkReject event,
    Emitter<ModerationState> emit,
  ) async {
    try {
      await _apiClient.post(
        ApiEndpoints.moderationBulkReject,
        data: {
          'alertIds': event.alertIds,
          'reason': event.reason,
          'moderatorNotes': event.moderatorNotes,
        },
      );

      emit(ModerationState.bulkActionCompleted(
        action: 'reject',
        count: event.alertIds.length,
        message: '${event.alertIds.length} alertes rejetées avec succès',
      ));

      // Recharger la liste
      if (state is ModerationPendingAlertsLoaded) {
        final currentState = state as ModerationPendingAlertsLoaded;
        add(ModerationLoadPendingAlerts(
          page: currentState.currentPage,
          limit: 20,
        ));
      }
    } catch (e) {
      emit(ModerationState.error(message: _getErrorMessage(e)));
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 401) {
        return 'Vous devez être connecté pour effectuer cette action.';
      } else if (error.response?.statusCode == 403) {
        return 'Vous n\'avez pas les droits de modération.';
      } else if (error.response?.statusCode == 404) {
        return 'Alerte non trouvée.';
      } else if (error.response?.statusCode >= 500) {
        return 'Erreur du serveur. Veuillez réessayer plus tard.';
      }
    }
    return 'Une erreur s\'est produite lors de l\'opération.';
  }
}

class ModerationStats {
  final int pendingCount;
  final int reportedCount;
  final int approvedToday;
  final int rejectedToday;
  final int totalProcessed;
  final double approvalRate;
  final Map<String, int> reportReasons;
  final Map<String, int> rejectionReasons;

  const ModerationStats({
    required this.pendingCount,
    required this.reportedCount,
    required this.approvedToday,
    required this.rejectedToday,
    required this.totalProcessed,
    required this.approvalRate,
    required this.reportReasons,
    required this.rejectionReasons,
  });

  factory ModerationStats.fromJson(Map<String, dynamic> json) {
    return ModerationStats(
      pendingCount: json['pendingCount'] ?? 0,
      reportedCount: json['reportedCount'] ?? 0,
      approvedToday: json['approvedToday'] ?? 0,
      rejectedToday: json['rejectedToday'] ?? 0,
      totalProcessed: json['totalProcessed'] ?? 0,
      approvalRate: (json['approvalRate'] ?? 0).toDouble(),
      reportReasons: Map<String, int>.from(json['reportReasons'] ?? {}),
      rejectionReasons: Map<String, int>.from(json['rejectionReasons'] ?? {}),
    );
  }
}