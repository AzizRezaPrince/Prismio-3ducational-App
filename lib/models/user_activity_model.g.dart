// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_activity_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserActivityImpl _$$UserActivityImplFromJson(Map<String, dynamic> json) =>
    _$UserActivityImpl(
      id: json['id'] as String,
      userId: json['userId'] as String,
      type: $enumDecode(_$ActivityTypeEnumMap, json['type']),
      contentId: json['contentId'] as String?,
      description: json['description'] as String?,
      details: json['details'] as Map<String, dynamic>? ?? const {},
      timestamp: DateTime.parse(json['timestamp'] as String),
    );

Map<String, dynamic> _$$UserActivityImplToJson(_$UserActivityImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'type': _$ActivityTypeEnumMap[instance.type]!,
      'contentId': instance.contentId,
      'description': instance.description,
      'details': instance.details,
      'timestamp': instance.timestamp.toIso8601String(),
    };

const _$ActivityTypeEnumMap = {
  ActivityType.lessonStarted: 'lesson_started',
  ActivityType.lessonCompleted: 'lesson_completed',
  ActivityType.quizStarted: 'quiz_started',
  ActivityType.quizCompleted: 'quiz_completed',
  ActivityType.modelViewed: 'model_viewed',
  ActivityType.resourceDownloaded: 'resource_downloaded',
  ActivityType.login: 'login',
  ActivityType.logout: 'logout',
  ActivityType.profileUpdate: 'profile_update',
  ActivityType.subscriptionChange: 'subscription_change',
  ActivityType.achievementEarned: 'achievement_earned',
  ActivityType.classEnrollment: 'class_enrollment',
  ActivityType.discussionPost: 'discussion_post',
  ActivityType.eventRegistered: 'event_registered',
  ActivityType.chatMessageSent: 'chat_message_sent',
};
