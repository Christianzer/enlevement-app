// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'alert_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AlertModel _$AlertModelFromJson(Map<String, dynamic> json) {
  return _AlertModel.fromJson(json);
}

/// @nodoc
mixin _$AlertModel {
  String get id => throw _privateConstructorUsedError;
  String get personName => throw _privateConstructorUsedError;
  int get personAge => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get lastSeenLocation => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String get photo => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  UserModel? get user => throw _privateConstructorUsedError;
  String? get resolution => throw _privateConstructorUsedError;
  int? get viewsCount => throw _privateConstructorUsedError;
  int? get sharesCount => throw _privateConstructorUsedError;
  bool? get isVerified => throw _privateConstructorUsedError;
  bool? get isFlagged => throw _privateConstructorUsedError;
  List<String>? get additionalPhotos => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;
  DateTime? get resolvedAt => throw _privateConstructorUsedError;

  /// Serializes this AlertModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertModelCopyWith<AlertModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertModelCopyWith<$Res> {
  factory $AlertModelCopyWith(
          AlertModel value, $Res Function(AlertModel) then) =
      _$AlertModelCopyWithImpl<$Res, AlertModel>;
  @useResult
  $Res call(
      {String id,
      String personName,
      int personAge,
      String description,
      String lastSeenLocation,
      double latitude,
      double longitude,
      String photo,
      String status,
      String type,
      String userId,
      UserModel? user,
      String? resolution,
      int? viewsCount,
      int? sharesCount,
      bool? isVerified,
      bool? isFlagged,
      List<String>? additionalPhotos,
      Map<String, dynamic>? metadata,
      DateTime? createdAt,
      DateTime? updatedAt,
      DateTime? resolvedAt});

  $UserModelCopyWith<$Res>? get user;
}

/// @nodoc
class _$AlertModelCopyWithImpl<$Res, $Val extends AlertModel>
    implements $AlertModelCopyWith<$Res> {
  _$AlertModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? personName = null,
    Object? personAge = null,
    Object? description = null,
    Object? lastSeenLocation = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? photo = null,
    Object? status = null,
    Object? type = null,
    Object? userId = null,
    Object? user = freezed,
    Object? resolution = freezed,
    Object? viewsCount = freezed,
    Object? sharesCount = freezed,
    Object? isVerified = freezed,
    Object? isFlagged = freezed,
    Object? additionalPhotos = freezed,
    Object? metadata = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? resolvedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      personName: null == personName
          ? _value.personName
          : personName // ignore: cast_nullable_to_non_nullable
              as String,
      personAge: null == personAge
          ? _value.personAge
          : personAge // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      lastSeenLocation: null == lastSeenLocation
          ? _value.lastSeenLocation
          : lastSeenLocation // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      photo: null == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      viewsCount: freezed == viewsCount
          ? _value.viewsCount
          : viewsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      sharesCount: freezed == sharesCount
          ? _value.sharesCount
          : sharesCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isFlagged: freezed == isFlagged
          ? _value.isFlagged
          : isFlagged // ignore: cast_nullable_to_non_nullable
              as bool?,
      additionalPhotos: freezed == additionalPhotos
          ? _value.additionalPhotos
          : additionalPhotos // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserModelCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserModelCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$AlertModelImplCopyWith<$Res>
    implements $AlertModelCopyWith<$Res> {
  factory _$$AlertModelImplCopyWith(
          _$AlertModelImpl value, $Res Function(_$AlertModelImpl) then) =
      __$$AlertModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String personName,
      int personAge,
      String description,
      String lastSeenLocation,
      double latitude,
      double longitude,
      String photo,
      String status,
      String type,
      String userId,
      UserModel? user,
      String? resolution,
      int? viewsCount,
      int? sharesCount,
      bool? isVerified,
      bool? isFlagged,
      List<String>? additionalPhotos,
      Map<String, dynamic>? metadata,
      DateTime? createdAt,
      DateTime? updatedAt,
      DateTime? resolvedAt});

  @override
  $UserModelCopyWith<$Res>? get user;
}

