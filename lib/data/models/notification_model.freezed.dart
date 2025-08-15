// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

NotificationModel _$NotificationModelFromJson(Map<String, dynamic> json) {
  return _NotificationModel.fromJson(json);
}

/// @nodoc
mixin _$NotificationModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get body => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String? get alertId => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;
  bool? get isRead => throw _privateConstructorUsedError;
  int? get priority => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get readAt => throw _privateConstructorUsedError;
  DateTime? get expiresAt => throw _privateConstructorUsedError;

  /// Serializes this NotificationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationModelCopyWith<NotificationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationModelCopyWith<$Res> {
  factory $NotificationModelCopyWith(
          NotificationModel value, $Res Function(NotificationModel) then) =
      _$NotificationModelCopyWithImpl<$Res, NotificationModel>;
  @useResult
  $Res call(
      {String id,
      String title,
      String body,
      String type,
      String userId,
      String? alertId,
      String? imageUrl,
      Map<String, dynamic>? data,
      bool? isRead,
      int? priority,
      DateTime? createdAt,
      DateTime? readAt,
      DateTime? expiresAt});
}

/// @nodoc
class _$NotificationModelCopyWithImpl<$Res, $Val extends NotificationModel>
    implements $NotificationModelCopyWith<$Res> {
  _$NotificationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? body = null,
    Object? type = null,
    Object? userId = null,
    Object? alertId = freezed,
    Object? imageUrl = freezed,
    Object? data = freezed,
    Object? isRead = freezed,
    Object? priority = freezed,
    Object? createdAt = freezed,
    Object? readAt = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      alertId: freezed == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      isRead: freezed == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      readAt: freezed == readAt
          ? _value.readAt
          : readAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NotificationModelImplCopyWith<$Res>
    implements $NotificationModelCopyWith<$Res> {
  factory _$$NotificationModelImplCopyWith(_$NotificationModelImpl value,
          $Res Function(_$NotificationModelImpl) then) =
      __$$NotificationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      String body,
      String type,
      String userId,
      String? alertId,
      String? imageUrl,
      Map<String, dynamic>? data,
      bool? isRead,
      int? priority,
      DateTime? createdAt,
      DateTime? readAt,
      DateTime? expiresAt});
}

/// @nodoc
class __$$NotificationModelImplCopyWithImpl<$Res>
    extends _$NotificationModelCopyWithImpl<$Res, _$NotificationModelImpl>
    implements _$$NotificationModelImplCopyWith<$Res> {
  __$$NotificationModelImplCopyWithImpl(_$NotificationModelImpl _value,
      $Res Function(_$NotificationModelImpl) _then)
      : super(_value, _then);

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? body = null,
    Object? type = null,
    Object? userId = null,
    Object? alertId = freezed,
    Object? imageUrl = freezed,
    Object? data = freezed,
    Object? isRead = freezed,
    Object? priority = freezed,
    Object? createdAt = freezed,
    Object? readAt = freezed,
    Object? expiresAt = freezed,
  }) {
    return _then(_$NotificationModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      alertId: freezed == alertId
          ? _value.alertId
          : alertId // ignore: cast_nullable_to_non_nullable
              as String?,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      isRead: freezed == isRead
          ? _value.isRead
          : isRead // ignore: cast_nullable_to_non_nullable
              as bool?,
      priority: freezed == priority
          ? _value.priority
          : priority // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      readAt: freezed == readAt
          ? _value.readAt
          : readAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      expiresAt: freezed == expiresAt
          ? _value.expiresAt
          : expiresAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NotificationModelImpl implements _NotificationModel {
  const _$NotificationModelImpl(
      {required this.id,
      required this.title,
      required this.body,
      required this.type,
      required this.userId,
      this.alertId,
      this.imageUrl,
      final Map<String, dynamic>? data,
      this.isRead,
      this.priority,
      this.createdAt,
      this.readAt,
      this.expiresAt})
      : _data = data;

  factory _$NotificationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String body;
  @override
  final String type;
  @override
  final String userId;
  @override
  final String? alertId;
  @override
  final String? imageUrl;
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
  final bool? isRead;
  @override
  final int? priority;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? readAt;
  @override
  final DateTime? expiresAt;

  @override
  String toString() {
    return 'NotificationModel(id: $id, title: $title, body: $body, type: $type, userId: $userId, alertId: $alertId, imageUrl: $imageUrl, data: $data, isRead: $isRead, priority: $priority, createdAt: $createdAt, readAt: $readAt, expiresAt: $expiresAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.alertId, alertId) || other.alertId == alertId) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.isRead, isRead) || other.isRead == isRead) &&
            (identical(other.priority, priority) ||
                other.priority == priority) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.readAt, readAt) || other.readAt == readAt) &&
            (identical(other.expiresAt, expiresAt) ||
                other.expiresAt == expiresAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      body,
      type,
      userId,
      alertId,
      imageUrl,
      const DeepCollectionEquality().hash(_data),
      isRead,
      priority,
      createdAt,
      readAt,
      expiresAt);

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationModelImplCopyWith<_$NotificationModelImpl> get copyWith =>
      __$$NotificationModelImplCopyWithImpl<_$NotificationModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationModelImplToJson(
      this,
    );
  }
}

