import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:dio/dio.dart';
import '../../../data/models/notification_model.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_endpoints.dart';

part 'notifications_event.dart';
part 'notifications_state.dart';

class NotificationsBloc extends Bloc<NotificationsEvent, NotificationsState> {
  final ApiClient _apiClient;

  NotificationsBloc({required ApiClient apiClient})
      : _apiClient = apiClient,
        super(const NotificationsState.initial()) {
    on<NotificationsLoadRequested>(_onNotificationsLoadRequested);
    on<NotificationMarkAsReadRequested>(_onNotificationMarkAsReadRequested);
    on<NotificationsMarkAllAsReadRequested>(_onNotificationsMarkAllAsReadRequested);
    on<NotificationDeleteRequested>(_onNotificationDeleteRequested);
    on<NotificationsUnreadCountRequested>(_onNotificationsUnreadCountRequested);
    on<NotificationsBroadcastRequested>(_onNotificationsBroadcastRequested);
  }

  Future<void> _onNotificationsLoadRequested(
    NotificationsLoadRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    if (event.page == 1) {
      emit(const NotificationsState.loading());
    }

    try {
      final response = await _apiClient.get(
        ApiEndpoints.notifications,
        queryParameters: {
          'page': event.page,
          'limit': event.limit,
        },
      );

      final notificationsResponse = NotificationsListResponse.fromJson(response.data);
      
      if (event.page == 1) {
        emit(NotificationsState.loaded(
          notifications: notificationsResponse.notifications,
          hasMore: notificationsResponse.hasNext ?? false,
        ));
      } else {
        final currentState = state;
        if (currentState is NotificationsLoaded) {
          final updatedNotifications = [
            ...currentState.notifications,
            ...notificationsResponse.notifications
          ];
          emit(NotificationsState.loaded(
            notifications: updatedNotifications,
            hasMore: notificationsResponse.hasNext ?? false,
          ));
        }
      }
    } catch (e) {
      emit(NotificationsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onNotificationMarkAsReadRequested(
    NotificationMarkAsReadRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    try {
      await _apiClient.patch(
        ApiEndpoints.notificationRead(event.notificationId),
      );

      // Update local state
      final currentState = state;
      if (currentState is NotificationsLoaded) {
        final updatedNotifications = currentState.notifications.map((notification) {
          if (notification.id == event.notificationId) {
            return notification.copyWith(isRead: true, readAt: DateTime.now());
          }
          return notification;
        }).toList();
        
        emit(NotificationsState.loaded(
          notifications: updatedNotifications,
          hasMore: currentState.hasMore,
        ));
      }
    } catch (e) {
      emit(NotificationsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onNotificationsMarkAllAsReadRequested(
    NotificationsMarkAllAsReadRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    try {
      await _apiClient.patch(ApiEndpoints.notificationsMarkAllRead);

      // Update local state
      final currentState = state;
      if (currentState is NotificationsLoaded) {
        final updatedNotifications = currentState.notifications.map((notification) {
          return notification.copyWith(isRead: true, readAt: DateTime.now());
        }).toList();
        
        emit(NotificationsState.loaded(
          notifications: updatedNotifications,
          hasMore: currentState.hasMore,
        ));
      }

      emit(const NotificationsState.allMarkedAsRead());
    } catch (e) {
      emit(NotificationsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onNotificationDeleteRequested(
    NotificationDeleteRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    try {
      await _apiClient.delete(
        ApiEndpoints.notificationDelete(event.notificationId),
      );

      // Update local state
      final currentState = state;
      if (currentState is NotificationsLoaded) {
        final updatedNotifications = currentState.notifications
            .where((notification) => notification.id != event.notificationId)
            .toList();
        
        emit(NotificationsState.loaded(
          notifications: updatedNotifications,
          hasMore: currentState.hasMore,
        ));
      }
    } catch (e) {
      emit(NotificationsState.error(message: _getErrorMessage(e)));
    }
  }

  Future<void> _onNotificationsUnreadCountRequested(
    NotificationsUnreadCountRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    try {
      final response = await _apiClient.get(
        ApiEndpoints.notificationsUnreadCount,
      );

      final countResponse = UnreadCountResponse.fromJson(response.data);
      emit(NotificationsState.unreadCountLoaded(count: countResponse.count));
    } catch (e) {
      // Don't emit error for unread count, just ignore
    }
  }

  Future<void> _onNotificationsBroadcastRequested(
    NotificationsBroadcastRequested event,
    Emitter<NotificationsState> emit,
  ) async {
    emit(const NotificationsState.broadcasting());

    try {
      await _apiClient.post(
        ApiEndpoints.notificationsBroadcast,
        data: BroadcastNotificationRequest(
          title: event.title,
          body: event.body,
          imageUrl: event.imageUrl,
          data: event.data,
          targetUserIds: event.targetUserIds,
          targetRole: event.targetRole,
          targetLatitude: event.targetLatitude,
          targetLongitude: event.targetLongitude,
          targetRadius: event.targetRadius,
        ).toJson(),
      );

      emit(const NotificationsState.broadcastSent());
    } catch (e) {
      emit(NotificationsState.error(message: _getErrorMessage(e)));
    }
  }

  String _getErrorMessage(dynamic error) {
    if (error is DioException) {
      if (error.response?.statusCode == 401) {
        return 'Vous devez être connecté pour voir les notifications.';
      } else if (error.response?.statusCode == 403) {
        return 'Vous n\'avez pas l\'autorisation d\'effectuer cette action.';
      } else if (error.response?.statusCode >= 500) {
        return 'Erreur du serveur. Veuillez réessayer plus tard.';
      }
    }
    return 'Une erreur s\'est produite lors du chargement des notifications.';
  }
}