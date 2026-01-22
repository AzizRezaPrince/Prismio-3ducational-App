// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ContentCategoryImpl _$$ContentCategoryImplFromJson(
        Map<String, dynamic> json) =>
    _$ContentCategoryImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      imageUrl: json['imageUrl'] as String?,
      contentCount: (json['contentCount'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$ContentCategoryImplToJson(
        _$ContentCategoryImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'imageUrl': instance.imageUrl,
      'contentCount': instance.contentCount,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
