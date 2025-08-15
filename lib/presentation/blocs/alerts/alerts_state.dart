part of 'alerts_bloc.dart';

@freezed
class AlertsState with _$AlertsState {
  const factory AlertsState.initial() = AlertsInitial;
  const factory AlertsState.loading() = AlertsLoading;
  const factory AlertsState.creating() = AlertsCreating;
  const factory AlertsState.loaded({required List<AlertModel> alerts}) = AlertsLoaded;
  const factory AlertsState.created({required AlertModel alert}) = AlertCreated;
  const factory AlertsState.detailsLoaded({required AlertModel alert}) = AlertDetailsLoaded;
  const factory AlertsState.shared() = AlertShared;
  const factory AlertsState.error({required String message}) = AlertsError;
}