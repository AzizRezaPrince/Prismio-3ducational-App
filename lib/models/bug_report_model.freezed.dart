// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bug_report_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

BugReport _$BugReportFromJson(Map<String, dynamic> json) {
  return _BugReport.fromJson(json);
}

/// @nodoc
mixin _$BugReport {
  String get id => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  BugReportStatus get status => throw _privateConstructorUsedError;
  String? get reproductionSteps => throw _privateConstructorUsedError;
  String? get expectedBehavior => throw _privateConstructorUsedError;
  String? get actualBehavior => throw _privateConstructorUsedError;
  String? get screenshotUrl => throw _privateConstructorUsedError;
  String? get appVersion => throw _privateConstructorUsedError;
  String? get deviceInfo => throw _privateConstructorUsedError;
  DateTime? get submittedAt => throw _privateConstructorUsedError;
  DateTime? get resolvedAt => throw _privateConstructorUsedError;
  String? get resolutionNotes => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $BugReportCopyWith<BugReport> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $BugReportCopyWith<$Res> {
  factory $BugReportCopyWith(BugReport value, $Res Function(BugReport) then) =
      _$BugReportCopyWithImpl<$Res, BugReport>;
  @useResult
  $Res call(
      {String id,
      String userId,
      String title,
      String description,
      BugReportStatus status,
      String? reproductionSteps,
      String? expectedBehavior,
      String? actualBehavior,
      String? screenshotUrl,
      String? appVersion,
      String? deviceInfo,
      DateTime? submittedAt,
      DateTime? resolvedAt,
      String? resolutionNotes});
}

/// @nodoc
class _$BugReportCopyWithImpl<$Res, $Val extends BugReport>
    implements $BugReportCopyWith<$Res> {
  _$BugReportCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? reproductionSteps = freezed,
    Object? expectedBehavior = freezed,
    Object? actualBehavior = freezed,
    Object? screenshotUrl = freezed,
    Object? appVersion = freezed,
    Object? deviceInfo = freezed,
    Object? submittedAt = freezed,
    Object? resolvedAt = freezed,
    Object? resolutionNotes = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as BugReportStatus,
      reproductionSteps: freezed == reproductionSteps
          ? _value.reproductionSteps
          : reproductionSteps // ignore: cast_nullable_to_non_nullable
              as String?,
      expectedBehavior: freezed == expectedBehavior
          ? _value.expectedBehavior
          : expectedBehavior // ignore: cast_nullable_to_non_nullable
              as String?,
      actualBehavior: freezed == actualBehavior
          ? _value.actualBehavior
          : actualBehavior // ignore: cast_nullable_to_non_nullable
              as String?,
      screenshotUrl: freezed == screenshotUrl
          ? _value.screenshotUrl
          : screenshotUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      appVersion: freezed == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String?,
      submittedAt: freezed == submittedAt
          ? _value.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolutionNotes: freezed == resolutionNotes
          ? _value.resolutionNotes
          : resolutionNotes // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$BugReportImplCopyWith<$Res>
    implements $BugReportCopyWith<$Res> {
  factory _$$BugReportImplCopyWith(
          _$BugReportImpl value, $Res Function(_$BugReportImpl) then) =
      __$$BugReportImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      String title,
      String description,
      BugReportStatus status,
      String? reproductionSteps,
      String? expectedBehavior,
      String? actualBehavior,
      String? screenshotUrl,
      String? appVersion,
      String? deviceInfo,
      DateTime? submittedAt,
      DateTime? resolvedAt,
      String? resolutionNotes});
}

