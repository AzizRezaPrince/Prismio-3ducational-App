// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ReportModel _$ReportModelFromJson(Map<String, dynamic> json) {
  return _ReportModel.fromJson(json);
}

/// @nodoc
mixin _$ReportModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  ReportType get type => throw _privateConstructorUsedError;
  String get generatedByUserId => throw _privateConstructorUsedError;
  DateTime get generatedAt => throw _privateConstructorUsedError;
  String get fileUrl =>
      throw _privateConstructorUsedError; // URL to the generated PDF file in Firebase Storage
  String? get targetUserId =>
      throw _privateConstructorUsedError; // For student-specific reports
  String? get targetClassId =>
      throw _privateConstructorUsedError; // For class-specific reports
  StudentProgress? get studentProgressSnapshot =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ReportModelCopyWith<ReportModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReportModelCopyWith<$Res> {
  factory $ReportModelCopyWith(
          ReportModel value, $Res Function(ReportModel) then) =
      _$ReportModelCopyWithImpl<$Res, ReportModel>;
  @useResult
  $Res call(
      {String id,
      String title,
      ReportType type,
      String generatedByUserId,
      DateTime generatedAt,
      String fileUrl,
      String? targetUserId,
      String? targetClassId,
      StudentProgress? studentProgressSnapshot});

  $StudentProgressCopyWith<$Res>? get studentProgressSnapshot;
}

