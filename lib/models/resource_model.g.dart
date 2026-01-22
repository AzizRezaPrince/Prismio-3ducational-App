// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resource_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ResourceImpl _$$ResourceImplFromJson(Map<String, dynamic> json) =>
    _$ResourceImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      fileUrl: json['fileUrl'] as String,
      type: $enumDecode(_$ResourceTypeEnumMap, json['type']),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      categories: (json['categories'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      isPremium: json['isPremium'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ResourceImplToJson(_$ResourceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'fileUrl': instance.fileUrl,
      'type': _$ResourceTypeEnumMap[instance.type]!,
      'thumbnailUrl': instance.thumbnailUrl,
      'categories': instance.categories,
      'tags': instance.tags,
      'isPremium': instance.isPremium,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

const _$ResourceTypeEnumMap = {
  ResourceType.pdf: 'pdf',
  ResourceType.document: 'document',
  ResourceType.spreadsheet: 'spreadsheet',
  ResourceType.presentation: 'presentation',
  ResourceType.audio: 'audio',
  ResourceType.image: 'image',
  ResourceType.externalLink: 'external_link',
  ResourceType.other: 'other',
};
