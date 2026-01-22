// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_action_log_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminActionLog _$AdminActionLogFromJson(Map<String, dynamic> json) {
  return _AdminActionLog.fromJson(json);
}

/// @nodoc
mixin _$AdminActionLog {
  String get id => throw _privateConstructorUsedError;
  String get adminId => throw _privateConstructorUsedError;
  AdminActionType get actionType => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  Map<String, dynamic> get details =>
      throw _privateConstructorUsedError; // e.g., {'targetUserId': 'abc', 'oldRole': 'student', 'newRole': 'educator'}
  DateTime get timestamp => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdminActionLogCopyWith<AdminActionLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminActionLogCopyWith<$Res> {
  factory $AdminActionLogCopyWith(
          AdminActionLog value, $Res Function(AdminActionLog) then) =
      _$AdminActionLogCopyWithImpl<$Res, AdminActionLog>;
  @useResult
  $Res call(
      {String id,
      String adminId,
      AdminActionType actionType,
      String description,
      Map<String, dynamic> details,
      DateTime timestamp});
}

/// @nodoc
class _$AdminActionLogCopyWithImpl<$Res, $Val extends AdminActionLog>
    implements $AdminActionLogCopyWith<$Res> {
  _$AdminActionLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? adminId = null,
    Object? actionType = null,
    Object? description = null,
    Object? details = null,
    Object? timestamp = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      adminId: null == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _value.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as AdminActionType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      details: null == details
          ? _value.details
          : details // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdminActionLogImplCopyWith<$Res>
    implements $AdminActionLogCopyWith<$Res> {
  factory _$$AdminActionLogImplCopyWith(_$AdminActionLogImpl value,
          $Res Function(_$AdminActionLogImpl) then) =
      __$$AdminActionLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String adminId,
      AdminActionType actionType,
      String description,
      Map<String, dynamic> details,
      DateTime timestamp});
}

/// @nodoc
class __$$AdminActionLogImplCopyWithImpl<$Res>
    extends _$AdminActionLogCopyWithImpl<$Res, _$AdminActionLogImpl>
    implements _$$AdminActionLogImplCopyWith<$Res> {
  __$$AdminActionLogImplCopyWithImpl(
      _$AdminActionLogImpl _value, $Res Function(_$AdminActionLogImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? adminId = null,
    Object? actionType = null,
    Object? description = null,
    Object? details = null,
    Object? timestamp = null,
  }) {
    return _then(_$AdminActionLogImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      adminId: null == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as String,
      actionType: null == actionType
          ? _value.actionType
          : actionType // ignore: cast_nullable_to_non_nullable
              as AdminActionType,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      details: null == details
          ? _value._details
          : details // ignore: cast_nullable_to_non_nullable
              as Map<String, dynamic>,
      timestamp: null == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminActionLogImpl implements _AdminActionLog {
  const _$AdminActionLogImpl(
      {required this.id,
      required this.adminId,
      required this.actionType,
      required this.description,
      final Map<String, dynamic> details = const {},
      required this.timestamp})
      : _details = details;

  factory _$AdminActionLogImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminActionLogImplFromJson(json);

  @override
  final String id;
  @override
  final String adminId;
  @override
  final AdminActionType actionType;
  @override
  final String description;
  final Map<String, dynamic> _details;
  @override
  @JsonKey()
  Map<String, dynamic> get details {
    if (_details is EqualUnmodifiableMapView) return _details;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_details);
  }

// e.g., {'targetUserId': 'abc', 'oldRole': 'student', 'newRole': 'educator'}
  @override
  final DateTime timestamp;

  @override
  String toString() {
    return 'AdminActionLog(id: $id, adminId: $adminId, actionType: $actionType, description: $description, details: $details, timestamp: $timestamp)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminActionLogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.adminId, adminId) || other.adminId == adminId) &&
            (identical(other.actionType, actionType) ||
                other.actionType == actionType) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality().equals(other._details, _details) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, adminId, actionType,
      description, const DeepCollectionEquality().hash(_details), timestamp);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminActionLogImplCopyWith<_$AdminActionLogImpl> get copyWith =>
      __$$AdminActionLogImplCopyWithImpl<_$AdminActionLogImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminActionLogImplToJson(
      this,
    );
  }
}

abstract class _AdminActionLog implements AdminActionLog {
  const factory _AdminActionLog(
      {required final String id,
      required final String adminId,
      required final AdminActionType actionType,
      required final String description,
      final Map<String, dynamic> details,
      required final DateTime timestamp}) = _$AdminActionLogImpl;

  factory _AdminActionLog.fromJson(Map<String, dynamic> json) =
      _$AdminActionLogImpl.fromJson;

  @override
  String get id;
  @override
  String get adminId;
  @override
  AdminActionType get actionType;
  @override
  String get description;
  @override
  Map<String, dynamic> get details;
  @override // e.g., {'targetUserId': 'abc', 'oldRole': 'student', 'newRole': 'educator'}
  DateTime get timestamp;
  @override
  @JsonKey(ignore: true)
  _$$AdminActionLogImplCopyWith<_$AdminActionLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