abstract class _NotificationModel implements NotificationModel {
  const factory _NotificationModel(
      {required final String id,
      required final String title,
      required final String body,
      required final String type,
      required final String userId,
      final String? alertId,
      final String? imageUrl,
      final Map<String, dynamic>? data,
      final bool? isRead,
      final int? priority,
      final DateTime? createdAt,
      final DateTime? readAt,
      final DateTime? expiresAt}) = _$NotificationModelImpl;

  factory _NotificationModel.fromJson(Map<String, dynamic> json) =
      _$NotificationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get body;
  @override
  String get type;
  @override
  String get userId;
  @override
  String? get alertId;
  @override
  String? get imageUrl;
  @override
  Map<String, dynamic>? get data;
  @override
  bool? get isRead;
  @override
  int? get priority;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get readAt;
  @override
  DateTime? get expiresAt;

  /// Create a copy of NotificationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationModelImplCopyWith<_$NotificationModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

NotificationsListResponse _$NotificationsListResponseFromJson(
    Map<String, dynamic> json) {
  return _NotificationsListResponse.fromJson(json);
}

/// @nodoc
mixin _$NotificationsListResponse {
  List<NotificationModel> get notifications =>
      throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get page => throw _privateConstructorUsedError;
  int get limit => throw _privateConstructorUsedError;
  int get totalPages => throw _privateConstructorUsedError;
  bool? get hasNext => throw _privateConstructorUsedError;
  bool? get hasPrev => throw _privateConstructorUsedError;

  /// Serializes this NotificationsListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NotificationsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NotificationsListResponseCopyWith<NotificationsListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NotificationsListResponseCopyWith<$Res> {
  factory $NotificationsListResponseCopyWith(NotificationsListResponse value,
          $Res Function(NotificationsListResponse) then) =
      _$NotificationsListResponseCopyWithImpl<$Res, NotificationsListResponse>;
  @useResult
  $Res call(
      {List<NotificationModel> notifications,
      int total,
      int page,
      int limit,
      int totalPages,
      bool? hasNext,
      bool? hasPrev});
}

/// @nodoc
class _$NotificationsListResponseCopyWithImpl<$Res,
        $Val extends NotificationsListResponse>
    implements $NotificationsListResponseCopyWith<$Res> {
  _$NotificationsListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NotificationsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notifications = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
    Object? hasNext = freezed,
    Object? hasPrev = freezed,
  }) {
    return _then(_value.copyWith(
      notifications: null == notifications
          ? _value.notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<NotificationModel>,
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
abstract class _$$NotificationsListResponseImplCopyWith<$Res>
    implements $NotificationsListResponseCopyWith<$Res> {
  factory _$$NotificationsListResponseImplCopyWith(
          _$NotificationsListResponseImpl value,
          $Res Function(_$NotificationsListResponseImpl) then) =
      __$$NotificationsListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {List<NotificationModel> notifications,
      int total,
      int page,
      int limit,
      int totalPages,
      bool? hasNext,
      bool? hasPrev});
}

/// @nodoc
class __$$NotificationsListResponseImplCopyWithImpl<$Res>
    extends _$NotificationsListResponseCopyWithImpl<$Res,
        _$NotificationsListResponseImpl>
    implements _$$NotificationsListResponseImplCopyWith<$Res> {
  __$$NotificationsListResponseImplCopyWithImpl(
      _$NotificationsListResponseImpl _value,
      $Res Function(_$NotificationsListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of NotificationsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? notifications = null,
    Object? total = null,
    Object? page = null,
    Object? limit = null,
    Object? totalPages = null,
    Object? hasNext = freezed,
    Object? hasPrev = freezed,
  }) {
    return _then(_$NotificationsListResponseImpl(
      notifications: null == notifications
          ? _value._notifications
          : notifications // ignore: cast_nullable_to_non_nullable
              as List<NotificationModel>,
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
class _$NotificationsListResponseImpl implements _NotificationsListResponse {
  const _$NotificationsListResponseImpl(
      {required final List<NotificationModel> notifications,
      required this.total,
      required this.page,
      required this.limit,
      required this.totalPages,
      this.hasNext,
      this.hasPrev})
      : _notifications = notifications;

  factory _$NotificationsListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$NotificationsListResponseImplFromJson(json);

  final List<NotificationModel> _notifications;
  @override
  List<NotificationModel> get notifications {
    if (_notifications is EqualUnmodifiableListView) return _notifications;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_notifications);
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
    return 'NotificationsListResponse(notifications: $notifications, total: $total, page: $page, limit: $limit, totalPages: $totalPages, hasNext: $hasNext, hasPrev: $hasPrev)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NotificationsListResponseImpl &&
            const DeepCollectionEquality()
                .equals(other._notifications, _notifications) &&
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
      const DeepCollectionEquality().hash(_notifications),
      total,
      page,
      limit,
      totalPages,
      hasNext,
      hasPrev);

  /// Create a copy of NotificationsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NotificationsListResponseImplCopyWith<_$NotificationsListResponseImpl>
      get copyWith => __$$NotificationsListResponseImplCopyWithImpl<
          _$NotificationsListResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NotificationsListResponseImplToJson(
      this,
    );
  }
}

abstract class _NotificationsListResponse implements NotificationsListResponse {
  const factory _NotificationsListResponse(
      {required final List<NotificationModel> notifications,
      required final int total,
      required final int page,
      required final int limit,
      required final int totalPages,
      final bool? hasNext,
      final bool? hasPrev}) = _$NotificationsListResponseImpl;

  factory _NotificationsListResponse.fromJson(Map<String, dynamic> json) =
      _$NotificationsListResponseImpl.fromJson;

  @override
  List<NotificationModel> get notifications;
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

  /// Create a copy of NotificationsListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NotificationsListResponseImplCopyWith<_$NotificationsListResponseImpl>
      get copyWith => throw _privateConstructorUsedError;
}

UnreadCountResponse _$UnreadCountResponseFromJson(Map<String, dynamic> json) {
  return _UnreadCountResponse.fromJson(json);
}

/// @nodoc
mixin _$UnreadCountResponse {
  int get count => throw _privateConstructorUsedError;

  /// Serializes this UnreadCountResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UnreadCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UnreadCountResponseCopyWith<UnreadCountResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UnreadCountResponseCopyWith<$Res> {
  factory $UnreadCountResponseCopyWith(
          UnreadCountResponse value, $Res Function(UnreadCountResponse) then) =
      _$UnreadCountResponseCopyWithImpl<$Res, UnreadCountResponse>;
  @useResult
  $Res call({int count});
}

/// @nodoc
class _$UnreadCountResponseCopyWithImpl<$Res, $Val extends UnreadCountResponse>
    implements $UnreadCountResponseCopyWith<$Res> {
  _$UnreadCountResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UnreadCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
  }) {
    return _then(_value.copyWith(
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UnreadCountResponseImplCopyWith<$Res>
    implements $UnreadCountResponseCopyWith<$Res> {
  factory _$$UnreadCountResponseImplCopyWith(_$UnreadCountResponseImpl value,
          $Res Function(_$UnreadCountResponseImpl) then) =
      __$$UnreadCountResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int count});
}

/// @nodoc
class __$$UnreadCountResponseImplCopyWithImpl<$Res>
    extends _$UnreadCountResponseCopyWithImpl<$Res, _$UnreadCountResponseImpl>
    implements _$$UnreadCountResponseImplCopyWith<$Res> {
  __$$UnreadCountResponseImplCopyWithImpl(_$UnreadCountResponseImpl _value,
      $Res Function(_$UnreadCountResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of UnreadCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
  }) {
    return _then(_$UnreadCountResponseImpl(
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UnreadCountResponseImpl implements _UnreadCountResponse {
  const _$UnreadCountResponseImpl({required this.count});

  factory _$UnreadCountResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UnreadCountResponseImplFromJson(json);

  @override
  final int count;

  @override
  String toString() {
    return 'UnreadCountResponse(count: $count)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UnreadCountResponseImpl &&
            (identical(other.count, count) || other.count == count));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count);

  /// Create a copy of UnreadCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UnreadCountResponseImplCopyWith<_$UnreadCountResponseImpl> get copyWith =>
      __$$UnreadCountResponseImplCopyWithImpl<_$UnreadCountResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UnreadCountResponseImplToJson(
      this,
    );
  }
}

abstract class _UnreadCountResponse implements UnreadCountResponse {
  const factory _UnreadCountResponse({required final int count}) =
      _$UnreadCountResponseImpl;

  factory _UnreadCountResponse.fromJson(Map<String, dynamic> json) =
      _$UnreadCountResponseImpl.fromJson;

  @override
  int get count;

  /// Create a copy of UnreadCountResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UnreadCountResponseImplCopyWith<_$UnreadCountResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

BroadcastNotificationRequest _$BroadcastNotificationRequestFromJson(
    Map<String, dynamic> json) {
  return _BroadcastNotificationRequest.fromJson(json);
}

/// @nodoc
mixin _$BroadcastNotificationRequest {
  String get title => throw _privateConstructorUsedError;
  String get body => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  Map<String, dynamic>? get data => throw _privateConstructorUsedError;
  List<String>? get targetUserIds => throw _privateConstructorUsedError;
  String? get targetRole => throw _privateConstructorUsedError;
  double? get targetLatitude => throw _privateConstructorUsedError;
  double? get targetLongitude => throw _privateConstructorUsedError;
  double? get targetRadius => throw _privateConstructorUsedError;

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
      String body,
      String? imageUrl,
      Map<String, dynamic>? data,
      List<String>? targetUserIds,
      String? targetRole,
      double? targetLatitude,
      double? targetLongitude,
      double? targetRadius});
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
    Object? body = null,
    Object? imageUrl = freezed,
    Object? data = freezed,
    Object? targetUserIds = freezed,
    Object? targetRole = freezed,
    Object? targetLatitude = freezed,
    Object? targetLongitude = freezed,
    Object? targetRadius = freezed,
  }) {
    return _then(_value.copyWith(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      targetUserIds: freezed == targetUserIds
          ? _value.targetUserIds
          : targetUserIds // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      targetRole: freezed == targetRole
          ? _value.targetRole
          : targetRole // ignore: cast_nullable_to_non_nullable
              as String?,
      targetLatitude: freezed == targetLatitude
          ? _value.targetLatitude
          : targetLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      targetLongitude: freezed == targetLongitude
          ? _value.targetLongitude
          : targetLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      targetRadius: freezed == targetRadius
          ? _value.targetRadius
          : targetRadius // ignore: cast_nullable_to_non_nullable
              as double?,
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
      String body,
      String? imageUrl,
      Map<String, dynamic>? data,
      List<String>? targetUserIds,
      String? targetRole,
      double? targetLatitude,
      double? targetLongitude,
      double? targetRadius});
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
    Object? body = null,
    Object? imageUrl = freezed,
    Object? data = freezed,
    Object? targetUserIds = freezed,
    Object? targetRole = freezed,
    Object? targetLatitude = freezed,
    Object? targetLongitude = freezed,
    Object? targetRadius = freezed,
  }) {
    return _then(_$BroadcastNotificationRequestImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      body: null == body
          ? _value.body
          : body // ignore: cast_nullable_to_non_nullable
              as String,
      imageUrl: freezed == imageUrl
          ? _value.imageUrl
          : imageUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>?,
      targetUserIds: freezed == targetUserIds
          ? _value._targetUserIds
          : targetUserIds // ignore: cast_nullable_to_non_nullable
              as List<String>?,
      targetRole: freezed == targetRole
          ? _value.targetRole
          : targetRole // ignore: cast_nullable_to_non_nullable
              as String?,
      targetLatitude: freezed == targetLatitude
          ? _value.targetLatitude
          : targetLatitude // ignore: cast_nullable_to_non_nullable
              as double?,
      targetLongitude: freezed == targetLongitude
          ? _value.targetLongitude
          : targetLongitude // ignore: cast_nullable_to_non_nullable
              as double?,
      targetRadius: freezed == targetRadius
          ? _value.targetRadius
          : targetRadius // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BroadcastNotificationRequestImpl
    implements _BroadcastNotificationRequest {
  const _$BroadcastNotificationRequestImpl(
      {required this.title,
      required this.body,
      this.imageUrl,
      final Map<String, dynamic>? data,
      final List<String>? targetUserIds,
      this.targetRole,
      this.targetLatitude,
      this.targetLongitude,
      this.targetRadius})
      : _data = data,
        _targetUserIds = targetUserIds;

  factory _$BroadcastNotificationRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$BroadcastNotificationRequestImplFromJson(json);

  @override
  final String title;
  @override
  final String body;
  @override
  final String? imageUrl;
  final Map<String, dynamic>? _data;
  @override
  Map<String, dynamic>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableMapView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final List<String>? _targetUserIds;
  @override
  List<String>? get targetUserIds {
    final value = _targetUserIds;
    if (value == null) return null;
    if (_targetUserIds is EqualUnmodifiableListView) return _targetUserIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? targetRole;
  @override
  final double? targetLatitude;
  @override
  final double? targetLongitude;
  @override
  final double? targetRadius;

  @override
  String toString() {
    return 'BroadcastNotificationRequest(title: $title, body: $body, imageUrl: $imageUrl, data: $data, targetUserIds: $targetUserIds, targetRole: $targetRole, targetLatitude: $targetLatitude, targetLongitude: $targetLongitude, targetRadius: $targetRadius)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BroadcastNotificationRequestImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.body, body) || other.body == body) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            const DeepCollectionEquality()
                .equals(other._targetUserIds, _targetUserIds) &&
            (identical(other.targetRole, targetRole) ||
                other.targetRole == targetRole) &&
            (identical(other.targetLatitude, targetLatitude) ||
                other.targetLatitude == targetLatitude) &&
            (identical(other.targetLongitude, targetLongitude) ||
                other.targetLongitude == targetLongitude) &&
            (identical(other.targetRadius, targetRadius) ||
                other.targetRadius == targetRadius));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      title,
      body,
      imageUrl,
      const DeepCollectionEquality().hash(_data),
      const DeepCollectionEquality().hash(_targetUserIds),
      targetRole,
      targetLatitude,
      targetLongitude,
      targetRadius);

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
      required final String body,
      final String? imageUrl,
      final Map<String, dynamic>? data,
      final List<String>? targetUserIds,
      final String? targetRole,
      final double? targetLatitude,
      final double? targetLongitude,
      final double? targetRadius}) = _$BroadcastNotificationRequestImpl;

  factory _BroadcastNotificationRequest.fromJson(Map<String, dynamic> json) =
      _$BroadcastNotificationRequestImpl.fromJson;

  @override
  String get title;
  @override
  String get body;
  @override
  String? get imageUrl;
  @override
  Map<String, dynamic>? get data;
  @override
  List<String>? get targetUserIds;
  @override
  String? get targetRole;
  @override
  double? get targetLatitude;
  @override
  double? get targetLongitude;
  @override
  double? get targetRadius;

  /// Create a copy of BroadcastNotificationRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$BroadcastNotificationRequestImplCopyWith<
          _$BroadcastNotificationRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
