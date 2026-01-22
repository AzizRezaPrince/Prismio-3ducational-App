// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discussion_topic_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DiscussionTopicImpl _$$DiscussionTopicImplFromJson(
        Map<String, dynamic> json) =>
    _$DiscussionTopicImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      creatorId: json['creatorId'] as String,
      postCount: (json['postCount'] as num?)?.toInt() ?? 0,
      viewCount: (json['viewCount'] as num?)?.toInt() ?? 0,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
              const [],
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      lastActivityAt: json['lastActivityAt'] == null
          ? null
          : DateTime.parse(json['lastActivityAt'] as String),
      lastActivityUserId: json['lastActivityUserId'] as String?,
    );

Map<String, dynamic> _$$DiscussionTopicImplToJson(
        _$DiscussionTopicImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'creatorId': instance.creatorId,
      'postCount': instance.postCount,
      'viewCount': instance.viewCount,
      'tags': instance.tags,
      'createdAt': instance.createdAt?.toIso8601String(),
      'lastActivityAt': instance.lastActivityAt?.toIso8601String(),
      'lastActivityUserId': instance.lastActivityUserId,
    };
