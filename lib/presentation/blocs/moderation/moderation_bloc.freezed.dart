// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ModerationState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModerationStateCopyWith<$Res> {
  factory $ModerationStateCopyWith(
          ModerationState value, $Res Function(ModerationState) then) =
      _$ModerationStateCopyWithImpl<$Res, ModerationState>;
}

/// @nodoc
class _$ModerationStateCopyWithImpl<$Res, $Val extends ModerationState>
    implements $ModerationStateCopyWith<$Res> {
  _$ModerationStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$ModerationInitialImplCopyWith<$Res> {
  factory _$$ModerationInitialImplCopyWith(_$ModerationInitialImpl value,
          $Res Function(_$ModerationInitialImpl) then) =
      __$$ModerationInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ModerationInitialImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationInitialImpl>
    implements _$$ModerationInitialImplCopyWith<$Res> {
  __$$ModerationInitialImplCopyWithImpl(_$ModerationInitialImpl _value,
      $Res Function(_$ModerationInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ModerationInitialImpl implements ModerationInitial {
  const _$ModerationInitialImpl();

  @override
  String toString() {
    return 'ModerationState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ModerationInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ModerationInitial implements ModerationState {
  const factory ModerationInitial() = _$ModerationInitialImpl;
}

/// @nodoc
abstract class _$$ModerationLoadingImplCopyWith<$Res> {
  factory _$$ModerationLoadingImplCopyWith(_$ModerationLoadingImpl value,
          $Res Function(_$ModerationLoadingImpl) then) =
      __$$ModerationLoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ModerationLoadingImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationLoadingImpl>
    implements _$$ModerationLoadingImplCopyWith<$Res> {
  __$$ModerationLoadingImplCopyWithImpl(_$ModerationLoadingImpl _value,
      $Res Function(_$ModerationLoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$ModerationLoadingImpl implements ModerationLoading {
  const _$ModerationLoadingImpl();

  @override
  String toString() {
    return 'ModerationState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$ModerationLoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class ModerationLoading implements ModerationState {
  const factory ModerationLoading() = _$ModerationLoadingImpl;
}

/// @nodoc
abstract class _$$ModerationPendingAlertsLoadedImplCopyWith<$Res> {
  factory _$$ModerationPendingAlertsLoadedImplCopyWith(
          _$ModerationPendingAlertsLoadedImpl value,
          $Res Function(_$ModerationPendingAlertsLoadedImpl) then) =
      __$$ModerationPendingAlertsLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<AlertModel> alerts, int totalCount, bool hasMore, int currentPage});
}

/// @nodoc
class __$$ModerationPendingAlertsLoadedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res,
        _$ModerationPendingAlertsLoadedImpl>
    implements _$$ModerationPendingAlertsLoadedImplCopyWith<$Res> {
  __$$ModerationPendingAlertsLoadedImplCopyWithImpl(
      _$ModerationPendingAlertsLoadedImpl _value,
      $Res Function(_$ModerationPendingAlertsLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alerts = null,
    Object? totalCount = null,
    Object? hasMore = null,
    Object? currentPage = null,
  }) {
    return _then(_$ModerationPendingAlertsLoadedImpl(
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<AlertModel>,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ModerationPendingAlertsLoadedImpl
    implements ModerationPendingAlertsLoaded {
  const _$ModerationPendingAlertsLoadedImpl(
      {required final List<AlertModel> alerts,
      required this.totalCount,
      required this.hasMore,
      required this.currentPage})
      : _alerts = alerts;

  final List<AlertModel> _alerts;
  @override
  List<AlertModel> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  @override
  final int totalCount;
  @override
  final bool hasMore;
  @override
  final int currentPage;

  @override
  String toString() {
    return 'ModerationState.pendingAlertsLoaded(alerts: $alerts, totalCount: $totalCount, hasMore: $hasMore, currentPage: $currentPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationPendingAlertsLoadedImpl &&
            const DeepCollectionEquality().equals(other._alerts, _alerts) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_alerts),
      totalCount,
      hasMore,
      currentPage);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationPendingAlertsLoadedImplCopyWith<
          _$ModerationPendingAlertsLoadedImpl>
      get copyWith => __$$ModerationPendingAlertsLoadedImplCopyWithImpl<
          _$ModerationPendingAlertsLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return pendingAlertsLoaded(alerts, totalCount, hasMore, currentPage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return pendingAlertsLoaded?.call(alerts, totalCount, hasMore, currentPage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (pendingAlertsLoaded != null) {
      return pendingAlertsLoaded(alerts, totalCount, hasMore, currentPage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return pendingAlertsLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return pendingAlertsLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (pendingAlertsLoaded != null) {
      return pendingAlertsLoaded(this);
    }
    return orElse();
  }
}

abstract class ModerationPendingAlertsLoaded implements ModerationState {
  const factory ModerationPendingAlertsLoaded(
      {required final List<AlertModel> alerts,
      required final int totalCount,
      required final bool hasMore,
      required final int currentPage}) = _$ModerationPendingAlertsLoadedImpl;

  List<AlertModel> get alerts;
  int get totalCount;
  bool get hasMore;
  int get currentPage;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationPendingAlertsLoadedImplCopyWith<
          _$ModerationPendingAlertsLoadedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationReportedAlertsLoadedImplCopyWith<$Res> {
  factory _$$ModerationReportedAlertsLoadedImplCopyWith(
          _$ModerationReportedAlertsLoadedImpl value,
          $Res Function(_$ModerationReportedAlertsLoadedImpl) then) =
      __$$ModerationReportedAlertsLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<AlertModel> alerts, int totalCount, bool hasMore, int currentPage});
}

/// @nodoc
class __$$ModerationReportedAlertsLoadedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res,
        _$ModerationReportedAlertsLoadedImpl>
    implements _$$ModerationReportedAlertsLoadedImplCopyWith<$Res> {
  __$$ModerationReportedAlertsLoadedImplCopyWithImpl(
      _$ModerationReportedAlertsLoadedImpl _value,
      $Res Function(_$ModerationReportedAlertsLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alerts = null,
    Object? totalCount = null,
    Object? hasMore = null,
    Object? currentPage = null,
  }) {
    return _then(_$ModerationReportedAlertsLoadedImpl(
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<AlertModel>,
      totalCount: null == totalCount
          ? _value.totalCount
          : totalCount // ignore: cast_nullable_to_non_nullable
              as int,
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _$ModerationReportedAlertsLoadedImpl
    implements ModerationReportedAlertsLoaded {
  const _$ModerationReportedAlertsLoadedImpl(
      {required final List<AlertModel> alerts,
      required this.totalCount,
      required this.hasMore,
      required this.currentPage})
      : _alerts = alerts;

  final List<AlertModel> _alerts;
  @override
  List<AlertModel> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  @override
  final int totalCount;
  @override
  final bool hasMore;
  @override
  final int currentPage;

  @override
  String toString() {
    return 'ModerationState.reportedAlertsLoaded(alerts: $alerts, totalCount: $totalCount, hasMore: $hasMore, currentPage: $currentPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationReportedAlertsLoadedImpl &&
            const DeepCollectionEquality().equals(other._alerts, _alerts) &&
            (identical(other.totalCount, totalCount) ||
                other.totalCount == totalCount) &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_alerts),
      totalCount,
      hasMore,
      currentPage);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationReportedAlertsLoadedImplCopyWith<
          _$ModerationReportedAlertsLoadedImpl>
      get copyWith => __$$ModerationReportedAlertsLoadedImplCopyWithImpl<
          _$ModerationReportedAlertsLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return reportedAlertsLoaded(alerts, totalCount, hasMore, currentPage);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return reportedAlertsLoaded?.call(alerts, totalCount, hasMore, currentPage);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (reportedAlertsLoaded != null) {
      return reportedAlertsLoaded(alerts, totalCount, hasMore, currentPage);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return reportedAlertsLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return reportedAlertsLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (reportedAlertsLoaded != null) {
      return reportedAlertsLoaded(this);
    }
    return orElse();
  }
}

abstract class ModerationReportedAlertsLoaded implements ModerationState {
  const factory ModerationReportedAlertsLoaded(
      {required final List<AlertModel> alerts,
      required final int totalCount,
      required final bool hasMore,
      required final int currentPage}) = _$ModerationReportedAlertsLoadedImpl;

  List<AlertModel> get alerts;
  int get totalCount;
  bool get hasMore;
  int get currentPage;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationReportedAlertsLoadedImplCopyWith<
          _$ModerationReportedAlertsLoadedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationAlertApprovedImplCopyWith<$Res> {
  factory _$$ModerationAlertApprovedImplCopyWith(
          _$ModerationAlertApprovedImpl value,
          $Res Function(_$ModerationAlertApprovedImpl) then) =
      __$$ModerationAlertApprovedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String alertId, String message});
}

/// @nodoc
class __$$ModerationAlertApprovedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationAlertApprovedImpl>
    implements _$$ModerationAlertApprovedImplCopyWith<$Res> {
  __$$ModerationAlertApprovedImplCopyWithImpl(
      _$ModerationAlertApprovedImpl _value,
      $Res Function(_$ModerationAlertApprovedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alertId = null,
    Object? message = null,
  }) {
    return _then(_$ModerationAlertApprovedImpl(
      alertId: null == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ModerationAlertApprovedImpl implements ModerationAlertApproved {
  const _$ModerationAlertApprovedImpl(
      {required this.alertId, required this.message});

  @override
  final String alertId;
  @override
  final String message;

  @override
  String toString() {
    return 'ModerationState.alertApproved(alertId: $alertId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationAlertApprovedImpl &&
            (identical(other.alertId, alertId) || other.alertId == alertId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, alertId, message);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationAlertApprovedImplCopyWith<_$ModerationAlertApprovedImpl>
      get copyWith => __$$ModerationAlertApprovedImplCopyWithImpl<
          _$ModerationAlertApprovedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return alertApproved(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return alertApproved?.call(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (alertApproved != null) {
      return alertApproved(alertId, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return alertApproved(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return alertApproved?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (alertApproved != null) {
      return alertApproved(this);
    }
    return orElse();
  }
}

abstract class ModerationAlertApproved implements ModerationState {
  const factory ModerationAlertApproved(
      {required final String alertId,
      required final String message}) = _$ModerationAlertApprovedImpl;

  String get alertId;
  String get message;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationAlertApprovedImplCopyWith<_$ModerationAlertApprovedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationAlertRejectedImplCopyWith<$Res> {
  factory _$$ModerationAlertRejectedImplCopyWith(
          _$ModerationAlertRejectedImpl value,
          $Res Function(_$ModerationAlertRejectedImpl) then) =
      __$$ModerationAlertRejectedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String alertId, String message});
}

/// @nodoc
class __$$ModerationAlertRejectedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationAlertRejectedImpl>
    implements _$$ModerationAlertRejectedImplCopyWith<$Res> {
  __$$ModerationAlertRejectedImplCopyWithImpl(
      _$ModerationAlertRejectedImpl _value,
      $Res Function(_$ModerationAlertRejectedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alertId = null,
    Object? message = null,
  }) {
    return _then(_$ModerationAlertRejectedImpl(
      alertId: null == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ModerationAlertRejectedImpl implements ModerationAlertRejected {
  const _$ModerationAlertRejectedImpl(
      {required this.alertId, required this.message});

  @override
  final String alertId;
  @override
  final String message;

  @override
  String toString() {
    return 'ModerationState.alertRejected(alertId: $alertId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationAlertRejectedImpl &&
            (identical(other.alertId, alertId) || other.alertId == alertId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, alertId, message);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationAlertRejectedImplCopyWith<_$ModerationAlertRejectedImpl>
      get copyWith => __$$ModerationAlertRejectedImplCopyWithImpl<
          _$ModerationAlertRejectedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return alertRejected(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return alertRejected?.call(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (alertRejected != null) {
      return alertRejected(alertId, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return alertRejected(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return alertRejected?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (alertRejected != null) {
      return alertRejected(this);
    }
    return orElse();
  }
}

abstract class ModerationAlertRejected implements ModerationState {
  const factory ModerationAlertRejected(
      {required final String alertId,
      required final String message}) = _$ModerationAlertRejectedImpl;

  String get alertId;
  String get message;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationAlertRejectedImplCopyWith<_$ModerationAlertRejectedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationAlertReportedImplCopyWith<$Res> {
  factory _$$ModerationAlertReportedImplCopyWith(
          _$ModerationAlertReportedImpl value,
          $Res Function(_$ModerationAlertReportedImpl) then) =
      __$$ModerationAlertReportedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String alertId, String message});
}

/// @nodoc
class __$$ModerationAlertReportedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationAlertReportedImpl>
    implements _$$ModerationAlertReportedImplCopyWith<$Res> {
  __$$ModerationAlertReportedImplCopyWithImpl(
      _$ModerationAlertReportedImpl _value,
      $Res Function(_$ModerationAlertReportedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alertId = null,
    Object? message = null,
  }) {
    return _then(_$ModerationAlertReportedImpl(
      alertId: null == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ModerationAlertReportedImpl implements ModerationAlertReported {
  const _$ModerationAlertReportedImpl(
      {required this.alertId, required this.message});

  @override
  final String alertId;
  @override
  final String message;

  @override
  String toString() {
    return 'ModerationState.alertReported(alertId: $alertId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationAlertReportedImpl &&
            (identical(other.alertId, alertId) || other.alertId == alertId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, alertId, message);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationAlertReportedImplCopyWith<_$ModerationAlertReportedImpl>
      get copyWith => __$$ModerationAlertReportedImplCopyWithImpl<
          _$ModerationAlertReportedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return alertReported(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return alertReported?.call(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (alertReported != null) {
      return alertReported(alertId, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return alertReported(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return alertReported?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (alertReported != null) {
      return alertReported(this);
    }
    return orElse();
  }
}

abstract class ModerationAlertReported implements ModerationState {
  const factory ModerationAlertReported(
      {required final String alertId,
      required final String message}) = _$ModerationAlertReportedImpl;

  String get alertId;
  String get message;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationAlertReportedImplCopyWith<_$ModerationAlertReportedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationReportDismissedImplCopyWith<$Res> {
  factory _$$ModerationReportDismissedImplCopyWith(
          _$ModerationReportDismissedImpl value,
          $Res Function(_$ModerationReportDismissedImpl) then) =
      __$$ModerationReportDismissedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String alertId, String message});
}

/// @nodoc
class __$$ModerationReportDismissedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationReportDismissedImpl>
    implements _$$ModerationReportDismissedImplCopyWith<$Res> {
  __$$ModerationReportDismissedImplCopyWithImpl(
      _$ModerationReportDismissedImpl _value,
      $Res Function(_$ModerationReportDismissedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alertId = null,
    Object? message = null,
  }) {
    return _then(_$ModerationReportDismissedImpl(
      alertId: null == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ModerationReportDismissedImpl implements ModerationReportDismissed {
  const _$ModerationReportDismissedImpl(
      {required this.alertId, required this.message});

  @override
  final String alertId;
  @override
  final String message;

  @override
  String toString() {
    return 'ModerationState.reportDismissed(alertId: $alertId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationReportDismissedImpl &&
            (identical(other.alertId, alertId) || other.alertId == alertId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, alertId, message);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationReportDismissedImplCopyWith<_$ModerationReportDismissedImpl>
      get copyWith => __$$ModerationReportDismissedImplCopyWithImpl<
          _$ModerationReportDismissedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return reportDismissed(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return reportDismissed?.call(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (reportDismissed != null) {
      return reportDismissed(alertId, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return reportDismissed(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return reportDismissed?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (reportDismissed != null) {
      return reportDismissed(this);
    }
    return orElse();
  }
}

abstract class ModerationReportDismissed implements ModerationState {
  const factory ModerationReportDismissed(
      {required final String alertId,
      required final String message}) = _$ModerationReportDismissedImpl;

  String get alertId;
  String get message;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationReportDismissedImplCopyWith<_$ModerationReportDismissedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationAlertDeletedImplCopyWith<$Res> {
  factory _$$ModerationAlertDeletedImplCopyWith(
          _$ModerationAlertDeletedImpl value,
          $Res Function(_$ModerationAlertDeletedImpl) then) =
      __$$ModerationAlertDeletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String alertId, String message});
}

/// @nodoc
class __$$ModerationAlertDeletedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationAlertDeletedImpl>
    implements _$$ModerationAlertDeletedImplCopyWith<$Res> {
  __$$ModerationAlertDeletedImplCopyWithImpl(
      _$ModerationAlertDeletedImpl _value,
      $Res Function(_$ModerationAlertDeletedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alertId = null,
    Object? message = null,
  }) {
    return _then(_$ModerationAlertDeletedImpl(
      alertId: null == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ModerationAlertDeletedImpl implements ModerationAlertDeleted {
  const _$ModerationAlertDeletedImpl(
      {required this.alertId, required this.message});

  @override
  final String alertId;
  @override
  final String message;

  @override
  String toString() {
    return 'ModerationState.alertDeleted(alertId: $alertId, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationAlertDeletedImpl &&
            (identical(other.alertId, alertId) || other.alertId == alertId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, alertId, message);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationAlertDeletedImplCopyWith<_$ModerationAlertDeletedImpl>
      get copyWith => __$$ModerationAlertDeletedImplCopyWithImpl<
          _$ModerationAlertDeletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return alertDeleted(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return alertDeleted?.call(alertId, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (alertDeleted != null) {
      return alertDeleted(alertId, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return alertDeleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return alertDeleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (alertDeleted != null) {
      return alertDeleted(this);
    }
    return orElse();
  }
}

abstract class ModerationAlertDeleted implements ModerationState {
  const factory ModerationAlertDeleted(
      {required final String alertId,
      required final String message}) = _$ModerationAlertDeletedImpl;

  String get alertId;
  String get message;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationAlertDeletedImplCopyWith<_$ModerationAlertDeletedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationStatsLoadedImplCopyWith<$Res> {
  factory _$$ModerationStatsLoadedImplCopyWith(
          _$ModerationStatsLoadedImpl value,
          $Res Function(_$ModerationStatsLoadedImpl) then) =
      __$$ModerationStatsLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ModerationStats stats});
}

/// @nodoc
class __$$ModerationStatsLoadedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationStatsLoadedImpl>
    implements _$$ModerationStatsLoadedImplCopyWith<$Res> {
  __$$ModerationStatsLoadedImplCopyWithImpl(_$ModerationStatsLoadedImpl _value,
      $Res Function(_$ModerationStatsLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? stats = null,
  }) {
    return _then(_$ModerationStatsLoadedImpl(
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as ModerationStats,
    ));
  }
}

/// @nodoc

class _$ModerationStatsLoadedImpl implements ModerationStatsLoaded {
  const _$ModerationStatsLoadedImpl({required this.stats});

  @override
  final ModerationStats stats;

  @override
  String toString() {
    return 'ModerationState.statsLoaded(stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationStatsLoadedImpl &&
            (identical(other.stats, stats) || other.stats == stats));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stats);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationStatsLoadedImplCopyWith<_$ModerationStatsLoadedImpl>
      get copyWith => __$$ModerationStatsLoadedImplCopyWithImpl<
          _$ModerationStatsLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return statsLoaded(stats);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return statsLoaded?.call(stats);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (statsLoaded != null) {
      return statsLoaded(stats);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return statsLoaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return statsLoaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (statsLoaded != null) {
      return statsLoaded(this);
    }
    return orElse();
  }
}

abstract class ModerationStatsLoaded implements ModerationState {
  const factory ModerationStatsLoaded({required final ModerationStats stats}) =
      _$ModerationStatsLoadedImpl;

  ModerationStats get stats;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationStatsLoadedImplCopyWith<_$ModerationStatsLoadedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationBulkActionCompletedImplCopyWith<$Res> {
  factory _$$ModerationBulkActionCompletedImplCopyWith(
          _$ModerationBulkActionCompletedImpl value,
          $Res Function(_$ModerationBulkActionCompletedImpl) then) =
      __$$ModerationBulkActionCompletedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String action, int count, String message});
}

/// @nodoc
class __$$ModerationBulkActionCompletedImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res,
        _$ModerationBulkActionCompletedImpl>
    implements _$$ModerationBulkActionCompletedImplCopyWith<$Res> {
  __$$ModerationBulkActionCompletedImplCopyWithImpl(
      _$ModerationBulkActionCompletedImpl _value,
      $Res Function(_$ModerationBulkActionCompletedImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? action = null,
    Object? count = null,
    Object? message = null,
  }) {
    return _then(_$ModerationBulkActionCompletedImpl(
      action: null == action
          ? _value.action
          : action // ignore: cast_nullable_to_non_nullable
              as String,
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ModerationBulkActionCompletedImpl
    implements ModerationBulkActionCompleted {
  const _$ModerationBulkActionCompletedImpl(
      {required this.action, required this.count, required this.message});

  @override
  final String action;
  @override
  final int count;
  @override
  final String message;

  @override
  String toString() {
    return 'ModerationState.bulkActionCompleted(action: $action, count: $count, message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationBulkActionCompletedImpl &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, action, count, message);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationBulkActionCompletedImplCopyWith<
          _$ModerationBulkActionCompletedImpl>
      get copyWith => __$$ModerationBulkActionCompletedImplCopyWithImpl<
          _$ModerationBulkActionCompletedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return bulkActionCompleted(action, count, message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return bulkActionCompleted?.call(action, count, message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (bulkActionCompleted != null) {
      return bulkActionCompleted(action, count, message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return bulkActionCompleted(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return bulkActionCompleted?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (bulkActionCompleted != null) {
      return bulkActionCompleted(this);
    }
    return orElse();
  }
}

abstract class ModerationBulkActionCompleted implements ModerationState {
  const factory ModerationBulkActionCompleted(
      {required final String action,
      required final int count,
      required final String message}) = _$ModerationBulkActionCompletedImpl;

  String get action;
  int get count;
  String get message;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationBulkActionCompletedImplCopyWith<
          _$ModerationBulkActionCompletedImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ModerationErrorImplCopyWith<$Res> {
  factory _$$ModerationErrorImplCopyWith(_$ModerationErrorImpl value,
          $Res Function(_$ModerationErrorImpl) then) =
      __$$ModerationErrorImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String message});
}

/// @nodoc
class __$$ModerationErrorImplCopyWithImpl<$Res>
    extends _$ModerationStateCopyWithImpl<$Res, _$ModerationErrorImpl>
    implements _$$ModerationErrorImplCopyWith<$Res> {
  __$$ModerationErrorImplCopyWithImpl(
      _$ModerationErrorImpl _value, $Res Function(_$ModerationErrorImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = null,
  }) {
    return _then(_$ModerationErrorImpl(
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ModerationErrorImpl implements ModerationError {
  const _$ModerationErrorImpl({required this.message});

  @override
  final String message;

  @override
  String toString() {
    return 'ModerationState.error(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationErrorImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationErrorImplCopyWith<_$ModerationErrorImpl> get copyWith =>
      __$$ModerationErrorImplCopyWithImpl<_$ModerationErrorImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        pendingAlertsLoaded,
    required TResult Function(List<AlertModel> alerts, int totalCount,
            bool hasMore, int currentPage)
        reportedAlertsLoaded,
    required TResult Function(String alertId, String message) alertApproved,
    required TResult Function(String alertId, String message) alertRejected,
    required TResult Function(String alertId, String message) alertReported,
    required TResult Function(String alertId, String message) reportDismissed,
    required TResult Function(String alertId, String message) alertDeleted,
    required TResult Function(ModerationStats stats) statsLoaded,
    required TResult Function(String action, int count, String message)
        bulkActionCompleted,
    required TResult Function(String message) error,
  }) {
    return error(message);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult? Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult? Function(String alertId, String message)? alertApproved,
    TResult? Function(String alertId, String message)? alertRejected,
    TResult? Function(String alertId, String message)? alertReported,
    TResult? Function(String alertId, String message)? reportDismissed,
    TResult? Function(String alertId, String message)? alertDeleted,
    TResult? Function(ModerationStats stats)? statsLoaded,
    TResult? Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult? Function(String message)? error,
  }) {
    return error?.call(message);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        pendingAlertsLoaded,
    TResult Function(List<AlertModel> alerts, int totalCount, bool hasMore,
            int currentPage)?
        reportedAlertsLoaded,
    TResult Function(String alertId, String message)? alertApproved,
    TResult Function(String alertId, String message)? alertRejected,
    TResult Function(String alertId, String message)? alertReported,
    TResult Function(String alertId, String message)? reportDismissed,
    TResult Function(String alertId, String message)? alertDeleted,
    TResult Function(ModerationStats stats)? statsLoaded,
    TResult Function(String action, int count, String message)?
        bulkActionCompleted,
    TResult Function(String message)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(message);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ModerationInitial value) initial,
    required TResult Function(ModerationLoading value) loading,
    required TResult Function(ModerationPendingAlertsLoaded value)
        pendingAlertsLoaded,
    required TResult Function(ModerationReportedAlertsLoaded value)
        reportedAlertsLoaded,
    required TResult Function(ModerationAlertApproved value) alertApproved,
    required TResult Function(ModerationAlertRejected value) alertRejected,
    required TResult Function(ModerationAlertReported value) alertReported,
    required TResult Function(ModerationReportDismissed value) reportDismissed,
    required TResult Function(ModerationAlertDeleted value) alertDeleted,
    required TResult Function(ModerationStatsLoaded value) statsLoaded,
    required TResult Function(ModerationBulkActionCompleted value)
        bulkActionCompleted,
    required TResult Function(ModerationError value) error,
  }) {
    return error(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ModerationInitial value)? initial,
    TResult? Function(ModerationLoading value)? loading,
    TResult? Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult? Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult? Function(ModerationAlertApproved value)? alertApproved,
    TResult? Function(ModerationAlertRejected value)? alertRejected,
    TResult? Function(ModerationAlertReported value)? alertReported,
    TResult? Function(ModerationReportDismissed value)? reportDismissed,
    TResult? Function(ModerationAlertDeleted value)? alertDeleted,
    TResult? Function(ModerationStatsLoaded value)? statsLoaded,
    TResult? Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult? Function(ModerationError value)? error,
  }) {
    return error?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ModerationInitial value)? initial,
    TResult Function(ModerationLoading value)? loading,
    TResult Function(ModerationPendingAlertsLoaded value)? pendingAlertsLoaded,
    TResult Function(ModerationReportedAlertsLoaded value)?
        reportedAlertsLoaded,
    TResult Function(ModerationAlertApproved value)? alertApproved,
    TResult Function(ModerationAlertRejected value)? alertRejected,
    TResult Function(ModerationAlertReported value)? alertReported,
    TResult Function(ModerationReportDismissed value)? reportDismissed,
    TResult Function(ModerationAlertDeleted value)? alertDeleted,
    TResult Function(ModerationStatsLoaded value)? statsLoaded,
    TResult Function(ModerationBulkActionCompleted value)? bulkActionCompleted,
    TResult Function(ModerationError value)? error,
    required TResult orElse(),
  }) {
    if (error != null) {
      return error(this);
    }
    return orElse();
  }
}

abstract class ModerationError implements ModerationState {
  const factory ModerationError({required final String message}) =
      _$ModerationErrorImpl;

  String get message;

  /// Create a copy of ModerationState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationErrorImplCopyWith<_$ModerationErrorImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
