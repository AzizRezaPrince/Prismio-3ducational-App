import 'package:freezed_annotation/freezed_annotation.dart';

part 'bug_report_model.freezed.dart';
part 'bug_report_model.g.dart';

/// Represents a bug report submitted by a user.
@freezed
class BugReport with _$BugReport {
  const factory BugReport({
    required String id,
    required String userId,
    required String title,
    required String description,
    @Default(BugReportStatus.open) BugReportStatus status,
    String? reproductionSteps,
    String? expectedBehavior,
    String? actualBehavior,
    String? screenshotUrl,
    String? appVersion,
    String? deviceInfo,
    DateTime? submittedAt,
    DateTime? resolvedAt,
    String? resolutionNotes,
  }) = _BugReport;

  factory BugReport.fromJson(Map<String, dynamic> json) => _$BugReportFromJson(json);
}

/// Defines the status of a bug report.
enum BugReportStatus {
  @JsonValue('open')
  open,
  @JsonValue('in_progress')
  inProgress,
  @JsonValue('resolved')
  resolved,
  @JsonValue('closed')
  closed,
  @JsonValue('duplicate')
  duplicate,
  @JsonValue('wont_fix')
  wontFix,
}
