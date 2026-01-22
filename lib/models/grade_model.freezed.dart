// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grade_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Grade _$GradeFromJson(Map<String, dynamic> json) {
  return _Grade.fromJson(json);
}

/// @nodoc
mixin _$Grade {
  String get id => throw _privateConstructorUsedError;
  String get studentId => throw _privateConstructorUsedError;
  String get classId =>
      throw _privateConstructorUsedError; // Optional, if grade is class-specific
  String get assessmentId =>
      throw _privateConstructorUsedError; // ID of the quiz or assignment
  AssessmentType get assessmentType => throw _privateConstructorUsedError;
  double get score =>
      throw _privateConstructorUsedError; // Raw score or percentage
  double? get maxScore =>
      throw _privateConstructorUsedError; // Max possible score for the assessment
  String? get feedback => throw _privateConstructorUsedError;
  DateTime? get gradedAt => throw _privateConstructorUsedError;
  String? get graderId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $GradeCopyWith<Grade> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GradeCopyWith<$Res> {
  factory $GradeCopyWith(Grade value, $Res Function(Grade) then) =
      _$GradeCopyWithImpl<$Res, Grade>;
  @useResult
  $Res call(
      {String id,
      String studentId,
      String classId,
      String assessmentId,
      AssessmentType assessmentType,
      double score,
      double? maxScore,
      String? feedback,
      DateTime? gradedAt,
      String? graderId});
}

/// @nodoc
class _$GradeCopyWithImpl<$Res, $Val extends Grade>
    implements $GradeCopyWith<$Res> {
  _$GradeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? classId = null,
    Object? assessmentId = null,
    Object? assessmentType = null,
    Object? score = null,
    Object? maxScore = freezed,
    Object? feedback = freezed,
    Object? gradedAt = freezed,
    Object? graderId = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      classId: null == classId
          ? _value.classId
          : classId // ignore: cast_nullable_to_non_nullable
              as String,
      assessmentId: null == assessmentId
          ? _value.assessmentId
          : assessmentId // ignore: cast_nullable_to_non_nullable
              as String,
      assessmentType: null == assessmentType
          ? _value.assessmentType
          : assessmentType // ignore: cast_nullable_to_non_nullable
              as AssessmentType,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double,
      maxScore: freezed == maxScore
          ? _value.maxScore
          : maxScore // ignore: cast_nullable_to_non_nullable
              as double?,
      feedback: freezed == feedback
          ? _value.feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as String?,
      gradedAt: freezed == gradedAt
          ? _value.gradedAt
          : gradedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      graderId: freezed == graderId
          ? _value.graderId
          : graderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$GradeImplCopyWith<$Res> implements $GradeCopyWith<$Res> {
  factory _$$GradeImplCopyWith(
          _$GradeImpl value, $Res Function(_$GradeImpl) then) =
      __$$GradeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String studentId,
      String classId,
      String assessmentId,
      AssessmentType assessmentType,
      double score,
      double? maxScore,
      String? feedback,
      DateTime? gradedAt,
      String? graderId});
}

