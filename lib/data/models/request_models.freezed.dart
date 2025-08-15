// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'request_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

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
  String get alertType => throw _privateConstructorUsedError;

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
      String alertType});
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
    Object? alertType = null,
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
      alertType: null == alertType
          ? _value.alertType
          : alertType // ignore: cast_nullable_to_non_nullable
              as String,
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
      String alertType});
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
    Object? alertType = null,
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
      alertType: null == alertType
          ? _value.alertType
          : alertType // ignore: cast_nullable_to_non_nullable
              as String,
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
      required this.alertType});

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
  final String alertType;

  @override
  String toString() {
    return 'CreateAlertRequest(personName: $personName, personAge: $personAge, description: $description, lastSeenLocation: $lastSeenLocation, latitude: $latitude, longitude: $longitude, alertType: $alertType)';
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
            (identical(other.alertType, alertType) ||
                other.alertType == alertType));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, personName, personAge,
      description, lastSeenLocation, latitude, longitude, alertType);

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
      required final String alertType}) = _$CreateAlertRequestImpl;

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
  String get alertType;

  /// Create a copy of CreateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateAlertRequestImplCopyWith<_$CreateAlertRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateAlertRequest _$UpdateAlertRequestFromJson(Map<String, dynamic> json) {
  return _UpdateAlertRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateAlertRequest {
  String? get description => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get resolution => throw _privateConstructorUsedError;

  /// Serializes this UpdateAlertRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateAlertRequestCopyWith<UpdateAlertRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateAlertRequestCopyWith<$Res> {
  factory $UpdateAlertRequestCopyWith(
          UpdateAlertRequest value, $Res Function(UpdateAlertRequest) then) =
      _$UpdateAlertRequestCopyWithImpl<$Res, UpdateAlertRequest>;
  @useResult
  $Res call({String? description, String? status, String? resolution});
}