/// @nodoc
class __$$BugReportImplCopyWithImpl<$Res>
    extends _$BugReportCopyWithImpl<$Res, _$BugReportImpl>
    implements _$$BugReportImplCopyWith<$Res> {
  __$$BugReportImplCopyWithImpl(
      _$BugReportImpl _value, $Res Function(_$BugReportImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? reproductionSteps = freezed,
    Object? expectedBehavior = freezed,
    Object? actualBehavior = freezed,
    Object? screenshotUrl = freezed,
    Object? appVersion = freezed,
    Object? deviceInfo = freezed,
    Object? submittedAt = freezed,
    Object? resolvedAt = freezed,
    Object? resolutionNotes = freezed,
  }) {
    return _then(_$BugReportImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as BugReportStatus,
      reproductionSteps: freezed == reproductionSteps
          ? _value.reproductionSteps
          : reproductionSteps // ignore: cast_nullable_to_non_nullable
              as String?,
      expectedBehavior: freezed == expectedBehavior
          ? _value.expectedBehavior
          : expectedBehavior // ignore: cast_nullable_to_non_nullable
              as String?,
      actualBehavior: freezed == actualBehavior
          ? _value.actualBehavior
          : actualBehavior // ignore: cast_nullable_to_non_nullable
              as String?,
      screenshotUrl: freezed == screenshotUrl
          ? _value.screenshotUrl
          : screenshotUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      appVersion: freezed == appVersion
          ? _value.appVersion
          : appVersion // ignore: cast_nullable_to_non_nullable
              as String?,
      deviceInfo: freezed == deviceInfo
          ? _value.deviceInfo
          : deviceInfo // ignore: cast_nullable_to_non_nullable
              as String?,
      submittedAt: freezed == submittedAt
          ? _value.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolutionNotes: freezed == resolutionNotes
          ? _value.resolutionNotes
          : resolutionNotes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$BugReportImpl implements _BugReport {
  const _$BugReportImpl(
      {required this.id,
      required this.userId,
      required this.title,
      required this.description,
      this.status = BugReportStatus.open,
      this.reproductionSteps,
      this.expectedBehavior,
      this.actualBehavior,
      this.screenshotUrl,
      this.appVersion,
      this.deviceInfo,
      this.submittedAt,
      this.resolvedAt,
      this.resolutionNotes});

  factory _$BugReportImpl.fromJson(Map<String, dynamic> json) =>
      _$$BugReportImplFromJson(json);

  @override
  final String id;
  @override
  final String userId;
  @override
  final String title;
  @override
  final String description;
  @override
  @JsonKey()
  final BugReportStatus status;
  @override
  final String? reproductionSteps;
  @override
  final String? expectedBehavior;
  @override
  final String? actualBehavior;
  @override
  final String? screenshotUrl;
  @override
  final String? appVersion;
  @override
  final String? deviceInfo;
  @override
  final DateTime? submittedAt;
  @override
  final DateTime? resolvedAt;
  @override
  final String? resolutionNotes;

  @override
  String toString() {
    return 'BugReport(id: $id, userId: $userId, title: $title, description: $description, status: $status, reproductionSteps: $reproductionSteps, expectedBehavior: $expectedBehavior, actualBehavior: $actualBehavior, screenshotUrl: $screenshotUrl, appVersion: $appVersion, deviceInfo: $deviceInfo, submittedAt: $submittedAt, resolvedAt: $resolvedAt, resolutionNotes: $resolutionNotes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$BugReportImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.reproductionSteps, reproductionSteps) ||
                other.reproductionSteps == reproductionSteps) &&
            (identical(other.expectedBehavior, expectedBehavior) ||
                other.expectedBehavior == expectedBehavior) &&
            (identical(other.actualBehavior, actualBehavior) ||
                other.actualBehavior == actualBehavior) &&
            (identical(other.screenshotUrl, screenshotUrl) ||
                other.screenshotUrl == screenshotUrl) &&
            (identical(other.appVersion, appVersion) ||
                other.appVersion == appVersion) &&
            (identical(other.deviceInfo, deviceInfo) ||
                other.deviceInfo == deviceInfo) &&
            (identical(other.submittedAt, submittedAt) ||
                other.submittedAt == submittedAt) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt) &&
            (identical(other.resolutionNotes, resolutionNotes) ||
                other.resolutionNotes == resolutionNotes));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      title,
      description,
      status,
      reproductionSteps,
      expectedBehavior,
      actualBehavior,
      screenshotUrl,
      appVersion,
      deviceInfo,
      submittedAt,
      resolvedAt,
      resolutionNotes);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$BugReportImplCopyWith<_$BugReportImpl> get copyWith =>
      __$$BugReportImplCopyWithImpl<_$BugReportImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$BugReportImplToJson(
      this,
    );
  }
}

abstract class _BugReport implements BugReport {
  const factory _BugReport(
      {required final String id,
      required final String userId,
      required final String title,
      required final String description,
      final BugReportStatus status,
      final String? reproductionSteps,
      final String? expectedBehavior,
      final String? actualBehavior,
      final String? screenshotUrl,
      final String? appVersion,
      final String? deviceInfo,
      final DateTime? submittedAt,
      final DateTime? resolvedAt,
      final String? resolutionNotes}) = _$BugReportImpl;

  factory _BugReport.fromJson(Map<String, dynamic> json) =
      _$BugReportImpl.fromJson;

  @override
  String get id;
  @override
  String get userId;
  @override
  String get title;
  @override
  String get description;
  @override
  BugReportStatus get status;
  @override
  String? get reproductionSteps;
  @override
  String? get expectedBehavior;
  @override
  String? get actualBehavior;
  @override
  String? get screenshotUrl;
  @override
  String? get appVersion;
  @override
  String? get deviceInfo;
  @override
  DateTime? get submittedAt;
  @override
  DateTime? get resolvedAt;
  @override
  String? get resolutionNotes;
  @override
  @JsonKey(ignore: true)
  _$$BugReportImplCopyWith<_$BugReportImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
