import 'package:freezed_annotation/freezed_annotation.dart';

part 'grade_model.freezed.dart';
part 'grade_model.g.dart';

/// Represents a student's grade for a specific assessment (e.g., quiz, assignment).
@freezed
class Grade with _$Grade {
  const factory Grade({
    required String id,
    required String studentId,
    required String classId, // Optional, if grade is class-specific
    required String assessmentId, // ID of the quiz or assignment
    required AssessmentType assessmentType,
    required double score, // Raw score or percentage
    double? maxScore, // Max possible score for the assessment
    String? feedback,
    DateTime? gradedAt,
    String? graderId, // Who graded it (educator/admin)
  }) = _Grade;

  factory Grade.fromJson(Map<String, dynamic> json) => _$GradeFromJson(json);
}

/// Defines the types of assessments that can be graded.
enum AssessmentType {
  @JsonValue('quiz')
  quiz,
  @JsonValue('lesson_assignment')
  lessonAssignment,
  @JsonValue('project')
  project,
  @JsonValue('exam')
  exam,
}