/// @nodoc
class _$UpdateAlertRequestCopyWithImpl<$Res, $Val extends UpdateAlertRequest>
    implements $UpdateAlertRequestCopyWith<$Res> {
  _$UpdateAlertRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = freezed,
    Object? status = freezed,
    Object? resolution = freezed,
  }) {
    return _then(_value.copyWith(
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateAlertRequestImplCopyWith<$Res>
    implements $UpdateAlertRequestCopyWith<$Res> {
  factory _$$UpdateAlertRequestImplCopyWith(_$UpdateAlertRequestImpl value,
          $Res Function(_$UpdateAlertRequestImpl) then) =
      __$$UpdateAlertRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? description, String? status, String? resolution});
}

/// @nodoc
class __$$UpdateAlertRequestImplCopyWithImpl<$Res>
    extends _$UpdateAlertRequestCopyWithImpl<$Res, _$UpdateAlertRequestImpl>
    implements _$$UpdateAlertRequestImplCopyWith<$Res> {
  __$$UpdateAlertRequestImplCopyWithImpl(_$UpdateAlertRequestImpl _value,
      $Res Function(_$UpdateAlertRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? description = freezed,
    Object? status = freezed,
    Object? resolution = freezed,
  }) {
    return _then(_$UpdateAlertRequestImpl(
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      resolution: freezed == resolution
          ? _value.resolution
          : resolution // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateAlertRequestImpl implements _UpdateAlertRequest {
  const _$UpdateAlertRequestImpl(
      {this.description, this.status, this.resolution});

  factory _$UpdateAlertRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateAlertRequestImplFromJson(json);

  @override
  final String? description;
  @override
  final String? status;
  @override
  final String? resolution;

  @override
  String toString() {
    return 'UpdateAlertRequest(description: $description, status: $status, resolution: $resolution)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateAlertRequestImpl &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.resolution, resolution) ||
                other.resolution == resolution));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, description, status, resolution);

  /// Create a copy of UpdateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateAlertRequestImplCopyWith<_$UpdateAlertRequestImpl> get copyWith =>
      __$$UpdateAlertRequestImplCopyWithImpl<_$UpdateAlertRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateAlertRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateAlertRequest implements UpdateAlertRequest {
  const factory _UpdateAlertRequest(
      {final String? description,
      final String? status,
      final String? resolution}) = _$UpdateAlertRequestImpl;

  factory _UpdateAlertRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateAlertRequestImpl.fromJson;

  @override
  String? get description;
  @override
  String? get status;
  @override
  String? get resolution;

  /// Create a copy of UpdateAlertRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateAlertRequestImplCopyWith<_$UpdateAlertRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UpdateUserRequest _$UpdateUserRequestFromJson(Map<String, dynamic> json) {
  return _UpdateUserRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateUserRequest {
  String? get firstName => throw _privateConstructorUsedError;
  String? get lastName => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get profilePicture => throw _privateConstructorUsedError;

  /// Serializes this UpdateUserRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UpdateUserRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UpdateUserRequestCopyWith<UpdateUserRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateUserRequestCopyWith<$Res> {
  factory $UpdateUserRequestCopyWith(
          UpdateUserRequest value, $Res Function(UpdateUserRequest) then) =
      _$UpdateUserRequestCopyWithImpl<$Res, UpdateUserRequest>;
  @useResult
  $Res call(
      {String? firstName,
      String? lastName,
      String? phone,
      String? profilePicture});
}

/// @nodoc
class _$UpdateUserRequestCopyWithImpl<$Res, $Val extends UpdateUserRequest>
    implements $UpdateUserRequestCopyWith<$Res> {
  _$UpdateUserRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UpdateUserRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? phone = freezed,
    Object? profilePicture = freezed,
  }) {
    return _then(_value.copyWith(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateUserRequestImplCopyWith<$Res>
    implements $UpdateUserRequestCopyWith<$Res> {
  factory _$$UpdateUserRequestImplCopyWith(_$UpdateUserRequestImpl value,
          $Res Function(_$UpdateUserRequestImpl) then) =
      __$$UpdateUserRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? firstName,
      String? lastName,
      String? phone,
      String? profilePicture});
}

/// @nodoc
class __$$UpdateUserRequestImplCopyWithImpl<$Res>
    extends _$UpdateUserRequestCopyWithImpl<$Res, _$UpdateUserRequestImpl>
    implements _$$UpdateUserRequestImplCopyWith<$Res> {
  __$$UpdateUserRequestImplCopyWithImpl(_$UpdateUserRequestImpl _value,
      $Res Function(_$UpdateUserRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of UpdateUserRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? phone = freezed,
    Object? profilePicture = freezed,
  }) {
    return _then(_$UpdateUserRequestImpl(
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePicture: freezed == profilePicture
          ? _value.profilePicture
          : profilePicture // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateUserRequestImpl implements _UpdateUserRequest {
  const _$UpdateUserRequestImpl(
      {this.firstName, this.lastName, this.phone, this.profilePicture});

  factory _$UpdateUserRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateUserRequestImplFromJson(json);

  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? phone;
  @override
  final String? profilePicture;

  @override
  String toString() {
    return 'UpdateUserRequest(firstName: $firstName, lastName: $lastName, phone: $phone, profilePicture: $profilePicture)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateUserRequestImpl &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.profilePicture, profilePicture) ||
                other.profilePicture == profilePicture));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, firstName, lastName, phone, profilePicture);

  /// Create a copy of UpdateUserRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateUserRequestImplCopyWith<_$UpdateUserRequestImpl> get copyWith =>
      __$$UpdateUserRequestImplCopyWithImpl<_$UpdateUserRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateUserRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateUserRequest implements UpdateUserRequest {
  const factory _UpdateUserRequest(
      {final String? firstName,
      final String? lastName,
      final String? phone,
      final String? profilePicture}) = _$UpdateUserRequestImpl;

  factory _UpdateUserRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateUserRequestImpl.fromJson;

  @override
  String? get firstName;
  @override
  String? get lastName;
  @override
  String? get phone;
  @override
  String? get profilePicture;

  /// Create a copy of UpdateUserRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UpdateUserRequestImplCopyWith<_$UpdateUserRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BroadcastNotificationRequest _$BroadcastNotificationRequestFromJson(
    Map<String, dynamic> json) {
  return _BroadcastNotificationRequest.fromJson(json);
}

/// @nodoc
mixin _$BroadcastNotificationRequest {
  String get title => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String? get actionUrl => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;

  /// Serializes this BroadcastNotificationRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of BroadcastNotificationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $BroadcastNotificationRequestCopyWith<BroadcastNotificationRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BroadcastNotificationRequestCopyWith<$Res> {
  factory $BroadcastNotificationRequestCopyWith(
          BroadcastNotificationRequest value,
          $Res Function(BroadcastNotificationRequest) then) =
      _$BroadcastNotificationRequestCopyWithImpl<$Res,
          BroadcastNotificationRequest>;
  @useResult
  $Res call(
      {String title,
      String message,
      String type,
      String? actionUrl,
      Map<String, dynamic>? data});
}

/// @nodoc
class _$BroadcastNotificationRequestCopyWithImpl<$Res,
        $Val extends BroadcastNotificationRequest>
    implements $BroadcastNotificationRequestCopyWith<$Res> {
  _$BroadcastNotificationRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of BroadcastNotificationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? message = null,
    Object? type = null,
    Object? actionUrl = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      actionUrl: freezed == actionUrl
          ? _value.actionUrl
          : actionUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BroadcastNotificationRequestImplCopyWith<$Res>
    implements $BroadcastNotificationRequestCopyWith<$Res> {
  factory _$$BroadcastNotificationRequestImplCopyWith(
          _$BroadcastNotificationRequestImpl value,
          $Res Function(_$BroadcastNotificationRequestImpl) then) =
      __$$BroadcastNotificationRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String message,
      String type,
      String? actionUrl,
      Map<String, dynamic>? data});
}

/// @nodoc
class __$$BroadcastNotificationRequestImplCopyWithImpl<$Res>
    extends _$BroadcastNotificationRequestCopyWithImpl<$Res,
        _$BroadcastNotificationRequestImpl>
    implements _$$BroadcastNotificationRequestImplCopyWith<$Res> {
  __$$BroadcastNotificationRequestImplCopyWithImpl(
      _$BroadcastNotificationRequestImpl _value,
      $Res Function(_$BroadcastNotificationRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of BroadcastNotificationRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? message = null,
    Object? type = null,
    Object? actionUrl = freezed,
    Object? data = freezed,
  }) {
    return _then(_$BroadcastNotificationRequestImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      actionUrl: freezed == actionUrl
          ? _value.actionUrl
          : actionUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BroadcastNotificationRequestImpl
    implements _BroadcastNotificationRequest {
  const _$BroadcastNotificationRequestImpl(
      {required this.title,
      required this.message,
      required this.type,
      this.actionUrl,
      final Map<String, dynamic>? data})
      : _data = data;

  factory _$BroadcastNotificationRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$BroadcastNotificationRequestImplFromJson(json);

  @override
  final String title;
  @override
  final String message;
  @override
  final String type;
  @override
  final String? actionUrl;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'BroadcastNotificationRequest(title: $title, message: $message, type: $type, actionUrl: $actionUrl, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BroadcastNotificationRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.actionUrl, actionUrl) ||
                other.actionUrl == actionUrl) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, title, message, type, actionUrl,
      const DeepCollectionEquality().hash(_data));

  /// Create a copy of BroadcastNotificationRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$BroadcastNotificationRequestImplCopyWith<
          _$BroadcastNotificationRequestImpl>
      get copyWith => __$$BroadcastNotificationRequestImplCopyWithImpl<
          _$BroadcastNotificationRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BroadcastNotificationRequestImplToJson(
      this,
    );
  }
}

abstract class _BroadcastNotificationRequest
    implements BroadcastNotificationRequest {
  const factory _BroadcastNotificationRequest(
      {required final String title,
      required final String message,
      required final String type,
      final String? actionUrl,
      final Map<String, dynamic>? data}) = _$BroadcastNotificationRequestImpl;

  factory _BroadcastNotificationRequest.fromJson(Map<String, dynamic> json) =
      _$BroadcastNotificationRequestImpl.fromJson;

  @override
  String get title;
  @override
  String get message;
  @override
  String get type;
  @override
  String? get actionUrl;
  @override
  Map<String, dynamic>? get data;

  /// Create a copy of BroadcastNotificationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BroadcastNotificationRequestImplCopyWith<
          _$BroadcastNotificationRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

SystemMessageRequest _$SystemMessageRequestFromJson(Map<String, dynamic> json) {
  return _SystemMessageRequest.fromJson(json);
}

/// @nodoc
mixin _$SystemMessageRequest {
  String get title => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  List<String> get userIds => throw _privateConstructorUsedError;
  String? get actionUrl => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;

  /// Serializes this SystemMessageRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SystemMessageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SystemMessageRequestCopyWith<SystemMessageRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SystemMessageRequestCopyWith<$Res> {
  factory $SystemMessageRequestCopyWith(SystemMessageRequest value,
          $Res Function(SystemMessageRequest) then) =
      _$SystemMessageRequestCopyWithImpl<$Res, SystemMessageRequest>;
  @useResult
  $Res call(
      {String title,
      String message,
      List<String> userIds,
      String? actionUrl,
      Map<String, dynamic>? data});
}

/// @nodoc
class _$SystemMessageRequestCopyWithImpl<$Res,
        $Val extends SystemMessageRequest>
    implements $SystemMessageRequestCopyWith<$Res> {
  _$SystemMessageRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SystemMessageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? message = null,
    Object? userIds = null,
    Object? actionUrl = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _value.userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      actionUrl: freezed == actionUrl
          ? _value.actionUrl
          : actionUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SystemMessageRequestImplCopyWith<$Res>
    implements $SystemMessageRequestCopyWith<$Res> {
  factory _$$SystemMessageRequestImplCopyWith(_$SystemMessageRequestImpl value,
          $Res Function(_$SystemMessageRequestImpl) then) =
      __$$SystemMessageRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String title,
      String message,
      List<String> userIds,
      String? actionUrl,
      Map<String, dynamic>? data});
}

/// @nodoc
class __$$SystemMessageRequestImplCopyWithImpl<$Res>
    extends _$SystemMessageRequestCopyWithImpl<$Res, _$SystemMessageRequestImpl>
    implements _$$SystemMessageRequestImplCopyWith<$Res> {
  __$$SystemMessageRequestImplCopyWithImpl(_$SystemMessageRequestImpl _value,
      $Res Function(_$SystemMessageRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of SystemMessageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? message = null,
    Object? userIds = null,
    Object? actionUrl = freezed,
    Object? data = freezed,
  }) {
    return _then(_$SystemMessageRequestImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      userIds: null == userIds
          ? _value._userIds
          : userIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      actionUrl: freezed == actionUrl
          ? _value.actionUrl
          : actionUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SystemMessageRequestImpl implements _SystemMessageRequest {
  const _$SystemMessageRequestImpl(
      {required this.title,
      required this.message,
      required final List<String> userIds,
      this.actionUrl,
      final Map<String, dynamic>? data})
      : _userIds = userIds,
        _data = data;

  factory _$SystemMessageRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$SystemMessageRequestImplFromJson(json);

  @override
  final String title;
  @override
  final String message;
  final List<String> _userIds;
  @override
  List<String> get userIds {
    if (_userIds is EqualUnmodifiableListView) return _userIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_userIds);
  }

  @override
  final String? actionUrl;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  @override
  String toString() {
    return 'SystemMessageRequest(title: $title, message: $message, userIds: $userIds, actionUrl: $actionUrl, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SystemMessageRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._userIds, _userIds) &&
            (identical(other.actionUrl, actionUrl) ||
                other.actionUrl == actionUrl) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      title,
      message,
      const DeepCollectionEquality().hash(_userIds),
      actionUrl,
      const DeepCollectionEquality().hash(_data));

  /// Create a copy of SystemMessageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SystemMessageRequestImplCopyWith<_$SystemMessageRequestImpl>
      get copyWith =>
          __$$SystemMessageRequestImplCopyWithImpl<_$SystemMessageRequestImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SystemMessageRequestImplToJson(
      this,
    );
  }
}

abstract class _SystemMessageRequest implements SystemMessageRequest {
  const factory _SystemMessageRequest(
      {required final String title,
      required final String message,
      required final List<String> userIds,
      final String? actionUrl,
      final Map<String, dynamic>? data}) = _$SystemMessageRequestImpl;

  factory _SystemMessageRequest.fromJson(Map<String, dynamic> json) =
      _$SystemMessageRequestImpl.fromJson;

  @override
  String get title;
  @override
  String get message;
  @override
  List<String> get userIds;
  @override
  String? get actionUrl;
  @override
  Map<String, dynamic>? get data;

  /// Create a copy of SystemMessageRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SystemMessageRequestImplCopyWith<_$SystemMessageRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AlertSearchRequest _$AlertSearchRequestFromJson(Map<String, dynamic> json) {
  return _AlertSearchRequest.fromJson(json);
}

/// @nodoc
mixin _$AlertSearchRequest {
  int? get page => throw _privateConstructorUsedError;
  int? get limit => throw _privateConstructorUsedError;
  String? get search => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  String? get alertType => throw _privateConstructorUsedError;
  double? get latitude => throw _privateConstructorUsedError;
  double? get longitude => throw _privateConstructorUsedError;
  double? get radius => throw _privateConstructorUsedError;
  DateTime? get startDate => throw _privateConstructorUsedError;
  DateTime? get endDate => throw _privateConstructorUsedError;

  /// Serializes this AlertSearchRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AlertSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AlertSearchRequestCopyWith<AlertSearchRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AlertSearchRequestCopyWith<$Res> {
  factory $AlertSearchRequestCopyWith(
          AlertSearchRequest value, $Res Function(AlertSearchRequest) then) =
      _$AlertSearchRequestCopyWithImpl<$Res, AlertSearchRequest>;
  @useResult
  $Res call(
      {int? page,
      int? limit,
      String? search,
      String? status,
      String? alertType,
      double? latitude,
      double? longitude,
      double? radius,
      DateTime? startDate,
      DateTime? endDate});
}

/// @nodoc
class _$AlertSearchRequestCopyWithImpl<$Res, $Val extends AlertSearchRequest>
    implements $AlertSearchRequestCopyWith<$Res> {
  _$AlertSearchRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AlertSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
    Object? search = freezed,
    Object? status = freezed,
    Object? alertType = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? radius = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(_value.copyWith(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      search: freezed == search
          ? _value.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      alertType: freezed == alertType
          ? _value.alertType
          : alertType // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      radius: freezed == radius
          ? _value.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as double?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AlertSearchRequestImplCopyWith<$Res>
    implements $AlertSearchRequestCopyWith<$Res> {
  factory _$$AlertSearchRequestImplCopyWith(_$AlertSearchRequestImpl value,
          $Res Function(_$AlertSearchRequestImpl) then) =
      __$$AlertSearchRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? page,
      int? limit,
      String? search,
      String? status,
      String? alertType,
      double? latitude,
      double? longitude,
      double? radius,
      DateTime? startDate,
      DateTime? endDate});
}

/// @nodoc
class __$$AlertSearchRequestImplCopyWithImpl<$Res>
    extends _$AlertSearchRequestCopyWithImpl<$Res, _$AlertSearchRequestImpl>
    implements _$$AlertSearchRequestImplCopyWith<$Res> {
  __$$AlertSearchRequestImplCopyWithImpl(_$AlertSearchRequestImpl _value,
      $Res Function(_$AlertSearchRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of AlertSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = freezed,
    Object? limit = freezed,
    Object? search = freezed,
    Object? status = freezed,
    Object? alertType = freezed,
    Object? latitude = freezed,
    Object? longitude = freezed,
    Object? radius = freezed,
    Object? startDate = freezed,
    Object? endDate = freezed,
  }) {
    return _then(_$AlertSearchRequestImpl(
      page: freezed == page
          ? _value.page
          : page // ignore: cast_nullable_to_non_nullable
              as int?,
      limit: freezed == limit
          ? _value.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      search: freezed == search
          ? _value.search
          : search // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      alertType: freezed == alertType
          ? _value.alertType
          : alertType // ignore: cast_nullable_to_non_nullable
              as String?,
      latitude: freezed == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double?,
      longitude: freezed == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double?,
      radius: freezed == radius
          ? _value.radius
          : radius // ignore: cast_nullable_to_non_nullable
              as double?,
      startDate: freezed == startDate
          ? _value.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      endDate: freezed == endDate
          ? _value.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AlertSearchRequestImpl implements _AlertSearchRequest {
  const _$AlertSearchRequestImpl(
      {this.page,
      this.limit,
      this.search,
      this.status,
      this.alertType,
      this.latitude,
      this.longitude,
      this.radius,
      this.startDate,
      this.endDate});

  factory _$AlertSearchRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AlertSearchRequestImplFromJson(json);

  @override
  final int? page;
  @override
  final int? limit;
  @override
  final String? search;
  @override
  final String? status;
  @override
  final String? alertType;
  @override
  final double? latitude;
  @override
  final double? longitude;
  @override
  final double? radius;
  @override
  final DateTime? startDate;
  @override
  final DateTime? endDate;

  @override
  String toString() {
    return 'AlertSearchRequest(page: $page, limit: $limit, search: $search, status: $status, alertType: $alertType, latitude: $latitude, longitude: $longitude, radius: $radius, startDate: $startDate, endDate: $endDate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AlertSearchRequestImpl &&
            (identical(other.page, page) || other.page == page) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.search, search) || other.search == search) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.alertType, alertType) ||
                other.alertType == alertType) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.radius, radius) || other.radius == radius) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, page, limit, search, status,
      alertType, latitude, longitude, radius, startDate, endDate);

  /// Create a copy of AlertSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AlertSearchRequestImplCopyWith<_$AlertSearchRequestImpl> get copyWith =>
      __$$AlertSearchRequestImplCopyWithImpl<_$AlertSearchRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AlertSearchRequestImplToJson(
      this,
    );
  }
}

abstract class _AlertSearchRequest implements AlertSearchRequest {
  const factory _AlertSearchRequest(
      {final int? page,
      final int? limit,
      final String? search,
      final String? status,
      final String? alertType,
      final double? latitude,
      final double? longitude,
      final double? radius,
      final DateTime? startDate,
      final DateTime? endDate}) = _$AlertSearchRequestImpl;

  factory _AlertSearchRequest.fromJson(Map<String, dynamic> json) =
      _$AlertSearchRequestImpl.fromJson;

  @override
  int? get page;
  @override
  int? get limit;
  @override
  String? get search;
  @override
  String? get status;
  @override
  String? get alertType;
  @override
  double? get latitude;
  @override
  double? get longitude;
  @override
  double? get radius;
  @override
  DateTime? get startDate;
  @override
  DateTime? get endDate;

  /// Create a copy of AlertSearchRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AlertSearchRequestImplCopyWith<_$AlertSearchRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LocationUpdateRequest _$LocationUpdateRequestFromJson(
    Map<String, dynamic> json) {
  return _LocationUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$LocationUpdateRequest {
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  DateTime? get timestamp => throw _privateConstructorUsedError;

  /// Serializes this LocationUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LocationUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LocationUpdateRequestCopyWith<LocationUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LocationUpdateRequestCopyWith<$Res> {
  factory $LocationUpdateRequestCopyWith(LocationUpdateRequest value,
          $Res Function(LocationUpdateRequest) then) =
      _$LocationUpdateRequestCopyWithImpl<$Res, LocationUpdateRequest>;
  @useResult
  $Res call({double latitude, double longitude, DateTime? timestamp});
}

/// @nodoc
class _$LocationUpdateRequestCopyWithImpl<$Res,
        $Val extends LocationUpdateRequest>
    implements $LocationUpdateRequestCopyWith<$Res> {
  _$LocationUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LocationUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? timestamp = freezed,
  }) {
    return _then(_value.copyWith(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LocationUpdateRequestImplCopyWith<$Res>
    implements $LocationUpdateRequestCopyWith<$Res> {
  factory _$$LocationUpdateRequestImplCopyWith(
          _$LocationUpdateRequestImpl value,
          $Res Function(_$LocationUpdateRequestImpl) then) =
      __$$LocationUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double latitude, double longitude, DateTime? timestamp});
}

/// @nodoc
class __$$LocationUpdateRequestImplCopyWithImpl<$Res>
    extends _$LocationUpdateRequestCopyWithImpl<$Res,
        _$LocationUpdateRequestImpl>
    implements _$$LocationUpdateRequestImplCopyWith<$Res> {
  __$$LocationUpdateRequestImplCopyWithImpl(_$LocationUpdateRequestImpl _value,
      $Res Function(_$LocationUpdateRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of LocationUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? latitude = null,
    Object? longitude = null,
    Object? timestamp = freezed,
  }) {
    return _then(_$LocationUpdateRequestImpl(
      latitude: null == latitude
          ? _value.latitude
          : latitude // ignore: cast_nullable_to_non_nullable
              as double,
      longitude: null == longitude
          ? _value.longitude
          : longitude // ignore: cast_nullable_to_non_nullable
              as double,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LocationUpdateRequestImpl implements _LocationUpdateRequest {
  const _$LocationUpdateRequestImpl(
      {required this.latitude, required this.longitude, this.timestamp});

  factory _$LocationUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LocationUpdateRequestImplFromJson(json);

  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final DateTime? timestamp;

  @override
  String toString() {
    return 'LocationUpdateRequest(latitude: $latitude, longitude: $longitude, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LocationUpdateRequestImpl &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, latitude, longitude, timestamp);

  /// Create a copy of LocationUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LocationUpdateRequestImplCopyWith<_$LocationUpdateRequestImpl>
      get copyWith => __$$LocationUpdateRequestImplCopyWithImpl<
          _$LocationUpdateRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LocationUpdateRequestImplToJson(
      this,
    );
  }
}

abstract class _LocationUpdateRequest implements LocationUpdateRequest {
  const factory _LocationUpdateRequest(
      {required final double latitude,
      required final double longitude,
      final DateTime? timestamp}) = _$LocationUpdateRequestImpl;

  factory _LocationUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$LocationUpdateRequestImpl.fromJson;

  @override
  double get latitude;
  @override
  double get longitude;
  @override
  DateTime? get timestamp;

  /// Create a copy of LocationUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LocationUpdateRequestImplCopyWith<_$LocationUpdateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}

FcmTokenUpdateRequest _$FcmTokenUpdateRequestFromJson(
    Map<String, dynamic> json) {
  return _FcmTokenUpdateRequest.fromJson(json);
}

/// @nodoc
mixin _$FcmTokenUpdateRequest {
  String get fcmToken => throw _privateConstructorUsedError;
  String? get deviceType => throw _privateConstructorUsedError;
  String? get deviceId => throw _privateConstructorUsedError;

  /// Serializes this FcmTokenUpdateRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FcmTokenUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FcmTokenUpdateRequestCopyWith<FcmTokenUpdateRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FcmTokenUpdateRequestCopyWith<$Res> {
  factory $FcmTokenUpdateRequestCopyWith(FcmTokenUpdateRequest value,
          $Res Function(FcmTokenUpdateRequest) then) =
      _$FcmTokenUpdateRequestCopyWithImpl<$Res, FcmTokenUpdateRequest>;
  @useResult
  $Res call({String fcmToken, String? deviceType, String? deviceId});
}

/// @nodoc
class _$FcmTokenUpdateRequestCopyWithImpl<$Res,
        $Val extends FcmTokenUpdateRequest>
    implements $FcmTokenUpdateRequestCopyWith<$Res> {
  _$FcmTokenUpdateRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FcmTokenUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fcmToken = null,
    Object? deviceType = freezed,
    Object? deviceId = freezed,
  }) {
    return _then(_value.copyWith(
      fcmToken: null == fcmToken
          ? _value.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: freezed == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FcmTokenUpdateRequestImplCopyWith<$Res>
    implements $FcmTokenUpdateRequestCopyWith<$Res> {
  factory _$$FcmTokenUpdateRequestImplCopyWith(
          _$FcmTokenUpdateRequestImpl value,
          $Res Function(_$FcmTokenUpdateRequestImpl) then) =
      __$$FcmTokenUpdateRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String fcmToken, String? deviceType, String? deviceId});
}

/// @nodoc
class __$$FcmTokenUpdateRequestImplCopyWithImpl<$Res>
    extends _$FcmTokenUpdateRequestCopyWithImpl<$Res,
        _$FcmTokenUpdateRequestImpl>
    implements _$$FcmTokenUpdateRequestImplCopyWith<$Res> {
  __$$FcmTokenUpdateRequestImplCopyWithImpl(_$FcmTokenUpdateRequestImpl _value,
      $Res Function(_$FcmTokenUpdateRequestImpl) _then)
      : super(_value, _then);

  /// Create a copy of FcmTokenUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fcmToken = null,
    Object? deviceType = freezed,
    Object? deviceId = freezed,
  }) {
    return _then(_$FcmTokenUpdateRequestImpl(
      fcmToken: null == fcmToken
          ? _value.fcmToken
          : fcmToken // ignore: cast_nullable_to_non_nullable
              as String,
      deviceType: freezed == deviceType
          ? _value.deviceType
          : deviceType // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceId: freezed == deviceId
          ? _value.deviceId
          : deviceId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FcmTokenUpdateRequestImpl implements _FcmTokenUpdateRequest {
  const _$FcmTokenUpdateRequestImpl(
      {required this.fcmToken, this.deviceType, this.deviceId});

  factory _$FcmTokenUpdateRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$FcmTokenUpdateRequestImplFromJson(json);

  @override
  final String fcmToken;
  @override
  final String? deviceType;
  @override
  final String? deviceId;

  @override
  String toString() {
    return 'FcmTokenUpdateRequest(fcmToken: $fcmToken, deviceType: $deviceType, deviceId: $deviceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FcmTokenUpdateRequestImpl &&
            (identical(other.fcmToken, fcmToken) ||
                other.fcmToken == fcmToken) &&
            (identical(other.deviceType, deviceType) ||
                other.deviceType == deviceType) &&
            (identical(other.deviceId, deviceId) ||
                other.deviceId == deviceId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, fcmToken, deviceType, deviceId);

  /// Create a copy of FcmTokenUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FcmTokenUpdateRequestImplCopyWith<_$FcmTokenUpdateRequestImpl>
      get copyWith => __$$FcmTokenUpdateRequestImplCopyWithImpl<
          _$FcmTokenUpdateRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FcmTokenUpdateRequestImplToJson(
      this,
    );
  }
}

abstract class _FcmTokenUpdateRequest implements FcmTokenUpdateRequest {
  const factory _FcmTokenUpdateRequest(
      {required final String fcmToken,
      final String? deviceType,
      final String? deviceId}) = _$FcmTokenUpdateRequestImpl;

  factory _FcmTokenUpdateRequest.fromJson(Map<String, dynamic> json) =
      _$FcmTokenUpdateRequestImpl.fromJson;

  @override
  String get fcmToken;
  @override
  String? get deviceType;
  @override
  String? get deviceId;

  /// Create a copy of FcmTokenUpdateRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FcmTokenUpdateRequestImplCopyWith<_$FcmTokenUpdateRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