/// @nodoc
class __$$AlertModelImplCopyWithImpl<$Res>
    extends _$AlertModelCopyWithImpl<$Res, _$AlertModelImpl>
    implements _$$AlertModelImplCopyWith<$Res> {
  __$$AlertModelImplCopyWithImpl(
      _$AlertModelImpl _value, $Res Function(_$AlertModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? personName = null,
    Object? personAge = null,
    Object? description = null,
    Object? lastSeenLocation = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? photo = null,
    Object? status = null,
    Object? type = null,
    Object? userId = null,
    Object? user = freezed,
    Object? resolution = freezed,
    Object? viewsCount = freezed,
    Object? sharesCount = freezed,
    Object? isVerified = freezed,
    Object? isFlagged = freezed,
    Object? additionalPhotos = freezed,
    Object? metadata = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? resolvedAt = freezed,
  }) {
    return _then(_$AlertModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      personName: null == personName
          ? _value.personName
          : personName // ignore: cast_nullable_to_non_nullable
              as String,
      personAge: null == personAge
          ? _value.personAge
          : personAge // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      lastSeenLocation: null == lastSeenLocation
          ? _value.lastSeenLocation
          : lastSeenLocation // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      photo: null == photo
          ? _value.photo
          : photo // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as UserModel?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      viewsCount: freezed == viewsCount
          ? _value.viewsCount
          : viewsCount // ignore: cast_nullable_to_non_nullable
              as int?,
      sharesCount: freezed == sharesCount
          ? _value.sharesCount
          : sharesCount // ignore: cast_nullable_to_non_nullable
              as int?,
      isVerified: freezed == isVerified
          ? _value.isVerified
          : isVerified // ignore: cast_nullable_to_non_nullable
              as bool?,
      isFlagged: freezed == isFlagged
          ? _value.isFlagged
          : isFlagged // ignore: cast_nullable_to_non_nullable
              as bool?,
      additionalPhotos: freezed == additionalPhotos
          ? _value._additionalPhotos
          : additionalPhotos // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlertModelImpl implements _AlertModel {
  const _$AlertModelImpl(
      {required this.id,
      required this.personName,
      required this.personAge,
      required this.description,
      required this.lastSeenLocation,
      required this.latitude,
      required this.longitude,
      required this.photo,
      required this.status,
      required this.type,
      required this.userId,
      this.user,
      this.resolution,
      this.viewsCount,
      this.sharesCount,
      this.isVerified,
      this.isFlagged,
      final List<String>? additionalPhotos,
      final Map<String, dynamic>? metadata,
      this.createdAt,
      this.updatedAt,
      this.resolvedAt})
      : _additionalPhotos = additionalPhotos,
        _metadata = metadata;

  factory _$AlertModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlertModelImplFromJson(json);

  @override
  final String id;
  @override
  final String personName;
  @override
  final int personAge;
  @override
  final String description;
  @override
  final String lastSeenLocation;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String photo;
  @override
  final String status;
  @override
  final String type;
  @override
  final String userId;
  @override
  final UserModel? user;
  @override
  final String? resolution;
  @override
  final int? viewsCount;
  @override
  final int? sharesCount;
  @override
  final bool? isVerified;
  @override
  final bool? isFlagged;
  final List<String>? _additionalPhotos;
  @override
  List<String>? get additionalPhotos {
    final value = _additionalPhotos;
    if (value == null) return null;
    if (_additionalPhotos is EqualUnmodifiableListView)
      return _additionalPhotos;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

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
  final DateTime? createdAt;
  @override
  final DateTime? updatedAt;
  @override
  final DateTime? resolvedAt;

  @override
  String toString() {
    return 'AlertModel(id: $id, personName: $personName, personAge: $personAge, description: $description, lastSeenLocation: $lastSeenLocation, latitude: $latitude, longitude: $longitude, photo: $photo, status: $status, type: $type, userId: $userId, user: $user, resolution: $resolution, viewsCount: $viewsCount, sharesCount: $sharesCount, isVerified: $isVerified, isFlagged: $isFlagged, additionalPhotos: $additionalPhotos, metadata: $metadata, createdAt: $createdAt, updatedAt: $updatedAt, resolvedAt: $resolvedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.personName, personName) ||
                other.personName == personName) &&
            (identical(other.personAge, personAge) ||
                other.personAge == personAge) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.lastSeenLocation, lastSeenLocation) ||
                other.lastSeenLocation == lastSeenLocation) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.photo, photo) || other.photo == photo) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution) &&
            (identical(other.viewsCount, viewsCount) ||
                other.viewsCount == viewsCount) &&
            (identical(other.sharesCount, sharesCount) ||
                other.sharesCount == sharesCount) &&
            (identical(other.isVerified, isVerified) ||
                other.isVerified == isVerified) &&
            (identical(other.isFlagged, isFlagged) ||
                other.isFlagged == isFlagged) &&
            const DeepCollectionEquality()
                .equals(other._additionalPhotos, _additionalPhotos) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        id,
        personName,
        personAge,
        description,
        lastSeenLocation,
        latitude,
        longitude,
        photo,
        status,
        type,
        userId,
        user,
        resolution,
        viewsCount,
        sharesCount,
        isVerified,
        isFlagged,
        const DeepCollectionEquality().hash(_additionalPhotos),
        const DeepCollectionEquality().hash(_metadata),
        createdAt,
        updatedAt,
        resolvedAt
      ]);

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertModelImplCopyWith<_$AlertModelImpl> get copyWith =>
      __$$AlertModelImplCopyWithImpl<_$AlertModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlertModelImplToJson(
      this,
    );
  }
}

