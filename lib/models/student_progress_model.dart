import 'package:freezed_annotation/freezed_annotation.dart';

part 'student_progress_model.freezed.dart';
part 'student_progress_model.g.dart';

/// Represents the overall progress of a student.
/// This model aggregates data from LessonProgress and QuizAttempt.
@freezed
class StudentProgress with _$StudentProgress {
  const factory StudentProgress({
    required String id, // Typically userId
    required String userId,
    @Default(0.0) double overallCompletionPercentage,
    @Default(0) int totalLessonsCompleted,
    @Default(0) int totalQuizzesCompleted,
    @Default(0) int totalPointsEarned,
    @Default(0) int currentStreak, // Days of consecutive learning
    @Default(0) int totalLearningMinutes,
    @Default({}) @JsonKey(name: 'lessonProgressMap') Map<String, LessonProgress> lessonProgress, // Lesson ID -> Progress
    @Default({}) @JsonKey(name: 'quizAttemptMap') Map<String, List<QuizAttempt>> quizAttempts, // Quiz ID -> List of attempts
    @Default({}) @JsonKey(name: 'learningPathProgressMap') Map<String, LearningPathProgress> learningPathProgress, // LearningPath ID -> Progress
    DateTime? lastActivityAt,
    DateTime? updatedAt,
  }) = _StudentProgress;

  factory StudentProgress.fromJson(Map<String, dynamic> json) => _$StudentProgressFromJson(json);
}

/// Represents a student's progress on a single lesson.
@freezed
class LessonProgress with _$LessonProgress {
  const factory LessonProgress({
    required String lessonId,
    required String userId,
    @Default(0.0) double completionPercentage,
    @Default(false) bool isCompleted,
    DateTime? startedAt,
    DateTime? completedAt,
    @Default(0) int lastViewedContentBlockIndex,
    @Default(0) int timeSpentSeconds,
  }) = _LessonProgress;

  factory LessonProgress.fromJson(Map<String, dynamic> json) => _$LessonProgressFromJson(json);
}

/// Represents a student's attempt on a single quiz.
@freezed
class QuizAttempt with _$QuizAttempt {
  const factory QuizAttempt({
    required String id, // Unique ID for this attempt
    required String quizId,
    required String userId,
    @Default(0) int score, // Raw score
    @Default(0.0) double percentageScore,
    @Default(0) int correctAnswers,
    @Default(0) int totalQuestions,
    @Default(false) bool isPassed, // Based on a passing threshold
    required DateTime attemptedAt,
    @Default({}) Map<String, List<String>> userAnswers, // Question ID -> List of selected option IDs or text
    @Default(0) int timeTakenSeconds,
  }) = _QuizAttempt;

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => _$QuizAttemptFromJson(json);
}

/// Represents a student's progress through a learning path.
@freezed
class LearningPathProgress with _$LearningPathProgress {
  const factory LearningPathProgress({
    required String pathId,
    required String userId,
    @Default(0.0) double completionPercentage,
    @Default(false) bool isCompleted,
    DateTime? startedAt,
    DateTime? completedAt,
    @Default([]) List<String> completedContentIds, // IDs of lessons/quizzes within the path
    @Default(0) int currentStepIndex,
  }) = _LearningPathProgress;

  factory LearningPathProgress.fromJson(Map<String, dynamic> json) => _$LearningPathProgressFromJson(json);
}
