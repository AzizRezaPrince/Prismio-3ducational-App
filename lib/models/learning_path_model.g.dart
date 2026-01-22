// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_path_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LearningPathImpl _$$LearningPathImplFromJson(Map<String, dynamic> json) =>
    _$LearningPathImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      content: (json['content'] as List<dynamic>)
          .map((e) => LearningPathContent.fromJson(e as Map<String, dynamic>))
          .toList(),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      categories: (json['categories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      isPremium: json['isPremium'] as bool? ?? false,
      pointsAwarded: (json['pointsAwarded'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$LearningPathImplToJson(_$LearningPathImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'content': instance.content,
      'thumbnailUrl': instance.thumbnailUrl,
      'categories': instance.categories,
      'tags': instance.tags,
      'isPremium': instance.isPremium,
      'pointsAwarded': instance.pointsAwarded,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$LearningPathContentImpl _$$LearningPathContentImplFromJson(
        Map<String, dynamic> json) =>
    _$LearningPathContentImpl(
      contentId: json['contentId'] as String,
      contentType:
          $enumDecode(_$LearningPathContentTypeEnumMap, json['contentType']),
      order: (json['order'] as num).toInt(),
    );

Map<String, dynamic> _$$LearningPathContentImplToJson(
        _$LearningPathContentImpl instance) =>
    <String, dynamic>{
      'contentId': instance.contentId,
      'contentType': _$LearningPathContentTypeEnumMap[instance.contentType]!,
      'order': instance.order,
    };

const _$LearningPathContentTypeEnumMap = {
  LearningPathContentType.lesson: 'lesson',
  LearningPathContentType.quiz: 'quiz',
};