abstract class _AlertModel implements AlertModel {
  const factory _AlertModel(
      {required final String id,
      required final String personName,
      required final int personAge,
      required final String description,
      required final String lastSeenLocation,
      required final double latitude,
      required final double longitude,
      required final String photo,
      required final String status,
      required final String type,
      required final String userId,
      final UserModel? user,
      final String? resolution,
      final int? viewsCount,
      final int? sharesCount,
      final bool? isVerified,
      final bool? isFlagged,
      final List<String>? additionalPhotos,
      final Map<String, dynamic>? metadata,
      final DateTime? createdAt,
      final DateTime? updatedAt,
      final DateTime? resolvedAt}) = _$AlertModelImpl;

  factory _AlertModel.fromJson(Map<String, dynamic> json) =
      _$AlertModelImpl.fromJson;

  @override
  String get id;
  @override
  String get personName;
  @override
  int get personAge;
  @override
  String get description;
  @override
  String get lastSeenLocation;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String get photo;
  @override
  String get status;
  @override
  String get type;
  @override
  String get userId;
  @override
  UserModel? get user;
  @override
  String? get resolution;
  @override
  int? get viewsCount;
  @override
  int? get sharesCount;
  @override
  bool? get isVerified;
  @override
  bool? get isFlagged;
  @override
  List<String>? get additionalPhotos;
  @override
  Map<String, dynamic>? get metadata;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get updatedAt;
  @override
  DateTime? get resolvedAt;

