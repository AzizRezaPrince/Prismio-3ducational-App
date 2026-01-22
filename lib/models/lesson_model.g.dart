// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lesson_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LessonImpl _$$LessonImplFromJson(Map<String, dynamic> json) => _$LessonImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      content: (json['content'] as List<dynamic>?)
              ?.map(
                  (e) => LessonContentBlock.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      thumbnailUrl: json['thumbnailUrl'] as String?,
      videoUrl: json['videoUrl'] as String?,
      categories: (json['categories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 0,
      pointsAwarded: (json['pointsAwarded'] as num?)?.toInt() ?? 0,
      isPremium: json['isPremium'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$LessonImplToJson(_$LessonImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'content': instance.content,
      'thumbnailUrl': instance.thumbnailUrl,
      'videoUrl': instance.videoUrl,
      'categories': instance.categories,
      'tags': instance.tags,
      'durationMinutes': instance.durationMinutes,
      'pointsAwarded': instance.pointsAwarded,
      'isPremium': instance.isPremium,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_$LessonContentBlockImpl _$$LessonContentBlockImplFromJson(
        Map<String, dynamic> json) =>
    _$LessonContentBlockImpl(
      type: $enumDecode(_$LessonContentTypeEnumMap, json['type']),
      value: json['value'] as String,
      caption: json['caption'] as String?,
      markdownContent: json['markdownContent'] as String?,
    );

Map<String, dynamic> _$$LessonContentBlockImplToJson(
        _$LessonContentBlockImpl instance) =>
    <String, dynamic>{
      'type': _$LessonContentTypeEnumMap[instance.type]!,
      'value': instance.value,
      'caption': instance.caption,
      'markdownContent': instance.markdownContent,
    };

const _$LessonContentTypeEnumMap = {
  LessonContentType.text: 'text',
  LessonContentType.image: 'image',
  LessonContentType.video: 'video',
  LessonContentType.threeDModel: 'three_d_model',
  LessonContentType.quizLink: 'quiz_link',
  LessonContentType.markdown: 'markdown',
};
