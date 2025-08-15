part of 'notifications_bloc.dart';

@freezed
class NotificationsState with _$NotificationsState {
  const factory NotificationsState.initial() = NotificationsInitial;
  const factory NotificationsState.loading() = NotificationsLoading;
  const factory NotificationsState.loaded({
    required List<NotificationModel> notifications,
    required bool hasMore,
  }) = NotificationsLoaded;
  const factory NotificationsState.unreadCountLoaded({required int count}) = NotificationsUnreadCountLoaded;
  const factory NotificationsState.allMarkedAsRead() = NotificationsAllMarkedAsRead;
  const factory NotificationsState.broadcasting() = NotificationsBroadcasting;
  const factory NotificationsState.broadcastSent() = NotificationsBroadcastSent;
  const factory NotificationsState.error({required String message}) = NotificationsError;
}