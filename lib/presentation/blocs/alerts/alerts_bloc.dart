import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import '../../../data/models/alert_model.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_endpoints.dart';

part 'alerts_event.dart';
part 'alerts_state.dart';

class AlertsBloc extends Bloc<AlertsEvent, AlertsState> {
  final ApiClient _apiClient;

  AlertsBloc({required ApiClient apiClient})
      : _apiClient = apiClient,
        super(const AlertsState.initial()) {
    on<AlertsLoadRequested>(_onAlertsLoadRequested);
    on<AlertsNearbyLoadRequested>(_onAlertsNearbyLoadRequested);
    on<AlertsMyLoadRequested>(_onAlertsMyLoadRequested);
    on<AlertCreateRequested>(_onAlertCreateRequested);
    on<AlertDetailsLoadRequested>(_onAlertDetailsLoadRequested);
    on<AlertStatusUpdateRequested>(_onAlertStatusUpdateRequested);
    on<AlertShareRequested>(_onAlertShareRequested);
    on<AlertsSearchRequested>(_onAlertsSearchRequested);
    on<AlertsFilterChanged>(_onAlertsFilterChanged);
  }

  Future<void> _onAlertsLoadRequested(
    AlertsLoadRequested event,
    Emitter<AlertsState> emit,
  ) async {
    if (event.page == 1) {
      emit(const AlertsState.loading());
    }

    try {
      final response = await _apiClient.get(
        ApiEndpoints.alerts,
        queryParameters: {
          'page': event.page,
          'limit': event.limit,
          if (event.status != null) 'status': event.status,
          if (event.type != null) 'type': event.type,
          if (event.search != null) 'search': event.search,
        },
      );

      final alertsResponse = AlertsListResponse.fromJson(response.data);
      
      if (event.page == 1) {
        emit(AlertsState.loaded(alerts: alertsResponse.alerts));
      } else {
        // Append to existing alerts for pagination
        final currentState = state;
        if (currentState is AlertsLoaded) {
          final updatedAlerts = [...currentState.alerts, ...alertsResponse.alerts];
          emit(AlertsState.loaded(alerts: updatedAlerts));
        }
      }
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertsNearbyLoadRequested(
    AlertsNearbyLoadRequested event,
    Emitter<AlertsState> emit,
  ) async {
    emit(const AlertsState.loading());

    try {
      final response = await _apiClient.get(
        ApiEndpoints.alertsNearby,
        queryParameters: {
          'lat': event.latitude,
          'lng': event.longitude,
          'radius': event.radius,
          'page': event.page,
          'limit': event.limit,
        },
      );

      final alertsResponse = AlertsListResponse.fromJson(response.data);
      emit(AlertsState.loaded(alerts: alertsResponse.alerts));
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertsMyLoadRequested(
    AlertsMyLoadRequested event,
    Emitter<AlertsState> emit,
  ) async {
    emit(const AlertsState.loading());

    try {
      final response = await _apiClient.get(
        ApiEndpoints.myAlerts,
        queryParameters: {
          'page': event.page,
          'limit': event.limit,
        },
      );

      final alertsResponse = AlertsListResponse.fromJson(response.data);
      emit(AlertsState.loaded(alerts: alertsResponse.alerts));
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertCreateRequested(
    AlertCreateRequested event,
    Emitter<AlertsState> emit,
  ) async {
    emit(const AlertsState.creating());

    try {
      final formData = FormData.fromMap({
        'personName': event.personName,
        'personAge': event.personAge,
        'description': event.description,
        'lastSeenLocation': event.lastSeenLocation,
        'latitude': event.latitude,
        'longitude': event.longitude,
        'type': event.type,
        'photo': await MultipartFile.fromFile(event.photoPath),
      });

      final response = await _apiClient.post(
        ApiEndpoints.alerts,
        data: formData,
      );

      final alert = AlertModel.fromJson(response.data);
      emit(AlertsState.created(alert: alert));

      // Reload alerts after creation
      add(const AlertsLoadRequested(page: 1, limit: 20));
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertDetailsLoadRequested(
    AlertDetailsLoadRequested event,
    Emitter<AlertsState> emit,
  ) async {
    emit(const AlertsState.loading());

    try {
      final response = await _apiClient.get(
        ApiEndpoints.alertById(event.alertId),
      );

      final alert = AlertModel.fromJson(response.data);
      emit(AlertsState.detailsLoaded(alert: alert));
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertStatusUpdateRequested(
    AlertStatusUpdateRequested event,
    Emitter<AlertsState> emit,
  ) async {
    try {
      await _apiClient.patch(
        ApiEndpoints.alertStatus(event.alertId),
        data: AlertStatusUpdate(
          status: event.status,
          resolution: event.resolution,
        ).toJson(),
      );

      // Reload alert details
      add(AlertDetailsLoadRequested(alertId: event.alertId));
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertShareRequested(
    AlertShareRequested event,
    Emitter<AlertsState> emit,
  ) async {
    try {
      await _apiClient.post(
        ApiEndpoints.alertShare(event.alertId),
      );

      emit(const AlertsState.shared());
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertsSearchRequested(
    AlertsSearchRequested event,
    Emitter<AlertsState> emit,
  ) async {
    emit(const AlertsState.loading());

    try {
      final response = await _apiClient.get(
        ApiEndpoints.alerts,
        queryParameters: {
          'search': event.query,
          'page': 1,
          'limit': 20,
        },
      );

      final alertsResponse = AlertsListResponse.fromJson(response.data);
      emit(AlertsState.loaded(alerts: alertsResponse.alerts));
    } catch (e) {
      emit(AlertsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onAlertsFilterChanged(
    AlertsFilterChanged event,
    Emitter<AlertsState> emit,
  ) async {
    // Reload alerts with new filters
    add(AlertsLoadRequested(
      page: 1,
      limit: 20,
      status: event.status,
      type: event.type,
    ));
  }

  String _getErrorMessage(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 400) {
        return 'Données invalides. Veuillez vérifier les informations saisies.';
      } else if (error.response?.statusCode == 401) {
        return 'Vous devez être connecté pour effectuer cette action.';
      } else if (error.response?.statusCode == 403) {
        return 'Vous n\'avez pas l\'autorisation d\'effectuer cette action.';
      } else if (error.response?.statusCode == 404) {
        return 'Alerte non trouvée.';
      } else if (error.response?.statusCode >= 500) {
        return 'Erreur du serveur. Veuillez réessayer plus tard.';
      }
    }
    return 'Une erreur s\'est produite. Veuillez réessayer.';
  }
}