  /// Create a copy of AlertModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertModelImplCopyWith<_$AlertModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CreateAlertRequest _$CreateAlertRequestFromJson(Map<String, dynamic> json) {
  return _CreateAlertRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateAlertRequest {
  String get personName => throw _privateConstructorUsedError;
  int get personAge => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get lastSeenLocation => throw _privateConstructorUsedError;
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String? get additionalInfo => throw _privateConstructorUsedError;

  /// Serializes this CreateAlertRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateAlertRequestCopyWith<CreateAlertRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateAlertRequestCopyWith<$Res> {
  factory $CreateAlertRequestCopyWith(
          CreateAlertRequest value, $Res Function(CreateAlertRequest) then) =
      _$CreateAlertRequestCopyWithImpl<$Res, CreateAlertRequest>;
  @useResult
  $Res call(
      {String personName,
      int personAge,
      String description,
      String lastSeenLocation,
      double latitude,
      double longitude,
      String type,
      String? additionalInfo});
}

/// @nodoc
class _$CreateAlertRequestCopyWithImpl<$Res, $Val extends CreateAlertRequest>
    implements $CreateAlertRequestCopyWith<$Res> {
  _$CreateAlertRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personName = null,
    Object? personAge = null,
    Object? description = null,
    Object? lastSeenLocation = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? type = null,
    Object? additionalInfo = freezed,
  }) {
    return _then(_value.copyWith(
      personName: null == personName
          ? _value.personName
          : personName // ignore: cast_nullable_to_non_nullable
              as String,
      personAge: null == personAge
          ? _value.personAge
          : personAge // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      lastSeenLocation: null == lastSeenLocation
          ? _value.lastSeenLocation
          : lastSeenLocation // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      additionalInfo: freezed == additionalInfo
          ? _value.additionalInfo
          : additionalInfo // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateAlertRequestImplCopyWith<$Res>
    implements $CreateAlertRequestCopyWith<$Res> {
  factory _$$CreateAlertRequestImplCopyWith(_$CreateAlertRequestImpl value,
          $Res Function(_$CreateAlertRequestImpl) then) =
      __$$CreateAlertRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String personName,
      int personAge,
      String description,
      String lastSeenLocation,
      double latitude,
      double longitude,
      String type,
      String? additionalInfo});
}

/// @nodoc
class __$$CreateAlertRequestImplCopyWithImpl<$Res>
    extends _$CreateAlertRequestCopyWithImpl<$Res, _$CreateAlertRequestImpl>
    implements _$$CreateAlertRequestImplCopyWith<$Res> {
  __$$CreateAlertRequestImplCopyWithImpl(_$CreateAlertRequestImpl _value,
      $Res Function(_$CreateAlertRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of CreateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? personName = null,
    Object? personAge = null,
    Object? description = null,
    Object? lastSeenLocation = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? type = null,
    Object? additionalInfo = freezed,
  }) {
    return _then(_$CreateAlertRequestImpl(
      personName: null == personName
          ? _value.personName
          : personName // ignore: cast_nullable_to_non_nullable
              as String,
      personAge: null == personAge
          ? _value.personAge
          : personAge // ignore: cast_nullable_to_non_nullable
              as int,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      lastSeenLocation: null == lastSeenLocation
          ? _value.lastSeenLocation
          : lastSeenLocation // ignore: cast_nullable_to_non_nullable
              as String,
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      additionalInfo: freezed == additionalInfo
          ? _value.additionalInfo
          : additionalInfo // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateAlertRequestImpl implements _CreateAlertRequest {
  const _$CreateAlertRequestImpl(
      {required this.personName,
      required this.personAge,
      required this.description,
      required this.lastSeenLocation,
      required this.latitude,
      required this.longitude,
      required this.type,
      this.additionalInfo});

  factory _$CreateAlertRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateAlertRequestImplFromJson(json);

  @override
  final String personName;
  @override
  final int personAge;
  @override
  final String description;
  @override
  final String lastSeenLocation;
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String type;
  @override
  final String? additionalInfo;

  @override
  String toString() {
    return 'CreateAlertRequest(personName: $personName, personAge: $personAge, description: $description, lastSeenLocation: $lastSeenLocation, latitude: $latitude, longitude: $longitude, type: $type, additionalInfo: $additionalInfo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateAlertRequestImpl &&
            (identical(other.personName, personName) ||
                other.personName == personName) &&
            (identical(other.personAge, personAge) ||
                other.personAge == personAge) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.lastSeenLocation, lastSeenLocation) ||
                other.lastSeenLocation == lastSeenLocation) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.additionalInfo, additionalInfo) ||
                other.additionalInfo == additionalInfo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, personName, personAge,
      description, lastSeenLocation, latitude, longitude, type, additionalInfo);

  /// Create a copy of CreateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateAlertRequestImplCopyWith<_$CreateAlertRequestImpl> get copyWith =>
      __$$CreateAlertRequestImplCopyWithImpl<_$CreateAlertRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateAlertRequestImplToJson(
      this,
    );
  }
}

abstract class _CreateAlertRequest implements CreateAlertRequest {
  const factory _CreateAlertRequest(
      {required final String personName,
      required final int personAge,
      required final String description,
      required final String lastSeenLocation,
      required final double latitude,
      required final double longitude,
      required final String type,
      final String? additionalInfo}) = _$CreateAlertRequestImpl;

  factory _CreateAlertRequest.fromJson(Map<String, dynamic> json) =
      _$CreateAlertRequestImpl.fromJson;

  @override
  String get personName;
  @override
  int get personAge;
  @override
  String get description;
  @override
  String get lastSeenLocation;
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String get type;
  @override
  String? get additionalInfo;

  /// Create a copy of CreateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateAlertRequestImplCopyWith<_$CreateAlertRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AlertsListResponse _$AlertsListResponseFromJson(Map<String, dynamic> json) {
  return _AlertsListResponse.fromJson(json);
}

/// @nodoc
mixin _$AlertsListResponse {
  List<AlertModel> get alerts => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;
  bool? get hasNext => throw _privateConstructorUsedError;
  bool? get hasPrev => throw _privateConstructorUsedError;

  /// Serializes this AlertsListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AlertsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertsListResponseCopyWith<AlertsListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertsListResponseCopyWith<$Res> {
  factory $AlertsListResponseCopyWith(
          AlertsListResponse value, $Res Function(AlertsListResponse) then) =
      _$AlertsListResponseCopyWithImpl<$Res, AlertsListResponse>;
  @useResult
  $Res call(
      {List<AlertModel> alerts,
      int total,
      int page,
      int limit,
      int totalPages,
      bool? hasNext,
      bool? hasPrev});
}