/// @nodoc
class _$ReportModelCopyWithImpl<$Res, $Val extends ReportModel>
    implements $ReportModelCopyWith<$Res> {
  _$ReportModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = null,
    Object? generatedByUserId = null,
    Object? generatedAt = null,
    Object? fileUrl = null,
    Object? targetUserId = freezed,
    Object? targetClassId = freezed,
    Object? studentProgressSnapshot = freezed,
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
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ReportType,
      generatedByUserId: null == generatedByUserId
          ? _value.generatedByUserId
          : generatedByUserId // ignore: cast_nullable_to_non_nullable
              as String,
      generatedAt: null == generatedAt
          ? _value.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      fileUrl: null == fileUrl
          ? _value.fileUrl
          : fileUrl // ignore: cast_nullable_to_non_nullable
              as String,
      targetUserId: freezed == targetUserId
          ? _value.targetUserId
          : targetUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      targetClassId: freezed == targetClassId
          ? _value.targetClassId
          : targetClassId // ignore: cast_nullable_to_non_nullable
              as String?,
      studentProgressSnapshot: freezed == studentProgressSnapshot
          ? _value.studentProgressSnapshot
          : studentProgressSnapshot // ignore: cast_nullable_to_non_nullable
              as StudentProgress?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $StudentProgressCopyWith<$Res>? get studentProgressSnapshot {
    if (_value.studentProgressSnapshot == null) {
      return null;
    }

    return $StudentProgressCopyWith<$Res>(_value.studentProgressSnapshot!,
        (value) {
      return _then(_value.copyWith(studentProgressSnapshot: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReportModelImplCopyWith<$Res>
    implements $ReportModelCopyWith<$Res> {
  factory _$$ReportModelImplCopyWith(
          _$ReportModelImpl value, $Res Function(_$ReportModelImpl) then) =
      __$$ReportModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      ReportType type,
      String generatedByUserId,
      DateTime generatedAt,
      String fileUrl,
      String? targetUserId,
      String? targetClassId,
      StudentProgress? studentProgressSnapshot});

  @override
  $StudentProgressCopyWith<$Res>? get studentProgressSnapshot;
}

/// @nodoc
class __$$ReportModelImplCopyWithImpl<$Res>
    extends _$ReportModelCopyWithImpl<$Res, _$ReportModelImpl>
    implements _$$ReportModelImplCopyWith<$Res> {
  __$$ReportModelImplCopyWithImpl(
      _$ReportModelImpl _value, $Res Function(_$ReportModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? type = null,
    Object? generatedByUserId = null,
    Object? generatedAt = null,
    Object? fileUrl = null,
    Object? targetUserId = freezed,
    Object? targetClassId = freezed,
    Object? studentProgressSnapshot = freezed,
  }) {
    return _then(_$ReportModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as ReportType,
      generatedByUserId: null == generatedByUserId
          ? _value.generatedByUserId
          : generatedByUserId // ignore: cast_nullable_to_non_nullable
              as String,
      generatedAt: null == generatedAt
          ? _value.generatedAt
          : generatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      fileUrl: null == fileUrl
          ? _value.fileUrl
          : fileUrl // ignore: cast_nullable_to_non_nullable
              as String,
      targetUserId: freezed == targetUserId
          ? _value.targetUserId
          : targetUserId // ignore: cast_nullable_to_non_nullable
              as String?,
      targetClassId: freezed == targetClassId
          ? _value.targetClassId
          : targetClassId // ignore: cast_nullable_to_non_nullable
              as String?,
      studentProgressSnapshot: freezed == studentProgressSnapshot
          ? _value.studentProgressSnapshot
          : studentProgressSnapshot // ignore: cast_nullable_to_non_nullable
              as StudentProgress?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ReportModelImpl implements _ReportModel {
  const _$ReportModelImpl(
      {required this.id,
      required this.title,
      required this.type,
      required this.generatedByUserId,
      required this.generatedAt,
      required this.fileUrl,
      this.targetUserId,
      this.targetClassId,
      this.studentProgressSnapshot});

  factory _$ReportModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ReportModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final ReportType type;
  @override
  final String generatedByUserId;
  @override
  final DateTime generatedAt;
  @override
  final String fileUrl;
// URL to the generated PDF file in Firebase Storage
  @override
  final String? targetUserId;
// For student-specific reports
  @override
  final String? targetClassId;
// For class-specific reports
  @override
  final StudentProgress? studentProgressSnapshot;

  @override
  String toString() {
    return 'ReportModel(id: $id, title: $title, type: $type, generatedByUserId: $generatedByUserId, generatedAt: $generatedAt, fileUrl: $fileUrl, targetUserId: $targetUserId, targetClassId: $targetClassId, studentProgressSnapshot: $studentProgressSnapshot)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReportModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.generatedByUserId, generatedByUserId) ||
                other.generatedByUserId == generatedByUserId) &&
            (identical(other.generatedAt, generatedAt) ||
                other.generatedAt == generatedAt) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl) &&
            (identical(other.targetUserId, targetUserId) ||
                other.targetUserId == targetUserId) &&
            (identical(other.targetClassId, targetClassId) ||
                other.targetClassId == targetClassId) &&
            (identical(
                    other.studentProgressSnapshot, studentProgressSnapshot) ||
                other.studentProgressSnapshot == studentProgressSnapshot));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      type,
      generatedByUserId,
      generatedAt,
      fileUrl,
      targetUserId,
      targetClassId,
      studentProgressSnapshot);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ReportModelImplCopyWith<_$ReportModelImpl> get copyWith =>
      __$$ReportModelImplCopyWithImpl<_$ReportModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ReportModelImplToJson(
      this,
    );
  }
}

abstract class _ReportModel implements ReportModel {
  const factory _ReportModel(
      {required final String id,
      required final String title,
      required final ReportType type,
      required final String generatedByUserId,
      required final DateTime generatedAt,
      required final String fileUrl,
      final String? targetUserId,
      final String? targetClassId,
      final StudentProgress? studentProgressSnapshot}) = _$ReportModelImpl;

  factory _ReportModel.fromJson(Map<String, dynamic> json) =
      _$ReportModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  ReportType get type;
  @override
  String get generatedByUserId;
  @override
  DateTime get generatedAt;
  @override
  String get fileUrl;
  @override // URL to the generated PDF file in Firebase Storage
  String? get targetUserId;
  @override // For student-specific reports
  String? get targetClassId;
  @override // For class-specific reports
  StudentProgress? get studentProgressSnapshot;
  @override
  @JsonKey(ignore: true)
  _$$ReportModelImplCopyWith<_$ReportModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
