// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bug_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BugReportImpl _$$BugReportImplFromJson(Map<String, dynamic> json) =>
    _$BugReportImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      status: $enumDecodeNullable(_$BugReportStatusEnumMap, json['status']) ??
          BugReportStatus.open,
      reproductionSteps: json['reproductionSteps'] as String?,
      expectedBehavior: json['expectedBehavior'] as String?,
      actualBehavior: json['actualBehavior'] as String?,
      screenshotUrl: json['screenshotUrl'] as String?,
      appVersion: json['appVersion'] as String?,
      deviceInfo: json['deviceInfo'] as String?,
      submittedAt: json['submittedAt'] == null
          ? null
          : DateTime.parse(json['submittedAt'] as String),
      resolvedAt: json['resolvedAt'] == null
          ? null
          : DateTime.parse(json['resolvedAt'] as String),
      resolutionNotes: json['resolutionNotes'] as String?,
    );

Map<String, dynamic> _$$BugReportImplToJson(_$BugReportImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'title': instance.title,
      'description': instance.description,
      'status': _$BugReportStatusEnumMap[instance.status]!,
      'reproductionSteps': instance.reproductionSteps,
      'expectedBehavior': instance.expectedBehavior,
      'actualBehavior': instance.actualBehavior,
      'screenshotUrl': instance.screenshotUrl,
      'appVersion': instance.appVersion,
      'deviceInfo': instance.deviceInfo,
      'submittedAt': instance.submittedAt?.toIso8601String(),
      'resolvedAt': instance.resolvedAt?.toIso8601String(),
      'resolutionNotes': instance.resolutionNotes,
    };

const _$BugReportStatusEnumMap = {
  BugReportStatus.open: 'open',
  BugReportStatus.inProgress: 'in_progress',
  BugReportStatus.resolved: 'resolved',
  BugReportStatus.closed: 'closed',
  BugReportStatus.duplicate: 'duplicate',
  BugReportStatus.wontFix: 'wont_fix',
};