/// @nodoc
class _$AlertsListResponseCopyWithImpl<$Res, $Val extends AlertsListResponse>
    implements $AlertsListResponseCopyWith<$Res> {
  _$AlertsListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alerts = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
    Object? hasNext = freezed,
    Object? hasPrev = freezed,
  }) {
    return _then(_value.copyWith(
      alerts: null == alerts
          ? _value.alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<AlertModel>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      hasNext: freezed == hasNext
          ? _value.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasPrev: freezed == hasPrev
          ? _value.hasPrev
          : hasPrev // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AlertsListResponseImplCopyWith<$Res>
    implements $AlertsListResponseCopyWith<$Res> {
  factory _$$AlertsListResponseImplCopyWith(_$AlertsListResponseImpl value,
          $Res Function(_$AlertsListResponseImpl) then) =
      __$$AlertsListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<AlertModel> alerts,
      int total,
      int page,
      int limit,
      int totalPages,
      bool? hasNext,
      bool? hasPrev});
}

/// @nodoc
class __$$AlertsListResponseImplCopyWithImpl<$Res>
    extends _$AlertsListResponseCopyWithImpl<$Res, _$AlertsListResponseImpl>
    implements _$$AlertsListResponseImplCopyWith<$Res> {
  __$$AlertsListResponseImplCopyWithImpl(_$AlertsListResponseImpl _value,
      $Res Function(_$AlertsListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? alerts = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
    Object? hasNext = freezed,
    Object? hasPrev = freezed,
  }) {
    return _then(_$AlertsListResponseImpl(
      alerts: null == alerts
          ? _value._alerts
          : alerts // ignore: cast_nullable_to_non_nullable
              as List<AlertModel>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      page: null == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      limit: null == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int,
      totalPages: null == totalPages
          ? _value.totalPages
          : totalPages // ignore: cast_nullable_to_non_nullable
              as int,
      hasNext: freezed == hasNext
          ? _value.hasNext
          : hasNext // ignore: cast_nullable_to_non_nullable
              as bool?,
      hasPrev: freezed == hasPrev
          ? _value.hasPrev
          : hasPrev // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlertsListResponseImpl implements _AlertsListResponse {
  const _$AlertsListResponseImpl(
      {required final List<AlertModel> alerts,
      required this.total,
      required this.page,
      required this.limit,
      required this.totalPages,
      this.hasNext,
      this.hasPrev})
      : _alerts = alerts;

  factory _$AlertsListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlertsListResponseImplFromJson(json);

  final List<AlertModel> _alerts;
  @override
  List<AlertModel> get alerts {
    if (_alerts is EqualUnmodifiableListView) return _alerts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_alerts);
  }

  @override
  final int total;
  @override
  final int page;
  @override
  final int limit;
  @override
  final int totalPages;
  @override
  final bool? hasNext;
  @override
  final bool? hasPrev;

  @override
  String toString() {
    return 'AlertsListResponse(alerts: $alerts, total: $total, page: $page, limit: $limit, totalPages: $totalPages, hasNext: $hasNext, hasPrev: $hasPrev)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertsListResponseImpl &&
            const DeepCollectionEquality().equals(other._alerts, _alerts) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.totalPages, totalPages) ||
                other.totalPages == totalPages) &&
            (identical(other.hasNext, hasNext) || other.hasNext == hasNext) &&
            (identical(other.hasPrev, hasPrev) || other.hasPrev == hasPrev));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_alerts),
      total,
      page,
      limit,
      totalPages,
      hasNext,
      hasPrev);

  /// Create a copy of AlertsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertsListResponseImplCopyWith<_$AlertsListResponseImpl> get copyWith =>
      __$$AlertsListResponseImplCopyWithImpl<_$AlertsListResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlertsListResponseImplToJson(
      this,
    );
  }
}

abstract class _AlertsListResponse implements AlertsListResponse {
  const factory _AlertsListResponse(
      {required final List<AlertModel> alerts,
      required final int total,
      required final int page,
      required final int limit,
      required final int totalPages,
      final bool? hasNext,
      final bool? hasPrev}) = _$AlertsListResponseImpl;

