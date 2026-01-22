// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'student_progress_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

StudentProgress _$StudentProgressFromJson(Map<String, dynamic> json) {
  return _StudentProgress.fromJson(json);
}

/// @nodoc
mixin _$StudentProgress {
  String get id => throw _privateConstructorUsedError; // Typically userId
  String get userId => throw _privateConstructorUsedError;
  double get overallCompletionPercentage => throw _privateConstructorUsedError;
  int get totalLessonsCompleted => throw _privateConstructorUsedError;
  int get totalQuizzesCompleted => throw _privateConstructorUsedError;
  int get totalPointsEarned => throw _privateConstructorUsedError;
  int get currentStreak =>
      throw _privateConstructorUsedError; // Days of consecutive learning
  int get totalLearningMinutes => throw _privateConstructorUsedError;
  @JsonKey(name: 'lessonProgressMap')
  Map<String, LessonProgress> get lessonProgress =>
      throw _privateConstructorUsedError; // Lesson ID -> Progress
  @JsonKey(name: 'quizAttemptMap')
  Map<String, List<QuizAttempt>> get quizAttempts =>
      throw _privateConstructorUsedError; // Quiz ID -> List of attempts
  @JsonKey(name: 'learningPathProgressMap')
  Map<String, LearningPathProgress> get learningPathProgress =>
      throw _privateConstructorUsedError; // LearningPath ID -> Progress
  DateTime? get lastActivityAt => throw _privateConstructorUsedError;
  DateTime? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $StudentProgressCopyWith<StudentProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudentProgressCopyWith<$Res> {
  factory $StudentProgressCopyWith(
          StudentProgress value, $Res Function(StudentProgress) then) =
      _$StudentProgressCopyWithImpl<$Res, StudentProgress>;
  @useResult
  $Res call(
      {String id,
      String userId,
      double overallCompletionPercentage,
      int totalLessonsCompleted,
      int totalQuizzesCompleted,
      int totalPointsEarned,
      int currentStreak,
      int totalLearningMinutes,
      @JsonKey(name: 'lessonProgressMap')
      Map<String, LessonProgress> lessonProgress,
      @JsonKey(name: 'quizAttemptMap')
      Map<String, List<QuizAttempt>> quizAttempts,
      @JsonKey(name: 'learningPathProgressMap')
      Map<String, LearningPathProgress> learningPathProgress,
      DateTime? lastActivityAt,
      DateTime? updatedAt});
}

/// @nodoc
class _$StudentProgressCopyWithImpl<$Res, $Val extends StudentProgress>
    implements $StudentProgressCopyWith<$Res> {
  _$StudentProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? overallCompletionPercentage = null,
    Object? totalLessonsCompleted = null,
    Object? totalQuizzesCompleted = null,
    Object? totalPointsEarned = null,
    Object? currentStreak = null,
    Object? totalLearningMinutes = null,
    Object? lessonProgress = null,
    Object? quizAttempts = null,
    Object? learningPathProgress = null,
    Object? lastActivityAt = freezed,
    Object? updatedAt = freezed,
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
      overallCompletionPercentage: null == overallCompletionPercentage
          ? _value.overallCompletionPercentage
          : overallCompletionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      totalLessonsCompleted: null == totalLessonsCompleted
          ? _value.totalLessonsCompleted
          : totalLessonsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuizzesCompleted: null == totalQuizzesCompleted
          ? _value.totalQuizzesCompleted
          : totalQuizzesCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalPointsEarned: null == totalPointsEarned
          ? _value.totalPointsEarned
          : totalPointsEarned // ignore: cast_nullable_to_non_nullable
              as int,
      currentStreak: null == currentStreak
          ? _value.currentStreak
          : currentStreak // ignore: cast_nullable_to_non_nullable
              as int,
      totalLearningMinutes: null == totalLearningMinutes
          ? _value.totalLearningMinutes
          : totalLearningMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      lessonProgress: null == lessonProgress
          ? _value.lessonProgress
          : lessonProgress // ignore: cast_nullable_to_non_nullable
              as Map<String, LessonProgress>,
      quizAttempts: null == quizAttempts
          ? _value.quizAttempts
          : quizAttempts // ignore: cast_nullable_to_non_nullable
              as Map<String, List<QuizAttempt>>,
      learningPathProgress: null == learningPathProgress
          ? _value.learningPathProgress
          : learningPathProgress // ignore: cast_nullable_to_non_nullable
              as Map<String, LearningPathProgress>,
      lastActivityAt: freezed == lastActivityAt
          ? _value.lastActivityAt
          : lastActivityAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$StudentProgressImplCopyWith<$Res>
    implements $StudentProgressCopyWith<$Res> {
  factory _$$StudentProgressImplCopyWith(_$StudentProgressImpl value,
          $Res Function(_$StudentProgressImpl) then) =
      __$$StudentProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String userId,
      double overallCompletionPercentage,
      int totalLessonsCompleted,
      int totalQuizzesCompleted,
      int totalPointsEarned,
      int currentStreak,
      int totalLearningMinutes,
      @JsonKey(name: 'lessonProgressMap')
      Map<String, LessonProgress> lessonProgress,
      @JsonKey(name: 'quizAttemptMap')
      Map<String, List<QuizAttempt>> quizAttempts,
      @JsonKey(name: 'learningPathProgressMap')
      Map<String, LearningPathProgress> learningPathProgress,
      DateTime? lastActivityAt,
      DateTime? updatedAt});
}

