// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discussion_post_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DiscussionPostImpl _$$DiscussionPostImplFromJson(Map<String, dynamic> json) =>
    _$DiscussionPostImpl(
      id: json['id'] as String,
      topicId: json['topicId'] as String,
      creatorId: json['creatorId'] as String,
      content: json['content'] as String,
      parentPostId: json['parentPostId'] as String?,
      likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
      replyCount: (json['replyCount'] as num?)?.toInt() ?? 0,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$DiscussionPostImplToJson(
        _$DiscussionPostImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'topicId': instance.topicId,
      'creatorId': instance.creatorId,
      'content': instance.content,
      'parentPostId': instance.parentPostId,
      'likeCount': instance.likeCount,
      'replyCount': instance.replyCount,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