  factory _AlertsListResponse.fromJson(Map<String, dynamic> json) =
      _$AlertsListResponseImpl.fromJson;

  @override
  List<AlertModel> get alerts;
  @override
  int get total;
  @override
  int get page;
  @override
  int get limit;
  @override
  int get totalPages;
  @override
  bool? get hasNext;
  @override
  bool? get hasPrev;

  /// Create a copy of AlertsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertsListResponseImplCopyWith<_$AlertsListResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AlertStatusUpdate _$AlertStatusUpdateFromJson(Map<String, dynamic> json) {
  return _AlertStatusUpdate.fromJson(json);
}

/// @nodoc
mixin _$AlertStatusUpdate {
  String get status => throw _privateConstructorUsedError;
  String? get resolution => throw _privateConstructorUsedError;
  Map<String, dynamic>? get metadata => throw _privateConstructorUsedError;

  /// Serializes this AlertStatusUpdate to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AlertStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertStatusUpdateCopyWith<AlertStatusUpdate> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertStatusUpdateCopyWith<$Res> {
  factory $AlertStatusUpdateCopyWith(
          AlertStatusUpdate value, $Res Function(AlertStatusUpdate) then) =
      _$AlertStatusUpdateCopyWithImpl<$Res, AlertStatusUpdate>;
  @useResult
  $Res call(
      {String status, String? resolution, Map<String, dynamic>? metadata});
}

/// @nodoc
class _$AlertStatusUpdateCopyWithImpl<$Res, $Val extends AlertStatusUpdate>
    implements $AlertStatusUpdateCopyWith<$Res> {
  _$AlertStatusUpdateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? resolution = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_value.copyWith(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value.metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AlertStatusUpdateImplCopyWith<$Res>
    implements $AlertStatusUpdateCopyWith<$Res> {
  factory _$$AlertStatusUpdateImplCopyWith(_$AlertStatusUpdateImpl value,
          $Res Function(_$AlertStatusUpdateImpl) then) =
      __$$AlertStatusUpdateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String status, String? resolution, Map<String, dynamic>? metadata});
}

/// @nodoc
class __$$AlertStatusUpdateImplCopyWithImpl<$Res>
    extends _$AlertStatusUpdateCopyWithImpl<$Res, _$AlertStatusUpdateImpl>
    implements _$$AlertStatusUpdateImplCopyWith<$Res> {
  __$$AlertStatusUpdateImplCopyWithImpl(_$AlertStatusUpdateImpl _value,
      $Res Function(_$AlertStatusUpdateImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? resolution = freezed,
    Object? metadata = freezed,
  }) {
    return _then(_$AlertStatusUpdateImpl(
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
      metadata: freezed == metadata
          ? _value._metadata
          : metadata // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlertStatusUpdateImpl implements _AlertStatusUpdate {
  const _$AlertStatusUpdateImpl(
      {required this.status,
      this.resolution,
      final Map<String, dynamic>? metadata})
      : _metadata = metadata;

  factory _$AlertStatusUpdateImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlertStatusUpdateImplFromJson(json);

  @override
  final String status;
  @override
  final String? resolution;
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
  String toString() {
    return 'AlertStatusUpdate(status: $status, resolution: $resolution, metadata: $metadata)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertStatusUpdateImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution) &&
            const DeepCollectionEquality().equals(other._metadata, _metadata));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status, resolution,
      const DeepCollectionEquality().hash(_metadata));

  /// Create a copy of AlertStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertStatusUpdateImplCopyWith<_$AlertStatusUpdateImpl> get copyWith =>
      __$$AlertStatusUpdateImplCopyWithImpl<_$AlertStatusUpdateImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlertStatusUpdateImplToJson(
      this,
    );
  }
}

abstract class _AlertStatusUpdate implements AlertStatusUpdate {
  const factory _AlertStatusUpdate(
      {required final String status,
      final String? resolution,
      final Map<String, dynamic>? metadata}) = _$AlertStatusUpdateImpl;

  factory _AlertStatusUpdate.fromJson(Map<String, dynamic> json) =
      _$AlertStatusUpdateImpl.fromJson;

  @override
  String get status;
  @override
  String? get resolution;
  @override
  Map<String, dynamic>? get metadata;

  /// Create a copy of AlertStatusUpdate
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertStatusUpdateImplCopyWith<_$AlertStatusUpdateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