/// @nodoc
class __$$StudentProgressImplCopyWithImpl<$Res>
    extends _$StudentProgressCopyWithImpl<$Res, _$StudentProgressImpl>
    implements _$$StudentProgressImplCopyWith<$Res> {
  __$$StudentProgressImplCopyWithImpl(
      _$StudentProgressImpl _value, $Res Function(_$StudentProgressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? overallCompletionPercentage = null,
    Object? totalLessonsCompleted = null,
    Object? totalQuizzesCompleted = null,
    Object? totalPointsEarned = null,
    Object? currentStreak = null,
    Object? totalLearningMinutes = null,
    Object? lessonProgress = null,
    Object? quizAttempts = null,
    Object? learningPathProgress = null,
    Object? lastActivityAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$StudentProgressImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      overallCompletionPercentage: null == overallCompletionPercentage
          ? _value.overallCompletionPercentage
          : overallCompletionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      totalLessonsCompleted: null == totalLessonsCompleted
          ? _value.totalLessonsCompleted
          : totalLessonsCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuizzesCompleted: null == totalQuizzesCompleted
          ? _value.totalQuizzesCompleted
          : totalQuizzesCompleted // ignore: cast_nullable_to_non_nullable
              as int,
      totalPointsEarned: null == totalPointsEarned
          ? _value.totalPointsEarned
          : totalPointsEarned // ignore: cast_nullable_to_non_nullable
              as int,
      currentStreak: null == currentStreak
          ? _value.currentStreak
          : currentStreak // ignore: cast_nullable_to_non_nullable
              as int,
      totalLearningMinutes: null == totalLearningMinutes
          ? _value.totalLearningMinutes
          : totalLearningMinutes // ignore: cast_nullable_to_non_nullable
              as int,
      lessonProgress: null == lessonProgress
          ? _value._lessonProgress
          : lessonProgress // ignore: cast_nullable_to_non_nullable
              as Map<String, LessonProgress>,
      quizAttempts: null == quizAttempts
          ? _value._quizAttempts
          : quizAttempts // ignore: cast_nullable_to_non_nullable
              as Map<String, List<QuizAttempt>>,
      learningPathProgress: null == learningPathProgress
          ? _value._learningPathProgress
          : learningPathProgress // ignore: cast_nullable_to_non_nullable
              as Map<String, LearningPathProgress>,
      lastActivityAt: freezed == lastActivityAt
          ? _value.lastActivityAt
          : lastActivityAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$StudentProgressImpl implements _StudentProgress {
  const _$StudentProgressImpl(
      {required this.id,
      required this.userId,
      this.overallCompletionPercentage = 0.0,
      this.totalLessonsCompleted = 0,
      this.totalQuizzesCompleted = 0,
      this.totalPointsEarned = 0,
      this.currentStreak = 0,
      this.totalLearningMinutes = 0,
      @JsonKey(name: 'lessonProgressMap')
      final Map<String, LessonProgress> lessonProgress = const {},
      @JsonKey(name: 'quizAttemptMap')
      final Map<String, List<QuizAttempt>> quizAttempts = const {},
      @JsonKey(name: 'learningPathProgressMap')
      final Map<String, LearningPathProgress> learningPathProgress = const {},
      this.lastActivityAt,
      this.updatedAt})
      : _lessonProgress = lessonProgress,
        _quizAttempts = quizAttempts,
        _learningPathProgress = learningPathProgress;

  factory _$StudentProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudentProgressImplFromJson(json);

  @override
  final String id;
// Typically userId
  @override
  final String userId;
  @override
  @JsonKey()
  final double overallCompletionPercentage;
  @override
  @JsonKey()
  final int totalLessonsCompleted;
  @override
  @JsonKey()
  final int totalQuizzesCompleted;
  @override
  @JsonKey()
  final int totalPointsEarned;
  @override
  @JsonKey()
  final int currentStreak;
// Days of consecutive learning
  @override
  @JsonKey()
  final int totalLearningMinutes;
  final Map<String, LessonProgress> _lessonProgress;
  @override
  @JsonKey(name: 'lessonProgressMap')
  Map<String, LessonProgress> get lessonProgress {
    if (_lessonProgress is EqualUnmodifiableMapView) return _lessonProgress;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_lessonProgress);
  }

// Lesson ID -> Progress
  final Map<String, List<QuizAttempt>> _quizAttempts;
// Lesson ID -> Progress
  @override
  @JsonKey(name: 'quizAttemptMap')
  Map<String, List<QuizAttempt>> get quizAttempts {
    if (_quizAttempts is EqualUnmodifiableMapView) return _quizAttempts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_quizAttempts);
  }

// Quiz ID -> List of attempts
  final Map<String, LearningPathProgress> _learningPathProgress;
// Quiz ID -> List of attempts
  @override
  @JsonKey(name: 'learningPathProgressMap')
  Map<String, LearningPathProgress> get learningPathProgress {
    if (_learningPathProgress is EqualUnmodifiableMapView)
      return _learningPathProgress;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_learningPathProgress);
  }

// LearningPath ID -> Progress
  @override
  final DateTime? lastActivityAt;
  @override
  final DateTime? updatedAt;

  @override
  String toString() {
    return 'StudentProgress(id: $id, userId: $userId, overallCompletionPercentage: $overallCompletionPercentage, totalLessonsCompleted: $totalLessonsCompleted, totalQuizzesCompleted: $totalQuizzesCompleted, totalPointsEarned: $totalPointsEarned, currentStreak: $currentStreak, totalLearningMinutes: $totalLearningMinutes, lessonProgress: $lessonProgress, quizAttempts: $quizAttempts, learningPathProgress: $learningPathProgress, lastActivityAt: $lastActivityAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudentProgressImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.overallCompletionPercentage,
                    overallCompletionPercentage) ||
                other.overallCompletionPercentage ==
                    overallCompletionPercentage) &&
            (identical(other.totalLessonsCompleted, totalLessonsCompleted) ||
                other.totalLessonsCompleted == totalLessonsCompleted) &&
            (identical(other.totalQuizzesCompleted, totalQuizzesCompleted) ||
                other.totalQuizzesCompleted == totalQuizzesCompleted) &&
            (identical(other.totalPointsEarned, totalPointsEarned) ||
                other.totalPointsEarned == totalPointsEarned) &&
            (identical(other.currentStreak, currentStreak) ||
                other.currentStreak == currentStreak) &&
            (identical(other.totalLearningMinutes, totalLearningMinutes) ||
                other.totalLearningMinutes == totalLearningMinutes) &&
            const DeepCollectionEquality()
                .equals(other._lessonProgress, _lessonProgress) &&
            const DeepCollectionEquality()
                .equals(other._quizAttempts, _quizAttempts) &&
            const DeepCollectionEquality()
                .equals(other._learningPathProgress, _learningPathProgress) &&
            (identical(other.lastActivityAt, lastActivityAt) ||
                other.lastActivityAt == lastActivityAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      userId,
      overallCompletionPercentage,
      totalLessonsCompleted,
      totalQuizzesCompleted,
      totalPointsEarned,
      currentStreak,
      totalLearningMinutes,
      const DeepCollectionEquality().hash(_lessonProgress),
      const DeepCollectionEquality().hash(_quizAttempts),
      const DeepCollectionEquality().hash(_learningPathProgress),
      lastActivityAt,
      updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$StudentProgressImplCopyWith<_$StudentProgressImpl> get copyWith =>
      __$$StudentProgressImplCopyWithImpl<_$StudentProgressImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StudentProgressImplToJson(
      this,
    );
  }
}

