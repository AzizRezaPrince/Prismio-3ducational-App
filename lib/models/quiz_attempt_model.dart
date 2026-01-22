// This model is already defined within student_progress_model.dart
// I will keep it here for reference, but it's not a separate file.
// If it were a separate file, it would look like this:

// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'quiz_attempt_model.freezed.dart';
// part 'quiz_attempt_model.g.dart';
//
// /// Represents a student's attempt on a single quiz.
// @freezed
// class QuizAttempt with _$QuizAttempt {
//   const factory QuizAttempt({
//     required String id, // Unique ID for this attempt
//     required String quizId,
//     required String userId,
//     @Default(0) int score, // Raw score
//     @Default(0.0) double percentageScore,
//     @Default(0) int correctAnswers,
//     @Default(0) int totalQuestions,
//     @Default(false) bool isPassed, // Based on a passing threshold
//     required DateTime attemptedAt,
//     @Default({}) Map<String, List<String>> userAnswers, // Question ID -> List of selected option IDs or text
//     @Default(0) int timeTakenSeconds,
//   }) = _QuizAttempt;
//
//   factory QuizAttempt.fromJson(Map<String, dynamic> json) => _$QuizAttemptFromJson(json);
// }
