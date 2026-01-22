// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_action_log_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminActionLogImpl _$$AdminActionLogImplFromJson(Map<String, dynamic> json) =>
    _$AdminActionLogImpl(
      id: json['id'] as String,
      adminId: json['adminId'] as String,
      actionType: $enumDecode(_$AdminActionTypeEnumMap, json['actionType']),
      description: json['description'] as String,
      details: json['details'] as Map<String, dynamic>? ?? const {},
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$AdminActionLogImplToJson(
        _$AdminActionLogImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'adminId': instance.adminId,
      'actionType': _$AdminActionTypeEnumMap[instance.actionType]!,
      'description': instance.description,
      'details': instance.details,
      'timestamp': instance.timestamp.toIso8601String(),
    };

const _$AdminActionTypeEnumMap = {
  AdminActionType.userRoleChange: 'user_role_change',
  AdminActionType.contentAdd: 'content_add',
  AdminActionType.contentUpdate: 'content_update',
  AdminActionType.contentDelete: 'content_delete',
  AdminActionType.appSettingsUpdate: 'app_settings_update',
  AdminActionType.reportGenerated: 'report_generated',
  AdminActionType.announcementSent: 'announcement_sent',
  AdminActionType.feedbackResolved: 'feedback_resolved',
  AdminActionType.bugReportStatusChange: 'bug_report_status_change',
  AdminActionType.subscriptionChange: 'subscription_change',
};