abstract class _StudentProgress implements StudentProgress {
  const factory _StudentProgress(
      {required final String id,
      required final String userId,
      final double overallCompletionPercentage,
      final int totalLessonsCompleted,
      final int totalQuizzesCompleted,
      final int totalPointsEarned,
      final int currentStreak,
      final int totalLearningMinutes,
      @JsonKey(name: 'lessonProgressMap')
      final Map<String, LessonProgress> lessonProgress,
      @JsonKey(name: 'quizAttemptMap')
      final Map<String, List<QuizAttempt>> quizAttempts,
      @JsonKey(name: 'learningPathProgressMap')
      final Map<String, LearningPathProgress> learningPathProgress,
      final DateTime? lastActivityAt,
      final DateTime? updatedAt}) = _$StudentProgressImpl;

  factory _StudentProgress.fromJson(Map<String, dynamic> json) =
      _$StudentProgressImpl.fromJson;

  @override
  String get id;
  @override // Typically userId
  String get userId;
  @override
  double get overallCompletionPercentage;
  @override
  int get totalLessonsCompleted;
  @override
  int get totalQuizzesCompleted;
  @override
  int get totalPointsEarned;
  @override
  int get currentStreak;
  @override // Days of consecutive learning
  int get totalLearningMinutes;
  @override
  @JsonKey(name: 'lessonProgressMap')
  Map<String, LessonProgress> get lessonProgress;
  @override // Lesson ID -> Progress
  @JsonKey(name: 'quizAttemptMap')
  Map<String, List<QuizAttempt>> get quizAttempts;
  @override // Quiz ID -> List of attempts
  @JsonKey(name: 'learningPathProgressMap')
  Map<String, LearningPathProgress> get learningPathProgress;
  @override // LearningPath ID -> Progress
  DateTime? get lastActivityAt;
  @override
  DateTime? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$StudentProgressImplCopyWith<_$StudentProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LessonProgress _$LessonProgressFromJson(Map<String, dynamic> json) {
  return _LessonProgress.fromJson(json);
}

/// @nodoc
mixin _$LessonProgress {
  String get lessonId => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  double get completionPercentage => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  int get lastViewedContentBlockIndex => throw _privateConstructorUsedError;
  int get timeSpentSeconds => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LessonProgressCopyWith<LessonProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LessonProgressCopyWith<$Res> {
  factory $LessonProgressCopyWith(
          LessonProgress value, $Res Function(LessonProgress) then) =
      _$LessonProgressCopyWithImpl<$Res, LessonProgress>;
  @useResult
  $Res call(
      {String lessonId,
      String userId,
      double completionPercentage,
      bool isCompleted,
      DateTime? startedAt,
      DateTime? completedAt,
      int lastViewedContentBlockIndex,
      int timeSpentSeconds});
}

/// @nodoc
class _$LessonProgressCopyWithImpl<$Res, $Val extends LessonProgress>
    implements $LessonProgressCopyWith<$Res> {
  _$LessonProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lessonId = null,
    Object? userId = null,
    Object? completionPercentage = null,
    Object? isCompleted = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? lastViewedContentBlockIndex = null,
    Object? timeSpentSeconds = null,
  }) {
    return _then(_value.copyWith(
      lessonId: null == lessonId
          ? _value.lessonId
          : lessonId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastViewedContentBlockIndex: null == lastViewedContentBlockIndex
          ? _value.lastViewedContentBlockIndex
          : lastViewedContentBlockIndex // ignore: cast_nullable_to_non_nullable
              as int,
      timeSpentSeconds: null == timeSpentSeconds
          ? _value.timeSpentSeconds
          : timeSpentSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LessonProgressImplCopyWith<$Res>
    implements $LessonProgressCopyWith<$Res> {
  factory _$$LessonProgressImplCopyWith(_$LessonProgressImpl value,
          $Res Function(_$LessonProgressImpl) then) =
      __$$LessonProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String lessonId,
      String userId,
      double completionPercentage,
      bool isCompleted,
      DateTime? startedAt,
      DateTime? completedAt,
      int lastViewedContentBlockIndex,
      int timeSpentSeconds});
}

/// @nodoc
class __$$LessonProgressImplCopyWithImpl<$Res>
    extends _$LessonProgressCopyWithImpl<$Res, _$LessonProgressImpl>
    implements _$$LessonProgressImplCopyWith<$Res> {
  __$$LessonProgressImplCopyWithImpl(
      _$LessonProgressImpl _value, $Res Function(_$LessonProgressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lessonId = null,
    Object? userId = null,
    Object? completionPercentage = null,
    Object? isCompleted = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? lastViewedContentBlockIndex = null,
    Object? timeSpentSeconds = null,
  }) {
    return _then(_$LessonProgressImpl(
      lessonId: null == lessonId
          ? _value.lessonId
          : lessonId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      lastViewedContentBlockIndex: null == lastViewedContentBlockIndex
          ? _value.lastViewedContentBlockIndex
          : lastViewedContentBlockIndex // ignore: cast_nullable_to_non_nullable
              as int,
      timeSpentSeconds: null == timeSpentSeconds
          ? _value.timeSpentSeconds
          : timeSpentSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LessonProgressImpl implements _LessonProgress {
  const _$LessonProgressImpl(
      {required this.lessonId,
      required this.userId,
      this.completionPercentage = 0.0,
      this.isCompleted = false,
      this.startedAt,
      this.completedAt,
      this.lastViewedContentBlockIndex = 0,
      this.timeSpentSeconds = 0});

  factory _$LessonProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$LessonProgressImplFromJson(json);

  @override
  final String lessonId;
  @override
  final String userId;
  @override
  @JsonKey()
  final double completionPercentage;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  @override
  @JsonKey()
  final int lastViewedContentBlockIndex;
  @override
  @JsonKey()
  final int timeSpentSeconds;

  @override
  String toString() {
    return 'LessonProgress(lessonId: $lessonId, userId: $userId, completionPercentage: $completionPercentage, isCompleted: $isCompleted, startedAt: $startedAt, completedAt: $completedAt, lastViewedContentBlockIndex: $lastViewedContentBlockIndex, timeSpentSeconds: $timeSpentSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LessonProgressImpl &&
            (identical(other.lessonId, lessonId) ||
                other.lessonId == lessonId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.completionPercentage, completionPercentage) ||
                other.completionPercentage == completionPercentage) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            (identical(other.lastViewedContentBlockIndex,
                    lastViewedContentBlockIndex) ||
                other.lastViewedContentBlockIndex ==
                    lastViewedContentBlockIndex) &&
            (identical(other.timeSpentSeconds, timeSpentSeconds) ||
                other.timeSpentSeconds == timeSpentSeconds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      lessonId,
      userId,
      completionPercentage,
      isCompleted,
      startedAt,
      completedAt,
      lastViewedContentBlockIndex,
      timeSpentSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LessonProgressImplCopyWith<_$LessonProgressImpl> get copyWith =>
      __$$LessonProgressImplCopyWithImpl<_$LessonProgressImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LessonProgressImplToJson(
      this,
    );
  }
}

abstract class _LessonProgress implements LessonProgress {
  const factory _LessonProgress(
      {required final String lessonId,
      required final String userId,
      final double completionPercentage,
      final bool isCompleted,
      final DateTime? startedAt,
      final DateTime? completedAt,
      final int lastViewedContentBlockIndex,
      final int timeSpentSeconds}) = _$LessonProgressImpl;

  factory _LessonProgress.fromJson(Map<String, dynamic> json) =
      _$LessonProgressImpl.fromJson;

  @override
  String get lessonId;
  @override
  String get userId;
  @override
  double get completionPercentage;
  @override
  bool get isCompleted;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  int get lastViewedContentBlockIndex;
  @override
  int get timeSpentSeconds;
  @override
  @JsonKey(ignore: true)
  _$$LessonProgressImplCopyWith<_$LessonProgressImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

QuizAttempt _$QuizAttemptFromJson(Map<String, dynamic> json) {
  return _QuizAttempt.fromJson(json);
}

/// @nodoc
mixin _$QuizAttempt {
  String get id =>
      throw _privateConstructorUsedError; // Unique ID for this attempt
  String get quizId => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  int get score => throw _privateConstructorUsedError; // Raw score
  double get percentageScore => throw _privateConstructorUsedError;
  int get correctAnswers => throw _privateConstructorUsedError;
  int get totalQuestions => throw _privateConstructorUsedError;
  bool get isPassed =>
      throw _privateConstructorUsedError; // Based on a passing threshold
  DateTime get attemptedAt => throw _privateConstructorUsedError;
  Map<String, List<String>> get userAnswers =>
      throw _privateConstructorUsedError; // Question ID -> List of selected option IDs or text
  int get timeTakenSeconds => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $QuizAttemptCopyWith<QuizAttempt> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $QuizAttemptCopyWith<$Res> {
  factory $QuizAttemptCopyWith(
          QuizAttempt value, $Res Function(QuizAttempt) then) =
      _$QuizAttemptCopyWithImpl<$Res, QuizAttempt>;
  @useResult
  $Res call(
      {String id,
      String quizId,
      String userId,
      int score,
      double percentageScore,
      int correctAnswers,
      int totalQuestions,
      bool isPassed,
      DateTime attemptedAt,
      Map<String, List<String>> userAnswers,
      int timeTakenSeconds});
}

/// @nodoc
class _$QuizAttemptCopyWithImpl<$Res, $Val extends QuizAttempt>
    implements $QuizAttemptCopyWith<$Res> {
  _$QuizAttemptCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quizId = null,
    Object? userId = null,
    Object? score = null,
    Object? percentageScore = null,
    Object? correctAnswers = null,
    Object? totalQuestions = null,
    Object? isPassed = null,
    Object? attemptedAt = null,
    Object? userAnswers = null,
    Object? timeTakenSeconds = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      quizId: null == quizId
          ? _value.quizId
          : quizId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      percentageScore: null == percentageScore
          ? _value.percentageScore
          : percentageScore // ignore: cast_nullable_to_non_nullable
              as double,
      correctAnswers: null == correctAnswers
          ? _value.correctAnswers
          : correctAnswers // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuestions: null == totalQuestions
          ? _value.totalQuestions
          : totalQuestions // ignore: cast_nullable_to_non_nullable
              as int,
      isPassed: null == isPassed
          ? _value.isPassed
          : isPassed // ignore: cast_nullable_to_non_nullable
              as bool,
      attemptedAt: null == attemptedAt
          ? _value.attemptedAt
          : attemptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userAnswers: null == userAnswers
          ? _value.userAnswers
          : userAnswers // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
      timeTakenSeconds: null == timeTakenSeconds
          ? _value.timeTakenSeconds
          : timeTakenSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$QuizAttemptImplCopyWith<$Res>
    implements $QuizAttemptCopyWith<$Res> {
  factory _$$QuizAttemptImplCopyWith(
          _$QuizAttemptImpl value, $Res Function(_$QuizAttemptImpl) then) =
      __$$QuizAttemptImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String quizId,
      String userId,
      int score,
      double percentageScore,
      int correctAnswers,
      int totalQuestions,
      bool isPassed,
      DateTime attemptedAt,
      Map<String, List<String>> userAnswers,
      int timeTakenSeconds});
}

/// @nodoc
class __$$QuizAttemptImplCopyWithImpl<$Res>
    extends _$QuizAttemptCopyWithImpl<$Res, _$QuizAttemptImpl>
    implements _$$QuizAttemptImplCopyWith<$Res> {
  __$$QuizAttemptImplCopyWithImpl(
      _$QuizAttemptImpl _value, $Res Function(_$QuizAttemptImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? quizId = null,
    Object? userId = null,
    Object? score = null,
    Object? percentageScore = null,
    Object? correctAnswers = null,
    Object? totalQuestions = null,
    Object? isPassed = null,
    Object? attemptedAt = null,
    Object? userAnswers = null,
    Object? timeTakenSeconds = null,
  }) {
    return _then(_$QuizAttemptImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      quizId: null == quizId
          ? _value.quizId
          : quizId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      score: null == score
          ? _value.score
          : score // ignore: cast_nullable_to_non_nullable
              as int,
      percentageScore: null == percentageScore
          ? _value.percentageScore
          : percentageScore // ignore: cast_nullable_to_non_nullable
              as double,
      correctAnswers: null == correctAnswers
          ? _value.correctAnswers
          : correctAnswers // ignore: cast_nullable_to_non_nullable
              as int,
      totalQuestions: null == totalQuestions
          ? _value.totalQuestions
          : totalQuestions // ignore: cast_nullable_to_non_nullable
              as int,
      isPassed: null == isPassed
          ? _value.isPassed
          : isPassed // ignore: cast_nullable_to_non_nullable
              as bool,
      attemptedAt: null == attemptedAt
          ? _value.attemptedAt
          : attemptedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      userAnswers: null == userAnswers
          ? _value._userAnswers
          : userAnswers // ignore: cast_nullable_to_non_nullable
              as Map<String, List<String>>,
      timeTakenSeconds: null == timeTakenSeconds
          ? _value.timeTakenSeconds
          : timeTakenSeconds // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$QuizAttemptImpl implements _QuizAttempt {
  const _$QuizAttemptImpl(
      {required this.id,
      required this.quizId,
      required this.userId,
      this.score = 0,
      this.percentageScore = 0.0,
      this.correctAnswers = 0,
      this.totalQuestions = 0,
      this.isPassed = false,
      required this.attemptedAt,
      final Map<String, List<String>> userAnswers = const {},
      this.timeTakenSeconds = 0})
      : _userAnswers = userAnswers;

  factory _$QuizAttemptImpl.fromJson(Map<String, dynamic> json) =>
      _$$QuizAttemptImplFromJson(json);

  @override
  final String id;
// Unique ID for this attempt
  @override
  final String quizId;
  @override
  final String userId;
  @override
  @JsonKey()
  final int score;
// Raw score
  @override
  @JsonKey()
  final double percentageScore;
  @override
  @JsonKey()
  final int correctAnswers;
  @override
  @JsonKey()
  final int totalQuestions;
  @override
  @JsonKey()
  final bool isPassed;
// Based on a passing threshold
  @override
  final DateTime attemptedAt;
  final Map<String, List<String>> _userAnswers;
  @override
  @JsonKey()
  Map<String, List<String>> get userAnswers {
    if (_userAnswers is EqualUnmodifiableMapView) return _userAnswers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(_userAnswers);
  }

// Question ID -> List of selected option IDs or text
  @override
  @JsonKey()
  final int timeTakenSeconds;

  @override
  String toString() {
    return 'QuizAttempt(id: $id, quizId: $quizId, userId: $userId, score: $score, percentageScore: $percentageScore, correctAnswers: $correctAnswers, totalQuestions: $totalQuestions, isPassed: $isPassed, attemptedAt: $attemptedAt, userAnswers: $userAnswers, timeTakenSeconds: $timeTakenSeconds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$QuizAttemptImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.quizId, quizId) || other.quizId == quizId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.percentageScore, percentageScore) ||
                other.percentageScore == percentageScore) &&
            (identical(other.correctAnswers, correctAnswers) ||
                other.correctAnswers == correctAnswers) &&
            (identical(other.totalQuestions, totalQuestions) ||
                other.totalQuestions == totalQuestions) &&
            (identical(other.isPassed, isPassed) ||
                other.isPassed == isPassed) &&
            (identical(other.attemptedAt, attemptedAt) ||
                other.attemptedAt == attemptedAt) &&
            const DeepCollectionEquality()
                .equals(other._userAnswers, _userAnswers) &&
            (identical(other.timeTakenSeconds, timeTakenSeconds) ||
                other.timeTakenSeconds == timeTakenSeconds));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      quizId,
      userId,
      score,
      percentageScore,
      correctAnswers,
      totalQuestions,
      isPassed,
      attemptedAt,
      const DeepCollectionEquality().hash(_userAnswers),
      timeTakenSeconds);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$QuizAttemptImplCopyWith<_$QuizAttemptImpl> get copyWith =>
      __$$QuizAttemptImplCopyWithImpl<_$QuizAttemptImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$QuizAttemptImplToJson(
      this,
    );
  }
}

abstract class _QuizAttempt implements QuizAttempt {
  const factory _QuizAttempt(
      {required final String id,
      required final String quizId,
      required final String userId,
      final int score,
      final double percentageScore,
      final int correctAnswers,
      final int totalQuestions,
      final bool isPassed,
      required final DateTime attemptedAt,
      final Map<String, List<String>> userAnswers,
      final int timeTakenSeconds}) = _$QuizAttemptImpl;

  factory _QuizAttempt.fromJson(Map<String, dynamic> json) =
      _$QuizAttemptImpl.fromJson;

  @override
  String get id;
  @override // Unique ID for this attempt
  String get quizId;
  @override
  String get userId;
  @override
  int get score;
  @override // Raw score
  double get percentageScore;
  @override
  int get correctAnswers;
  @override
  int get totalQuestions;
  @override
  bool get isPassed;
  @override // Based on a passing threshold
  DateTime get attemptedAt;
  @override
  Map<String, List<String>> get userAnswers;
  @override // Question ID -> List of selected option IDs or text
  int get timeTakenSeconds;
  @override
  @JsonKey(ignore: true)
  _$$QuizAttemptImplCopyWith<_$QuizAttemptImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LearningPathProgress _$LearningPathProgressFromJson(Map<String, dynamic> json) {
  return _LearningPathProgress.fromJson(json);
}

/// @nodoc
mixin _$LearningPathProgress {
  String get pathId => throw _privateConstructorUsedError;
  String get userId => throw _privateConstructorUsedError;
  double get completionPercentage => throw _privateConstructorUsedError;
  bool get isCompleted => throw _privateConstructorUsedError;
  DateTime? get startedAt => throw _privateConstructorUsedError;
  DateTime? get completedAt => throw _privateConstructorUsedError;
  List<String> get completedContentIds =>
      throw _privateConstructorUsedError; // IDs of lessons/quizzes within the path
  int get currentStepIndex => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LearningPathProgressCopyWith<LearningPathProgress> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LearningPathProgressCopyWith<$Res> {
  factory $LearningPathProgressCopyWith(LearningPathProgress value,
          $Res Function(LearningPathProgress) then) =
      _$LearningPathProgressCopyWithImpl<$Res, LearningPathProgress>;
  @useResult
  $Res call(
      {String pathId,
      String userId,
      double completionPercentage,
      bool isCompleted,
      DateTime? startedAt,
      DateTime? completedAt,
      List<String> completedContentIds,
      int currentStepIndex});
}

/// @nodoc
class _$LearningPathProgressCopyWithImpl<$Res,
        $Val extends LearningPathProgress>
    implements $LearningPathProgressCopyWith<$Res> {
  _$LearningPathProgressCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pathId = null,
    Object? userId = null,
    Object? completionPercentage = null,
    Object? isCompleted = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? completedContentIds = null,
    Object? currentStepIndex = null,
  }) {
    return _then(_value.copyWith(
      pathId: null == pathId
          ? _value.pathId
          : pathId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedContentIds: null == completedContentIds
          ? _value.completedContentIds
          : completedContentIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      currentStepIndex: null == currentStepIndex
          ? _value.currentStepIndex
          : currentStepIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LearningPathProgressImplCopyWith<$Res>
    implements $LearningPathProgressCopyWith<$Res> {
  factory _$$LearningPathProgressImplCopyWith(_$LearningPathProgressImpl value,
          $Res Function(_$LearningPathProgressImpl) then) =
      __$$LearningPathProgressImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String pathId,
      String userId,
      double completionPercentage,
      bool isCompleted,
      DateTime? startedAt,
      DateTime? completedAt,
      List<String> completedContentIds,
      int currentStepIndex});
}

/// @nodoc
class __$$LearningPathProgressImplCopyWithImpl<$Res>
    extends _$LearningPathProgressCopyWithImpl<$Res, _$LearningPathProgressImpl>
    implements _$$LearningPathProgressImplCopyWith<$Res> {
  __$$LearningPathProgressImplCopyWithImpl(_$LearningPathProgressImpl _value,
      $Res Function(_$LearningPathProgressImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pathId = null,
    Object? userId = null,
    Object? completionPercentage = null,
    Object? isCompleted = null,
    Object? startedAt = freezed,
    Object? completedAt = freezed,
    Object? completedContentIds = null,
    Object? currentStepIndex = null,
  }) {
    return _then(_$LearningPathProgressImpl(
      pathId: null == pathId
          ? _value.pathId
          : pathId // ignore: cast_nullable_to_non_nullable
              as String,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as String,
      completionPercentage: null == completionPercentage
          ? _value.completionPercentage
          : completionPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      isCompleted: null == isCompleted
          ? _value.isCompleted
          : isCompleted // ignore: cast_nullable_to_non_nullable
              as bool,
      startedAt: freezed == startedAt
          ? _value.startedAt
          : startedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedAt: freezed == completedAt
          ? _value.completedAt
          : completedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      completedContentIds: null == completedContentIds
          ? _value._completedContentIds
          : completedContentIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      currentStepIndex: null == currentStepIndex
          ? _value.currentStepIndex
          : currentStepIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LearningPathProgressImpl implements _LearningPathProgress {
  const _$LearningPathProgressImpl(
      {required this.pathId,
      required this.userId,
      this.completionPercentage = 0.0,
      this.isCompleted = false,
      this.startedAt,
      this.completedAt,
      final List<String> completedContentIds = const [],
      this.currentStepIndex = 0})
      : _completedContentIds = completedContentIds;

  factory _$LearningPathProgressImpl.fromJson(Map<String, dynamic> json) =>
      _$$LearningPathProgressImplFromJson(json);

  @override
  final String pathId;
  @override
  final String userId;
  @override
  @JsonKey()
  final double completionPercentage;
  @override
  @JsonKey()
  final bool isCompleted;
  @override
  final DateTime? startedAt;
  @override
  final DateTime? completedAt;
  final List<String> _completedContentIds;
  @override
  @JsonKey()
  List<String> get completedContentIds {
    if (_completedContentIds is EqualUnmodifiableListView)
      return _completedContentIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_completedContentIds);
  }

// IDs of lessons/quizzes within the path
  @override
  @JsonKey()
  final int currentStepIndex;

  @override
  String toString() {
    return 'LearningPathProgress(pathId: $pathId, userId: $userId, completionPercentage: $completionPercentage, isCompleted: $isCompleted, startedAt: $startedAt, completedAt: $completedAt, completedContentIds: $completedContentIds, currentStepIndex: $currentStepIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LearningPathProgressImpl &&
            (identical(other.pathId, pathId) || other.pathId == pathId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.completionPercentage, completionPercentage) ||
                other.completionPercentage == completionPercentage) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted) &&
            (identical(other.startedAt, startedAt) ||
                other.startedAt == startedAt) &&
            (identical(other.completedAt, completedAt) ||
                other.completedAt == completedAt) &&
            const DeepCollectionEquality()
                .equals(other._completedContentIds, _completedContentIds) &&
            (identical(other.currentStepIndex, currentStepIndex) ||
                other.currentStepIndex == currentStepIndex));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      pathId,
      userId,
      completionPercentage,
      isCompleted,
      startedAt,
      completedAt,
      const DeepCollectionEquality().hash(_completedContentIds),
      currentStepIndex);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LearningPathProgressImplCopyWith<_$LearningPathProgressImpl>
      get copyWith =>
          __$$LearningPathProgressImplCopyWithImpl<_$LearningPathProgressImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LearningPathProgressImplToJson(
      this,
    );
  }
}

abstract class _LearningPathProgress implements LearningPathProgress {
  const factory _LearningPathProgress(
      {required final String pathId,
      required final String userId,
      final double completionPercentage,
      final bool isCompleted,
      final DateTime? startedAt,
      final DateTime? completedAt,
      final List<String> completedContentIds,
      final int currentStepIndex}) = _$LearningPathProgressImpl;

  factory _LearningPathProgress.fromJson(Map<String, dynamic> json) =
      _$LearningPathProgressImpl.fromJson;

  @override
  String get pathId;
  @override
  String get userId;
  @override
  double get completionPercentage;
  @override
  bool get isCompleted;
  @override
  DateTime? get startedAt;
  @override
  DateTime? get completedAt;
  @override
  List<String> get completedContentIds;
  @override // IDs of lessons/quizzes within the path
  int get currentStepIndex;
  @override
  @JsonKey(ignore: true)
  _$$LearningPathProgressImplCopyWith<_$LearningPathProgressImpl>
      get copyWith => throw _privateConstructorUsedError;
}
