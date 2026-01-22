// This model is already defined within student_progress_model.dart (as QuizAttempt)
// I will keep this file for completeness but mark it as redundant if QuizAttempt is used.

// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'quiz_result_model.freezed.dart';
// part 'quiz_result_model.g.dart';
//
// /// Represents the results of a completed quiz attempt.
// @freezed
// class QuizResult with _$QuizResult {
//   const factory QuizResult({
//     required String id, // Unique ID for this result
//     required String quizId,
//     required String userId,
//     required int score, // Raw score
//     required double percentageScore,
//     required int correctAnswers,
//     required int totalQuestions,
//     required DateTime completionDate,
//     required int timeTakenSeconds,
//     @Default({}) Map<String, dynamic> userAnswers, // Question ID to user's answer (e.g., selected option ID, text)
//     @Default(false) bool passed, // Whether the user passed the quiz (based on a threshold)
//   }) = _QuizResult;
//
//   factory QuizResult.fromJson(Map<String, dynamic> json) => _$QuizResultFromJson(json);
// }
