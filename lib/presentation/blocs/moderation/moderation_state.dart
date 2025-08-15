part of 'moderation_bloc.dart';

@freezed
class ModerationState with _$ModerationState {
  const factory ModerationState.initial() = ModerationInitial;
  
  const factory ModerationState.loading() = ModerationLoading;
  
  const factory ModerationState.pendingAlertsLoaded({
    required List<AlertModel> alerts,
    required int totalCount,
    required bool hasMore,
    required int currentPage,
  }) = ModerationPendingAlertsLoaded;
  
  const factory ModerationState.reportedAlertsLoaded({
    required List<AlertModel> alerts,
    required int totalCount,
    required bool hasMore,
    required int currentPage,
  }) = ModerationReportedAlertsLoaded;
  
  const factory ModerationState.alertApproved({
    required String alertId,
    required String message,
  }) = ModerationAlertApproved;
  
  const factory ModerationState.alertRejected({
    required String alertId,
    required String message,
  }) = ModerationAlertRejected;
  
  const factory ModerationState.alertReported({
    required String alertId,
    required String message,
  }) = ModerationAlertReported;
  
  const factory ModerationState.reportDismissed({
    required String alertId,
    required String message,
  }) = ModerationReportDismissed;
  
  const factory ModerationState.alertDeleted({
    required String alertId,
    required String message,
  }) = ModerationAlertDeleted;
  
  const factory ModerationState.statsLoaded({
    required ModerationStats stats,
  }) = ModerationStatsLoaded;
  
  const factory ModerationState.bulkActionCompleted({
    required String action,
    required int count,
    required String message,
  }) = ModerationBulkActionCompleted;
  
  const factory ModerationState.error({
    required String message,
  }) = ModerationError;
}