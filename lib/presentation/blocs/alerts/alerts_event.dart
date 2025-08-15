part of 'alerts_bloc.dart';

abstract class AlertsEvent extends Equatable {
  const AlertsEvent();

  @override
  List<Object?> get props => [];
}

class AlertsLoadRequested extends AlertsEvent {
  final int page;
  final int limit;
  final String? status;
  final String? type;
  final String? search;

  const AlertsLoadRequested({
    required this.page,
    required this.limit,
    this.status,
    this.type,
    this.search,
  });

  @override
  List<Object?> get props => [page, limit, status, type, search];
}

class AlertsNearbyLoadRequested extends AlertsEvent {
  final double latitude;
  final double longitude;
  final double radius;
  final int page;
  final int limit;

  const AlertsNearbyLoadRequested({
    required this.latitude,
    required this.longitude,
    required this.radius,
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object> get props => [latitude, longitude, radius, page, limit];
}

class AlertsMyLoadRequested extends AlertsEvent {
  final int page;
  final int limit;

  const AlertsMyLoadRequested({
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object> get props => [page, limit];
}

class AlertCreateRequested extends AlertsEvent {
  final String personName;
  final int personAge;
  final String description;
  final String lastSeenLocation;
  final double latitude;
  final double longitude;
  final String type;
  final String photoPath;

  const AlertCreateRequested({
    required this.personName,
    required this.personAge,
    required this.description,
    required this.lastSeenLocation,
    required this.latitude,
    required this.longitude,
    required this.type,
    required this.photoPath,
  });

  @override
  List<Object> get props => [
        personName,
        personAge,
        description,
        lastSeenLocation,
        latitude,
        longitude,
        type,
        photoPath,
      ];
}

class AlertDetailsLoadRequested extends AlertsEvent {
  final String alertId;

  const AlertDetailsLoadRequested({required this.alertId});

  @override
  List<Object> get props => [alertId];
}

class AlertStatusUpdateRequested extends AlertsEvent {
  final String alertId;
  final String status;
  final String? resolution;

  const AlertStatusUpdateRequested({
    required this.alertId,
    required this.status,
    this.resolution,
  });

  @override
  List<Object?> get props => [alertId, status, resolution];
}

class AlertShareRequested extends AlertsEvent {
  final String alertId;

  const AlertShareRequested({required this.alertId});

  @override
  List<Object> get props => [alertId];
}

class AlertsSearchRequested extends AlertsEvent {
  final String query;

  const AlertsSearchRequested({required this.query});

  @override
  List<Object> get props => [query];
}

class AlertsFilterChanged extends AlertsEvent {
  final String? status;
  final String? type;

  const AlertsFilterChanged({
    this.status,
    this.type,
  });

  @override
  List<Object?> get props => [status, type];
}