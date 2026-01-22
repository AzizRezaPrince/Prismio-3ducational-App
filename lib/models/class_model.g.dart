// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'class_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ClassModelImpl _$$ClassModelImplFromJson(Map<String, dynamic> json) =>
    _$ClassModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      educatorId: json['educatorId'] as String,
      studentIds: (json['studentIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      assignedLessonIds: (json['assignedLessonIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      assignedQuizIds: (json['assignedQuizIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      learningPathIds: (json['learningPathIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      classImageUrl: json['classImageUrl'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ClassModelImplToJson(_$ClassModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'educatorId': instance.educatorId,
      'studentIds': instance.studentIds,
      'assignedLessonIds': instance.assignedLessonIds,
      'assignedQuizIds': instance.assignedQuizIds,
      'learningPathIds': instance.learningPathIds,
      'classImageUrl': instance.classImageUrl,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
