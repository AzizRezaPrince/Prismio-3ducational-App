// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReportModelImpl _$$ReportModelImplFromJson(Map<String, dynamic> json) =>
    _$ReportModelImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      type: $enumDecode(_$ReportTypeEnumMap, json['type']),
      generatedByUserId: json['generatedByUserId'] as String,
      generatedAt: DateTime.parse(json['generatedAt'] as String),
      fileUrl: json['fileUrl'] as String,
      targetUserId: json['targetUserId'] as String?,
      targetClassId: json['targetClassId'] as String?,
      studentProgressSnapshot: json['studentProgressSnapshot'] == null
          ? null
          : StudentProgress.fromJson(
              json['studentProgressSnapshot'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$ReportModelImplToJson(_$ReportModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': _$ReportTypeEnumMap[instance.type]!,
      'generatedByUserId': instance.generatedByUserId,
      'generatedAt': instance.generatedAt.toIso8601String(),
      'fileUrl': instance.fileUrl,
      'targetUserId': instance.targetUserId,
      'targetClassId': instance.targetClassId,
      'studentProgressSnapshot': instance.studentProgressSnapshot,
    };

const _$ReportTypeEnumMap = {
  ReportType.studentProgress: 'student_progress',
  ReportType.classPerformance: 'class_performance',
  ReportType.contentAnalytics: 'content_analytics',
  ReportType.custom: 'custom',
};
