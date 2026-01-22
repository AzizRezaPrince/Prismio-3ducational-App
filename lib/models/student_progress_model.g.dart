// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student_progress_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentProgressImpl _$$StudentProgressImplFromJson(
        Map<String, dynamic> json) =>
    _$StudentProgressImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      overallCompletionPercentage:
          (json['overallCompletionPercentage'] as num?)?.toDouble() ?? 0.0,
      totalLessonsCompleted:
          (json['totalLessonsCompleted'] as num?)?.toInt() ?? 0,
      totalQuizzesCompleted:
          (json['totalQuizzesCompleted'] as num?)?.toInt() ?? 0,
      totalPointsEarned: (json['totalPointsEarned'] as num?)?.toInt() ?? 0,
      currentStreak: (json['currentStreak'] as num?)?.toInt() ?? 0,
      totalLearningMinutes:
          (json['totalLearningMinutes'] as num?)?.toInt() ?? 0,
      lessonProgress: (json['lessonProgressMap'] as Map<String, dynamic>?)?.map(
            (k, e) =>
                MapEntry(k, LessonProgress.fromJson(e as Map<String, dynamic>)),
          ) ??
          const {},
      quizAttempts: (json['quizAttemptMap'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
                k,
                (e as List<dynamic>)
                    .map((e) => QuizAttempt.fromJson(e as Map<String, dynamic>))
                    .toList()),
          ) ??
          const {},
      learningPathProgress:
          (json['learningPathProgressMap'] as Map<String, dynamic>?)?.map(
                (k, e) => MapEntry(k,
                    LearningPathProgress.fromJson(e as Map<String, dynamic>)),
              ) ??
              const {},
      lastActivityAt: json['lastActivityAt'] == null
          ? null
          : DateTime.parse(json['lastActivityAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$StudentProgressImplToJson(
        _$StudentProgressImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'overallCompletionPercentage': instance.overallCompletionPercentage,
      'totalLessonsCompleted': instance.totalLessonsCompleted,
      'totalQuizzesCompleted': instance.totalQuizzesCompleted,
      'totalPointsEarned': instance.totalPointsEarned,
      'currentStreak': instance.currentStreak,
      'totalLearningMinutes': instance.totalLearningMinutes,
      'lessonProgressMap': instance.lessonProgress,
      'quizAttemptMap': instance.quizAttempts,
      'learningPathProgressMap': instance.learningPathProgress,
      'lastActivityAt': instance.lastActivityAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$LessonProgressImpl _$$LessonProgressImplFromJson(Map<String, dynamic> json) =>
    _$LessonProgressImpl(
      lessonId: json['lessonId'] as String,
      userId: json['userId'] as String,
      completionPercentage:
          (json['completionPercentage'] as num?)?.toDouble() ?? 0.0,
      isCompleted: json['isCompleted'] as bool? ?? false,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      lastViewedContentBlockIndex:
          (json['lastViewedContentBlockIndex'] as num?)?.toInt() ?? 0,
      timeSpentSeconds: (json['timeSpentSeconds'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$LessonProgressImplToJson(
        _$LessonProgressImpl instance) =>
    <String, dynamic>{
      'lessonId': instance.lessonId,
      'userId': instance.userId,
      'completionPercentage': instance.completionPercentage,
      'isCompleted': instance.isCompleted,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'lastViewedContentBlockIndex': instance.lastViewedContentBlockIndex,
      'timeSpentSeconds': instance.timeSpentSeconds,
    };

_$QuizAttemptImpl _$$QuizAttemptImplFromJson(Map<String, dynamic> json) =>
    _$QuizAttemptImpl(
      id: json['id'] as String,
      quizId: json['quizId'] as String,
      userId: json['userId'] as String,
      score: (json['score'] as num?)?.toInt() ?? 0,
      percentageScore: (json['percentageScore'] as num?)?.toDouble() ?? 0.0,
      correctAnswers: (json['correctAnswers'] as num?)?.toInt() ?? 0,
      totalQuestions: (json['totalQuestions'] as num?)?.toInt() ?? 0,
      isPassed: json['isPassed'] as bool? ?? false,
      attemptedAt: DateTime.parse(json['attemptedAt'] as String),
      userAnswers: (json['userAnswers'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
                k, (e as List<dynamic>).map((e) => e as String).toList()),
          ) ??
          const {},
      timeTakenSeconds: (json['timeTakenSeconds'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$QuizAttemptImplToJson(_$QuizAttemptImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'quizId': instance.quizId,
      'userId': instance.userId,
      'score': instance.score,
      'percentageScore': instance.percentageScore,
      'correctAnswers': instance.correctAnswers,
      'totalQuestions': instance.totalQuestions,
      'isPassed': instance.isPassed,
      'attemptedAt': instance.attemptedAt.toIso8601String(),
      'userAnswers': instance.userAnswers,
      'timeTakenSeconds': instance.timeTakenSeconds,
    };

_$LearningPathProgressImpl _$$LearningPathProgressImplFromJson(
        Map<String, dynamic> json) =>
    _$LearningPathProgressImpl(
      pathId: json['pathId'] as String,
      userId: json['userId'] as String,
      completionPercentage:
          (json['completionPercentage'] as num?)?.toDouble() ?? 0.0,
      isCompleted: json['isCompleted'] as bool? ?? false,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      completedContentIds: (json['completedContentIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      currentStepIndex: (json['currentStepIndex'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$LearningPathProgressImplToJson(
        _$LearningPathProgressImpl instance) =>
    <String, dynamic>{
      'pathId': instance.pathId,
      'userId': instance.userId,
      'completionPercentage': instance.completionPercentage,
      'isCompleted': instance.isCompleted,
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'completedContentIds': instance.completedContentIds,
      'currentStepIndex': instance.currentStepIndex,
    };
