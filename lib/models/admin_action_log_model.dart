import 'package:freezed_annotation/freezed_annotation.dart';

part 'admin_action_log_model.freezed.dart';
part 'admin_action_log_model.g.dart';

/// Represents an action performed by an administrator.
@freezed
class AdminActionLog with _$AdminActionLog {
  const factory AdminActionLog({
    required String id,
    required String adminId,
    required AdminActionType actionType,
    required String description,
    @Default({}) Map<String, dynamic> details, // e.g., {'targetUserId': 'abc', 'oldRole': 'student', 'newRole': 'educator'}
    required DateTime timestamp,
  }) = _AdminActionLog;

  factory AdminActionLog.fromJson(Map<String, dynamic> json) => _$AdminActionLogFromJson(json);
}

/// Defines the types of actions an admin can perform.
enum AdminActionType {
  @JsonValue('user_role_change')
  userRoleChange,
  @JsonValue('content_add')
  contentAdd,
  @JsonValue('content_update')
  contentUpdate,
  @JsonValue('content_delete')
  contentDelete,
  @JsonValue('app_settings_update')
  appSettingsUpdate,
  @JsonValue('report_generated')
  reportGenerated,
  @JsonValue('announcement_sent')
  announcementSent,
  @JsonValue('feedback_resolved')
  feedbackResolved,
  @JsonValue('bug_report_status_change')
  bugReportStatusChange,
  @JsonValue('subscription_change')
  subscriptionChange,
}
