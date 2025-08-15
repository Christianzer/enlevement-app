// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardMetrics _$DashboardMetricsFromJson(Map<String, dynamic> json) {
  return _DashboardMetrics.fromJson(json);
}

/// @nodoc
mixin _$DashboardMetrics {
  int get totalUsers => throw _privateConstructorUsedError;
  int get activeUsers => throw _privateConstructorUsedError;
  int get totalAlerts => throw _privateConstructorUsedError;
  int get activeAlerts => throw _privateConstructorUsedError;
  int get resolvedAlerts => throw _privateConstructorUsedError;
  int get pendingModerations => throw _privateConstructorUsedError;
  int get flaggedAlerts => throw _privateConstructorUsedError;
  double get averageResponseTime => throw _privateConstructorUsedError;
  Map<String, int>? get alertsByType => throw _privateConstructorUsedError;
  Map<String, int>? get alertsByStatus => throw _privateConstructorUsedError;
  Map<String, int>? get usersByRegion => throw _privateConstructorUsedError;
  List<HotspotModel>? get hotspots => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this DashboardMetrics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardMetricsCopyWith<DashboardMetrics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardMetricsCopyWith<$Res> {
  factory $DashboardMetricsCopyWith(
          DashboardMetrics value, $Res Function(DashboardMetrics) then) =
      _$DashboardMetricsCopyWithImpl<$Res, DashboardMetrics>;
  @useResult
  $Res call(
      {int totalUsers,
      int activeUsers,
      int totalAlerts,
      int activeAlerts,
      int resolvedAlerts,
      int pendingModerations,
      int flaggedAlerts,
      double averageResponseTime,
      Map<String, int>? alertsByType,
      Map<String, int>? alertsByStatus,
      Map<String, int>? usersByRegion,
      List<HotspotModel>? hotspots,
      DateTime? lastUpdated});
}

/// @nodoc
class _$DashboardMetricsCopyWithImpl<$Res, $Val extends DashboardMetrics>
    implements $DashboardMetricsCopyWith<$Res> {
  _$DashboardMetricsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalUsers = null,
    Object? activeUsers = null,
    Object? totalAlerts = null,
    Object? activeAlerts = null,
    Object? resolvedAlerts = null,
    Object? pendingModerations = null,
    Object? flaggedAlerts = null,
    Object? averageResponseTime = null,
    Object? alertsByType = freezed,
    Object? alertsByStatus = freezed,
    Object? usersByRegion = freezed,
    Object? hotspots = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_value.copyWith(
      totalUsers: null == totalUsers
          ? _value.totalUsers
          : totalUsers // ignore: cast_nullable_to_non_nullable
              as int,
      activeUsers: null == activeUsers
          ? _value.activeUsers
          : activeUsers // ignore: cast_nullable_to_non_nullable
              as int,
      totalAlerts: null == totalAlerts
          ? _value.totalAlerts
          : totalAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      activeAlerts: null == activeAlerts
          ? _value.activeAlerts
          : activeAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      resolvedAlerts: null == resolvedAlerts
          ? _value.resolvedAlerts
          : resolvedAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      pendingModerations: null == pendingModerations
          ? _value.pendingModerations
          : pendingModerations // ignore: cast_nullable_to_non_nullable
              as int,
      flaggedAlerts: null == flaggedAlerts
          ? _value.flaggedAlerts
          : flaggedAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      averageResponseTime: null == averageResponseTime
          ? _value.averageResponseTime
          : averageResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      alertsByType: freezed == alertsByType
          ? _value.alertsByType
          : alertsByType // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      alertsByStatus: freezed == alertsByStatus
          ? _value.alertsByStatus
          : alertsByStatus // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      usersByRegion: freezed == usersByRegion
          ? _value.usersByRegion
          : usersByRegion // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      hotspots: freezed == hotspots
          ? _value.hotspots
          : hotspots // ignore: cast_nullable_to_non_nullable
              as List<HotspotModel>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardMetricsImplCopyWith<$Res>
    implements $DashboardMetricsCopyWith<$Res> {
  factory _$$DashboardMetricsImplCopyWith(_$DashboardMetricsImpl value,
          $Res Function(_$DashboardMetricsImpl) then) =
      __$$DashboardMetricsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalUsers,
      int activeUsers,
      int totalAlerts,
      int activeAlerts,
      int resolvedAlerts,
      int pendingModerations,
      int flaggedAlerts,
      double averageResponseTime,
      Map<String, int>? alertsByType,
      Map<String, int>? alertsByStatus,
      Map<String, int>? usersByRegion,
      List<HotspotModel>? hotspots,
      DateTime? lastUpdated});
}

/// @nodoc
class __$$DashboardMetricsImplCopyWithImpl<$Res>
    extends _$DashboardMetricsCopyWithImpl<$Res, _$DashboardMetricsImpl>
    implements _$$DashboardMetricsImplCopyWith<$Res> {
  __$$DashboardMetricsImplCopyWithImpl(_$DashboardMetricsImpl _value,
      $Res Function(_$DashboardMetricsImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalUsers = null,
    Object? activeUsers = null,
    Object? totalAlerts = null,
    Object? activeAlerts = null,
    Object? resolvedAlerts = null,
    Object? pendingModerations = null,
    Object? flaggedAlerts = null,
    Object? averageResponseTime = null,
    Object? alertsByType = freezed,
    Object? alertsByStatus = freezed,
    Object? usersByRegion = freezed,
    Object? hotspots = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_$DashboardMetricsImpl(
      totalUsers: null == totalUsers
          ? _value.totalUsers
          : totalUsers // ignore: cast_nullable_to_non_nullable
              as int,
      activeUsers: null == activeUsers
          ? _value.activeUsers
          : activeUsers // ignore: cast_nullable_to_non_nullable
              as int,
      totalAlerts: null == totalAlerts
          ? _value.totalAlerts
          : totalAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      activeAlerts: null == activeAlerts
          ? _value.activeAlerts
          : activeAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      resolvedAlerts: null == resolvedAlerts
          ? _value.resolvedAlerts
          : resolvedAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      pendingModerations: null == pendingModerations
          ? _value.pendingModerations
          : pendingModerations // ignore: cast_nullable_to_non_nullable
              as int,
      flaggedAlerts: null == flaggedAlerts
          ? _value.flaggedAlerts
          : flaggedAlerts // ignore: cast_nullable_to_non_nullable
              as int,
      averageResponseTime: null == averageResponseTime
          ? _value.averageResponseTime
          : averageResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      alertsByType: freezed == alertsByType
          ? _value._alertsByType
          : alertsByType // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      alertsByStatus: freezed == alertsByStatus
          ? _value._alertsByStatus
          : alertsByStatus // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      usersByRegion: freezed == usersByRegion
          ? _value._usersByRegion
          : usersByRegion // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      hotspots: freezed == hotspots
          ? _value._hotspots
          : hotspots // ignore: cast_nullable_to_non_nullable
              as List<HotspotModel>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardMetricsImpl implements _DashboardMetrics {
  const _$DashboardMetricsImpl(
      {required this.totalUsers,
      required this.activeUsers,
      required this.totalAlerts,
      required this.activeAlerts,
      required this.resolvedAlerts,
      required this.pendingModerations,
      required this.flaggedAlerts,
      required this.averageResponseTime,
      final Map<String, int>? alertsByType,
      final Map<String, int>? alertsByStatus,
      final Map<String, int>? usersByRegion,
      final List<HotspotModel>? hotspots,
      this.lastUpdated})
      : _alertsByType = alertsByType,
        _alertsByStatus = alertsByStatus,
        _usersByRegion = usersByRegion,
        _hotspots = hotspots;

  factory _$DashboardMetricsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardMetricsImplFromJson(json);

  @override
  final int totalUsers;
  @override
  final int activeUsers;
  @override
  final int totalAlerts;
  @override
  final int activeAlerts;
  @override
  final int resolvedAlerts;
  @override
  final int pendingModerations;
  @override
  final int flaggedAlerts;
  @override
  final double averageResponseTime;
  final Map<String, int>? _alertsByType;
  @override
  Map<String, int>? get alertsByType {
    final value = _alertsByType;
    if (value == null) return null;
    if (_alertsByType is EqualUnmodifiableMapView) return _alertsByType;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, int>? _alertsByStatus;
  @override
  Map<String, int>? get alertsByStatus {
    final value = _alertsByStatus;
    if (value == null) return null;
    if (_alertsByStatus is EqualUnmodifiableMapView) return _alertsByStatus;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, int>? _usersByRegion;
  @override
  Map<String, int>? get usersByRegion {
    final value = _usersByRegion;
    if (value == null) return null;
    if (_usersByRegion is EqualUnmodifiableMapView) return _usersByRegion;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final List<HotspotModel>? _hotspots;
  @override
  List<HotspotModel>? get hotspots {
    final value = _hotspots;
    if (value == null) return null;
    if (_hotspots is EqualUnmodifiableListView) return _hotspots;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'DashboardMetrics(totalUsers: $totalUsers, activeUsers: $activeUsers, totalAlerts: $totalAlerts, activeAlerts: $activeAlerts, resolvedAlerts: $resolvedAlerts, pendingModerations: $pendingModerations, flaggedAlerts: $flaggedAlerts, averageResponseTime: $averageResponseTime, alertsByType: $alertsByType, alertsByStatus: $alertsByStatus, usersByRegion: $usersByRegion, hotspots: $hotspots, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardMetricsImpl &&
            (identical(other.totalUsers, totalUsers) ||
                other.totalUsers == totalUsers) &&
            (identical(other.activeUsers, activeUsers) ||
                other.activeUsers == activeUsers) &&
            (identical(other.totalAlerts, totalAlerts) ||
                other.totalAlerts == totalAlerts) &&
            (identical(other.activeAlerts, activeAlerts) ||
                other.activeAlerts == activeAlerts) &&
            (identical(other.resolvedAlerts, resolvedAlerts) ||
                other.resolvedAlerts == resolvedAlerts) &&
            (identical(other.pendingModerations, pendingModerations) ||
                other.pendingModerations == pendingModerations) &&
            (identical(other.flaggedAlerts, flaggedAlerts) ||
                other.flaggedAlerts == flaggedAlerts) &&
            (identical(other.averageResponseTime, averageResponseTime) ||
                other.averageResponseTime == averageResponseTime) &&
            const DeepCollectionEquality()
                .equals(other._alertsByType, _alertsByType) &&
            const DeepCollectionEquality()
                .equals(other._alertsByStatus, _alertsByStatus) &&
            const DeepCollectionEquality()
                .equals(other._usersByRegion, _usersByRegion) &&
            const DeepCollectionEquality().equals(other._hotspots, _hotspots) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalUsers,
      activeUsers,
      totalAlerts,
      activeAlerts,
      resolvedAlerts,
      pendingModerations,
      flaggedAlerts,
      averageResponseTime,
      const DeepCollectionEquality().hash(_alertsByType),
      const DeepCollectionEquality().hash(_alertsByStatus),
      const DeepCollectionEquality().hash(_usersByRegion),
      const DeepCollectionEquality().hash(_hotspots),
      lastUpdated);

  /// Create a copy of DashboardMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardMetricsImplCopyWith<_$DashboardMetricsImpl> get copyWith =>
      __$$DashboardMetricsImplCopyWithImpl<_$DashboardMetricsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardMetricsImplToJson(
      this,
    );
  }
}

abstract class _DashboardMetrics implements DashboardMetrics {
  const factory _DashboardMetrics(
      {required final int totalUsers,
      required final int activeUsers,
      required final int totalAlerts,
      required final int activeAlerts,
      required final int resolvedAlerts,
      required final int pendingModerations,
      required final int flaggedAlerts,
      required final double averageResponseTime,
      final Map<String, int>? alertsByType,
      final Map<String, int>? alertsByStatus,
      final Map<String, int>? usersByRegion,
      final List<HotspotModel>? hotspots,
      final DateTime? lastUpdated}) = _$DashboardMetricsImpl;

  factory _DashboardMetrics.fromJson(Map<String, dynamic> json) =
      _$DashboardMetricsImpl.fromJson;

  @override
  int get totalUsers;
  @override
  int get activeUsers;
  @override
  int get totalAlerts;
  @override
  int get activeAlerts;
  @override
  int get resolvedAlerts;
  @override
  int get pendingModerations;
  @override
  int get flaggedAlerts;
  @override
  double get averageResponseTime;
  @override
  Map<String, int>? get alertsByType;
  @override
  Map<String, int>? get alertsByStatus;
  @override
  Map<String, int>? get usersByRegion;
  @override
  List<HotspotModel>? get hotspots;
  @override
  DateTime? get lastUpdated;

  /// Create a copy of DashboardMetrics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardMetricsImplCopyWith<_$DashboardMetricsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SystemHealthModel _$SystemHealthModelFromJson(Map<String, dynamic> json) {
  return _SystemHealthModel.fromJson(json);
}

/// @nodoc
mixin _$SystemHealthModel {
  String get status => throw _privateConstructorUsedError;
  double get cpuUsage => throw _privateConstructorUsedError;
  double get memoryUsage => throw _privateConstructorUsedError;
  double get diskUsage => throw _privateConstructorUsedError;
  int get activeConnections => throw _privateConstructorUsedError;
  double get responseTime => throw _privateConstructorUsedError;
  Map<String, dynamic>? get services => throw _privateConstructorUsedError;
  DateTime? get lastCheck => throw _privateConstructorUsedError;

  /// Serializes this SystemHealthModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SystemHealthModelCopyWith<SystemHealthModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SystemHealthModelCopyWith<$Res> {
  factory $SystemHealthModelCopyWith(
          SystemHealthModel value, $Res Function(SystemHealthModel) then) =
      _$SystemHealthModelCopyWithImpl<$Res, SystemHealthModel>;
  @useResult
  $Res call(
      {String status,
      double cpuUsage,
      double memoryUsage,
      double diskUsage,
      int activeConnections,
      double responseTime,
      Map<String, dynamic>? services,
      DateTime? lastCheck});
}

/// @nodoc
class _$SystemHealthModelCopyWithImpl<$Res, $Val extends SystemHealthModel>
    implements $SystemHealthModelCopyWith<$Res> {
  _$SystemHealthModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? cpuUsage = null,
    Object? memoryUsage = null,
    Object? diskUsage = null,
    Object? activeConnections = null,
    Object? responseTime = null,
    Object? services = freezed,
    Object? lastCheck = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      cpuUsage: null == cpuUsage
          ? _value.cpuUsage
          : cpuUsage // ignore: cast_nullable_to_non_nullable
              as double,
      memoryUsage: null == memoryUsage
          ? _value.memoryUsage
          : memoryUsage // ignore: cast_nullable_to_non_nullable
              as double,
      diskUsage: null == diskUsage
          ? _value.diskUsage
          : diskUsage // ignore: cast_nullable_to_non_nullable
              as double,
      activeConnections: null == activeConnections
          ? _value.activeConnections
          : activeConnections // ignore: cast_nullable_to_non_nullable
              as int,
      responseTime: null == responseTime
          ? _value.responseTime
          : responseTime // ignore: cast_nullable_to_non_nullable
              as double,
      services: freezed == services
          ? _value.services
          : services // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      lastCheck: freezed == lastCheck
          ? _value.lastCheck
          : lastCheck // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SystemHealthModelImplCopyWith<$Res>
    implements $SystemHealthModelCopyWith<$Res> {
  factory _$$SystemHealthModelImplCopyWith(_$SystemHealthModelImpl value,
          $Res Function(_$SystemHealthModelImpl) then) =
      __$$SystemHealthModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String status,
      double cpuUsage,
      double memoryUsage,
      double diskUsage,
      int activeConnections,
      double responseTime,
      Map<String, dynamic>? services,
      DateTime? lastCheck});
}

/// @nodoc
class __$$SystemHealthModelImplCopyWithImpl<$Res>
    extends _$SystemHealthModelCopyWithImpl<$Res, _$SystemHealthModelImpl>
    implements _$$SystemHealthModelImplCopyWith<$Res> {
  __$$SystemHealthModelImplCopyWithImpl(_$SystemHealthModelImpl _value,
      $Res Function(_$SystemHealthModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? cpuUsage = null,
    Object? memoryUsage = null,
    Object? diskUsage = null,
    Object? activeConnections = null,
    Object? responseTime = null,
    Object? services = freezed,
    Object? lastCheck = freezed,
  }) {
    return _then(_$SystemHealthModelImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      cpuUsage: null == cpuUsage
          ? _value.cpuUsage
          : cpuUsage // ignore: cast_nullable_to_non_nullable
              as double,
      memoryUsage: null == memoryUsage
          ? _value.memoryUsage
          : memoryUsage // ignore: cast_nullable_to_non_nullable
              as double,
      diskUsage: null == diskUsage
          ? _value.diskUsage
          : diskUsage // ignore: cast_nullable_to_non_nullable
              as double,
      activeConnections: null == activeConnections
          ? _value.activeConnections
          : activeConnections // ignore: cast_nullable_to_non_nullable
              as int,
      responseTime: null == responseTime
          ? _value.responseTime
          : responseTime // ignore: cast_nullable_to_non_nullable
              as double,
      services: freezed == services
          ? _value._services
          : services // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      lastCheck: freezed == lastCheck
          ? _value.lastCheck
          : lastCheck // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SystemHealthModelImpl implements _SystemHealthModel {
  const _$SystemHealthModelImpl(
      {required this.status,
      required this.cpuUsage,
      required this.memoryUsage,
      required this.diskUsage,
      required this.activeConnections,
      required this.responseTime,
      final Map<String, dynamic>? services,
      this.lastCheck})
      : _services = services;

  factory _$SystemHealthModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$SystemHealthModelImplFromJson(json);

  @override
  final String status;
  @override
  final double cpuUsage;
  @override
  final double memoryUsage;
  @override
  final double diskUsage;
  @override
  final int activeConnections;
  @override
  final double responseTime;
  final Map<String, dynamic>? _services;
  @override
  Map<String, dynamic>? get services {
    final value = _services;
    if (value == null) return null;
    if (_services is EqualUnmodifiableMapView) return _services;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime? lastCheck;

  @override
  String toString() {
    return 'SystemHealthModel(status: $status, cpuUsage: $cpuUsage, memoryUsage: $memoryUsage, diskUsage: $diskUsage, activeConnections: $activeConnections, responseTime: $responseTime, services: $services, lastCheck: $lastCheck)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemHealthModelImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.cpuUsage, cpuUsage) ||
                other.cpuUsage == cpuUsage) &&
            (identical(other.memoryUsage, memoryUsage) ||
                other.memoryUsage == memoryUsage) &&
            (identical(other.diskUsage, diskUsage) ||
                other.diskUsage == diskUsage) &&
            (identical(other.activeConnections, activeConnections) ||
                other.activeConnections == activeConnections) &&
            (identical(other.responseTime, responseTime) ||
                other.responseTime == responseTime) &&
            const DeepCollectionEquality().equals(other._services, _services) &&
            (identical(other.lastCheck, lastCheck) ||
                other.lastCheck == lastCheck));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      status,
      cpuUsage,
      memoryUsage,
      diskUsage,
      activeConnections,
      responseTime,
      const DeepCollectionEquality().hash(_services),
      lastCheck);

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemHealthModelImplCopyWith<_$SystemHealthModelImpl> get copyWith =>
      __$$SystemHealthModelImplCopyWithImpl<_$SystemHealthModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SystemHealthModelImplToJson(
      this,
    );
  }
}

abstract class _SystemHealthModel implements SystemHealthModel {
  const factory _SystemHealthModel(
      {required final String status,
      required final double cpuUsage,
      required final double memoryUsage,
      required final double diskUsage,
      required final int activeConnections,
      required final double responseTime,
      final Map<String, dynamic>? services,
      final DateTime? lastCheck}) = _$SystemHealthModelImpl;

  factory _SystemHealthModel.fromJson(Map<String, dynamic> json) =
      _$SystemHealthModelImpl.fromJson;

  @override
  String get status;
  @override
  double get cpuUsage;
  @override
  double get memoryUsage;
  @override
  double get diskUsage;
  @override
  int get activeConnections;
  @override
  double get responseTime;
  @override
  Map<String, dynamic>? get services;
  @override
  DateTime? get lastCheck;

  /// Create a copy of SystemHealthModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SystemHealthModelImplCopyWith<_$SystemHealthModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserStatistics _$UserStatisticsFromJson(Map<String, dynamic> json) {
  return _UserStatistics.fromJson(json);
}

/// @nodoc
mixin _$UserStatistics {
  int get total => throw _privateConstructorUsedError;
  int get active => throw _privateConstructorUsedError;
  int get verified => throw _privateConstructorUsedError;
  int get newToday => throw _privateConstructorUsedError;
  int get newThisWeek => throw _privateConstructorUsedError;
  int get newThisMonth => throw _privateConstructorUsedError;
  Map<String, int>? get byRole => throw _privateConstructorUsedError;
  Map<String, int>? get byRegion => throw _privateConstructorUsedError;
  Map<String, int>? get byAge => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this UserStatistics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserStatisticsCopyWith<UserStatistics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserStatisticsCopyWith<$Res> {
  factory $UserStatisticsCopyWith(
          UserStatistics value, $Res Function(UserStatistics) then) =
      _$UserStatisticsCopyWithImpl<$Res, UserStatistics>;
  @useResult
  $Res call(
      {int total,
      int active,
      int verified,
      int newToday,
      int newThisWeek,
      int newThisMonth,
      Map<String, int>? byRole,
      Map<String, int>? byRegion,
      Map<String, int>? byAge,
      DateTime? lastUpdated});
}

/// @nodoc
class _$UserStatisticsCopyWithImpl<$Res, $Val extends UserStatistics>
    implements $UserStatisticsCopyWith<$Res> {
  _$UserStatisticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? active = null,
    Object? verified = null,
    Object? newToday = null,
    Object? newThisWeek = null,
    Object? newThisMonth = null,
    Object? byRole = freezed,
    Object? byRegion = freezed,
    Object? byAge = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_value.copyWith(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as int,
      verified: null == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as int,
      newToday: null == newToday
          ? _value.newToday
          : newToday // ignore: cast_nullable_to_non_nullable
              as int,
      newThisWeek: null == newThisWeek
          ? _value.newThisWeek
          : newThisWeek // ignore: cast_nullable_to_non_nullable
              as int,
      newThisMonth: null == newThisMonth
          ? _value.newThisMonth
          : newThisMonth // ignore: cast_nullable_to_non_nullable
              as int,
      byRole: freezed == byRole
          ? _value.byRole
          : byRole // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byRegion: freezed == byRegion
          ? _value.byRegion
          : byRegion // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byAge: freezed == byAge
          ? _value.byAge
          : byAge // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserStatisticsImplCopyWith<$Res>
    implements $UserStatisticsCopyWith<$Res> {
  factory _$$UserStatisticsImplCopyWith(_$UserStatisticsImpl value,
          $Res Function(_$UserStatisticsImpl) then) =
      __$$UserStatisticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int total,
      int active,
      int verified,
      int newToday,
      int newThisWeek,
      int newThisMonth,
      Map<String, int>? byRole,
      Map<String, int>? byRegion,
      Map<String, int>? byAge,
      DateTime? lastUpdated});
}

/// @nodoc
class __$$UserStatisticsImplCopyWithImpl<$Res>
    extends _$UserStatisticsCopyWithImpl<$Res, _$UserStatisticsImpl>
    implements _$$UserStatisticsImplCopyWith<$Res> {
  __$$UserStatisticsImplCopyWithImpl(
      _$UserStatisticsImpl _value, $Res Function(_$UserStatisticsImpl) _then)
      : super(_value, _then);

  /// Create a copy of UserStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? active = null,
    Object? verified = null,
    Object? newToday = null,
    Object? newThisWeek = null,
    Object? newThisMonth = null,
    Object? byRole = freezed,
    Object? byRegion = freezed,
    Object? byAge = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_$UserStatisticsImpl(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as int,
      verified: null == verified
          ? _value.verified
          : verified // ignore: cast_nullable_to_non_nullable
              as int,
      newToday: null == newToday
          ? _value.newToday
          : newToday // ignore: cast_nullable_to_non_nullable
              as int,
      newThisWeek: null == newThisWeek
          ? _value.newThisWeek
          : newThisWeek // ignore: cast_nullable_to_non_nullable
              as int,
      newThisMonth: null == newThisMonth
          ? _value.newThisMonth
          : newThisMonth // ignore: cast_nullable_to_non_nullable
              as int,
      byRole: freezed == byRole
          ? _value._byRole
          : byRole // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byRegion: freezed == byRegion
          ? _value._byRegion
          : byRegion // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byAge: freezed == byAge
          ? _value._byAge
          : byAge // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserStatisticsImpl implements _UserStatistics {
  const _$UserStatisticsImpl(
      {required this.total,
      required this.active,
      required this.verified,
      required this.newToday,
      required this.newThisWeek,
      required this.newThisMonth,
      final Map<String, int>? byRole,
      final Map<String, int>? byRegion,
      final Map<String, int>? byAge,
      this.lastUpdated})
      : _byRole = byRole,
        _byRegion = byRegion,
        _byAge = byAge;

  factory _$UserStatisticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserStatisticsImplFromJson(json);

  @override
  final int total;
  @override
  final int active;
  @override
  final int verified;
  @override
  final int newToday;
  @override
  final int newThisWeek;
  @override
  final int newThisMonth;
  final Map<String, int>? _byRole;
  @override
  Map<String, int>? get byRole {
    final value = _byRole;
    if (value == null) return null;
    if (_byRole is EqualUnmodifiableMapView) return _byRole;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, int>? _byRegion;
  @override
  Map<String, int>? get byRegion {
    final value = _byRegion;
    if (value == null) return null;
    if (_byRegion is EqualUnmodifiableMapView) return _byRegion;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, int>? _byAge;
  @override
  Map<String, int>? get byAge {
    final value = _byAge;
    if (value == null) return null;
    if (_byAge is EqualUnmodifiableMapView) return _byAge;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'UserStatistics(total: $total, active: $active, verified: $verified, newToday: $newToday, newThisWeek: $newThisWeek, newThisMonth: $newThisMonth, byRole: $byRole, byRegion: $byRegion, byAge: $byAge, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserStatisticsImpl &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.verified, verified) ||
                other.verified == verified) &&
            (identical(other.newToday, newToday) ||
                other.newToday == newToday) &&
            (identical(other.newThisWeek, newThisWeek) ||
                other.newThisWeek == newThisWeek) &&
            (identical(other.newThisMonth, newThisMonth) ||
                other.newThisMonth == newThisMonth) &&
            const DeepCollectionEquality().equals(other._byRole, _byRole) &&
            const DeepCollectionEquality().equals(other._byRegion, _byRegion) &&
            const DeepCollectionEquality().equals(other._byAge, _byAge) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      total,
      active,
      verified,
      newToday,
      newThisWeek,
      newThisMonth,
      const DeepCollectionEquality().hash(_byRole),
      const DeepCollectionEquality().hash(_byRegion),
      const DeepCollectionEquality().hash(_byAge),
      lastUpdated);

  /// Create a copy of UserStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserStatisticsImplCopyWith<_$UserStatisticsImpl> get copyWith =>
      __$$UserStatisticsImplCopyWithImpl<_$UserStatisticsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserStatisticsImplToJson(
      this,
    );
  }
}

abstract class _UserStatistics implements UserStatistics {
  const factory _UserStatistics(
      {required final int total,
      required final int active,
      required final int verified,
      required final int newToday,
      required final int newThisWeek,
      required final int newThisMonth,
      final Map<String, int>? byRole,
      final Map<String, int>? byRegion,
      final Map<String, int>? byAge,
      final DateTime? lastUpdated}) = _$UserStatisticsImpl;

  factory _UserStatistics.fromJson(Map<String, dynamic> json) =
      _$UserStatisticsImpl.fromJson;

  @override
  int get total;
  @override
  int get active;
  @override
  int get verified;
  @override
  int get newToday;
  @override
  int get newThisWeek;
  @override
  int get newThisMonth;
  @override
  Map<String, int>? get byRole;
  @override
  Map<String, int>? get byRegion;
  @override
  Map<String, int>? get byAge;
  @override
  DateTime? get lastUpdated;

  /// Create a copy of UserStatistics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserStatisticsImplCopyWith<_$UserStatisticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AlertStatistics _$AlertStatisticsFromJson(Map<String, dynamic> json) {
  return _AlertStatistics.fromJson(json);
}

/// @nodoc
mixin _$AlertStatistics {
  int get total => throw _privateConstructorUsedError;
  int get active => throw _privateConstructorUsedError;
  int get resolved => throw _privateConstructorUsedError;
  int get falseAlarms => throw _privateConstructorUsedError;
  int get newToday => throw _privateConstructorUsedError;
  int get newThisWeek => throw _privateConstructorUsedError;
  int get newThisMonth => throw _privateConstructorUsedError;
  double get averageResolutionTime => throw _privateConstructorUsedError;
  Map<String, int>? get byType => throw _privateConstructorUsedError;
  Map<String, int>? get byStatus => throw _privateConstructorUsedError;
  Map<String, int>? get byRegion => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this AlertStatistics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AlertStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertStatisticsCopyWith<AlertStatistics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertStatisticsCopyWith<$Res> {
  factory $AlertStatisticsCopyWith(
          AlertStatistics value, $Res Function(AlertStatistics) then) =
      _$AlertStatisticsCopyWithImpl<$Res, AlertStatistics>;
  @useResult
  $Res call(
      {int total,
      int active,
      int resolved,
      int falseAlarms,
      int newToday,
      int newThisWeek,
      int newThisMonth,
      double averageResolutionTime,
      Map<String, int>? byType,
      Map<String, int>? byStatus,
      Map<String, int>? byRegion,
      DateTime? lastUpdated});
}

/// @nodoc
class _$AlertStatisticsCopyWithImpl<$Res, $Val extends AlertStatistics>
    implements $AlertStatisticsCopyWith<$Res> {
  _$AlertStatisticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? active = null,
    Object? resolved = null,
    Object? falseAlarms = null,
    Object? newToday = null,
    Object? newThisWeek = null,
    Object? newThisMonth = null,
    Object? averageResolutionTime = null,
    Object? byType = freezed,
    Object? byStatus = freezed,
    Object? byRegion = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_value.copyWith(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as int,
      resolved: null == resolved
          ? _value.resolved
          : resolved // ignore: cast_nullable_to_non_nullable
              as int,
      falseAlarms: null == falseAlarms
          ? _value.falseAlarms
          : falseAlarms // ignore: cast_nullable_to_non_nullable
              as int,
      newToday: null == newToday
          ? _value.newToday
          : newToday // ignore: cast_nullable_to_non_nullable
              as int,
      newThisWeek: null == newThisWeek
          ? _value.newThisWeek
          : newThisWeek // ignore: cast_nullable_to_non_nullable
              as int,
      newThisMonth: null == newThisMonth
          ? _value.newThisMonth
          : newThisMonth // ignore: cast_nullable_to_non_nullable
              as int,
      averageResolutionTime: null == averageResolutionTime
          ? _value.averageResolutionTime
          : averageResolutionTime // ignore: cast_nullable_to_non_nullable
              as double,
      byType: freezed == byType
          ? _value.byType
          : byType // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byStatus: freezed == byStatus
          ? _value.byStatus
          : byStatus // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byRegion: freezed == byRegion
          ? _value.byRegion
          : byRegion // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AlertStatisticsImplCopyWith<$Res>
    implements $AlertStatisticsCopyWith<$Res> {
  factory _$$AlertStatisticsImplCopyWith(_$AlertStatisticsImpl value,
          $Res Function(_$AlertStatisticsImpl) then) =
      __$$AlertStatisticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int total,
      int active,
      int resolved,
      int falseAlarms,
      int newToday,
      int newThisWeek,
      int newThisMonth,
      double averageResolutionTime,
      Map<String, int>? byType,
      Map<String, int>? byStatus,
      Map<String, int>? byRegion,
      DateTime? lastUpdated});
}

/// @nodoc
class __$$AlertStatisticsImplCopyWithImpl<$Res>
    extends _$AlertStatisticsCopyWithImpl<$Res, _$AlertStatisticsImpl>
    implements _$$AlertStatisticsImplCopyWith<$Res> {
  __$$AlertStatisticsImplCopyWithImpl(
      _$AlertStatisticsImpl _value, $Res Function(_$AlertStatisticsImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? total = null,
    Object? active = null,
    Object? resolved = null,
    Object? falseAlarms = null,
    Object? newToday = null,
    Object? newThisWeek = null,
    Object? newThisMonth = null,
    Object? averageResolutionTime = null,
    Object? byType = freezed,
    Object? byStatus = freezed,
    Object? byRegion = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_$AlertStatisticsImpl(
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      active: null == active
          ? _value.active
          : active // ignore: cast_nullable_to_non_nullable
              as int,
      resolved: null == resolved
          ? _value.resolved
          : resolved // ignore: cast_nullable_to_non_nullable
              as int,
      falseAlarms: null == falseAlarms
          ? _value.falseAlarms
          : falseAlarms // ignore: cast_nullable_to_non_nullable
              as int,
      newToday: null == newToday
          ? _value.newToday
          : newToday // ignore: cast_nullable_to_non_nullable
              as int,
      newThisWeek: null == newThisWeek
          ? _value.newThisWeek
          : newThisWeek // ignore: cast_nullable_to_non_nullable
              as int,
      newThisMonth: null == newThisMonth
          ? _value.newThisMonth
          : newThisMonth // ignore: cast_nullable_to_non_nullable
              as int,
      averageResolutionTime: null == averageResolutionTime
          ? _value.averageResolutionTime
          : averageResolutionTime // ignore: cast_nullable_to_non_nullable
              as double,
      byType: freezed == byType
          ? _value._byType
          : byType // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byStatus: freezed == byStatus
          ? _value._byStatus
          : byStatus // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      byRegion: freezed == byRegion
          ? _value._byRegion
          : byRegion // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlertStatisticsImpl implements _AlertStatistics {
  const _$AlertStatisticsImpl(
      {required this.total,
      required this.active,
      required this.resolved,
      required this.falseAlarms,
      required this.newToday,
      required this.newThisWeek,
      required this.newThisMonth,
      required this.averageResolutionTime,
      final Map<String, int>? byType,
      final Map<String, int>? byStatus,
      final Map<String, int>? byRegion,
      this.lastUpdated})
      : _byType = byType,
        _byStatus = byStatus,
        _byRegion = byRegion;

  factory _$AlertStatisticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlertStatisticsImplFromJson(json);

  @override
  final int total;
  @override
  final int active;
  @override
  final int resolved;
  @override
  final int falseAlarms;
  @override
  final int newToday;
  @override
  final int newThisWeek;
  @override
  final int newThisMonth;
  @override
  final double averageResolutionTime;
  final Map<String, int>? _byType;
  @override
  Map<String, int>? get byType {
    final value = _byType;
    if (value == null) return null;
    if (_byType is EqualUnmodifiableMapView) return _byType;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, int>? _byStatus;
  @override
  Map<String, int>? get byStatus {
    final value = _byStatus;
    if (value == null) return null;
    if (_byStatus is EqualUnmodifiableMapView) return _byStatus;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, int>? _byRegion;
  @override
  Map<String, int>? get byRegion {
    final value = _byRegion;
    if (value == null) return null;
    if (_byRegion is EqualUnmodifiableMapView) return _byRegion;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'AlertStatistics(total: $total, active: $active, resolved: $resolved, falseAlarms: $falseAlarms, newToday: $newToday, newThisWeek: $newThisWeek, newThisMonth: $newThisMonth, averageResolutionTime: $averageResolutionTime, byType: $byType, byStatus: $byStatus, byRegion: $byRegion, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertStatisticsImpl &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.active, active) || other.active == active) &&
            (identical(other.resolved, resolved) ||
                other.resolved == resolved) &&
            (identical(other.falseAlarms, falseAlarms) ||
                other.falseAlarms == falseAlarms) &&
            (identical(other.newToday, newToday) ||
                other.newToday == newToday) &&
            (identical(other.newThisWeek, newThisWeek) ||
                other.newThisWeek == newThisWeek) &&
            (identical(other.newThisMonth, newThisMonth) ||
                other.newThisMonth == newThisMonth) &&
            (identical(other.averageResolutionTime, averageResolutionTime) ||
                other.averageResolutionTime == averageResolutionTime) &&
            const DeepCollectionEquality().equals(other._byType, _byType) &&
            const DeepCollectionEquality().equals(other._byStatus, _byStatus) &&
            const DeepCollectionEquality().equals(other._byRegion, _byRegion) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      total,
      active,
      resolved,
      falseAlarms,
      newToday,
      newThisWeek,
      newThisMonth,
      averageResolutionTime,
      const DeepCollectionEquality().hash(_byType),
      const DeepCollectionEquality().hash(_byStatus),
      const DeepCollectionEquality().hash(_byRegion),
      lastUpdated);

  /// Create a copy of AlertStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertStatisticsImplCopyWith<_$AlertStatisticsImpl> get copyWith =>
      __$$AlertStatisticsImplCopyWithImpl<_$AlertStatisticsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlertStatisticsImplToJson(
      this,
    );
  }
}

abstract class _AlertStatistics implements AlertStatistics {
  const factory _AlertStatistics(
      {required final int total,
      required final int active,
      required final int resolved,
      required final int falseAlarms,
      required final int newToday,
      required final int newThisWeek,
      required final int newThisMonth,
      required final double averageResolutionTime,
      final Map<String, int>? byType,
      final Map<String, int>? byStatus,
      final Map<String, int>? byRegion,
      final DateTime? lastUpdated}) = _$AlertStatisticsImpl;

  factory _AlertStatistics.fromJson(Map<String, dynamic> json) =
      _$AlertStatisticsImpl.fromJson;

  @override
  int get total;
  @override
  int get active;
  @override
  int get resolved;
  @override
  int get falseAlarms;
  @override
  int get newToday;
  @override
  int get newThisWeek;
  @override
  int get newThisMonth;
  @override
  double get averageResolutionTime;
  @override
  Map<String, int>? get byType;
  @override
  Map<String, int>? get byStatus;
  @override
  Map<String, int>? get byRegion;
  @override
  DateTime? get lastUpdated;

  /// Create a copy of AlertStatistics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertStatisticsImplCopyWith<_$AlertStatisticsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ModerationStatistics _$ModerationStatisticsFromJson(Map<String, dynamic> json) {
  return _ModerationStatistics.fromJson(json);
}

/// @nodoc
mixin _$ModerationStatistics {
  int get totalActions => throw _privateConstructorUsedError;
  int get approved => throw _privateConstructorUsedError;
  int get rejected => throw _privateConstructorUsedError;
  int get pending => throw _privateConstructorUsedError;
  int get flagged => throw _privateConstructorUsedError;
  double get averageProcessingTime => throw _privateConstructorUsedError;
  Map<String, int>? get actionsByModerator =>
      throw _privateConstructorUsedError;
  Map<String, int>? get actionsByType => throw _privateConstructorUsedError;
  DateTime? get lastUpdated => throw _privateConstructorUsedError;

  /// Serializes this ModerationStatistics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModerationStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModerationStatisticsCopyWith<ModerationStatistics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModerationStatisticsCopyWith<$Res> {
  factory $ModerationStatisticsCopyWith(ModerationStatistics value,
          $Res Function(ModerationStatistics) then) =
      _$ModerationStatisticsCopyWithImpl<$Res, ModerationStatistics>;
  @useResult
  $Res call(
      {int totalActions,
      int approved,
      int rejected,
      int pending,
      int flagged,
      double averageProcessingTime,
      Map<String, int>? actionsByModerator,
      Map<String, int>? actionsByType,
      DateTime? lastUpdated});
}

/// @nodoc
class _$ModerationStatisticsCopyWithImpl<$Res,
        $Val extends ModerationStatistics>
    implements $ModerationStatisticsCopyWith<$Res> {
  _$ModerationStatisticsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModerationStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalActions = null,
    Object? approved = null,
    Object? rejected = null,
    Object? pending = null,
    Object? flagged = null,
    Object? averageProcessingTime = null,
    Object? actionsByModerator = freezed,
    Object? actionsByType = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_value.copyWith(
      totalActions: null == totalActions
          ? _value.totalActions
          : totalActions // ignore: cast_nullable_to_non_nullable
              as int,
      approved: null == approved
          ? _value.approved
          : approved // ignore: cast_nullable_to_non_nullable
              as int,
      rejected: null == rejected
          ? _value.rejected
          : rejected // ignore: cast_nullable_to_non_nullable
              as int,
      pending: null == pending
          ? _value.pending
          : pending // ignore: cast_nullable_to_non_nullable
              as int,
      flagged: null == flagged
          ? _value.flagged
          : flagged // ignore: cast_nullable_to_non_nullable
              as int,
      averageProcessingTime: null == averageProcessingTime
          ? _value.averageProcessingTime
          : averageProcessingTime // ignore: cast_nullable_to_non_nullable
              as double,
      actionsByModerator: freezed == actionsByModerator
          ? _value.actionsByModerator
          : actionsByModerator // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      actionsByType: freezed == actionsByType
          ? _value.actionsByType
          : actionsByType // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ModerationStatisticsImplCopyWith<$Res>
    implements $ModerationStatisticsCopyWith<$Res> {
  factory _$$ModerationStatisticsImplCopyWith(_$ModerationStatisticsImpl value,
          $Res Function(_$ModerationStatisticsImpl) then) =
      __$$ModerationStatisticsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalActions,
      int approved,
      int rejected,
      int pending,
      int flagged,
      double averageProcessingTime,
      Map<String, int>? actionsByModerator,
      Map<String, int>? actionsByType,
      DateTime? lastUpdated});
}

/// @nodoc
class __$$ModerationStatisticsImplCopyWithImpl<$Res>
    extends _$ModerationStatisticsCopyWithImpl<$Res, _$ModerationStatisticsImpl>
    implements _$$ModerationStatisticsImplCopyWith<$Res> {
  __$$ModerationStatisticsImplCopyWithImpl(_$ModerationStatisticsImpl _value,
      $Res Function(_$ModerationStatisticsImpl) _then)
      : super(_value, _then);

  /// Create a copy of ModerationStatistics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalActions = null,
    Object? approved = null,
    Object? rejected = null,
    Object? pending = null,
    Object? flagged = null,
    Object? averageProcessingTime = null,
    Object? actionsByModerator = freezed,
    Object? actionsByType = freezed,
    Object? lastUpdated = freezed,
  }) {
    return _then(_$ModerationStatisticsImpl(
      totalActions: null == totalActions
          ? _value.totalActions
          : totalActions // ignore: cast_nullable_to_non_nullable
              as int,
      approved: null == approved
          ? _value.approved
          : approved // ignore: cast_nullable_to_non_nullable
              as int,
      rejected: null == rejected
          ? _value.rejected
          : rejected // ignore: cast_nullable_to_non_nullable
              as int,
      pending: null == pending
          ? _value.pending
          : pending // ignore: cast_nullable_to_non_nullable
              as int,
      flagged: null == flagged
          ? _value.flagged
          : flagged // ignore: cast_nullable_to_non_nullable
              as int,
      averageProcessingTime: null == averageProcessingTime
          ? _value.averageProcessingTime
          : averageProcessingTime // ignore: cast_nullable_to_non_nullable
              as double,
      actionsByModerator: freezed == actionsByModerator
          ? _value._actionsByModerator
          : actionsByModerator // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      actionsByType: freezed == actionsByType
          ? _value._actionsByType
          : actionsByType // ignore: cast_nullable_to_non_nullable
              as Map<String, int>?,
      lastUpdated: freezed == lastUpdated
          ? _value.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ModerationStatisticsImpl implements _ModerationStatistics {
  const _$ModerationStatisticsImpl(
      {required this.totalActions,
      required this.approved,
      required this.rejected,
      required this.pending,
      required this.flagged,
      required this.averageProcessingTime,
      final Map<String, int>? actionsByModerator,
      final Map<String, int>? actionsByType,
      this.lastUpdated})
      : _actionsByModerator = actionsByModerator,
        _actionsByType = actionsByType;

  factory _$ModerationStatisticsImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModerationStatisticsImplFromJson(json);

  @override
  final int totalActions;
  @override
  final int approved;
  @override
  final int rejected;
  @override
  final int pending;
  @override
  final int flagged;
  @override
  final double averageProcessingTime;
  final Map<String, int>? _actionsByModerator;
  @override
  Map<String, int>? get actionsByModerator {
    final value = _actionsByModerator;
    if (value == null) return null;
    if (_actionsByModerator is EqualUnmodifiableMapView)
      return _actionsByModerator;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final Map<String, int>? _actionsByType;
  @override
  Map<String, int>? get actionsByType {
    final value = _actionsByType;
    if (value == null) return null;
    if (_actionsByType is EqualUnmodifiableMapView) return _actionsByType;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime? lastUpdated;

  @override
  String toString() {
    return 'ModerationStatistics(totalActions: $totalActions, approved: $approved, rejected: $rejected, pending: $pending, flagged: $flagged, averageProcessingTime: $averageProcessingTime, actionsByModerator: $actionsByModerator, actionsByType: $actionsByType, lastUpdated: $lastUpdated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModerationStatisticsImpl &&
            (identical(other.totalActions, totalActions) ||
                other.totalActions == totalActions) &&
            (identical(other.approved, approved) ||
                other.approved == approved) &&
            (identical(other.rejected, rejected) ||
                other.rejected == rejected) &&
            (identical(other.pending, pending) || other.pending == pending) &&
            (identical(other.flagged, flagged) || other.flagged == flagged) &&
            (identical(other.averageProcessingTime, averageProcessingTime) ||
                other.averageProcessingTime == averageProcessingTime) &&
            const DeepCollectionEquality()
                .equals(other._actionsByModerator, _actionsByModerator) &&
            const DeepCollectionEquality()
                .equals(other._actionsByType, _actionsByType) &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalActions,
      approved,
      rejected,
      pending,
      flagged,
      averageProcessingTime,
      const DeepCollectionEquality().hash(_actionsByModerator),
      const DeepCollectionEquality().hash(_actionsByType),
      lastUpdated);

  /// Create a copy of ModerationStatistics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModerationStatisticsImplCopyWith<_$ModerationStatisticsImpl>
      get copyWith =>
          __$$ModerationStatisticsImplCopyWithImpl<_$ModerationStatisticsImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ModerationStatisticsImplToJson(
      this,
    );
  }
}

abstract class _ModerationStatistics implements ModerationStatistics {
  const factory _ModerationStatistics(
      {required final int totalActions,
      required final int approved,
      required final int rejected,
      required final int pending,
      required final int flagged,
      required final double averageProcessingTime,
      final Map<String, int>? actionsByModerator,
      final Map<String, int>? actionsByType,
      final DateTime? lastUpdated}) = _$ModerationStatisticsImpl;

  factory _ModerationStatistics.fromJson(Map<String, dynamic> json) =
      _$ModerationStatisticsImpl.fromJson;

  @override
  int get totalActions;
  @override
  int get approved;
  @override
  int get rejected;
  @override
  int get pending;
  @override
  int get flagged;
  @override
  double get averageProcessingTime;
  @override
  Map<String, int>? get actionsByModerator;
  @override
  Map<String, int>? get actionsByType;
  @override
  DateTime? get lastUpdated;

  /// Create a copy of ModerationStatistics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModerationStatisticsImplCopyWith<_$ModerationStatisticsImpl>
      get copyWith => throw _privateConstructorUsedError;
}

HotspotModel _$HotspotModelFromJson(Map<String, dynamic> json) {
  return _HotspotModel.fromJson(json);
}

/// @nodoc
mixin _$HotspotModel {
  String get id => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get alertCount => throw _privateConstructorUsedError;
  double get riskScore => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  DateTime? get lastAlert => throw _privateConstructorUsedError;

  /// Serializes this HotspotModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HotspotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HotspotModelCopyWith<HotspotModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HotspotModelCopyWith<$Res> {
  factory $HotspotModelCopyWith(
          HotspotModel value, $Res Function(HotspotModel) then) =
      _$HotspotModelCopyWithImpl<$Res, HotspotModel>;
  @useResult
  $Res call(
      {String id,
      double latitude,
      double longitude,
      String name,
      int alertCount,
      double riskScore,
      String? description,
      DateTime? lastAlert});
}

/// @nodoc
class _$HotspotModelCopyWithImpl<$Res, $Val extends HotspotModel>
    implements $HotspotModelCopyWith<$Res> {
  _$HotspotModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HotspotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? name = null,
    Object? alertCount = null,
    Object? riskScore = null,
    Object? description = freezed,
    Object? lastAlert = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      alertCount: null == alertCount
          ? _value.alertCount
          : alertCount // ignore: cast_nullable_to_non_nullable
              as int,
      riskScore: null == riskScore
          ? _value.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      lastAlert: freezed == lastAlert
          ? _value.lastAlert
          : lastAlert // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HotspotModelImplCopyWith<$Res>
    implements $HotspotModelCopyWith<$Res> {
  factory _$$HotspotModelImplCopyWith(
          _$HotspotModelImpl value, $Res Function(_$HotspotModelImpl) then) =
      __$$HotspotModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      double latitude,
      double longitude,
      String name,
      int alertCount,
      double riskScore,
      String? description,
      DateTime? lastAlert});
}

/// @nodoc
class __$$HotspotModelImplCopyWithImpl<$Res>
    extends _$HotspotModelCopyWithImpl<$Res, _$HotspotModelImpl>
    implements _$$HotspotModelImplCopyWith<$Res> {
  __$$HotspotModelImplCopyWithImpl(
      _$HotspotModelImpl _value, $Res Function(_$HotspotModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of HotspotModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? name = null,
    Object? alertCount = null,
    Object? riskScore = null,
    Object? description = freezed,
    Object? lastAlert = freezed,
  }) {
    return _then(_$HotspotModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      alertCount: null == alertCount
          ? _value.alertCount
          : alertCount // ignore: cast_nullable_to_non_nullable
              as int,
      riskScore: null == riskScore
          ? _value.riskScore
          : riskScore // ignore: cast_nullable_to_non_nullable
              as double,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      lastAlert: freezed == lastAlert
          ? _value.lastAlert
          : lastAlert // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HotspotModelImpl implements _HotspotModel {
  const _$HotspotModelImpl(
      {required this.id,
      required this.latitude,
      required this.longitude,
      required this.name,
      required this.alertCount,
      required this.riskScore,
      this.description,
      this.lastAlert});

  factory _$HotspotModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$HotspotModelImplFromJson(json);

  @override
  final String id;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String name;
  @override
  final int alertCount;
  @override
  final double riskScore;
  @override
  final String? description;
  @override
  final DateTime? lastAlert;

  @override
  String toString() {
    return 'HotspotModel(id: $id, latitude: $latitude, longitude: $longitude, name: $name, alertCount: $alertCount, riskScore: $riskScore, description: $description, lastAlert: $lastAlert)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HotspotModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.alertCount, alertCount) ||
                other.alertCount == alertCount) &&
            (identical(other.riskScore, riskScore) ||
                other.riskScore == riskScore) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.lastAlert, lastAlert) ||
                other.lastAlert == lastAlert));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, latitude, longitude, name,
      alertCount, riskScore, description, lastAlert);

  /// Create a copy of HotspotModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HotspotModelImplCopyWith<_$HotspotModelImpl> get copyWith =>
      __$$HotspotModelImplCopyWithImpl<_$HotspotModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HotspotModelImplToJson(
      this,
    );
  }
}

abstract class _HotspotModel implements HotspotModel {
  const factory _HotspotModel(
      {required final String id,
      required final double latitude,
      required final double longitude,
      required final String name,
      required final int alertCount,
      required final double riskScore,
      final String? description,
      final DateTime? lastAlert}) = _$HotspotModelImpl;

  factory _HotspotModel.fromJson(Map<String, dynamic> json) =
      _$HotspotModelImpl.fromJson;

  @override
  String get id;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String get name;
  @override
  int get alertCount;
  @override
  double get riskScore;
  @override
  String? get description;
  @override
  DateTime? get lastAlert;

  /// Create a copy of HotspotModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HotspotModelImplCopyWith<_$HotspotModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LogEntryModel _$LogEntryModelFromJson(Map<String, dynamic> json) {
  return _LogEntryModel.fromJson(json);
}

/// @nodoc
mixin _$LogEntryModel {
  String get id => throw _privateConstructorUsedError;
  String get level => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get source => throw _privateConstructorUsedError;
  String? get userId => throw _privateConstructorUsedError;
  String? get alertId => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;
  DateTime? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this LogEntryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LogEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LogEntryModelCopyWith<LogEntryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogEntryModelCopyWith<$Res> {
  factory $LogEntryModelCopyWith(
          LogEntryModel value, $Res Function(LogEntryModel) then) =
      _$LogEntryModelCopyWithImpl<$Res, LogEntryModel>;
  @useResult
  $Res call(
      {String id,
      String level,
      String message,
      String source,
      String? userId,
      String? alertId,
      Map<String, dynamic>? metadata,
      DateTime? timestamp});
}

/// @nodoc
class _$LogEntryModelCopyWithImpl<$Res, $Val extends LogEntryModel>
    implements $LogEntryModelCopyWith<$Res> {
  _$LogEntryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LogEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? level = null,
    Object? message = null,
    Object? source = null,
    Object? userId = freezed,
    Object? alertId = freezed,
    Object? metadata = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      alertId: freezed == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LogEntryModelImplCopyWith<$Res>
    implements $LogEntryModelCopyWith<$Res> {
  factory _$$LogEntryModelImplCopyWith(
          _$LogEntryModelImpl value, $Res Function(_$LogEntryModelImpl) then) =
      __$$LogEntryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String level,
      String message,
      String source,
      String? userId,
      String? alertId,
      Map<String, dynamic>? metadata,
      DateTime? timestamp});
}

/// @nodoc
class __$$LogEntryModelImplCopyWithImpl<$Res>
    extends _$LogEntryModelCopyWithImpl<$Res, _$LogEntryModelImpl>
    implements _$$LogEntryModelImplCopyWith<$Res> {
  __$$LogEntryModelImplCopyWithImpl(
      _$LogEntryModelImpl _value, $Res Function(_$LogEntryModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of LogEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? level = null,
    Object? message = null,
    Object? source = null,
    Object? userId = freezed,
    Object? alertId = freezed,
    Object? metadata = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(_$LogEntryModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      level: null == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      source: null == source
          ? _value.source
          : source // ignore: cast_nullable_to_non_nullable
              as String,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String?,
      alertId: freezed == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LogEntryModelImpl implements _LogEntryModel {
  const _$LogEntryModelImpl(
      {required this.id,
      required this.level,
      required this.message,
      required this.source,
      this.userId,
      this.alertId,
      final Map<String, dynamic>? metadata,
      this.timestamp})
      : _metadata = metadata;

  factory _$LogEntryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$LogEntryModelImplFromJson(json);

  @override
  final String id;
  @override
  final String level;
  @override
  final String message;
  @override
  final String source;
  @override
  final String? userId;
  @override
  final String? alertId;
  final Map<String, dynamic>? _metadata;
  @override
  Map<String, dynamic>? get metadata {
    final value = _metadata;
    if (value == null) return null;
    if (_metadata is EqualUnmodifiableMapView) return _metadata;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime? timestamp;

  @override
  String toString() {
    return 'LogEntryModel(id: $id, level: $level, message: $message, source: $source, userId: $userId, alertId: $alertId, metadata: $metadata, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogEntryModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.source, source) || other.source == source) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.alertId, alertId) || other.alertId == alertId) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      level,
      message,
      source,
      userId,
      alertId,
      const DeepCollectionEquality().hash(_metadata),
      timestamp);

  /// Create a copy of LogEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LogEntryModelImplCopyWith<_$LogEntryModelImpl> get copyWith =>
      __$$LogEntryModelImplCopyWithImpl<_$LogEntryModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LogEntryModelImplToJson(
      this,
    );
  }
}

abstract class _LogEntryModel implements LogEntryModel {
  const factory _LogEntryModel(
      {required final String id,
      required final String level,
      required final String message,
      required final String source,
      final String? userId,
      final String? alertId,
      final Map<String, dynamic>? metadata,
      final DateTime? timestamp}) = _$LogEntryModelImpl;

  factory _LogEntryModel.fromJson(Map<String, dynamic> json) =
      _$LogEntryModelImpl.fromJson;

  @override
  String get id;
  @override
  String get level;
  @override
  String get message;
  @override
  String get source;
  @override
  String? get userId;
  @override
  String? get alertId;
  @override
  Map<String, dynamic>? get metadata;
  @override
  DateTime? get timestamp;

  /// Create a copy of LogEntryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LogEntryModelImplCopyWith<_$LogEntryModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PerformanceMetrics _$PerformanceMetricsFromJson(Map<String, dynamic> json) {
  return _PerformanceMetrics.fromJson(json);
}

/// @nodoc
mixin _$PerformanceMetrics {
  double get averageResponseTime => throw _privateConstructorUsedError;
  double get p95ResponseTime => throw _privateConstructorUsedError;
  double get p99ResponseTime => throw _privateConstructorUsedError;
  int get requestsPerSecond => throw _privateConstructorUsedError;
  double get errorRate => throw _privateConstructorUsedError;
  int get activeUsers => throw _privateConstructorUsedError;
  Map<String, double>? get endpointMetrics =>
      throw _privateConstructorUsedError;
  DateTime? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this PerformanceMetrics to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PerformanceMetricsCopyWith<PerformanceMetrics> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PerformanceMetricsCopyWith<$Res> {
  factory $PerformanceMetricsCopyWith(
          PerformanceMetrics value, $Res Function(PerformanceMetrics) then) =
      _$PerformanceMetricsCopyWithImpl<$Res, PerformanceMetrics>;
  @useResult
  $Res call(
      {double averageResponseTime,
      double p95ResponseTime,
      double p99ResponseTime,
      int requestsPerSecond,
      double errorRate,
      int activeUsers,
      Map<String, double>? endpointMetrics,
      DateTime? timestamp});
}

/// @nodoc
class _$PerformanceMetricsCopyWithImpl<$Res, $Val extends PerformanceMetrics>
    implements $PerformanceMetricsCopyWith<$Res> {
  _$PerformanceMetricsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? averageResponseTime = null,
    Object? p95ResponseTime = null,
    Object? p99ResponseTime = null,
    Object? requestsPerSecond = null,
    Object? errorRate = null,
    Object? activeUsers = null,
    Object? endpointMetrics = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(_value.copyWith(
      averageResponseTime: null == averageResponseTime
          ? _value.averageResponseTime
          : averageResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      p95ResponseTime: null == p95ResponseTime
          ? _value.p95ResponseTime
          : p95ResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      p99ResponseTime: null == p99ResponseTime
          ? _value.p99ResponseTime
          : p99ResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      requestsPerSecond: null == requestsPerSecond
          ? _value.requestsPerSecond
          : requestsPerSecond // ignore: cast_nullable_to_non_nullable
              as int,
      errorRate: null == errorRate
          ? _value.errorRate
          : errorRate // ignore: cast_nullable_to_non_nullable
              as double,
      activeUsers: null == activeUsers
          ? _value.activeUsers
          : activeUsers // ignore: cast_nullable_to_non_nullable
              as int,
      endpointMetrics: freezed == endpointMetrics
          ? _value.endpointMetrics
          : endpointMetrics // ignore: cast_nullable_to_non_nullable
              as Map<String, double>?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PerformanceMetricsImplCopyWith<$Res>
    implements $PerformanceMetricsCopyWith<$Res> {
  factory _$$PerformanceMetricsImplCopyWith(_$PerformanceMetricsImpl value,
          $Res Function(_$PerformanceMetricsImpl) then) =
      __$$PerformanceMetricsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double averageResponseTime,
      double p95ResponseTime,
      double p99ResponseTime,
      int requestsPerSecond,
      double errorRate,
      int activeUsers,
      Map<String, double>? endpointMetrics,
      DateTime? timestamp});
}

/// @nodoc
class __$$PerformanceMetricsImplCopyWithImpl<$Res>
    extends _$PerformanceMetricsCopyWithImpl<$Res, _$PerformanceMetricsImpl>
    implements _$$PerformanceMetricsImplCopyWith<$Res> {
  __$$PerformanceMetricsImplCopyWithImpl(_$PerformanceMetricsImpl _value,
      $Res Function(_$PerformanceMetricsImpl) _then)
      : super(_value, _then);

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? averageResponseTime = null,
    Object? p95ResponseTime = null,
    Object? p99ResponseTime = null,
    Object? requestsPerSecond = null,
    Object? errorRate = null,
    Object? activeUsers = null,
    Object? endpointMetrics = freezed,
    Object? timestamp = freezed,
  }) {
    return _then(_$PerformanceMetricsImpl(
      averageResponseTime: null == averageResponseTime
          ? _value.averageResponseTime
          : averageResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      p95ResponseTime: null == p95ResponseTime
          ? _value.p95ResponseTime
          : p95ResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      p99ResponseTime: null == p99ResponseTime
          ? _value.p99ResponseTime
          : p99ResponseTime // ignore: cast_nullable_to_non_nullable
              as double,
      requestsPerSecond: null == requestsPerSecond
          ? _value.requestsPerSecond
          : requestsPerSecond // ignore: cast_nullable_to_non_nullable
              as int,
      errorRate: null == errorRate
          ? _value.errorRate
          : errorRate // ignore: cast_nullable_to_non_nullable
              as double,
      activeUsers: null == activeUsers
          ? _value.activeUsers
          : activeUsers // ignore: cast_nullable_to_non_nullable
              as int,
      endpointMetrics: freezed == endpointMetrics
          ? _value._endpointMetrics
          : endpointMetrics // ignore: cast_nullable_to_non_nullable
              as Map<String, double>?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PerformanceMetricsImpl implements _PerformanceMetrics {
  const _$PerformanceMetricsImpl(
      {required this.averageResponseTime,
      required this.p95ResponseTime,
      required this.p99ResponseTime,
      required this.requestsPerSecond,
      required this.errorRate,
      required this.activeUsers,
      final Map<String, double>? endpointMetrics,
      this.timestamp})
      : _endpointMetrics = endpointMetrics;

  factory _$PerformanceMetricsImpl.fromJson(Map<String, dynamic> json) =>
      _$$PerformanceMetricsImplFromJson(json);

  @override
  final double averageResponseTime;
  @override
  final double p95ResponseTime;
  @override
  final double p99ResponseTime;
  @override
  final int requestsPerSecond;
  @override
  final double errorRate;
  @override
  final int activeUsers;
  final Map<String, double>? _endpointMetrics;
  @override
  Map<String, double>? get endpointMetrics {
    final value = _endpointMetrics;
    if (value == null) return null;
    if (_endpointMetrics is EqualUnmodifiableMapView) return _endpointMetrics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  final DateTime? timestamp;

  @override
  String toString() {
    return 'PerformanceMetrics(averageResponseTime: $averageResponseTime, p95ResponseTime: $p95ResponseTime, p99ResponseTime: $p99ResponseTime, requestsPerSecond: $requestsPerSecond, errorRate: $errorRate, activeUsers: $activeUsers, endpointMetrics: $endpointMetrics, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PerformanceMetricsImpl &&
            (identical(other.averageResponseTime, averageResponseTime) ||
                other.averageResponseTime == averageResponseTime) &&
            (identical(other.p95ResponseTime, p95ResponseTime) ||
                other.p95ResponseTime == p95ResponseTime) &&
            (identical(other.p99ResponseTime, p99ResponseTime) ||
                other.p99ResponseTime == p99ResponseTime) &&
            (identical(other.requestsPerSecond, requestsPerSecond) ||
                other.requestsPerSecond == requestsPerSecond) &&
            (identical(other.errorRate, errorRate) ||
                other.errorRate == errorRate) &&
            (identical(other.activeUsers, activeUsers) ||
                other.activeUsers == activeUsers) &&
            const DeepCollectionEquality()
                .equals(other._endpointMetrics, _endpointMetrics) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      averageResponseTime,
      p95ResponseTime,
      p99ResponseTime,
      requestsPerSecond,
      errorRate,
      activeUsers,
      const DeepCollectionEquality().hash(_endpointMetrics),
      timestamp);

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PerformanceMetricsImplCopyWith<_$PerformanceMetricsImpl> get copyWith =>
      __$$PerformanceMetricsImplCopyWithImpl<_$PerformanceMetricsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PerformanceMetricsImplToJson(
      this,
    );
  }
}

abstract class _PerformanceMetrics implements PerformanceMetrics {
  const factory _PerformanceMetrics(
      {required final double averageResponseTime,
      required final double p95ResponseTime,
      required final double p99ResponseTime,
      required final int requestsPerSecond,
      required final double errorRate,
      required final int activeUsers,
      final Map<String, double>? endpointMetrics,
      final DateTime? timestamp}) = _$PerformanceMetricsImpl;

  factory _PerformanceMetrics.fromJson(Map<String, dynamic> json) =
      _$PerformanceMetricsImpl.fromJson;

  @override
  double get averageResponseTime;
  @override
  double get p95ResponseTime;
  @override
  double get p99ResponseTime;
  @override
  int get requestsPerSecond;
  @override
  double get errorRate;
  @override
  int get activeUsers;
  @override
  Map<String, double>? get endpointMetrics;
  @override
  DateTime? get timestamp;

  /// Create a copy of PerformanceMetrics
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PerformanceMetricsImplCopyWith<_$PerformanceMetricsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