/// @nodoc
class __$$GradeImplCopyWithImpl<$Res>
    extends _$GradeCopyWithImpl<$Res, _$GradeImpl>
    implements _$$GradeImplCopyWith<$Res> {
  __$$GradeImplCopyWithImpl(
      _$GradeImpl _value, $Res Function(_$GradeImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? studentId = null,
    Object? classId = null,
    Object? assessmentId = null,
    Object? assessmentType = null,
    Object? score = null,
    Object? maxScore = freezed,
    Object? feedback = freezed,
    Object? gradedAt = freezed,
    Object? graderId = freezed,
  }) {
    return _then(_$GradeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      studentId: null == studentId
          ? _value.studentId
          : studentId // ignore: cast_nullable_to_non_nullable
              as String,
      classId: null == classId
          ? _value.classId
          : classId // ignore: cast_nullable_to_non_nullable
              as String,
      assessmentId: null == assessmentId
          ? _value.assessmentId
          : assessmentId // ignore: cast_nullable_to_non_nullable
              as String,
      assessmentType: null == assessmentType
          ? _value.assessmentType
          : assessmentType // ignore: cast_nullable_to_non_nullable
              as AssessmentType,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as double,
      maxScore: freezed == maxScore
          ? _value.maxScore
          : maxScore // ignore: cast_nullable_to_non_nullable
              as double?,
      feedback: freezed == feedback
          ? _value.feedback
          : feedback // ignore: cast_nullable_to_non_nullable
              as String?,
      gradedAt: freezed == gradedAt
          ? _value.gradedAt
          : gradedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      graderId: freezed == graderId
          ? _value.graderId
          : graderId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$GradeImpl implements _Grade {
  const _$GradeImpl(
      {required this.id,
      required this.studentId,
      required this.classId,
      required this.assessmentId,
      required this.assessmentType,
      required this.score,
      this.maxScore,
      this.feedback,
      this.gradedAt,
      this.graderId});

  factory _$GradeImpl.fromJson(Map<String, dynamic> json) =>
      _$$GradeImplFromJson(json);

  @override
  final String id;
  @override
  final String studentId;
  @override
  final String classId;
// Optional, if grade is class-specific
  @override
  final String assessmentId;
// ID of the quiz or assignment
  @override
  final AssessmentType assessmentType;
  @override
  final double score;
// Raw score or percentage
  @override
  final double? maxScore;
// Max possible score for the assessment
  @override
  final String? feedback;
  @override
  final DateTime? gradedAt;
  @override
  final String? graderId;

  @override
  String toString() {
    return 'Grade(id: $id, studentId: $studentId, classId: $classId, assessmentId: $assessmentId, assessmentType: $assessmentType, score: $score, maxScore: $maxScore, feedback: $feedback, gradedAt: $gradedAt, graderId: $graderId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GradeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.studentId, studentId) ||
                other.studentId == studentId) &&
            (identical(other.classId, classId) || other.classId == classId) &&
            (identical(other.assessmentId, assessmentId) ||
                other.assessmentId == assessmentId) &&
            (identical(other.assessmentType, assessmentType) ||
                other.assessmentType == assessmentType) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.maxScore, maxScore) ||
                other.maxScore == maxScore) &&
            (identical(other.feedback, feedback) ||
                other.feedback == feedback) &&
            (identical(other.gradedAt, gradedAt) ||
                other.gradedAt == gradedAt) &&
            (identical(other.graderId, graderId) ||
                other.graderId == graderId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      studentId,
      classId,
      assessmentId,
      assessmentType,
      score,
      maxScore,
      feedback,
      gradedAt,
      graderId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$GradeImplCopyWith<_$GradeImpl> get copyWith =>
      __$$GradeImplCopyWithImpl<_$GradeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GradeImplToJson(
      this,
    );
  }
}

abstract class _Grade implements Grade {
  const factory _Grade(
      {required final String id,
      required final String studentId,
      required final String classId,
      required final String assessmentId,
      required final AssessmentType assessmentType,
      required final double score,
      final double? maxScore,
      final String? feedback,
      final DateTime? gradedAt,
      final String? graderId}) = _$GradeImpl;

  factory _Grade.fromJson(Map<String, dynamic> json) = _$GradeImpl.fromJson;

  @override
  String get id;
  @override
  String get studentId;
  @override
  String get classId;
  @override // Optional, if grade is class-specific
  String get assessmentId;
  @override // ID of the quiz or assignment
  AssessmentType get assessmentType;
  @override
  double get score;
  @override // Raw score or percentage
  double? get maxScore;
  @override // Max possible score for the assessment
  String? get feedback;
  @override
  DateTime? get gradedAt;
  @override
  String? get graderId;
  @override
  @JsonKey(ignore: true)
  _$$GradeImplCopyWith<_$GradeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
