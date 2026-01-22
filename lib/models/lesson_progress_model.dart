// This model is already defined within student_progress_model.dart
// I will keep this file for completeness but mark it as redundant if LessonProgress is used.

// import 'package:freezed_annotation/freezed_annotation.dart';
//
// part 'lesson_progress_model.freezed.dart';
// part 'lesson_progress_model.g.dart';
//
// /// Represents a student's progress on a single lesson.
// @freezed
// class LessonProgress with _$LessonProgress {
//   const factory LessonProgress({
//     required String lessonId,
//     required String userId,
//     @Default(0.0) double completionPercentage,
//     @Default(false) bool isCompleted,
//     DateTime? startedAt,
//     DateTime? completedAt,
//     @Default(0) int lastViewedContentBlockIndex,
//     @Default(0) int timeSpentSeconds,
//   }) = _LessonProgress;
//
//   factory LessonProgress.fromJson(Map<String, dynamic> json) => _$LessonProgressFromJson(json);
// }
