// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'announcement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AnnouncementImpl _$$AnnouncementImplFromJson(Map<String, dynamic> json) =>
    _$AnnouncementImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      content: json['content'] as String,
      creatorId: json['creatorId'] as String,
      target:
          $enumDecodeNullable(_$AnnouncementTargetEnumMap, json['target']) ??
              AnnouncementTarget.all,
      scheduledAt: json['scheduledAt'] == null
          ? null
          : DateTime.parse(json['scheduledAt'] as String),
      expiresAt: json['expiresAt'] == null
          ? null
          : DateTime.parse(json['expiresAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$AnnouncementImplToJson(_$AnnouncementImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'content': instance.content,
      'creatorId': instance.creatorId,
      'target': _$AnnouncementTargetEnumMap[instance.target]!,
      'scheduledAt': instance.scheduledAt?.toIso8601String(),
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };

const _$AnnouncementTargetEnumMap = {
  AnnouncementTarget.all: 'all',
  AnnouncementTarget.students: 'students',
  AnnouncementTarget.educators: 'educators',
  AnnouncementTarget.premiumUsers: 'premium_users',
  AnnouncementTarget.classTarget: 'class',
};
