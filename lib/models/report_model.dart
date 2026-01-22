import 'package:freezed_annotation/freezed_annotation.dart';

import 'student_progress_model.dart'; // For StudentProgress

part 'report_model.freezed.dart';
part 'report_model.g.dart';

/// Represents a generated report, typically for student progress or class performance.
@freezed
class ReportModel with _$ReportModel {
  const factory ReportModel({
    required String id,
    required String title,
    required ReportType type,
    required String generatedByUserId,
    required DateTime generatedAt,
    required String fileUrl, // URL to the generated PDF file in Firebase Storage
    String? targetUserId, // For student-specific reports
    String? targetClassId, // For class-specific reports
    StudentProgress? studentProgressSnapshot, // Snapshot of student progress at generation time
    // Add other data snapshots as needed for the report context
  }) = _ReportModel;

  factory ReportModel.fromJson(Map<String, dynamic> dynamic) => _$ReportModelFromJson(dynamic);
}

/// Defines the types of reports that can be generated.
enum ReportType {
  @JsonValue('student_progress')
  studentProgress,
  @JsonValue('class_performance')
  classPerformance,
  @JsonValue('content_analytics')
  contentAnalytics,
  @JsonValue('custom')
  custom,
}
