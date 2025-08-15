part of 'moderation_bloc.dart';

abstract class ModerationEvent extends Equatable {
  const ModerationEvent();

  @override
  List<Object?> get props => [];
}

class ModerationLoadPendingAlerts extends ModerationEvent {
  final int page;
  final int limit;
  final String? searchQuery;

  const ModerationLoadPendingAlerts({
    this.page = 1,
    this.limit = 20,
    this.searchQuery,
  });

  @override
  List<Object?> get props => [page, limit, searchQuery];
}

class ModerationLoadReportedAlerts extends ModerationEvent {
  final int page;
  final int limit;
  final String? searchQuery;

  const ModerationLoadReportedAlerts({
    this.page = 1,
    this.limit = 20,
    this.searchQuery,
  });

  @override
  List<Object?> get props => [page, limit, searchQuery];
}

class ModerationApproveAlert extends ModerationEvent {
  final String alertId;
  final String? moderatorNotes;

  const ModerationApproveAlert({
    required this.alertId,
    this.moderatorNotes,
  });

  @override
  List<Object?> get props => [alertId, moderatorNotes];
}

class ModerationRejectAlert extends ModerationEvent {
  final String alertId;
  final String reason;
  final String? moderatorNotes;

  const ModerationRejectAlert({
    required this.alertId,
    required this.reason,
    this.moderatorNotes,
  });

  @override
  List<Object?> get props => [alertId, reason, moderatorNotes];
}

class ModerationReportAlert extends ModerationEvent {
  final String alertId;
  final String reason;
  final String? description;
  final String reporterUserId;

  const ModerationReportAlert({
    required this.alertId,
    required this.reason,
    this.description,
    required this.reporterUserId,
  });

  @override
  List<Object?> get props => [alertId, reason, description, reporterUserId];
}

class ModerationDismissReport extends ModerationEvent {
  final String alertId;
  final String? moderatorNotes;

  const ModerationDismissReport({
    required this.alertId,
    this.moderatorNotes,
  });

  @override
  List<Object?> get props => [alertId, moderatorNotes];
}

class ModerationDeleteAlert extends ModerationEvent {
  final String alertId;

  const ModerationDeleteAlert({required this.alertId});

  @override
  List<Object?> get props => [alertId];
}

class ModerationLoadModerationStats extends ModerationEvent {
  const ModerationLoadModerationStats();
}

class ModerationBulkApprove extends ModerationEvent {
  final List<String> alertIds;
  final String? moderatorNotes;

  const ModerationBulkApprove({
    required this.alertIds,
    this.moderatorNotes,
  });

  @override
  List<Object?> get props => [alertIds, moderatorNotes];
}

class ModerationBulkReject extends ModerationEvent {
  final List<String> alertIds;
  final String reason;
  final String? moderatorNotes;

  const ModerationBulkReject({
    required this.alertIds,
    required this.reason,
    this.moderatorNotes,
  });

  @override
  List<Object?> get props => [alertIds, reason, moderatorNotes];
}