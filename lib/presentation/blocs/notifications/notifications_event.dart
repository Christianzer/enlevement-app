part of 'notifications_bloc.dart';

abstract class NotificationsEvent extends Equatable {
  const NotificationsEvent();

  @override
  List<Object?> get props => [];
}

class NotificationsLoadRequested extends NotificationsEvent {
  final int page;
  final int limit;

  const NotificationsLoadRequested({
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object> get props => [page, limit];
}

class NotificationMarkAsReadRequested extends NotificationsEvent {
  final String notificationId;

  const NotificationMarkAsReadRequested({required this.notificationId});

  @override
  List<Object> get props => [notificationId];
}

class NotificationsMarkAllAsReadRequested extends NotificationsEvent {
  const NotificationsMarkAllAsReadRequested();
}

class NotificationDeleteRequested extends NotificationsEvent {
  final String notificationId;

  const NotificationDeleteRequested({required this.notificationId});

  @override
  List<Object> get props => [notificationId];
}

class NotificationsUnreadCountRequested extends NotificationsEvent {
  const NotificationsUnreadCountRequested();
}

class NotificationsBroadcastRequested extends NotificationsEvent {
  final String title;
  final String body;
  final String? imageUrl;
  final Map<String, dynamic>? data;
  final List<String>? targetUserIds;
  final String? targetRole;
  final double? targetLatitude;
  final double? targetLongitude;
  final double? targetRadius;

  const NotificationsBroadcastRequested({
    required this.title,
    required this.body,
    this.imageUrl,
    this.data,
    this.targetUserIds,
    this.targetRole,
    this.targetLatitude,
    this.targetLongitude,
    this.targetRadius,
  });

  @override
  List<Object?> get props => [
    title,
    body,
    imageUrl,
    data,
    targetUserIds,
    targetRole,
    targetLatitude,
    targetLongitude,
    targetRadius,
  ];
}